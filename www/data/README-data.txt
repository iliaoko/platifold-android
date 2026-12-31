world-data.js ships with the game: it embeds the complete Natural Earth 110m
Admin 0 Countries GeoJSON (177 features, rounded coordinates) so the World Map
works fully offline from file:// with zero network requests.

To rebuild it from a fresh download run:
  node tools/build_world_data.mjs path\\to\\ne_110m_admin_0_countries.geojson

Put Natural Earth 110m countries GeoJSON here as:
  countries.geojson

Source URLs (tried automatically by scripts/download-world.ps1):
  1. https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson/ne_110m_admin_0_countries.geojson
  2. https://cdn.jsdelivr.net/gh/nvkelso/natural-earth-vector@master/geojson/ne_110m_admin_0_countries.geojson

After placing countries.geojson here, run:
  powershell -ExecutionPolicy Bypass -File ..\scripts\build-world-data.ps1
to generate world-data.js for offline file:// loading without CORS issues.
