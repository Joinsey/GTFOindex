# GTFOindex
SQL Analysis — GTFO Index Portfolio  This analysis identifies the top 15 countries offering remote work visas that meet two criteria: the visa is either 24+ months in duration or renewable, and the country's cost of living is below 75 on the COL index.

## Why?
This database focuses on which countries balance remote work and cost of living the best. With rising worldwide inflation and shifting job market more people are looking to explore remote options abroad. Compared to pre-pandemic levels, remote or hybrid jobs have jumped 30%. This is a massive shift not just in the workforce, but also the mindset of today's worker where 99% of workers say that working from home helps their mental well-being. (https://archieapp.co/blog/remote-work-statistics/)

## Let's talk data
This dataset JOINs two datasets from Where to Emigrate. The first focusing on digital nomad visas and the second on cost of living. I also included data on Avg internet speed as that's a big factor for many who work from home. Of this list, I filtered to countries where you can settle in (24+ month stays or have the option to renew). To make your stay even more appealing I also filtered countries where the Avg Cost of living score is under 75. (On a 1-100 scale, the higher the number the more expensive it is to live there.) With the original data, there were multiple cities in every country so I had to AVG the results and GROUP BY country in order to remove duplicate countries. 

## Sample Results

| Country | Visa Name | Duration (months) | Renewable | Avg Cost of Living | Avg Groceries | Avg Internet Speed (Mbps) | Avg Housing Ratio |
|---|---|---|---|---|---|---|---|
| Bulgaria | Digital Nomad Visa (Freelance Permit) | 12 | Yes | 70.69 | 62.61 | 108.05 | 13.68 |
| Colombia | V-Nómada Digital (Digital Nomad Visa) | 24 | Yes | 55.67 | 48.02 | 85.65 | 15.43 |
| Costa Rica | Digital Nomad Visa (Ley Nómada Digital) | 12 | Yes | 73.69 | 64.78 | 131.30 | 15.29 |
| Greece | Digital Nomad Visa | 12 | Yes | 71.70 | 71.81 | 118.80 | 14.82 |
| Indonesia | Second Home Visa (B211) | 60 | No | 44.48 | 36.56 | 51.00 | 18.14 |
| Malaysia | DE Rantau (Digital Nomad Pass) | 12 | Yes | 67.92 | 70.82 | 123.30 | 12.19 |
| Mexico | Temporary Resident Visa | 12 | Yes | 68.79 | 53.84 | 114.70 | 15.84 |
| Panama | Friendly Nations Visa / Short-Stay Visa | 24 | Yes | 74.70 | 68.58 | 121.10 | 12.04 |
| Portugal | D8 Digital Nomad Visa | 12 | Yes | 73.72 | 63.97 | 161.50 | 9.82 |

## Final Thoughts

When people think about moving abroad, they instantly picture strolling through Western European countries like Spain and Germany. However, when you factor in cost of living, the top countries actually center around South/Central American, Eastern European, and Asian countries.   

## License

This project uses two datasets, both originally published by WhereToEmigrate.io under Creative Commons Attribution 4.0 International (CC BY 4.0) — free to use, share, and adapt with attribution.

> Source: [WhereToEmigrate — Emigration Research](https://wheretoemigrate.io/research/)

Methodology and verification notes from the original publisher: values are directional and computed from the WhereToEmigrate pathway database (snapshot: July 2026). Always verify against the official government source linked per pathway before acting. Full methodology: https://wheretoemigrate.io/methodology

## Datasets accessed via

**Visa data:**
[Digital Nomad Visas 2026](https://www.kaggle.com/datasets/getwherenext/digital-nomad-visas-2026), uploaded by getwherenext on Kaggle.

**Cost-of-living data:**
[Global Emigration Intelligence Dataset 2026](https://www.kaggle.com/datasets/wheretoemigrate/global-emigration-dataset), uploaded by wheretoemigrate on Kaggle.

Both datasets originate from the same publisher, WhereToEmigrate.io, and are refreshed quarterly. Latest versions: https://wheretoemigrate.io/research/datasets
