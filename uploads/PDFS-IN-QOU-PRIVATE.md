# PDFs held in qou-private

Owner ruling 2026-11-25: third-party PDFs stay in the private repository `litlfred/qou-private`, at the same paths. These were removed from public qou on that date. Git history was not rewritten.

- `uploads/0105047v2.pdf`
- `uploads/0207158v1.pdf`
- `uploads/0208154v2.pdf`
- `uploads/3M.pdf`
- `uploads/Cairns1951_193.pdf`
- `uploads/Download (2).pdf`
- `uploads/S0002-9904-1960-10400-4.pdf`
- `uploads/S0002-9939-1951-0046635-9.pdf`
- `uploads/gtm-1999-02-016p.pdf`
- `uploads/hales3.pdf`
- `uploads/pltop.pdf`
- `uploads/rolfsen.pdf`
- `uploads/tverberg.pdf`
- `uploads/zeemanpl.pdf`

Agentic-SE / MCDM arXiv PDFs removed from public qou in `a0fbe79bf0` (2026-11-15); owner card 2026-11-29 (bean qou-bnq7) put them in qou-private (litlfred/qou-private#9):

- `uploads/2402.02172v5.pdf`
- `uploads/2404.04834v4.pdf`
- `uploads/2405.14766v2.pdf`
- `uploads/2505.06046v4.pdf`
- `uploads/2507.23348v1.pdf`
- `uploads/2508.21620v2.pdf`
- `uploads/2509.06388v1.pdf`
- `uploads/2601.04544v1.pdf`
- `uploads/2607.00053v1.pdf`
- `uploads/2607.20636v1.pdf`

Library entries whose PDF is held there (their derived KG, sections and structure.json stay in qou). These pointers lived in each entry's `structure.json` as `source.private_location` until 2026-11-27; that key is not in the `pdf-structure/v1` schema, which is strict, so `check:l1-complete` refused the site build on it.

- `library/arxiv-2202.03067v4/2202.03067v4.pdf`
- `library/arxiv-math-0409565v2/0409565v2.pdf`
- `library/arxiv-math-0602138v1/0602138v1.pdf`
- `library/arxiv-0704.1313v1/0704.1313v1.pdf`
- `library/arxiv-0712.2456v4/0712.2456v4.pdf`
- `library/arxiv-1006.3501v5/1006.3501v5.pdf`
- `library/arxiv-1101.2451v2/1101.2451v2.pdf`
- `library/arxiv-1409.0902v1/1409.0902v1.pdf`
- `library/arxiv-1503.06237v2/1503.06237v2.pdf`
- `library/arxiv-1507.06276v2/1507.06276v2.pdf`
- `library/arxiv-1508.01166v2/1508.01166v2.pdf`
- `library/arxiv-1711.09011v1/1711.09011v1.pdf`
- `library/arxiv-1803.02202v2/1803.02202v2.pdf`
- `library/arxiv-2010.12819v2/2010.12819v2.pdf`
- `library/arxiv-2302.02540v3/2302.02540v3.pdf`
- `library/arxiv-2406.18369v2/2406.18369v2.pdf`
- `library/arxiv-2501.03260v1/2501.03260v1.pdf`
- `library/arxiv-cond-mat-0404617v2/cond-mat-0404617v2.pdf`
- `library/arxiv-math-0103228v2/0103228v2.pdf`
- `uploads/leitner2005-thesis/leitner2005-thesis.pdf` (the author's dissertation, ingested 2026-11-28 as `library/leitner2005-thesis/`; gitignored here, sha256 `26365162cfb7f939648e38ce1e3d7d33e0e11f3f10718355e42afb891d34eb12`; not yet copied to qou-private)

Restored to public qou on 2026-12-04 (author's permission, see the `note` in `library/arxiv-math-0104104v3/licence.json`):

- `library/arxiv-math-0104104v3/0104104v3.pdf`
