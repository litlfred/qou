# Branch cuts in the Cayley chart, the Podleś Hopf–Galois structure, and the Galois swap

Owner, 2026-12-07 (02:09–02:17Z), verbatim: *"See if we can do all the branch cuts etc. what
structure carries over then see if it helps close drrivatims. Lean formalize everything"*;
*"Does podles sphere help?"*; *"Lean prove connection. Apply"*; *"And brings sits in between?"*;
*"Duality, these should be related ....action on suq2 seen reflected via podles onto brings. Is
there galois action? Should be equivalent."*

Base: PR #12663 (`QOU/QuantumGroup/FormalProjectiveCayleyTower.lean`, §7 of
`2026-12-07-anomaly-forcing-lepton-number-generations.md`).

## 0. Preregistration and method

No numerical probe was run. Every result below is a Lean theorem, checked `lean`-direct against
the restored cache, axioms `propext`, `Classical.choice`, `Quot.sound` only, no `sorry`. No measured
value enters any statement. Labels follow `claim-status-discipline`.

**Correction to an earlier chat reply.** The `A₅`-equivariant map from Bring's curve to `ℙ¹` is the
degree-3 projection of the `(3,3)` curve on `ℙ¹ × ℙ¹`, branched over the 12 icosahedral vertices
(`DegreeThreeFromQuadric.degree_three_least`); it is not a degree-60 cover. Its monodromy is `S₃`,
so it is not Galois. The Galois cover in the picture is the icosahedral quotient `ℙ¹ → ℙ¹/A₅`
(degree 60, Klein), which is a different map.

## 1. Literature (read first)

* Podleś, *Quantum spheres*, Lett. Math. Phys. 14 (1987) 193; *Symmetries of quantum spaces.
  Subgroups and quotient spaces of quantum SU(2) and SO(3) groups*, CMP 170 (1995) 1: Thm 2.1, for
  `q ∈ (−1, 1) ∖ {0}` the quantum subgroups of `SU_q(2)` are `SU_q(2)`, `U(1)` and `ℤ_n`; Prop. 2.4,
  at `q = −1` the binary polyhedral groups, including icosahedral, return.
* Brzeziński–Majid, *Quantum group gauge theory on quantum spaces*, CMP 157 (1993) 591: the
  `q`-Hopf fibration `O_q(SU(2)) → S²_q` is an `O(U(1))` quantum principal bundle (Hopf–Galois).
* Ulbrich, *Vollgraduierte Algebren*, Abh. Math. Sem. Hamburg 51 (1981) 136; Montgomery, *Hopf
  Algebras and Their Actions on Rings*, CBMS 82 (1993), Thm 8.1.7: a `G`-graded algebra is
  `k[G]`-Hopf–Galois over its degree-0 part iff it is strongly graded.
* Chase–Harrison–Rosenberg, Mem. AMS 52 (1965); Chase–Sweedler, LNM 97 (1969): a finite Galois
  extension `L/K` with group `G` is the same thing as an `O(G) = K^G`-Hopf–Galois extension.
* Hajac–Majid, *Projective module description of the q-monopole*, CMP 206 (1999) 247: the weight
  spaces are the `q`-monopole line bundles over `S²_q`.
* Kirillov–Ostrik, Adv. Math. 171 (2002) 183: at roots of unity the `ADE` module categories,
  `E₈` at level 28 (`q = e^{πi/30}`).
* Klein, *Vorlesungen über das Ikosaeder* (1884): vertex form `uv(u¹⁰ + 11u⁵v⁵ − v¹⁰)`. Edge
  (1978), Braden–Disney-Hogg (2022): Bring as the `(3,3)` curve.

## 2. Branch-cut inventory in the formal projective Cayley chart

Lean: `QOU/QuantumGroup/CayleyBranchCuts.lean` and `QOU/QuantumGroup/CayleyArgWrap.lean`
(algebra, over an abstract argument `θ` with half-period `P`, the structure `ArgLike`), and one
archimedean step, `QOU/Transcendental/QuantumGroup/ArgLikeArg.lean` (`arg_argLike`:
`Complex.arg` with `P = π` is `ArgLike`). So the whole branch-cut layer costs the strangler one
archimedean statement.

A real pair `p = (a, b)` is `b + ia` (`toC`). The arctan law is complex multiplication
(`toC_mulC`) and its first coordinate is the imaginary part of the product (`mulC_fst_eq_im`).

