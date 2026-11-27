# Removes site-only fields (see `filtered_bibtex_keywords` in _config.yml)
# from the BibTeX shown under each publication.
module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
      keywords = @context.registers[:site].config["filtered_bibtex_keywords"] || []
      keywords.each do |keyword|
        input = input.gsub(/^.*\b#{keyword}\b *= *\{.*$\n/, "")
      end
      input
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
