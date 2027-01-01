---
# qou-auvc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 31 ([3543:3663]) findings: 120/120 sampled occurrences supported; adjacent intro-named-choices.md:54 N46 Zhang (1998) vs Walton-Wang (2016) scope blur"
status: todo
type: bug
priority: low
created_at: 2026-12-30T19:03:00Z
updated_at: 2026-12-30T19:03:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 31 (`[3543:3663]` of `4,709` live external `\cite` occurrences on `origin/main @ ab7393d790e4`, SHA-256 slice `c080a3d76787c873 .. c5b4855337197e50`, continuing seamlessly from `[3542] = c07a452ada656059`; Sample 32 continues after `[3662] = c5b4855337197e50`)**:

- **Slice composition:** `120` occurrences (`107` QOU across `folio/meqou-*/`, `13` Speculations across `folio/speculative-open-problems/`, `105` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`kirillov1995` `library/arxiv-hep-th-9408113v2/` §1.1.4 Wigner--Bloch five-term relation & §2.3.1 Bloch group $B(F)$; `baez-schreiber2007` `library/arxiv-math-0511710v2/` §4 vanishing fake curvature $F_{A_i} + dt(B_i) = 0$; `thurston1978` `library/thurston/` §3.4 regular ideal octahedron decomposition of the Borromean rings complement & Ch. 7; `vanderveen2008` `library/arxiv-math-0611181v2/` Whitehead chains volume conjecture; `wagner2025` `library/arxiv-2510.04782v2/` §1.1 Habiro cohomology & GSWZ24 number-field Habiro ring; `furey2016` `library/arxiv-1611.09182v1/` §§6.2, 6.7–6.8 minimal left ideals in $\mathbb{C}\otimes\mathbb{O}$; `bach2013` `library/arxiv-1210.6243v1/` 600 eV electron double-slit build-up with 50 nm slits, 280 nm pitch, and 6,235 electrons in Fig. 3e; `faddeev1995` `library/arxiv-hep-th-9504111v1/`) and publisher records (`taylor-woodward2005` Prop. 4.1.1 $q$-Schulten--Gordon 3-term recursion; `epistemic-status-of-calibrations.md:1` explicit separation of on-hold ideal $m_\mu/m_e$ pin vs active proton $m_p/m_e$ pin under `codata2022`/`pdg2024`; `bichon2003` $d_k = F_{2k+2}$ at $n = 3$).
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21929`](https://github.com/litlfred/qou/pull/21929)** (`Closes #21928`, `b0e72c59e16281d8aa9bf589b2978b40b7e85e81`, 32 disjoint `folio/references/*.json` records).

## Adjacent Citation Scope-Blur Companion to `qou-auhc` (Requires Content Card Before Editing `folio/**/*.md`)

1. **Adjacent to `[3567]` (`c1a1ba009d1e5707`, `bichon2003`) on `folio/meqou-foundations/introduction/intro-named-choices.md:54` (row `N46`):**
   - **Prose line:** *"...so finite Gelfand–Kirillov dimension of it is equivalent to $n = 2$, and it is Noetherian exactly when $n = 2$ `\cite{zhang1998} \cite{walton-wang2016}`."*
   - **Observation:** While `[3567]` itself (`bichon2003`, $d_k = F_{2k+2}$) is 100% primary-source supported, the adjacent `\cite{zhang1998} \cite{walton-wang2016}` clause on the same line `intro-named-choices.md:54` is the table-row twin of `intro-named-choices.md:163` tracked in **`qou-auhc`** (compare `intro-named-choices.md:172` immediately below `[3660]`, which carefully attributes the polynomial-growth / GK-dimension half to Zhang 1998 and the exponential-growth $\implies$ non-Noetherian half for $n \ge 3$ to Stephenson--Zhang 1997 / Walton--Wang 2016). Include `intro-named-choices.md:54` when resolving `qou-auhc`.
2. **Light-ingest `library/` stub (`[3648]`, `folio/references/taylor-woodward2005.json`):** `library/arxiv-math-0305113v3` is light-ingest metadata-only on public `origin/main` (explicitly documented in `note`; Crossref DOI `10.1007/s00029-005-0014-9` added in Ready PR `#21929`).

## Done When
- [ ] `intro-named-choices.md:54` (row `N46`) citation-scope attribution aligned alongside `intro-named-choices.md:163` when resolving `qou-auhc`.
