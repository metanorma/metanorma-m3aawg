require "spec_helper"
require "metanorma"
require "fileutils"

RSpec.describe Metanorma::M3AAWG::Processor do
  registry = Metanorma::Registry.instance
  registry.register(Metanorma::M3AAWG::Processor)
  processor = registry.find_processor(:m3aawg)

  it "registers against metanorma" do
    expect(processor).not_to be nil
  end

  it "registers output formats against metanorma, :doc naming a .docx" do
    expect(processor.output_formats.sort).to eq [
      [:doc, "docx"], [:docx, "docx"], [:html, "html"], [:pdf, "pdf"],
      [:presentation, "presentation.xml"], [:rxl, "rxl"], [:xml, "xml"]
    ]
  end

  %i[doc docx].each do |format|
    it "writes DOCX from presentation XML for :#{format}" do
      presentation = File.expand_path(
        "../fixtures/m3aawg/policy/document.presentation.xml", __dir__
      )
      Dir.mktmpdir do |dir|
        out = File.join(dir, "document.docx")
        processor.output(nil, presentation, out, format, {})
        expect(docx_text(out)).to include("Financial Sustainability")
        expect(Dir.children(dir)).to eq ["document.docx"]
      end
      expect(processor.use_presentation_xml(format)).to be true
    end
  end

  it "does not write the one .docx file from :doc and :docx at once" do
    running = 0
    overlaps = 0
    allow(Metanorma::Docx).to receive(:convert) do
      overlaps += 1 if (running += 1) > 1
      sleep 0.1
      running -= 1
    end
    %i[doc docx].map do |format|
      Thread.new { processor.output(nil, "in.xml", "out.docx", format, {}) }
    end.each(&:join)
    expect(overlaps).to eq 0
  end

  it "compiles a request for :doc and :docx into one .docx file" do
    Dir.mktmpdir do |dir|
      source = File.join(dir, "document.adoc")
      File.write(source, "#{ASCIIDOC_BLANK_HDR}== Scope\n\nParagraph one.\n")
      compile = Metanorma::Compile.new
      compile.compile(source, type: "m3aawg", extension_keys: %i[doc docx],
                              agree_to_terms: true, no_install_fonts: true)
      expect(compile.errors).to eq []
      expect(Dir.glob("*.doc*", base: dir)).to eq ["document.docx"]
      expect(docx_text(File.join(dir, "document.docx")))
        .to include("Paragraph one.")
    end
  end

  it "registers version against metanorma" do
    expect(processor.version.to_s).to match(%r{^Metanorma::M3AAWG })
  end

  it "generates IsoDoc XML from a blank document" do
    input = <<~INPUT
      #{ASCIIDOC_BLANK_HDR}
    INPUT
    output = <<~OUTPUT
<?xml version="1.0" encoding="UTF-8"?>
<metanorma xmlns="https://www.metanorma.org/ns/standoc" type="semantic" version="#{Metanorma::M3AAWG::VERSION}" flavor="m3aawg">
  <bibdata type="standard">
    <title language="en" type="main">Document title</title>
    <docidentifier primary="true" type="M3AAWG">:#{Date.today.year}</docidentifier>
    <contributor>
      <role type="author"/>
      <organization>
        <name>Messaging Malware and Mobile Anti-Abuse Working Group</name>
        <abbreviation>M3AAWG</abbreviation>
      </organization>
    </contributor>
    <contributor>
      <role type="publisher"/>
      <organization>
        <name>Messaging Malware and Mobile Anti-Abuse Working Group</name>
        <abbreviation>M3AAWG</abbreviation>
      </organization>
    </contributor>
    <language>en</language>
    <script>Latn</script>
    <status>
      <stage>published</stage>
    </status>
    <copyright>
      <from>#{Date.today.year}</from>
      <owner>
        <organization>
          <name>Messaging Malware and Mobile Anti-Abuse Working Group</name>
          <abbreviation>M3AAWG</abbreviation>
        </organization>
      </owner>
    </copyright>
    <ext>
      <doctype>report</doctype>
      <flavor>m3aawg</flavor>
    </ext>
  </bibdata>
  <metanorma-extension>
    <semantic-metadata>
      <stage-published>true</stage-published>
    </semantic-metadata>
    <presentation-metadata>
      <toc-heading-levels>2</toc-heading-levels>
      <html-toc-heading-levels>2</html-toc-heading-levels>
      <doc-toc-heading-levels>2</doc-toc-heading-levels>
      <pdf-toc-heading-levels>2</pdf-toc-heading-levels>
    </presentation-metadata>
  </metanorma-extension>
  <boilerplate>
    <copyright-statement>
      <clause>
        <p id="_">© #{Date.today.year} Messaging, Malware and Mobile Anti-Abuse Working Group</p>
      </clause>
    </copyright-statement>
    <legal-statement>
      <clause>
        <p id="_">All rights reserved. Unless otherwise specified, no part of this         publication may be reproduced or utilized otherwise in any form or by any         means, electronic or mechanical, including photocopying, or posting on the         internet or an intranet, without prior written permission. Permission can         be requested from the address below.</p>
      </clause>
    </legal-statement>
    <feedback-statement>
      <p id="boilerplate-name">Messaging, Malware and Mobile Anti-Abuse Working Group</p>
      <p class="boilerplate-address" id="_">       781 Beach Street, Suite 302<br/>       San Francisco<br/>       California 94109<br/>       United States of America<br/><br/><link target="https://www.m3aawg.org">www.m3aawg.org</link></p>
    </feedback-statement>
  </boilerplate>
  <sections/>
</metanorma>
    OUTPUT
    expect(xmlpp(strip_guid(processor
      .input_to_isodoc(input, nil))))
      .to be_xml_equivalent_to xmlpp(output)
  end

end
