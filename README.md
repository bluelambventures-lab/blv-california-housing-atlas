<p align="center">
  <img src="docs/assets/blv-lamb-256.png" alt="Blue Lamb Ventures" width="120">
</p>

<h1 align="center">Blue Lamb Ventures · California Housing Atlas</h1>
<p align="center"><b>Technology • Capital • Community</b></p>

This is the companion atlas to the **California Housing Ecosystem Report 2026** (chapters 5 and 6). It is a scrolling story map that moves through the five prosperity zones the report names. In each one, data center, port and critical minerals investment is about to land on housing markets that are already under pressure:

1. **San Pedro Bay**: Wilmington, San Pedro, West Long Beach
2. **Vallejo and Mare Island**, Solano County
3. **West Oakland and the South Bay corridor**
4. **Imperial County**: Lithium Valley
5. **Desert minerals towns**: Boron, Trona, Mountain Pass

**Open the map:** `docs/index.html`. Open the file directly or run `make serve`. To host it, turn on GitHub Pages from `/docs`. On a private repository, Pages needs a paid GitHub plan.

> *Illustrative visualization by Blue Lamb Ventures. Data aggregated/anonymized to protect client privacy.*

---

## Privacy shield

- **Public data only, at county level.** No client, deal-flow, LP/GP or field-work data is read or stored.
- **Suppressed cells stay suppressed.** Where BLS withholds a cell, the map shows "Not published" and never estimates a value.
- **Approximate site markers.** Every site in `data/sites.csv` comes from a public source cited in the report.
- **Gitignored by default.** `.env` files, raw downloads (`data/raw/`) and any `data/client/` or `data/private/` folder are ignored, so a client file dropped in later can't be committed by accident.

## Layers

A switch on the map shades counties by one of four themes. Hovering a county shows all of its numbers.

| Theme | Measure | Source |
|---|---|---|
| **Tech** | Private businesses in NAICS 518 (computing infrastructure, data processing, web hosting) | BLS QCEW, 2024 annual averages |
| **Capital** | Mid-tier home value change since Dec. 2019. Port capital programs are drawn as sized circles | Zillow ZHVI; report sources |
| **Community** | Renter households paying 30%+ of income on rent. Foreign-born share appears in the tooltip | ACS 2019–2023 5-year (B25070, B05002) |
| **Overlap** | One point per theme where the county ranks high: 25+ NAICS 518 businesses, top third for home value growth, top third for renter cost burden | Derived. An illustrative index, not a ranking |

The numbers in the story cards are filled from the data file at load time, so the text and the map always match.

## Repository layout

```
blv-california-housing-atlas/
├── docs/                    ← the published site (GitHub Pages from /docs)
│   ├── index.html           ← the story map (d3 + TopoJSON, no build step)
│   ├── atlas-data.js        ← built data: counties, sites, boundaries; do not edit by hand
│   └── assets/              ← Blue Lamb Ventures logos and palette
├── etl/
│   └── build_data.py        ← extract → transform → load; rebuilds docs/atlas-data.js
├── data/
│   ├── sites.csv            ← hand-compiled sites with sources (edit this to add a site)
│   ├── processed/counties.csv  ← the built county table, for review in a spreadsheet
│   └── raw/                 ← download cache (gitignored)
└── Makefile                 ← make data, make serve
```

## Rebuild the data

```bash
make data        # or: python3 etl/build_data.py
```

The script needs Python 3.9+ with only the standard library, plus Node.js (`npx`) to simplify the county boundaries into TopoJSON. It downloads:

| Source | URL |
|---|---|
| BLS QCEW, NAICS 518, 2024 | `data.bls.gov/cew/data/api/2024/a/industry/518.csv` |
| ACS 5-year B05002 (nativity) | `www2.census.gov/programs-surveys/acs/summary_file/2023/…/acsdt5y2023-b05002.dat` |
| County panel (ZHVI, rent burden, income, boundaries) | [rural-housing-migration-patterns](https://github.com/bluelambventures-lab/rural-housing-migration-patterns) `data/processed/` |

The atlas reuses the county panel from the migration repo, so both maps show the same numbers.

## Next layers

The report calls for three more layers. Each needs data that isn't public yet or isn't in this repo:

- **CDFI headquarters and Investment Area tracts**, from CDFI Fund data
- **Nonprofit developers near each port**
- **The full 115-site data center register** compiled by Blue Lamb Ventures

Add each one as a CSV in `data/` and a layer in `docs/index.html`, following the pattern of `sites.csv`.

## Branding

| Color | Hex | Used for |
|---|---|---|
| Navy | `#184678` | Text, header and footer, Community ramp |
| Teal | `#31A1C2` | Tech ramp, data centers, prosperity zones |
| Periwinkle | `#709EDA` | Community ramp midtones |
| Olive | `#6D8C2E` | Capital ramp, capital circles, minerals |
| Cream | `#FFF6E9` | Land and backgrounds |

---

<p align="center"><sub>Powered by Blue Lamb Ventures | Technology • Capital • Community</sub></p>
