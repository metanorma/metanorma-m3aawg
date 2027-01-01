require "spec_helper"
require "fileutils"

logoloc = File.expand_path(File.join(File.dirname(__FILE__), "..", "..",
                                     "lib", "isodoc", "m3aawg", "html"))

RSpec.describe IsoDoc::M3AAWG do

  it "processes section names" do
    input = <<~INPUT
      <m3aawg-standard xmlns="http://riboseinc.com/isoxml">
      <preface>
      <foreword obligation="informative">
         <title>Foreword</title>
         <p id="A">This is a preamble</p>
       </foreword>
        <introduction id="B" obligation="informative"><title>Introduction</title><clause id="C" inline-header="false" obligation="informative">
         <title>Introduction Subsection</title>
       </clause>
       </introduction></preface><sections>
       <clause id="D" obligation="normative">
         <title>Scope</title>
         <p id="E">Text</p>
       </clause>

       <clause id="H" obligation="normative"><title>Terms, definitions, symbols and abbreviated terms</title><terms id="I" obligation="normative">
         <title>Normal Terms</title>
         <term id="J">
         <preferred>Term2</preferred>
       </term>
       </terms>
       <definitions id="K">
         <dl>
         <dt>Symbol</dt>
         <dd>Definition</dd>
         </dl>
       </definitions>
       </clause>
       <definitions id="L">
         <dl>
         <dt>Symbol</dt>
         <dd>Definition</dd>
         </dl>
       </definitions>
       <clause id="M" inline-header="false" obligation="normative"><title>Clause 4</title><clause id="N" inline-header="false" obligation="normative">
         <title>Introduction</title>
       </clause>
       <clause id="O" inline-header="false" obligation="normative">
         <title>Clause 4.2</title>
       </clause></clause>

       </sections><annex id="P" inline-header="false" obligation="normative">
         <title>Annex</title>
         <clause id="Q" inline-header="false" obligation="normative">
         <title>Annex A.1</title>
         <clause id="Q1" inline-header="false" obligation="normative">
         <title>Annex A.1a</title>
         </clause>
       </clause>
       </annex><bibliography><references id="R" obligation="informative" normative="true">
         <title>Normative References</title>
       </references><clause id="S" obligation="informative">
         <title>Bibliography</title>
         <references id="T" obligation="informative" normative="false">
         <title>Bibliography Subsection</title>
       </references>
       </clause>
       </bibliography>
       </m3aawg-standard>
    INPUT
    output = <<~OUTPUT
