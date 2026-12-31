# frozen_string_literal: true

module Metanorma
  module M3aawg
    module Html
      # M3AAWG documents render iso-style: the M3AAWG root registers
      # alongside the shared standoc sections the model uses
      # (exact-class dispatch, OGC pattern).
      class Renderer < Metanorma::Iso::Html::Renderer
        register_render "Metanorma::M3aawg::Document::Root", :render_document

        # --- Flavor theme wiring ---

        # The flavor's own theme dir, loaded through the same
        # Theme.from_theme_dir path the harness's theme_override seam
        # uses (BaseRenderer#load_theme_override): M3AAWG rendering
        # reads this gem's theme.yaml directly and never falls back to
        # the engine's data/themes copies. An explicit `theme:` passed
        # to Generator.generate still wins.
        def resolve_theme
          return load_theme_override(@theme_override) if @theme_override

          Metanorma::Html::Theme.from_theme_dir(THEME_DIR)
        end

        def cover_dates_html(bibdata)
          edition = bibdata.edition.first&.content.to_s.strip
          return super if edition.empty?

          version = "Version #{escape_html(edition)}"
          %(<div class="coverpage-edition">#{version}</div>#{super})
        end

        # Before metanorma#2161 the cover uses extracted text directly.
        # The same reader also handles labels and document types.
        unless method_defined?(:cover_date_display)
          def cover_date_text(value)
            text = super
            return text unless value.is_a?(Metanorma::Document::Relaton::DateTime)

            cover_date_display(text)
          end
        end

        # M3AAWG covers date a document by month and year, as the isodoc
        # title page did ("Updated October 2018").
        def cover_date_display(value)
          # Keep the local date so a negative offset adds no extra hyphen
          # when the formatter counts date components.
          date = value&.sub(/T\d{2}:\d{2}.*\z/, "")
          IsoDoc::ExtendedDateFormatter.format_iso_date(
            date, lang: language, year_month: "%B %Y", full: "%B %Y"
          )
        end

        register_render "Metanorma::Standoc::Document::Sections::Preface",
                        :render_preface
        register_render "Metanorma::Standoc::Document::Sections::ClauseSection",
                        :render_clause
        register_render "Metanorma::Standoc::Document::Sections::AnnexSection",
                        :render_annex
        register_render "Metanorma::Standoc::Document::Sections::ContentSection",
                        :render_clause
        register_render "Metanorma::Standoc::Document::Sections::TermsSection",
                        :render_terms_section
        register_render "Metanorma::Standoc::Document::Sections::BibliographySection",
                        :render_clause
        register_render "Metanorma::Standoc::Document::Sections::DefinitionSection",
                        :render_clause
      end
    end
  end
end
