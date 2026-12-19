.PHONY: data serve

# Rebuild docs/atlas-data.js from public sources
data:
	python3 etl/build_data.py

# Preview the map at http://localhost:8000
serve:
	python3 -m http.server 8000 -d docs
