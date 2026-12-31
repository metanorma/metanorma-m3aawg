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

        # M3AAWG covers date a document by month and year, as the isodoc
        # title page did ("Updated October 2018").
        def cover_date_display(value)
          IsoDoc::ExtendedDateFormatter.format_iso_date(
            value, lang: language, year_month: "%B %Y", full: "%B %Y"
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