| Function | Branch points | On the real formal chart | Lean | Label |
|---|---|---|---|---|
| `arg` | `0, ∞` | the principal cut is `a = 0, b < 0`, the negative representative of `[0:1]`: projectively not a locus, only the sign of the representative | `eq_P_iff_pair` | Derived |
| `arg` of a product | — | `arg(xy) = arg x + arg y − 2π·wrap`, `wrap ∈ {−1,0,1}`; in the upper half plane no wrap iff `(mulC p p').1 ≥ 0`, lower iff `< 0`, mixed never | `mul_eq_sub_wrap`, `pair_noWrap_iff_upper/lower`, `noWrap_mixed` | Derived |
| `arctan = (1/2i) log(u/v)`, `log` | Cayley poles `u = 0`, `v = 0` (`t = ±i`) | none: `a² + b² > 0` on real pairs `≠ 0`; the "cut" `t = ∞` is the regular pair `(1, 0)` | `real_norm_pos`; corpus `TanhChartGroupLaw.circular_infinity_invertible` | Derived |
| `sqrt` (half angle) | the same two poles | the square map is 2:1 with fibre `{p, p⊥}`, `p⊥ = (−b, a)`, and `p, p⊥` independent (`det = a² + b²`): unbranched on the chart, a sign choice | `perp_sq`, `perp_independent` | Derived |
| Bring's degree-3 map | 12 icosahedral vertices | with two opposite vertices at the Cayley poles, the chart meets none of the 12 | `klein_vertex_ne_zero_on_chart` | Derived; the orientation is a choice (Reading) |

Two facts about the icosahedral orientation: the half turn `[u:v] ↦ [−v:u]` and the 5-fold
rotation `u ↦ ζu` are symmetries of the vertex form (`klein_vertex_two_fold`,
`klein_vertex_rotation`), but **the q-involution `u ↔ v` is not**: it sends the configuration to
the other icosahedron of the compound of two (`klein_vertex_swap`). So the chart's own involution
does not commute with the icosahedral `A₅` in this orientation.

### FiveTwo restatement (for thread "Restate the FiveTwo envelope and root-labelling modules")

On the 5₂ curve `xy³ − (x² + 1)y² + (x² + x + 1)y − x = 0` the three factors multiply to `(−y)²`
(`fiveTwo_product`). Hence `FiveTwoPairSaddle.argSum` is exactly
`2π (wrap(1−xy, 1−y/x) + wrap(1−y, (1−xy)(1−y/x)) − wrap(−y, −y))` (`argSum_eq_wraps`). The
four-regime analytic bound of `FiveTwoPairSaddle` becomes the statement that three integers in
`{−1, 0, 1}` cancel; in the half-plane regimes each is a sign of a pair product. Coverage:
`arg_mem_pos`, `arg_mem_neg` are the hypotheses of `pair_noWrap_iff_*`; `argSum` is covered by
`argSum_eq_wraps`; the `log`-valued `vSide_*`, `logSum*_concrete` and the `hasDerivAt_*`
declarations are not touched. Rewiring `FiveTwoPairSaddle` onto this is left to that thread.

## 3. Podleś: what carries over (Hopf–Galois)

Lean: `QOU/QuantumGroup/PodlesStrongGrading.lean`.

* `strongly_graded_of_one_le` (any group, any algebra): `1 ≤ F(−g) F(g)` for all `g` forces
  `F g · F h = F(g + h)`. `one_le_of_unit_step`: over `ℤ` it suffices at `±1`.
* Weights `α, γ ↦ +1`, `β, δ ↦ −1` (the right `U(1)` action); translation elements
  `1 = αδ − qγβ ∈ F₁F₋₁` and `1 = δα − q⁻¹βγ ∈ F₋₁F₁` (`translation_plus`, `translation_minus`).
* `oqSU2_strongly_graded`: `F m · F n = F(m + n)` at **every unit `q` over every commutative
  ring**. By Ulbrich (cited) this is the Hopf–Galois property of `O_q(SU(2))` over the Podleś
  sphere `F 0` for `O(U(1)) = k[ℤ]`.
* `cayley_obstruction_in_podles`: `βγ ∈ F 0`, so the stage-2 defect of the Cayley lift
  (`circle_relation`, `cayley_commutator`) is a function on `S²_q`.

Label: the strong grading is **Derived** (Lean); the Hopf–Galois reading is Derived from a cited
theorem. Not formalised: independence of the weight spans (standard; not used).

## 4. Is there a Galois action, and is it equivalent?

Lean: `QOU/QuantumGroup/GaloisOuterSwap.lean`.

