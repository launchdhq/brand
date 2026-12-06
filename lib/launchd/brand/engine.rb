# frozen_string_literal: true

module Launchd
  module Brand
    class Engine < ::Rails::Engine
      engine_name "launchd_brand"

      # engine.css is a Tailwind source, not an asset that the pipeline serves.
      # tailwindcss-rails excludes the app's own Tailwind source the same way.
      initializer "launchd_brand.exclude_tailwind_source", before: "propshaft.append_assets_path" do |app|
        app.config.assets.excluded_paths&.push(root.join("app/assets/tailwind"))
      end
    end
  end
end
