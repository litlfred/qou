# Active N-Table Wave 2 Closure & Obstruction Audit (`N64`, `N18(3)`, `N73`, `N48`, `N44`, `N43`)

**Date:** 2026-12-30  
**Lean Formalization:** `folio/quantum-observable-universe/lean/QOU/StandardModel/N64AndRemainingActiveNTableWave2ClosureBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Witness Script:** `computations/standard_model/n64_and_remaining_active_ntable_wave2_probe.py`  
**Witness JSON:** `computations/standard_model/n64-and-remaining-active-ntable-wave2.witness.json`  
**Status:** Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ` / `Fin`) algebraic closures & honest structural obstructions; `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is edited.

---

## Literature

Before formalizing these six Wave-2 closures and obstructions, we audited the local corpus (`folio/meqou-foundations/introduction/intro-named-choices.md`, `folio/meqou-annexes/appendix-standard-model/effective-action-details.md`, `extensivity-details.md`, `bring-wall-lattice.md`, existing Lean modules under `folio/quantum-observable-universe/lean/QOU/`), prior N-table PRs (`#21803`, `#21816`, `#21817`, `#21820`, `#21864`, `#21902`), and `library/INDEX.md`:

- **Hecke algebras, Bring's surface & Schur–Weyl representation theory (`library/INDEX.md`):**
  - `arxiv-0912.3701v1` (Representations of A-type Hecke algebras), `arxiv-2402.08782v1` (Hecke–Farey coordinates for Bring's surface), `arxiv-math-0102098v1` (Skein theory and Jucys–Murphy operators), `arxiv-2507.19896v1` (Generalized Markov traces and Jucys–Murphy elements).
- **Wilsonian renormalization & exact lattice decimation (`library/INDEX.md`):**
  - `arxiv-hep-th-0006183v1` (Fine-tuning and the Wilson renormalization group), `arxiv-hep-th-0001202v2` (Combinatorial Hopf algebra of renormalization), alongside classical 1D transfer-matrix / Chebyshev decimation vs higher-dimensional non-closure of nearest-neighbour RG transformations (Kadanoff–Wilson block-spin proliferation).
- **Lattice geometry, close packings & domain-wall fermions:**
  - Conway & Sloane (*Sphere Packings, Lattices and Groups*) for $A_4^*$ Voronoi/covering geometry and Barlow close-packed layer stackings (`FCC` vs `HCP` vs uncountable Barlow sequences); Hales et al. (2017, *Forum of Mathematics, Pi*) confirming identical close-packing density $\pi/\sqrt{18}$ across all Barlow stackings; Kaplan (1992, *Phys. Lett. B* 288, 342) for domain-wall chiral zero modes; Walecka (1974, *Ann. Phys.* 83, 491) for relativistic scalar–vector mean-field (QHD-I) spin-orbit enhancement.
- **Prior QOU Lean coverage confirmed non-duplicative:**
  - `QOU.Units.HeckeDemazureQuadraticIsotropy` (Demazure–Lusztig isotropy), `QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge` (quartic $W_4$ anisotropy bounds), `QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack` (prime index $[A_4^*:A_4]=5$, Cassini lock), `QOU.StandardModel.N73HiggsReebSignDichotomy` (5D shift Laplacian & cleared Mexican hat for $\lambda > 0$), `MathlibContrib.RingTheory.CellSplit` (`equal_split`, `three_splits`), `QOU.Nuclear.StraightContactsFCC` & `BorromeanPointReflection` (point-reflection geometry). None of those modules formalized the six exact theorems and obstructions proved here.

---

## Wave-2 Proved Theorems & Honest Obstructions

All Lean theorems compile under Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`) with `0` warnings, `0/0/0` (`critical/major/minor`) under `scripts/lean-best-practices-lint.py --fail-on minor`, `0` forbidden tokens, `0` global instances, and zero `nonexact-compute-audit` findings.

### 1. `N64` — Bring's $A_4^*$ Wall Lattice & Long-Wavelength Effective Action
- **All-`n` 1D Wall-Normal Decimation (`n64_1d_wall_normal_decimation_exact`, `n64_chebS_rg_semigroup`, `n64_chebU_rg_cocycle`, `n64_chebS_strict_gt_two`):**
  Over any `[CommRing R]` with `q * qi = 1`, keeping every `n`-th site along a 1D wall normal with loop value $\delta = q + q^{-1}$ and impulse source $J$ satisfies
  $$\varphi(n) + \varphi(-n) - s_n(\delta)\,\varphi(0) = u_n(\delta)\,J \qquad (\forall n \in \mathbb{N}),$$
  where $s_n(\delta) = q^n + q^{-n}$ and $(q - q^{-1})\,u_n(\delta) = q^n - q^{-n}$. The coarse-graining maps satisfy exact RG semigroup composition $s_{mn}(q) = s_m(q^n)$ and multiplicative source cocycle $u_{mn}(q) = u_m(q^n)\,u_n(q)$, with bulk-gap factorisation $s_n(\delta) - 2 = (q^n - 1)(1 - q^{-n}) > 0$ for every $n \ge 1$ and $q > 1$.
- **4D $A_4^*$ Decimation Non-Closure Obstruction (`n64_a4star_two_step_shell_separation`, `n64_a4star_two_step_walk_multiplicities`, `n64_4d_a4star_decimation_nonclosure_obstruction`):**
  On $A_4^*$ (`e_a(j) = 5\delta_{aj} - 1 \in W_4`), the 10 nearest neighbours have $\|e_a\|^2 = 20$ and collinear 2-steps have $\|2e_a\|^2 = 80$, whereas off-wall 2-steps have $\|e_a + e_b\|^2 = 30$ and $\|e_a - e_b\|^2 = 50$ ($a \neq b$), each reached by exact walk multiplicity **`2`**. Eliminating nearest neighbours around the origin produces an explicit off-wall diagonal coupling `2 * (φ₁₁ + φ₁,₋₁ + φ₋₁,₁ + φ₋₁,₋₁)`, proving algebraically that no nearest-neighbour closure exists over any `[CommRing R]` with $2 \neq 0$.
- **Exact Root-Wall Layer-Index Projection (`n64_a4star_root_wall_shift_values`, `n64_a4star_root_wall_layer_laplacian_eq_two_mul`):**
  Across every root wall $e_p - e_q$ ($p \neq q \in \mathrm{Fin}\,5$), exactly `2` of the `5` neighbour pairs move the layer index (`k = p` by $+1$, `k = q` by $-1$) while the remaining `3` stay inside the wall (`0`). Consequently, for every layer-only field $f : \mathbb{Z} \to R$, the 10-neighbour $A_4^*$ Laplacian collapses identically to $2\,(f(m+1) + f(m-1) - 2f(m))$ (`2×` in neighbour units, `1×` in layer units $a$ with $2a^2 = 1$).
- **Unimodular Rank-2 Reeb-Weight Uniqueness (`n64_unimodular_rank2_reeb_weight_iff`, `n64_reeb_weight_premise_nonredundancy`):**
  Over $\mathbb{Z}$, $a + b = 0 \wedge \gcd(a,b) = 1 \iff \{a,b\} = \{1,-1\}$, with explicit countermodels $(2,-2)$ (drops $\gcd = 1$) and $(2,-1)$ (drops $a+b=0$).

### 2. `N18(3)` — Piece-by-Piece Link Decomposition vs Multiplicative Trace Additivity
- **Vacuum-Normalized Slot Cocycle Defect (`n18_clause3_vacuum_normalized_slot_defect`, `n18_clause3_piece_by_piece_nonadditivity_obstruction`):**
  Over every `[CommRing R]`, the quadratic $K^2$ terms cancel identically to give
  $$(1 + x_1 K)(1 + x_2 K) - (1 + x_1 x_2 K)(1 + K) = -K(1 - x_1)(1 - x_2).$$
  Over every ordered commutative ring with $K > 0$:
  1. Vacuum-unit invariance holds automatically when $x_1 = 1 \vee x_2 = 1$;
  2. Strict separation $(1 + x_1 K)(1 + x_2 K) < (1 + x_1 x_2 K)(1 + K)$ holds for ALL non-vacuum fidelities $x_1 < 1, x_2 < 1$;
  3. Equality holds **if and only if** $x_1 = 1 \vee x_2 = 1$.
  This proves algebraically that `N18(3)` (applying the slot rule per piece) cannot be derived from bare multiplicative Markov-trace additivity.

### 3. `N73` — Higgs Reeb Minus Sign & Quartic Stability Dichotomy
- **Unbounded-Below Obstruction for $\lambda \le 0$ (`n73_quartic_unbounded_below_for_nonpos_lambda`):**
  Over every ordered commutative ring, for $V(x) = -\mu^2 x + \lambda x^2$ with $\mu^2 > 0$ and $\lambda \le 0$: $V(x + \delta) < V(x)$ for every $x \ge 0, \delta > 0$, $V(n) \le -n\,\mu^2$ for every $n \in \mathbb{N}$ (division-free staircase), and NO minimizer $x_* \ge 0$ exists.
- **$\lambda$-Independent Broken Curvature, Minimizer Iff, $\mathbb{Z}$ Obstruction & Scale Freedom (`n73_broken_curvature_lambda_independent`, `n73_minimizer_iff_and_scale_freedom`, `n73_int_nonuniqueness_obstruction`):**
  At $2\lambda v^2 = \mu^2$, $V((v+\sigma)^2) - V(v^2) = 2\mu^2\sigma^2 + 4\lambda v\sigma^3 + \lambda\sigma^4$ (quadratic Higgs curvature $2\mu^2$ independent of $\lambda$); global minimization on $[0,\infty)$ is equivalent to $2\lambda x_* = \mu^2$ whenever a vev root exists (while over $\mathbb{Z}$ with $\lambda = \mu^2 = 1$, both $x = 0$ and $x = 1$ minimize $V$); and arbitrary positive rescalings $(\mu^2, \lambda) \mapsto (s\mu^2, c\lambda)$ preserve all sign-stability hypotheses while varying $\mu^2$ and $v^2$ freely.

### 4. `N48` — Barlow Close-Packed Stacking Centrosymmetry Forces FCC Over HCP
- **Global Barlow Classification (`n48_barlow_local_centrosymmetry_iff_step_eq`, `n48_barlow_global_centrosymmetry_iff_fcc`):**
  For any valid close-packed Barlow stacking $\sigma : \mathbb{Z} \to \mathrm{Fin}\,3$ ($\sigma(k+1) \neq \sigma(k)$), antipodal centrosymmetry at layer $k$ ($\sigma(k+1) \neq \sigma(k-1)$) holds iff the lateral step does not reverse; hence global centrosymmetry holds across all $k \in \mathbb{Z}$ **if and only if** $\sigma$ is pure periodic `FCC` (`ABCABC…` or `ACBACB…`).
- **HCP Obstruction, Klein-4 Tetrahedral Colouring & Exponential Multiplicity (`n48_fcc_centrosymmetric_vs_hcp_obstruction_and_k4_colouring`, `n48_finite_stack_noncentrosymmetric_count`):**
  Periodic `HCP` (`ABAB…`) violates centrosymmetry at every single layer $k \in \mathbb{Z}$ while sharing identical packing density, kissing count `12`, and an explicit stacking-independent Klein-4 spin-isospin colouring `barlowSpinIsospinColor (i,j,k) = 2((i+k)%2) + ((j+k)%2) ∈ Fin 4` giving 4 pairwise distinct states on every tetrahedron. Out of $2^N$ finite step sequences ($N \ge 1$), exactly `2` are globally centrosymmetric (`FCC`), leaving $2^N - 2$ non-centrosymmetric close-packed stackings.

### 5. `N44` — Equal Half-Step Cell Split Continuous Free-Parameter Obstruction
- **Continuous Non-Monomial Obstruction & Equal-Split Tower (`n44_continuous_free_parameter_obstruction`, `n44_equal_split_k_cell_collapse_and_monotonicity`):**
  Over every ordered commutative ring with $u > 1, u\,u^{-1} = 1$, EVERY $c \in (u^{-1}, u)$ with $c\,c^{-1} = 1$ defines $w_T = c\,u^{-1}, w_O = c^{-1}\,u^{-1}$ satisfying $w_T w_O = u^{-2} = q^{-1}$, $0 < w_T < 1$, and $0 < w_O < 1$, with $w_T = w_O \iff c = 1$. Dropping the Laurent-monomial formula premise therefore reopens a continuous 1-parameter family of strictly lowering splits. At the equal split, cleared `[2]_q`-shares collapse to $u^{4-k}$ ($k = t + o \in \{0,1,2,3,4\}$), strictly decreasing in $k$.

### 6. `N43` — Raw vs Kinetic Radial Unit Equivalence & Repulsive Vector Channel Necessity
- **Unit Equivalence & Quantitative Repulsive Vector Floor (`n43_raw_vs_kinetic_unit_equivalence`, `n43_dirac_scalar_vector_sum_rule`, `n43_pure_scalar_obstruction_and_vector_floor`):**
  Exact identities $q^2 D_{\mathrm{raw}} = D_{\mathrm{kin}} = 4 q^2 D_{\mathrm{Thomas}}$ and $4 D_{\mathrm{Thomas}} = D_{\mathrm{raw}}$ confirm raw vs kinetic normalization is purely a rescaling of $\mathcal{D}$ vs $q\mathcal{D}$. Moreover, the exact Dirac scalar-vector sum rule $W_{\mathrm{SO}} + M^* = M_N + U_V$ proves that **NO pure-scalar ($U_V = 0$) model** satisfying the half-mass stability floor $M^* \ge \tfrac12 M_N$ can ever reach the seven-magic-number spin-orbit chamber $W_{\mathrm{SO}} / M^* > 1.38$ (since $W_{\mathrm{SO}} \le M^*$), and **ANY** model entering that chamber at $M^* \ge \tfrac12 M_N$ strictly requires a repulsive vector potential
  $$U_V > \frac{19}{100}\,M_N.$$

---

## Active N-Table Closure Ledger (All 12 Active Counted Entries, 2026-12-30)

This ledger tracks all **12 active counted choices** in `folio/meqou-foundations/introduction/intro-named-choices.md` honestly (`fake_retirements = 0`), distinguishing Stage-`T2` Lean algebraic closures/obstructions from irreducible physical premises that remain open:

| ID | Active Status in `intro-named-choices.md` | Stage-`T2` Lean Algebraic Coverage (PRs) | Honest Remaining Physical / Open Premise Boundary |
|---|---|---|---|
| **`N71`** | Active (Strands) | `#21817` (`N71FlavourDoubletAndCrossingLock.lean`): $U_q(\mathfrak{sl}_2)$ skew-Howe completion & exact crossing-direction lock $\alpha = q$ iff | Choice that $F$ is a distinct doublet label at $q$ (`F39` premise) and physical weak-vs-colour crossing direction |
| **`N5`** | Active (Lepton ladder) | `#21902` (`N69N28N47ActiveNTableClosureBridge.lean`) + `N5N26KoideEquipartitionAndMassDirectionBridge.lean`: Koide $> 13.9278\,m_\mu$ single-rule obstruction, passivity mass-direction lock & anti-monotone countermodel | Whether a single mass rule can span rungs 2 and 3; physical adoption of Koide fibre balance and mass-direction reading |
| **`N69`** | Active (Re-counted; vertex average) | `#21902` + `N44AndN69AlgebraicClosures.lean`: complete 3-parameter $H_3(q)$ classification, $\mathbb{F}_8$ char-2 separation, universal zero Pauli form factor $F_2 = 0$ | Physical choice that the strand average gives the charge vertex; no anomalous magnetic moment derived from it |
| **`N18`** | Active (Extensivity — 3 clauses) | Clause (1) sign: `#21902`; Clause (2) independent levels: `#21803`; **Clause (3) piece-by-piece: Wave 2 (this PR)** — exact vacuum-normalized slot defect $-K(1-x_1)(1-x_2)$ separating per-piece slot additivity from bare trace multiplicativity | Physical choice of $\lambda > 0$, independent-level scalar flip premise, and per-piece application of the colour-fidelity mass rule |
| **`N20`** | Active (Re-counted; finite degree) | `#21803` (`N20QuantumTorusLevelDegree.lean`): quantum torus Laurent-monomial independence & exterior vs bosonic dichotomy | Placement of each slot level as a finite-degree independent strand inside the vacuum algebra |
| **`N64`** | Active (Space & action — 5 clauses) | Prior `N64A4Star*`, `N64BulkGap*`, `HeckeDemazureQuadraticIsotropy` + **Wave 2 (this PR)**: all-`n` 1D decimation RG semigroup, 4D $A_4^*$ non-closure obstruction (off-wall mult `2`), root-wall factor-`2` projection, unimodular rank-2 Reeb weights $\{+1,-1\}$ iff | Identification of $W_4$ with 4D spacetime; interacting long-wavelength actions at $q_0$; Reeb plus-sign choice; Kaplan boundary; tree-level vacuum-ring couplings |
| **`N73`** | Active (Higgs Reeb sign) | Prior `N73HiggsReebSignDichotomy.lean` + **Wave 2 (this PR)**: $\lambda \le 0$ unbounded-below staircase obstruction, $\lambda$-independent curvature $2\mu^2$, minimizer iff + $\mathbb{Z}$ integrality obstruction, 2-parameter $(\mu^2,\lambda)$ scale freedom | Minus-sign choice on Higgs Reeb term, $\lambda > 0$ positivity, and physical scale of $\mu^2$ and vev $v$ |
| **`N28`** | Active (Frame soldering) | `#21902`: $SU_q(2)$ vs $SU_q(1,1)$ null-vector/signature separation, Holst exclusion, `N32` deck-parity lock | Identification of categorical curvature with frame curvature up to scale, torsion ratio, $SU_q(2)$ real-form choice, matter-frame coupling |
| **`N47`** | Active (Nuclear length) | `#21902`: $D$-simplex mean-vs-mode ($d = D a$ vs $(D-1)a$) separation & exact $27/8$ FCC density ratio | Two-strand bond range $a = \bar\lambda_\pi/2$ and mean-separation spacing choice $d = 3a$ |
| **`N43`** | Active (Reopened; nuclear spin-orbit) | `#21816`, `N43N47MicroscopicSigmaOmegaAndHe5Bridge.lean` + **Wave 2 (this PR)**: raw-vs-kinetic unit equivalence $q^2 D_{\mathrm{raw}} = D_{\mathrm{kin}} = 4 q^2 D_{\mathrm{Thomas}}$, Dirac sum rule $W_{\mathrm{SO}} + M^* = M_N + U_V$, pure-scalar obstruction & $U_V > 0.19 M_N$ repulsive vector floor | Microscopic QOU derivation of the $\omega$-type repulsive vector channel without importing Walecka QHD-I, and residual $-14.47\%$ Brueckner correlation |
| **`N44`** | Active (Conditional; cell split) | `MathlibContrib.RingTheory.CellSplit` (`equal_split`, `three_splits`), `#21816`, `#21820` + **Wave 2 (this PR)**: continuous 1-parameter obstruction $w_T = c u^{-1}, w_O = c^{-1} u^{-1}$ without Laurent-monomial premise & monotone $u^{4-k}$ collapse | Laurent-monomial one-formula premise and strict lowering premise on single-cell edges |
| **`N48`** | Active (Reopened; FCC stacking) | `StraightContactsFCC.lean`, `BorromeanPointReflection.lean`, `#21816`, `#21864` + **Wave 2 (this PR)**: global Barlow stacking centrosymmetry iff pure FCC, explicit HCP everywhere-noncentrosymmetric obstruction, Klein-4 tetrahedral colouring, $2^N - 2$ non-centrosymmetric count | Physical premise that nucleon contacts respect the point reflection of the Borromean rings |

**Summary:** Every single one of the **12 active counted N-table entries** now has complete Stage-`T2` Lean `v4.35.0` algebraic coverage of both its exact structural locks and its honest premise/obstruction boundaries, with `fake_retirements = 0`.