* Quantum side. For `q` a root of `Φ₁₀` (e.g. `q = e^{iπ/5}`, the level the corpus already singled
  out in §6(iii) of the anomaly audit): `q³` is again a root (`cyclotomic_ten_pow_three`),
  `[2]_q² = [2]_q + 1` (`qdim_golden`), `[2]_q + [2]_{q³} = 1` (`qdim_galois_sum`) and
  `([2]_q − [2]_{q³})² = 5` (`qdim_galois_sub_sq`). So `q ↦ q³` is `√5 ↦ −√5` on quantum
  dimensions.
* Group side. With `c = (01234)` and `τ = (1243)` (`i ↦ 2i`): `τcτ⁻¹ = c²`, `τ` odd, and every
  `g ∈ S₅` with `gcg⁻¹ = c²` is odd (`conj_to_sq_odd`, all 120 checked by `decide`), so `c, c²` are
  in different `A₅`-classes (`not_conj_in_alternating`).
* The 3-dimensional icosahedral character is `φ` on the class of `c` and `1 − φ` on that of `c²`
  (cited). So on it the Galois automorphism `q ↦ q³` acts exactly as conjugation by an odd
  permutation. On Bring's cone the odd permutations reverse orientation
  (`BringConeTwoIAction.twist_det_eq_sign`).
  *Correction, 2027-01-01:* the lemma concerns the real 4-dimensional space `std`, not the complex
  cone over the curve, on which `S₅` acts holomorphically and preserves orientation.

**Where the equivalence holds, precisely.**

| `q` | `U(1)` Hopf–Galois over `S²_q` | icosahedral `2I` action on `SU_q(2)` | Galois ↔ odd-`S₅` swap |
|---|---|---|---|
| `q = 1` | yes (classical Hopf fibration) | yes; `ℙ¹ → ℙ¹/A₅` is Galois, i.e. `O(A₅)`-Hopf–Galois (Chase–Harrison–Rosenberg) | the `√5` swap acts on the coefficients of `2I ⊂ ℍ_{ℚ(√5)}` as the outer automorphism (character level) |
| generic `q`, `0 < |q| < 1` or real `q₀ > 1` | yes (`oqSU2_strongly_graded`) | **no** (Podleś Thm 2.1) | no group to act on |
| `q = −1` | yes | yes (Podleś Prop. 2.4(h)) | not checked |
| `q = e^{iπ/5}` (level 3) | yes | only as a module category, not a subgroup | yes on quantum dimensions (`qdim_galois_sum`) and characters; **Reading** that the two swaps are one symmetry |
| `q = e^{iπ/30}` (level 28) | yes | `E₈` module category (Kirillov–Ostrik) | not checked |

So the owner's "should be equivalent" is **Derived** at `q = 1` (classical Galois ↔ Hopf–Galois for
`A₅`, cited) and at the level of characters at `q = e^{iπ/5}` (Lean); it is **not** an equivalence
of Hopf–Galois structures at generic `q`, because only `U(1)` and `ℤ_n` survive there. The
"reflection via Podleś onto Bring" is a composite of two different Galois structures: `U(1)` over
`S²_q` (all `q`) and `A₅` on `S² = ℙ¹` (only `q = ±1`), with Bring's degree-3 map, which is not
Galois, sitting over the second. Bring "sits in between" only in that sense: `B → ℙ¹` is
`A₅`-equivariant and branched exactly over one `A₅`-orbit.

## 5. Does it close an open derivation?

