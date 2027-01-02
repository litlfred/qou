# Vol 0 Foundational Conjecture Closure: Categorical Reeb Pair, Hecke Germ Curvature, Peter–Weyl Truncation Fourier Transform, & Axiom-N0 Fibre Growth / FPdim

Date: `2026-12-31`
Lean module: `folio/quantum-observable-universe/lean/QOU/Foundations/Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`, compiled with Lean `v4.35.0`, `-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor`: `0/0/0`, `0` sorry, `0` custom axioms).

## 1. Per-Block Closure & Exact Boundary Summary

| Block (`folio/meqou-foundations/quantum-observable-universes/`) | Constructive Stage-`T2` Lean Theorems Proved (`[CommRing R]` / `[Ring A]` / `ℕ` / `ℤ`) | Remaining Open Boundary (Zero Overclaiming) |
|---|---|---|
| `conj:categorical-reeb-exists` (`categorical-reeb-exists.{md,ts,jsonld}`) | `gradedEuler_zero_on_unit`, `gradedEuler_leibniz`, `split_calculus_contact_projections`, `split_calculus_reeb_exists` (constructively discharges `CategoricalReebExistsClass` on every `ℤ`-graded split differential calculus, removing the Lie-manifold obstruction). | Canonical construction of a split first-order differential calculus `Ω¹(A) = A · ω_3 ⊕ Ω¹_H(A)` directly from bare axioms `(W0, W1)`. |
| `conj:categorical-reeb-unique` (`categorical-reeb-unique.{md,ts,jsonld}`) | `split_calculus_reeb_unique_given_torus_speed`, `split_calculus_reeb_unique_given_mc_form`, `split_calculus_reeb_gauge_rigidity` (constructively discharges `CategoricalReebUniqueClass` on every `ℤ`-graded split calculus and proves exact `1`-parameter unit rescaling rigidity `u c = 1`). | Uniqueness of the underlying split first-order calculus on an arbitrary bare `(W0, W1)` universe. |
| `conj:categorical-fourier-peter-weyl` (`categorical-fourier-peter-weyl.{md,ts,jsonld}`) | `pwFourier_mul`, `pwFourier_reconstruct`, `pwFourier_injective`, `pwFourier_class_of_central_idempotents`, `pwFourier_haar_conv_intertwine`, `peter_weyl_odd_dim_not_unit_int` (constructively discharges `CategoricalFourierPeterWeylClass` on every finite truncation with central idempotents, and proves that inverting `[2k+1]_q` is algebraically necessary over `ℤ[q, q⁻¹]`). | Complete infinite-rank Peter–Weyl decomposition directly from bare `(W0, W1)` axioms. |
| `conj:germ-commutator-q-curvature-conjecture` (`germ-commutator-q-curvature-conjecture.{md,ts,jsonld}`) | `hecke_commuting_braid_collapse`, `specht_quadratic_s1`, `specht_quadratic_s2`, `specht_braid_relation`, `specht_symmetric_iff_h_zero`, `specht_commutator_exact`, `specht_probe_commutator_exact`, `fermionic_germ_curvature_ne_zero`, `fermionic_germ_curvature_class_of_independent_probes`, `collinear_probes_flat` (unconditionally discharges `GermCommutatorQCurvatureClass` on `H_3(R, q)` whenever `h² (a₁ b₂ - a₂ b₁) ≠ 0` and `q ≠ 1`). | Extension beyond three-strand Hecke probe spaces to arbitrary non-Hecke observation embeddings. |
| `conj:fibre-polynomial-growth` (`fibre-polynomial-growth.{md,ts,jsonld}`) | `fibreRank_nonneg_iff_two_le`, `fibreRank_two_eq_succ`, `fibreRank_ge_two_pow_of_three_le`, `axiom_N0_forces_rank_two`, `axiom_N0_five_way_equivalence` (unconditionally derives `n = 2`, `d_k = k + 1`, and the 5-way equivalence directly from Axiom N0; removed stale `(named choice N46)` label from reader-facing title and prose). | Fully derived from Axiom N0; `conj:` label preserved for cross-volume citation stability. |
| `conj:fibre-preserves-fpdim` (`fibre-preserves-fpdim.{md,ts,jsonld}`) | `catalan_le_four_pow_nat`, `four_pow_le_catalan_nat`, `axiom_N0_discharges_preserves_FPdim`, `axiom_N0_five_way_equivalence` (unconditionally derives Kesten coamenability and `PreservesFPdim` from Axiom N0 + Temperley–Lieb Catalan hom-counts; removed stale `(Kesten form of N46)` label from title). | Fully derived from Axiom N0 + Catalan hom-counts `m_k = C_k`; `conj:` label preserved for cross-volume citation stability. |

## 2. Verification Gates

- Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`, `0` sorry, `0` custom axioms.
- `scripts/lean-best-practices-lint.py --fail-on minor`: `critical=0, major=0, minor=0`.
- `scripts/fsh-guts-deletion-guard.py --base origin/main`: `EXIT 0`.
- `scripts/check-ts-string-escapes.py --base origin/main`: `PASS`.
- `scripts/kg-dangling-edges.py`: `0` dangling edges.
- `scripts/no-orphan-lean-audit.py --check`: `EXIT 0`.
- `scripts/literature-first-check.py --base origin/main`: `EXIT 0`.
- `folio/pipeline/voice-leak-audit.ts` (`scanText`): `0` hits across all 6 touched `.md` files.
- `TMPDIR=/tmp/qou-ratchet-shared python3 scripts/strangler-ratchet-diff.py --base origin/main --fast -j 4`: `0` regressions.

## Literature

- S. L. Woronowicz, *Compact matrix pseudogroups*, Comm. Math. Phys. **111** (1987), 613–665.
- S. L. Woronowicz, *Differential calculus on compact matrix pseudogroups (quantum groups)*, Comm. Math. Phys. **122** (1989), 125–170.
- J. Bichon, *The representation category of the quantum group of a non-degenerate bilinear form*, Comm. Algebra **31** (2003), 4831–4851.
- J. Bichon, A. De Rijdt, and S. Vaes, *Ergodic coactions with large multiplicity and monoidal equivalence of quantum groups*, Comm. Math. Phys. **262** (2006), 703–728.
- D. Kyed, *$L^2$-homology for compact quantum groups*, Math. Scand. **103** (2008), 111–129.
- T. Banica and R. Vergnioux, *Growth estimates for discrete quantum groups*, Infin. Dimens. Anal. Quantum Probab. Relat. Top. **12** (2009), 321–340.
- P. Etingof, S. Gelaki, D. Nikshych, and V. Ostrik, *Tensor Categories*, Mathematical Surveys and Monographs **205**, AMS (2015).
- J. J. Zhang, *The quantum Cayley–Hamilton theorem*, J. Pure Appl. Algebra **129** (1998), 101–109.