<?xml version="1.0" encoding="UTF-8"?>
<m3aawg-standard xmlns="http://riboseinc.com/isoxml" type="presentation">
  <preface>
    <clause type="toc" id="_8c160591-316a-722b-a7de-be98a7aac29f" displayorder="1">
      <fmt-title depth="1" id="_b86fee43-9fcb-721f-f50e-a4bea3ee77eb">Table of contents</fmt-title>
    </clause>
    <foreword obligation="informative" id="_6af21010-85ae-9892-9f92-6523c9a302d1" displayorder="2">
      <title id="_2d160a55-1869-0c33-dfd4-84c9e0043767">Foreword</title>
      <fmt-title depth="1" id="_d2a09033-75f4-451d-cadc-a289a54aeca4">
        <semx element="title" source="_2d160a55-1869-0c33-dfd4-84c9e0043767">Foreword</semx>
      </fmt-title>
      <p id="A" semx-id="A">This is a preamble</p>
    </foreword>
    <introduction id="B" obligation="informative" semx-id="B" displayorder="3">
      <title id="_6ac6e17f-84bb-9888-a14b-855afcf01102">Introduction</title>
      <fmt-title depth="1" id="_7ed572ba-d1d6-3d40-f721-62b63a5db397">
        <semx element="title" source="_6ac6e17f-84bb-9888-a14b-855afcf01102">Introduction</semx>
      </fmt-title>
      <clause id="C" inline-header="false" obligation="informative" semx-id="C">
        <title id="_b9a6d2e1-81a0-b98e-9ba4-63679d7359a6">Introduction Subsection</title>
        <fmt-title depth="2" id="_65c21c87-b0dd-eaf9-daa8-3a2d51eafb24">
          <semx element="title" source="_b9a6d2e1-81a0-b98e-9ba4-63679d7359a6">Introduction Subsection</semx>
        </fmt-title>
      </clause>
    </introduction>
  </preface>
  <sections>
    <clause id="D" obligation="normative" semx-id="D" displayorder="7">
      <title id="_5784f5c0-e94f-16a8-af3e-4e0b6ec87916">Scope</title>
      <fmt-title depth="1" id="_5d5a692e-faa1-dda0-6ba7-52cac96bd39c">
        <span class="fmt-caption-label">
          <semx element="autonum" source="D">4</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_5784f5c0-e94f-16a8-af3e-4e0b6ec87916">Scope</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Clause</span>
        <semx element="autonum" source="D">4</semx>
      </fmt-xref-label>
      <p id="E" semx-id="E">Text</p>
    </clause>
    <clause id="H" obligation="normative" semx-id="H" displayorder="5">
      <title id="_009418ae-ec9a-7e13-5055-1ea029d78298">Terms, definitions, symbols and abbreviated terms</title>
      <fmt-title depth="1" id="_d9ced4b2-9f90-08f3-cb73-2751ca41564f">
        <span class="fmt-caption-label">
          <semx element="autonum" source="H">2</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_009418ae-ec9a-7e13-5055-1ea029d78298">Terms, definitions, symbols and abbreviated terms</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Clause</span>
        <semx element="autonum" source="H">2</semx>
      </fmt-xref-label>
      <terms id="I" obligation="normative" semx-id="I">
        <title id="_048c2108-478a-2ff1-5af5-ea4056ced7ce">Normal Terms</title>
        <fmt-title depth="2" id="_8565abe6-5b6a-f2db-9845-504b4ae48f83">
          <span class="fmt-caption-label">
            <semx element="autonum" source="H">2</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="I">1</semx>
            <span class="fmt-clause-delim">.</span>
          </span>
          <span class="fmt-caption-delim">
            <tab/>
          </span>
          <semx element="title" source="_048c2108-478a-2ff1-5af5-ea4056ced7ce">Normal Terms</semx>
        </fmt-title>
        <fmt-xref-label>
          <span class="fmt-element-name">Clause</span>
          <semx element="autonum" source="H">2</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="I">1</semx>
        </fmt-xref-label>
        <term id="J" semx-id="J">
          <fmt-name id="_0db0c0b3-5d67-2718-dc39-6ef910d708e8">
            <span class="fmt-caption-label">
              <semx element="autonum" source="H">2</semx>
              <span class="fmt-autonum-delim">.</span>
              <semx element="autonum" source="I">1</semx>
              <span class="fmt-autonum-delim">.</span>
              <semx element="autonum" source="J">1</semx>
              <span class="fmt-clause-delim">.</span>
            </span>
          </fmt-name>
          <fmt-xref-label>
            <span class="fmt-element-name">Clause</span>
            <semx element="autonum" source="H">2</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="I">1</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="J">1</semx>
          </fmt-xref-label>
          <preferred id="_50785c40-1ec0-5e55-52c3-f0cc2062dc16">Term2</preferred>
        </term>
      </terms>
      <definitions id="K" semx-id="K">
        <title id="_6b4111d2-ab09-55d2-8754-4e1b4404737a">Symbols</title>
        <fmt-title depth="2" id="_bad7cafc-eb90-0922-3147-df41a69df2a2">
          <span class="fmt-caption-label">
            <semx element="autonum" source="H">2</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="K">2</semx>
            <span class="fmt-clause-delim">.</span>
          </span>
          <span class="fmt-caption-delim">
            <tab/>
          </span>
          <semx element="title" source="_6b4111d2-ab09-55d2-8754-4e1b4404737a">Symbols</semx>
        </fmt-title>
        <fmt-xref-label>
          <span class="fmt-element-name">Clause</span>
          <semx element="autonum" source="H">2</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="K">2</semx>
        </fmt-xref-label>
        <dl>
          <dt>Symbol</dt>
          <dd>Definition</dd>
        </dl>
      </definitions>
    </clause>
    <definitions id="L" semx-id="L" displayorder="6">
      <title id="_9abb217b-3005-8753-e742-09abe7719731">Symbols</title>
      <fmt-title depth="1" id="_7b1b7edb-f7be-d8f6-4443-12077ffdbe85">
        <span class="fmt-caption-label">
          <semx element="autonum" source="L">3</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_9abb217b-3005-8753-e742-09abe7719731">Symbols</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Clause</span>
        <semx element="autonum" source="L">3</semx>
      </fmt-xref-label>
      <dl>
        <dt>Symbol</dt>
        <dd>Definition</dd>
      </dl>
    </definitions>
    <clause id="M" inline-header="false" obligation="normative" semx-id="M" displayorder="8">
      <title id="_f2e047fe-de47-6287-d697-4adb1c6d2aa1">Clause 4</title>
      <fmt-title depth="1" id="_f625b091-aef6-1487-2ec7-0b228d159322">
        <span class="fmt-caption-label">
          <semx element="autonum" source="M">5</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_f2e047fe-de47-6287-d697-4adb1c6d2aa1">Clause 4</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Clause</span>
        <semx element="autonum" source="M">5</semx>
      </fmt-xref-label>
      <clause id="N" inline-header="false" obligation="normative" semx-id="N">
        <title id="_f46affaa-df4e-d934-f033-d27b7036d6ad">Introduction</title>
        <fmt-title depth="2" id="_00964739-507a-943d-e216-e0267c137255">
          <span class="fmt-caption-label">
            <semx element="autonum" source="M">5</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="N">1</semx>
            <span class="fmt-clause-delim">.</span>
          </span>
          <span class="fmt-caption-delim">
            <tab/>
          </span>
          <semx element="title" source="_f46affaa-df4e-d934-f033-d27b7036d6ad">Introduction</semx>
        </fmt-title>
        <fmt-xref-label>
          <span class="fmt-element-name">Clause</span>
          <semx element="autonum" source="M">5</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="N">1</semx>
        </fmt-xref-label>
      </clause>
      <clause id="O" inline-header="false" obligation="normative" semx-id="O">
        <title id="_eb48928e-ff3e-0034-53e5-0f80bb25d519">Clause 4.2</title>
        <fmt-title depth="2" id="_09e742b5-fb97-da89-ef40-38687199297b">
          <span class="fmt-caption-label">
            <semx element="autonum" source="M">5</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="O">2</semx>
            <span class="fmt-clause-delim">.</span>
          </span>
          <span class="fmt-caption-delim">
            <tab/>
          </span>
          <semx element="title" source="_eb48928e-ff3e-0034-53e5-0f80bb25d519">Clause 4.2</semx>
        </fmt-title>
        <fmt-xref-label>
          <span class="fmt-element-name">Clause</span>
          <semx element="autonum" source="M">5</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="O">2</semx>
        </fmt-xref-label>
      </clause>
    </clause>
    <references id="R" obligation="informative" normative="true" semx-id="R" displayorder="4">
      <title id="_e02310c1-3195-b3b6-25d8-5391d96ac277">Normative References</title>
      <fmt-title depth="1" id="_c925d0ef-b63f-c8e5-e142-65187376b7e2">
        <span class="fmt-caption-label">
          <semx element="autonum" source="R">1</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_e02310c1-3195-b3b6-25d8-5391d96ac277">Normative References</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Clause</span>
        <semx element="autonum" source="R">1</semx>
      </fmt-xref-label>
    </references>
  </sections>
  <annex id="P" inline-header="false" obligation="normative" semx-id="P" autonum="A" displayorder="9">
    <title id="_55b5f4fa-f0ee-ea2f-6e71-2cc594825f93">Annex</title>
    <fmt-title id="_4ea443df-388a-edc6-bd1f-9cb8bb78adf4">
      <strong>
        <span class="fmt-caption-label">
          <span class="fmt-element-name">Appendix</span>
          <semx element="autonum" source="P">A</semx>
        </span>
      </strong>
      <br/>
      <span class="fmt-obligation">(normative)</span>
      <span class="fmt-caption-delim">
        <br/>
      </span>
      <semx element="title" source="_55b5f4fa-f0ee-ea2f-6e71-2cc594825f93">
        <strong>Annex</strong>
      </semx>
    </fmt-title>
    <fmt-xref-label>
      <span class="fmt-element-name">Appendix</span>
      <semx element="autonum" source="P">A</semx>
    </fmt-xref-label>
    <variant-title type="toc">
      <span class="fmt-caption-label">
        <span class="fmt-element-name">Appendix</span>
        <semx element="autonum" source="P">A</semx>
      </span>
      <span class="fmt-caption-delim">
        <tab/>
      </span>
      <semx element="title" source="_55b5f4fa-f0ee-ea2f-6e71-2cc594825f93">Annex</semx>
    </variant-title>
    <clause id="Q" inline-header="false" obligation="normative" semx-id="Q" autonum="A.1">
      <title id="_ed19044a-1a0a-51dd-7a8f-57778684c478">Annex A.1</title>
      <fmt-title depth="2" id="_78414cb6-8102-fa44-fc1e-bd8e248de129">
        <span class="fmt-caption-label">
          <semx element="autonum" source="P">A</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="Q">1</semx>
          <span class="fmt-clause-delim">.</span>
        </span>
        <span class="fmt-caption-delim">
          <tab/>
        </span>
        <semx element="title" source="_ed19044a-1a0a-51dd-7a8f-57778684c478">Annex A.1</semx>
      </fmt-title>
      <fmt-xref-label>
        <span class="fmt-element-name">Appendix</span>
        <semx element="autonum" source="P">A</semx>
        <span class="fmt-autonum-delim">.</span>
        <semx element="autonum" source="Q">1</semx>
      </fmt-xref-label>
      <clause id="Q1" inline-header="false" obligation="normative" semx-id="Q1" autonum="A.1.1">
        <title id="_a8678da0-9adc-7e33-7b47-3f9984aabaf4">Annex A.1a</title>
        <fmt-title depth="3" id="_ef6f7bf1-92d8-4a94-9a14-9caed3ae4b6a">
          <span class="fmt-caption-label">
            <semx element="autonum" source="P">A</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="Q">1</semx>
            <span class="fmt-autonum-delim">.</span>
            <semx element="autonum" source="Q1">1</semx>
            <span class="fmt-clause-delim">.</span>
          </span>
          <span class="fmt-caption-delim">
            <tab/>
          </span>
          <semx element="title" source="_a8678da0-9adc-7e33-7b47-3f9984aabaf4">Annex A.1a</semx>
        </fmt-title>
        <fmt-xref-label>
          <span class="fmt-element-name">Appendix</span>
          <semx element="autonum" source="P">A</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="Q">1</semx>
          <span class="fmt-autonum-delim">.</span>
          <semx element="autonum" source="Q1">1</semx>
        </fmt-xref-label>
      </clause>
    </clause>
  </annex>
  <bibliography>
    <clause id="S" obligation="informative" semx-id="S" displayorder="10">
      <title id="_e3976983-2a08-11ad-46ad-35ba3a233d5f">Bibliography</title>
      <fmt-title depth="1" id="_c7abe80c-fba1-5041-efd9-a16464313117">
        <semx element="title" source="_e3976983-2a08-11ad-46ad-35ba3a233d5f">Bibliography</semx>
      </fmt-title>
      <references id="T" obligation="informative" normative="false" semx-id="T">
        <title id="_74c9a48d-cc6a-5c21-08a7-70e3d7cec04a">Bibliography Subsection</title>
        <fmt-title depth="2" id="_6742c3a5-d96b-1add-a31e-2f83759ba753">
          <semx element="title" source="_74c9a48d-cc6a-5c21-08a7-70e3d7cec04a">Bibliography Subsection</semx>
        </fmt-title>
      </references>
    </clause>
  </bibliography>
</m3aawg-standard>
    OUTPUT
    actual = IsoDoc::M3AAWG::PresentationXMLConvert.new(presxml_options)
      .convert("test", input, true)
      .gsub(%r{^.*<body}m, "<body")
      .gsub(%r{</body>.*}m, "</body>")
    expect(normalize_generated_ids(xmlpp(actual)))
      .to be_equivalent_to normalize_generated_ids(xmlpp(output))
  end

  # Keep IDs distinct so semx sources must reference the right title.
  def normalize_generated_ids(xml)
    ids = {}
    xml.gsub(/ (id|source)="(_\h{8}-\h{4}-\h{4}-\h{4}-\h{12})"/) do
      attribute, guid = Regexp.last_match.captures
      ids[guid] ||= "_generated_#{ids.size}"
      %( #{attribute}="#{ids[guid]}")
    end
  end
end