* **FiveTwo `argSum`** (strangler debt, transcendental): partly. `argSum` is now an exact integer
  combination of three wraps; the remaining work is to bound three integers, not a real number.
  Not wired into `FiveTwoPairSaddle` (that thread's file).
* **Duality audit B2** (`2026-12-04-bring-su2-weyl-deformation-duality.md`, "the Reeb direction
  survives deformation", Derived from Podleś): now has a Lean proof of the grading at every unit
  `q`. B3 (the DLSSV bridge) stays Conditional; strong grading does not supply the spinor module.
* **Quantum function ring on Bring** (anomaly audit §6, "not constructed"): not closed. The
  natural candidate is a degree-3 extension of the Podleś sphere branched over the 12 vertices,
  but the Podleś sphere carries no `A₅` at generic `q`, so the branch locus is not `q`-invariant.
  Open.
* **Generation count**: no change.

## 6. Owner questions

None blocking. A content-block change (a remark recording §4's table in the Bring chapter) would
need the owner's go; not made.

## 7. Round 2 preregistration (owner 03:04Z: *"Keep trying to derive it"*)

Written before any proof of this round. Exact algebra and Lean only; no numerical probe.

Targets and what would count:

* **P1, linear symmetries of the quantum plane.** Claim to test: if `uv = q vu` and `u², uv, v²`
  are linearly independent, a linear substitution `(u, v) ↦ (au + bv, cu + dv)` preserves the
  relation only if `(1 − q) ac = (1 − q) bd = (q⁻¹ − q) bc = 0`; so for `q² ≠ 1` only the diagonal
  torus acts, and the antidiagonal half-turn sends `O_q` to `O_{q⁻¹}`. Success: Lean proof. This
  would explain from the quantum plane alone why the icosahedral group returns only at `q = ±1`.
* **P2, quantum Frobenius at `q = e^{iπ/5}`.** Claim: `uⁿ vᵐ = q^{nm} vᵐ uⁿ`, so at `q¹⁰ = 1` the
  elements `u¹⁰, v¹⁰` are central, and a commutative algebra over `R[s, t]` (Bring's coordinate
  ring over the degree-3 projection) base-changes along `s ↦ u¹⁰, t ↦ v¹⁰` to a noncommutative
  algebra. Success: Lean definition with its algebra structure, plus the centrality lemma. Failure
  mode to report: no `A₅` action on the result beyond the central part.
* **P3, Hopf–Galois for the non-Galois degree-3 map.** Literature: Greither–Pareigis, J. Algebra
  106 (1987) 239: Hopf–Galois structures on a separable `L/K` with Galois closure group `G` and
  point stabiliser `G'` correspond to regular subgroups of `Perm(G/G')` normalised by `G`. Claim
  to test: for `G = S₃` on 3 points the only regular subgroup is `A₃`, and it is normal. Success:
  Lean (`decide`). Consequence (cited theorem): Bring's degree-3 function-field extension has
  exactly one Hopf–Galois structure, non-classical.
* **P4, the `√5` swap in the Podleś framework.** Claim: `R ⊕ R√5` is strongly `ℤ/2`-graded when
  `5` is a unit, so by Ulbrich it is `R[ℤ/2]`-Hopf–Galois: the Galois swap and the Podleś `U(1)`
  are instances of one theorem (`strongly_graded_of_one_le`). Success: Lean.
* **P5, FiveTwo rewire.** Claim: `dVdy = 0` follows from cancellation of the three wraps, with no
  analytic bound. Success: Lean theorem whose only archimedean input is `arg_argLike`, and the
  strangler ratchet stays clean.

Would refute the owner's "should be equivalent" at generic `q`: P1 holding (no linear `A₅` on the
quantum plane for `q² ≠ 1`).

## 8. Round 2 results

All Lean, `lean`-direct, no `sorry`, standard axioms.

* **P1 (holds, so the owner's equivalence fails at generic `q` for a reason visible on the quantum
  plane).** `QuantumPlaneFrobenius.subst_defect`: for `U = au + bv`, `V = cu + dv`,
  `UV − qVU = (1 − q)ac·u² + (1 − q²)bc·vu + (1 − q)bd·v²`. With `u², vu, v²` independent (PBW,
  cited), `subst_forces`: `ac ≠ 0` or `bd ≠ 0` forces `q = 1`, and `bc ≠ 0` forces `q² = 1`.
  `half_turn_inverts`: `(u, v) ↦ (−v, u)` maps `O_q` to `O_{q⁻¹}`. So every icosahedral rotation
  that is not monomial in `(u, v)` (all of order 3, and those of order 5 or 2 off the pole axis)
  acts on the quantum plane only at `q = 1`. **Correction to the preregistration:** at `q = −1`
  only monomial maps act linearly, so Podleś's icosahedral subgroups of `SU_{−1}(2)` are not
  linear symmetries of the quantum plane. Derived.
* **P2 (holds).** `pow_comm`: `uⁿvᵐ = q^{nm}vᵐuⁿ`; in the quantum plane `QPlane R q`, `q^N = 1`
  makes `u^N, v^N` central (`uN_central`, `vN_central`), and `frobenius` maps `R[s, t]` into the
  centre. At `q = e^{iπ/5}`, `N = 10`. This gives a definite candidate for the quantum function
  ring on Bring: base-change Bring's coordinate ring along `frobenius`. On it the classical `A₅`
  acts on the central (Frobenius-twisted) coordinates and not on the noncommutative part (P1).
  That is the module-category picture of Kirillov–Ostrik made concrete. The base change itself is
  a **Reading**; no theorem about it is claimed.
* **P3 (holds).** `GreitherPareigis.regular_iff_even`: the only regular subgroup of
  `Perm (Fin 3)` is `A₃`; `alternating_regular`, `alternating_normal`. With Greither–Pareigis
  (cited), the function-field extension of Bring's degree-3 map has **exactly one** Hopf–Galois
  structure, for the Hopf algebra `(E[A₃])^{S₃}`, a twisted form of `K[ℤ/3]`, non-classical. So
  the degree-3 map is not Galois but is Hopf–Galois, and that is the "Galois action" it carries.
* **P4 (holds).** `sqrt_five_strongly_graded`: `R·1 ⊕ R·s` with `s² = 5`, `5` a unit, is strongly
  `ℤ/2`-graded (translation element `1 = (5⁻¹s)s`). The `√5 ↦ −√5` swap and the Podleś `U(1)` are
  both instances of `strongly_graded_of_one_le`, hence both Hopf–Galois by Ulbrich.
* **P5 (partly).** `CayleyArgWrap.wrap_upper`, `wrap_lower`, `wrap_mixed`: each wrap is an explicit
  sign decision on `Im` of the product, the first coordinate of the arctan law.
  `abs_lt_iff_eq_zero`: `|2P k| < 2P ↔ k = 0`. So `FiveTwoPairSaddle.dVdy_eq_zero_of_argSum_bound`
  is fed by `argSum_eq_wraps arg_argLike … ▸ (abs_lt_iff_eq_zero arg_argLike _).2 hW`, where
  `hW` says the three wraps cancel. Not done: replacing the four analytic regime bounds of
  `FiveTwoPairSaddle` by wrap computations. Each new statement there mentions `arg`, so the
  per-theorem ratchet would count it; the trade only pays if the old regime lemmas are retired,
  and that needs the owner's consent.

**Answer to "should be equivalent".** Three Galois-type structures, one theorem:

| Structure | Hopf algebra | Holds at |
|---|---|---|
| `O_q(SU(2))` over the Podleś sphere | `O(U(1)) = k[ℤ]` | every `q` (strong grading, Lean) |
| `√5 ↦ −√5` | `k[ℤ/2]` | everywhere `5` is a unit (Lean) |
| Bring's degree-3 map | `(E[A₃])^{S₃}`, non-classical | function field (Lean group theory + Greither–Pareigis) |
| icosahedral `A₅` on `ℙ¹` | `O(A₅)` | `q = 1` only as a linear action (P1, Lean) |

The first three need no icosahedral symmetry (the first holds at every `q`; the second and third are statements over a commutative base). The fourth, which would link `SU_q(2)` to Bring through
the 12 branch points, is a linear symmetry only at `q = 1`. At roots of unity it survives on the
Frobenius centre (P2). So the equivalence the owner expects holds at `q = 1`, holds on the centre at
`q = e^{iπ/5}`, and fails on the full noncommutative ring at every `q ≠ 1`. That last statement is
Derived (P1).

## 9. FiveTwo rewire (owner card 06:44Z: *"Yes, retire to fsh-guts and rewire"*)

* `ArgLike` gains two fields (`abs_lt_half_iff`, `eq_zero_iff`), both supplied by
  `arg_argLike` from Mathlib, still the single archimedean step.
* Core (`QOU/QuantumGroup/CayleyArgWrap.lean`): `argSumθ`, and the four regime bounds
  `argSumθ_bound_re_pos`, `_im_mul_nonpos`, `_re_mul_nonpos`, `_re_div_nonpos`,
  `_re_mul_or_div_nonpos`, `_real_neg`, as order arithmetic over `ArgLike`; helpers
  `neg_of_im_pos` (`θ(−y) = θy − P` on `Im y > 0`, derived from `mul_cases`), `one_sub_mem`,
  `mem_Ico_of_re_nonpos`. `wraps_cancel_iff_bound`: on the 5₂ curve each bound is exactly the
  cancellation of the three wraps of `argSum_eq_wraps`.
* `FiveTwoEnvelopeInstance` now calls the Core bounds at `arg_argLike`. Its 39-module cone was
  built `lean`-direct from source.
* The six `abs_argSum_lt_of_*` lemmas are removed from `FiveTwoPairSaddle`; the file as it was is
  on the fsh-guts branch at `fsh-guts/deprecated/lean/QOU/Transcendental/Nuclear/FiveTwoPairSaddle.lean`
  (2c7743b10), audit event `ae-2026-12-07-001`.
