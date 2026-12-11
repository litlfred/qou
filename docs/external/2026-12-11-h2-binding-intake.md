# Library intake: H2 binding and bond papers (2026-12-11)

Owner uploads 2026-12-11 20:05Z (eight PDFs) and 20:16Z (two more). Ten entries under `library/`. Nine are `referenced` (fair use: `referenced.json`, `licence.json`, `candidates.json` with paraphrased result index, `private-copy.json`, `manifest.jsonld`; no text; PDFs in litlfred/qou-private PR #11). Levine & Head-Gordon 2020 is CC BY 4.0 and is ingested in full (`structure.json`, `sections/`, `blocks/` from `l1-blocks.ts`, `manifest.jsonld`, PDF). `l1-blocks.ts` refuses a `referenced` entry by design (no `structure.json`); `check:l1-complete` accepts that kind without blocks.

Relevance verdicts, key results and proposed actions are in `test/attestations/bib-verification/reference/<ref>.attestations.json`. Each paper has a "this paper's Lean" page under [`paper-lean/`](paper-lean/).

| Upload | Identity | Reference | Library | Verdict | Serves | Lean page |
|---|---|---|---|---|---|---|
| arXiv:physics/0508177v1 | Chen et al.: The two electron molecular bond revisited: from Bohr orbits to two-center orbitals | `chen2005` | `arxiv-physics-0508177v1` | supporting | ladder qou-zf3c | [page](paper-lean/chen2005.md) |
| arXiv:1007.0322v2 | Pachucki et al.: Born-Oppenheimer potential for H2 | `pachucki2010` | `arxiv-1007.0322v2` | core | ladder qou-zf3c | [page](paper-lean/pachucki2010.md) |
| arXiv:1705.03608v2 | Olivares-Pilón et al.: H2+, HeH and H2: approximating potential curves, calculating rovibrational states | `olivarespilon2017` | `arxiv-1705.03608v2` | supporting | ladder qou-zf3c | [page](paper-lean/olivarespilon2017.md) |
| doi:10.1063/5.0124417 | Ruedenberg et al.: Perspective: Atoms and bonds in molecules as synergisms of interactions between electrons and nuclei | `ruedenberg2022` | `ruedenberg2022-jcp-5-0124417` | supporting | ladder qou-zf3c | [page](paper-lean/ruedenberg2022.md) |
| NASA-TM-82706 (NTRS 19820003310) | Ferrante et al.: Universal Binding Energy Relations in Metallic Adhesion | `ferrante1981tm` | `nasa-tm-82706` | supporting | ladder qou-zf3c | [page](paper-lean/ferrante1981tm.md) |
| NASA-TM-86889, E-2354 (NTRS 19850003824) | Ferrante et al.: Universal Binding Energy Relations in Metallic Adhesion | `ferrante1984tm` | `nasa-tm-86889` | supporting | ladder qou-zf3c | [page](paper-lean/ferrante1984tm.md) |
| arXiv:2104.03174v2 | Siłkowski et al.: Accurate Born-Oppenheimer potentials for excited Sigma+ states of the hydrogen molecule | `silkowski2021` | `arxiv-2104.03174v2` | supporting | colours epic qou-zfe1 | [page](paper-lean/silkowski2021.md) |
| arXiv:2203.12080v1 | Siłkowski et al.: Born-Oppenheimer potentials for Pi, Delta, and Phi states of the hydrogen molecule | `silkowski2022` | `arxiv-2203.12080v1` | supporting | colours epic qou-zfe1 | [page](paper-lean/silkowski2022.md) |
| doi:10.1038/s41598-025-20295-0 | Jelassi et al.: Accurate evaluation of molecular potential energy functions through vibrational quantum defect analysis | `jelassi2025` | `jelassi2025-scirep-s41598-025-20295-0` | supporting | ladder qou-zf3c | [page](paper-lean/jelassi2025.md) |
| doi:10.1038/s41467-020-18670-8 | Levine et al.: Clarifying the quantum mechanical origin of the covalent chemical bond | `levine2020` | `levine-headgordon2020-natcommun` | supporting | ladder qou-zf3c | [page](paper-lean/levine2020.md) |

Notes.
- 19820003310 is NASA TM-82706 (1981, Paris adhesion meeting); 19850003824 is NASA TM-86889 (E-2354, MRS meeting Boston, Nov 1984). NTRS marks both 'Work of the US Gov. Public Use Permitted', so a full public ingest is possible on request; this intake kept them referenced as asked.
- The excited-state papers' full potential tables are in their supplementary material (2104.03174 Tables S1-S26), which was not uploaded.
- Ruedenberg 2022 is the AIP accepted manuscript; text withheld.
- Jelassi et al. 2025 is CC BY-NC-ND 4.0: no derivatives, so referenced only.
- `born1978` was on main without an ORDER line in `folio/schema/references.ts`, which stopped `references.bib` regenerating; added.
