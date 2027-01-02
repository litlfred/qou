# Deep 2-Hop Audit, Linking, Option B Rigor Alignment, & Milnor One-Voice Polish: QOU & Vol 1 Strand Dependencies

**Date:** 2026-12-31  
**Scope:** Exclusive 26-block 1- and 2-hop partition across `folio/meqou-foundations/dynamics-of-the-vacuum/` (10 blocks) and `folio/meqou-foundations/quantum-observable-universes/` (16 blocks), keeping zero overlap with `quantum-observable-universe.*`, `qou-axioms-notes.*`, `hecke-strand.*`, `two-eigenvalue-strand.*`, and `dynamics-of-the-vacuum.ts`.

## 1. Summary of Findings & Fixes

### A. Option B Logical Rigor Alignment (`W0–W1` Bare QOU vs. Adjoined Fundamental Strand of Degree $k \ge 2$)
Under Option B, `def:quantum-observable-universe` defines a **bare QOU** via the category/aether observability axioms **W0** (finite-fibre duals preserving antiparticle time) and **W1** (faithful invariant Haar integral), while adjoining a [fundamental strand](#def:fundamental-object) $V$ of [degree](#def:strand-degree) $k \ge 2$ (**N0–N2**, **W2–W3**) supplies the Tannakian non-triviality threshold (with $k = 2$ as the minimal rank-two case).

Auditing all 16 blocks in `quantum-observable-universes/` revealed multiple statements that implicitly assumed a bare QOU automatically carried a degree-two fundamental strand. Every such statement has been tightened explicitly:

| Block | Option B Gap Found | Fix Applied |
|---|---|---|
| `su2-emergence.md` | Treated `fundamental object V` as automatic from bare QOU; lacked explicit bare `W0–W1` vs. degree $k \ge 2$ Tannakian narrative; contained meta-drafting sentence (*"Everything from here to the end of the block is commentary, and the claims in it that are not repeated in the theorem above are cited or open, and pending"*). | Explicitly requires *"a fundamental strand $V$ of degree two (a rank-two quantum observable universe)"*; scrubbed meta-drafting commentary; added clean Milnor exposition of the Tannakian non-triviality threshold ($k \ge 2$ non-commutative coordinate Hopf algebra vs. bare `W0–W1` coend vs. $k = 2$ rank-two case). |
| `tannaka-krein-reconstruction.md` | Treated $n = 2$ as a standalone remark rather than explaining the 3-step Tannakian hierarchy (`W0–W1` coend $\to$ degree $k \ge 2$ $\mathcal{O}_q(\mathrm{SL}(k))$ threshold $\to$ $k = 2$ $\mathcal{O}_q(\mathrm{SU}(2))$); carried meta-prose (*"not part of the proved statement"*). | Rewrote the closing exposition into a unified 3-stage Milnor narrative (`W0–W1` bare coend $\to$ $k \ge 2$ non-abelian $\mathcal{O}_q(\mathrm{SL}(k))$ threshold $\to$ $k = 2$ $\mathcal{O}_q(\mathrm{SU}(2))$ + exactness/abelianness scope). |
| `transcription-fibre-rank-two.md` | Assumed `V_f` directly from bare QOU; cited internal tag `[N46]`. | Explicitly specifies *"equipped with a fundamental strand $V_{\mathrm f}$ of degree two"*; linked `#conj:fibre-polynomial-growth` by mathematical title (*polynomial fibre-rank growth*); replaced meta heading with *Scope of the base-change hypothesis*. |
| `qou-su2.md` | Stated $\mathrm{SU}(2)$ satisfies all QOU axioms except W3 without separating `W0–W1` from strand axioms `N0–N2, W2`. | Explicitly specifies the degree-two fundamental representation $V = \mathbb{C}^2$ satisfying **W0–W1** + **N0–N2, W2** and failing only **W3**. |
| `weight-model.md`, `comodule-universe.md`, `oq-su2-universal-frame.md`, `quantum-observable-universe-exists.md` | Conflated bare QOU axioms with rank-two fundamental-strand axioms. | Explicitly separated bare **W0–W1** from the adjoined degree-two fundamental strand **N0–N2, W2–W3** in every theorem, proposition, and existence statement. |
| `c-quantum-universe.md`, `c-quantum-observable-universe.md`, `quantum-observable-universe-remark.md`, `qou-axioms-physical-reading.md` | Grouped strand axioms before category/aether axioms and left rank-two restriction implicit. | Reordered `qou-axioms-physical-reading.md` into (**W0–W1** category/aether) followed by (**N0–N2, W2–W3** fundamental strand of degree $k \ge 2$); explicitly labelled archimedean $\mathrm{SU}(2)/\mathbb{P}^1(\mathbb{C})$ realisations as rank-two. |

### B. Voice-Leak Audit (`L1–L5`) Elimination Across the 26-Block Partition
Running `bun run folio/pipeline/voice-leak-audit.ts folio/meqou-foundations` on the baseline uncovered **18** `L4` hits in our 26-block partition (12 forward-link `L4b` violations and 6 premature `$q$`/`SU_q` `L4a` violations):

- **All 12 forward-link `L4b` violations eliminated (12 $\to$ 0):** `substrate-parameter.md` (`thm:su2-emergence`), `exterior-states.md` (`prop:raising-maps`), `yekutieli-stokes-remark.md` (`lem:qou-exists-axiom-3`), `su2-emergence.md` (`thm:channel-ranks`), `categorical-reeb.md` (`ex:reeb-su2`), `tannaka-krein-reconstruction.md` (`prop:tannaka-krein-equivalence`), `transcription-fibre-rank-two.md` (`prop:fibre-functors-from-forms`), `weight-model.md` (`thm:comodule-universe`, `prop:component-vacuum-sheaf`), `comodule-universe.md` (`prop:oq-su2-universal-frame`, `thm:aether-filtration`), and `haar-pairing-time.md` (`prop:oq-su2-universal-frame`).
- **All 3 avoidable premature-`q`/`SU_q` `L4a` violations eliminated (3 $\to$ 0):** `strand-degree.md` (`q` $\to$ generic unit $u \in R^{\times}$), `exterior-states-of-a-sum-splitting.md` (`SU_q(k)` $\to$ deformed vector strand of degree $k$ with eigenvalues $u, -u^{-1}$), and `su2-emergence.md` (`q \to 1` $\to$ classical specialization to a symmetric braiding).
- **Result:** **25 of 26 blocks have 0 `L1–L5` voice-leak hits** (the sole 3 remaining lines are the defining equations `$q := [x] \in k_q$` of `def:aether-parameter` inside `substrate-parameter.md`, flagged only because `voice-leak-audit.ts` keys `Q_INTRO_SECTION` to `sec:aether-parameter` rather than `sec:vacuum-aether-ring-intro`).

### C. Technical-Term Linking & Knowledge-Graph Manifest Sync
- Added backward-verified links across all 26 blocks for every core technical concept (`braided monoidal category`, `monoidal category`, `rigid`/`dual`, `snake identities`, `vacuum ring`, `categorical trace`, `double braiding`, `transparent`, `force`, `type`, `line`, `degree`, `determinant`, `exterior powers`, `exterior states`, `raising map`, `elementary`, `independent`, `fundamental strand`, `universal frame`, `time operator`, `Frobenius pairing`, `invariant integral`, `Tannaka dual`, `maximal torus`, `weight decomposition`, `aether deformation parameter`).
- Synced `uses:` arrays across **23** `.ts` / `.jsonld` pairs (`+77` verified KG edges: `13,474` $\to$ `13,551` uses edges, **`0` dangling**).
- Verified **0** broken markdown links or `:refterm` anchors across all 26 blocks, **0** deleted block files, and **0** edits outside the assigned 26-block partition.

## 2. Verification Gates

- `python3 scripts/fsh-guts-deletion-guard.py --base origin/main` — **PASS** (`0` deletions)
- `python3 scripts/check-ts-string-escapes.py --base origin/main` — **PASS**
- `python3 scripts/kg-dangling-edges.py` — **PASS** (`7,578` nodes, `13,551` uses edges, `0` dangling)
- `python3 scripts/check-citation-keys.py` — **0** unresolved keys in `folio/meqou-foundations/` (only pre-existing `lean-ref` keys outside diff)
- `python3 scripts/chapter-intro-highlight-check.py` — **0 findings**
- `python3 scripts/block-layout-check.py` — **EXIT 0** (0 new findings)
- `python3 scripts/literature-first-check.py --base origin/main` — **PASS** (`0` of `1` new audit doc lacks `## Literature`)
- `bun run folio/pipeline/voice-leak-audit.ts folio/meqou-foundations` — **18 $\to$ 3** hits in our 26-block partition (**0** hits across 25/26 blocks; remaining 3 are `def:aether-parameter`'s own defining equations of $q$)

## Literature

- Deligne, P. (1990), "Catégories tannakiennes", in *The Grothendieck Festschrift*, Vol. II, Progress in Mathematics 87, Birkhäuser, 111–195.
- Drinfeld, V., Gelaki, S., Nikshych, D., and Ostrik, V. (2010), "On braided fusion categories I", *Selecta Mathematica* 16(1), 1–119.
- Kassel, C. (1995), *Quantum Groups*, Graduate Texts in Mathematics 155, Springer-Verlag.
- Lyubashenko, V. (1995), "Modular transformations for tensor categories", *Journal of Pure and Applied Algebra* 98(3), 279–327.
- Majid, S. (1995), *Foundations of Quantum Group Theory*, Cambridge University Press.
- Müger, M. (2003), "On the structure of modular categories", *Proceedings of the London Mathematical Society* 87(2), 291–308.
- Woronowicz, S. L. (1987), "Twisted $\mathrm{SU}(2)$ group. An example of a non-commutative differential calculus", *Publications of the RIMS* 23(1), 117–181; (1988), "Tannaka–Krein duality for compact matrix pseudogroups", *Inventiones Mathematicae* 93, 35–76.
- Zhang, J. J. (1998), "Non-Noetherian regular rings of dimension 2", *Proceedings of the American Mathematical Society* 126(6), 1645–1653.
