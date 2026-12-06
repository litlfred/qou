# Eleven uploaded PDFs: light ingest (2026-12-06)

Owner rule 2026-12-04: light ingest (bibliography entry with an ACCESS line, no PDF in `library/`) unless one result is relied on. Scope (a): a verdict says what a paper offers to open work, not that anything is excluded. Nothing is wired; no model number changed. arxiv.org and Crossref are blocked here, so journal fields not printed on the copy are marked UNVERIFIED.

| Upload | Paper | Held before? | Action |
|---|---|---|---|
| 2609.27635v1 | Ge, Geometric ideal triangulations of hyperbolic 3-manifolds (arXiv 23 Sep 2026) | no | new `ge2026-geometric-ideal-triangulations` |
| 2002.12652v1 | Purcell, Hyperbolic Knot Theory (AMS GSM 209, 2020) | no | new `purcell2020-hyperbolic-knot-theory` |
| 0710.2049v2 | Zickert, The volume and Chern-Simons invariant of a representation | yes, `zickert2009` (published Duke version) | none |
| math/0001176v2 | Rivin-Schlenker, On the Schläfli differential formula | no | new `rivin-schlenker2000-schlafli` |
| math/0512065v1 | Rivin, Volumes of degenerating polyhedra (Milnor's conjecture) | no | new `rivin2005-degenerating-polyhedra` |
| CCM 10 Suppl. 1 (2008) | Luo, 3-dimensional Schläfli formula and its generalization | no | new `luo2008-schlafli` |
| fulltext.pdf | Zagier, The Dilogarithm Function | yes, `zagier-dilogarithm`, `library/zagier-the-dilogarithm-function` | none |
| cspaper.pdf | Neumann, Combinatorics of triangulations and the Chern-Simons invariant | yes, `neumann-cspaper` | none |
| math/0307092v2 | Neumann, Extended Bloch group and the Cheeger-Chern-Simons class | yes, `neumann2004`, `library/0307092v2` | none |
| preprint_1983_7.pdf | Neumann-Zagier, Volumes of hyperbolic three-manifolds (MPI/SFB 83-7, scan with no text layer) | yes, `neumann-zagier1985`, `library/neumann-zagier-1985-...` | none |
| Thurston-gt3m | Thurston, Geometry and Topology of Three-Manifolds (v1.1, 379 pp) | yes, `thurston1978`, `library/thurston` | none |

Searched: `folio/references/` by title and surname, `library/` directory names. The identification of each upload is from its first page.

## Caution on Ge 2026

Single-author, unrefereed, claims a full resolution of Thurston's geometric ideal triangulation conjecture; its acknowledgements state ChatGPT assisted English editing. Read in full: abstract, introduction, background and the setup of section 2 only (20 pp). The proof was not checked. No Lean statement or content block may depend on the main theorem unconditionally; state it as a cited claim.

## Usefulness to open work (verdicts)

| Open item | Paper | What it offers |
|---|---|---|
| `TwistFillingNZ` log cut, Schläfli-type identity `hasDerivAt_Vx_ray` | Luo 2008, Rivin-Schlenker, Rivin 2005 | Schläfli-formula background; our identity is an explicit special case on the ray. Luo and Rivin are about continuity of simplex volume at degeneration, which is the same limit as the `|x| -> 0` regime; possible cross-check of the `O(|x|^4)` constant |
| Thurston filling identification (cited, not used) | Purcell, Ge | Purcell is a textbook route for angle structures and filling; Ge, if it holds, would remove the assumption of a geometric triangulation behind the NZ potential |
| Markov step per triangle | Neumann, Zagier (held) | no new statement from the uploads |
| Q_beta skein conventions, Weyl surface | none of the eleven | nothing found |

Depth: deeper reading was not done; no result is relied on, so no snapshot taken.
