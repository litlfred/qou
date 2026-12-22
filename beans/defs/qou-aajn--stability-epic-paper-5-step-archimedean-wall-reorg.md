---
# qou-aajn
$schema: bean/1.0.0
title: 'Stability Epic: Paper 5-Step / Archimedean-Wall Reorganization, Remark Purge, & Unwired-Lean Exposition Drain'
status: todo
type: epic
priority: high
created_at: 2026-12-09T16:44:56Z
updated_at: 2026-12-22T09:31:04Z
parent: qou-lpep
---

## Measured Baseline (`8b27130bdf72`, 2026-12-09)

- **Global Detangler Counts:** `31` chapters, `387` sections, `79` over-dense sections (`> 18` blocks, `H5`), `54` sparse sections (`< 3` blocks, `H4`), `149` sections missing opening lecturer-cadence `prose` leads (`missing-section-story`), `1,541` `remark` blocks vs `830` `thm/prop/lem/cor` blocks.
- **Lean Reachability (`L6`):** `6,565` `QOU/*.lean` modules (`2,518` direct `.ts` `lean.ref` / sibling seeds; `4,557` transitively backing the paper; **`2,008` completely unreached**).

## `mass-theory` (`1,074` Blocks, `50` Sections) 3-Way Split Blueprint

1. **Chapter 12A — Pre-Archimedean Wedderburn, Transfer & Skein Mass Spine (`19` sections, Stage `T0..T3` `[CommRing R]`):**
   - `sec:transfer-matrix-mass` (*Transfer Matrix and Topological Mass*, 16 blocks, 1 empirical)
   - `sec:mass-formula-derivation-commutative-chirality-vanishes` (*Chirality Vanishing, Hoefsmit Seminormal Form, and Light-Isotope Branching*, 9 blocks, 1 empirical)
   - `sec:mass-algebraic-consolidated` (*Transfer Matrices, Skein Mass, and Two-Row Markov Corrections*, 1 blocks, 0 empirical)
   - `sec:mass-algebraic-transfer-skein` (*Transfer matrices and Skein mass*, 33 blocks, 2 empirical)
   - `sec:mass-algebraic-markov-gram` (*Markov corrections, the Temperley–Lieb radical, and the Gram matrix*, 37 blocks, 5 empirical)
   - `sec:mass-algebraic-bifiltration-adelic` (*Bi-filtration and the adelic base ring*, 20 blocks, 2 empirical)
   - `sec:exceptional-divisor-reeb` (*Exceptional Divisor, Reeb Bundle, and Vertex Operators*, 12 blocks, 1 empirical)
   - `sec:vertex-factorisation-markov` (*Vertex Factorisation and the Markov Trace*, 14 blocks, 1 empirical)
   - `sec:vertex-factorisation-feynman` (*Vertex Factorisation and Feynman Amplitude Identifications*, 11 blocks, 0 empirical)
   - `sec:kashiwara-jones-quantum-dilog` (*Kashiwara–Jones Crystal Bridge and the Quantum Dilogarithm*, 17 blocks, 3 empirical)
   - `sec:mtower-derivation-status` (*The Mass Tower from the Markov Tower: What Is Proved and What Is Open*, 22 blocks, 1 empirical)
   - `sec:mass-geometric-face` (*Mass–Volume Factorisation and the Crossing-Graded Expansion*, 63 blocks, 10 empirical)
   - *(+ 7 additional pre-wall algebraic sections)*

2. **Chapter 12B — Habiro Completion, Plancherel–Wenzl Spectral Measure & Crystal Tower (`8` sections, Stage `T2..T4`):**
   - `sec:hoefsmit-convergence-construction` (*Hoefsmit Convergence and the $z$-Habiro Completion*, 15 blocks, 2 empirical)
   - `sec:hoefsmit-convergence-construction-per-partition-k` (*Per-Partition Brane-Tower Convergence*, 4 blocks, 0 empirical)
   - `sec:hoefsmit-convergence-magic-shells` (*Hoefsmit Convergence: Magic-Shell Consequences and $q$-Difference Prolongation*, 1 blocks, 0 empirical)
   - `sec:hoefsmit-he4-magic-a-binding` (*He-4 channel and magic-A binding*, 24 blocks, 5 empirical)
   - `sec:hoefsmit-binding-genfun-closure` (*Binding generating function and closure*, 31 blocks, 3 empirical)
   - `sec:hoefsmit-qdifference-prolongation` (*q-difference prolongation and periods*, 9 blocks, 0 empirical)
   - `sec:wenzl-bridge-cyclotomic` (*Wenzl Bridge, Cyclotomic Factorisation, and Explicit $\\alpha_k$*, 16 blocks, 3 empirical)
   - `sec:wenzl-bridge-cyclotomic-lr-tensor-character` (*The Littlewood–Richardson Tensor Character Bridge*, 15 blocks, 1 empirical)

3. **Relocate Post-Wall Archimedean / CODATA / Calibration Sections to Part III (`predicted-spectra` / `observations`, `16` sections, Stage `T5`):**
   - `sec:mass-formula-derivation` (*Wedderburn Trace Decomposition and the Three-Calibration Discipline*, 37 blocks, 9 empirical)
   - `sec:gs-axiomatic-backing` (*Gröbner–Shirshov Axiomatic Backing*, 7 blocks, 3 empirical)
   - `sec:phi-q-markov-resummation` (*Markov trace resummation*, 4 blocks, 2 empirical)
   - `sec:phi-q-lepton-mass-tower` (*The lepton mass tower*, 17 blocks, 4 empirical)
   - `sec:phi-q-markov-residue-habiro` (*$\\varphi_q$ Resummation: Residue and Habiro Identifications*, 22 blocks, 5 empirical)
   - `sec:cyclotomic-depth-3-trilog` (*Cyclotomic Depth-3 Trilogarithm Identities*, 30 blocks, 8 empirical)
   - `sec:spectral-sequence-chirality-confinement` (*Spectral Sequence, Chirality, and Confinement Normal-Form Structure*, 18 blocks, 7 empirical)
   - `sec:spectral-sequence-chirality-confinement-per-nucleon-shift` (*Confinement Normal-Form Forcing and the Per-Nucleon Shift*, 13 blocks, 4 empirical)
   - `sec:plancherel-alpha-spectral` (*Plancherel–$\\alpha$ Spectral Foundations*, 23 blocks, 5 empirical)
   - `sec:plancherel-knot-factor-mass-tower` (*Plancherel Knot-Factor and Mass-Tower Closure*, 17 blocks, 4 empirical)
   - `sec:alpha-k-procedure` (*The $\\alpha_k$ Derivation Procedure*, 18 blocks, 6 empirical)
   - `sec:alpha-k-procedure-atom-knot-mass` (*Joint-Tower SDP and Closed-Form Wenzl Weights*, 12 blocks, 4 empirical)
   - *(+ 4 additional post-wall empirical sections)*

4. **Existing EGA Terminal `Задачи` & `Compléments` Sections (`7` sections):** redistribute to the terminal slots of 12A and 12B.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-lpep.
