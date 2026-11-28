# Audit Report — Drain `cjo1`, `cj8c`, `cj1f2`, & `cj463` (`2026-11-28`)

## Scope & Summary

- **Closed Bean (`cjo1`, parent `qou-avtq`)**:
  Tests the hypothesis *"two AJ saddles emit $c_2 = -1$ (bar-odd) and $c_2 = -8$ (bar-even) [may not match — honest]"* under **canonical Convention D** at 85-dps proton pin (`q_0^{(p)} = 1.10997858468889464586...`, `0` fitting, `0` `float64`) and formalises its three-fold structural and quantitative exclusion over `[CommRing R]`, `PolyJetCat R`, and `QuadThree ℚ` in `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FourOneAJSaddleParityAndConvDRung.lean`.
- **Enriched §3b Conjecture-Carrier Beans (`cj8c`, `cj1f2`, `cj463` — `Refs` per `AGENTS.md` §3b-tax & rule 13a, zero global instances)**:
  1. **`cj8c`** (`BraidKnotOctonion/jet_convergence_classical_limit.lean`): Ports off `Mathlib.Topology.Instances.Real.Lemmas` / `ℝ` / `Filter.Tendsto` / `nhds` (`0` transcendental/analytic tokens, shrinking `docs/audits/transcendental-boundary-baseline.json` by 1 module `378 -> 377`), proves Parts A & B unconditionally over `[CommRing R]` / `[IsStrictOrderedRing S]` / `PolyJetCat R`, and preserves the instance-free Part-C carrier `jet_convergence_classical_limit` over `[CommRing R] [LinearOrder R]` (`0 [Field]`).
  2. **`cj1f2`** (`QOU/InformationTheory/q_gl_classical_limit.lean`): Proves all three concrete `q = 1 + X` formal-jet degeneration legs over `[CommRing R]` & `PolyJetCat R` (cleared Hecke factorization + `T_±(X)` eigenbranches degenerating to `±1`, `q`-connection curvature `(q - 1) F` vanishing at `q = 1` with first-order Yekutieli obstruction `constantCoeff F`, and Langlands dual `q ↦ q⁻¹` coalescence + first-order sign flip) while keeping `q_gl_classical_limit` instance-free.
  3. **`cj463`** (`QOU/InformationTheory/q_gl_fiber_functor.lean`): Replaces `Mathlib.Tactic` with targeted `CategoryTheory` + `CategoricalPolyJets` imports, formalises Tannakian fibre-functor mediation (`RigidFibreMediation`), constructs the faithful `CategoryTheory.Functor` `spectralFibreFunctor R : PolyJetCat R ⥤ ScaleSpectralCat R` over `[CommRing R] [IsDomain R] [CharZero R]` (`0 [Field]`), and keeps `q_gl_fiber_functor` instance-free.

---

## 1. Scientific Resolution of `cjo1` (85-dps Proton Pin & `[CommRing R]` Formalisation)

Bean `cjo1` asked whether the two conjugate geometric saddles of the figure-eight knot $4_1$ under the AJ / Kashaev correspondence emit $c_2 = -1$ (bar-odd) and $c_2 = -8$ (bar-even) once migrated to canonical Convention D (`z_D = q^3 / (q^2 + 1)`). Both symbolic `[CommRing R]` algebra and 85-dps proton-pinned evaluation (`computations/probes/aj_two_saddle_bar_parity_convd_probe.py`) establish an **unambiguous honest negative** on three independent grounds:

1. **Bar-Parity Prune in Canonical Convention D (`convD_cleared_var_bar_invariant`, `convD_rung_product_bar_prune`)**:
   - Under $(q, u) \mapsto (q^{-1}, -u)$, the Convention-D $\hat{V}_D(q) = \frac{q - q^{-1}}{q + q^{-1}}$ is bar-odd (`convDVHatNum q⁻¹ = -convDVHatNum q`, `convDVHatDen q⁻¹ = convDVHatDen q`), making the expansion variable $X_D = u \hat{V}_D(q)$ **strictly bar-even** (`X_D(q_0^{-1}) - X_D(q_0) = 0` to `< 10^{-84}` at $q_0^{(p)}$).
   - Extracting polynomial coefficients in $(1 + c_2 X^2)(1 + c_3 X^3)(1 + c_4 X^4) \in R[X]$ forces $c_k = \bar{c}_k$ for every $k \in \{2, 3, 4\}$: canonical Convention D has **zero bar-odd $c_2$ slot** (unlike legacy Convention C where $\bar{u}_C = q^2 u_C$ mixed parities).
   - Independently on the $\hat{A}_{4_1}$ operator side (`FourOneQZeilbergerBarParity.feOperator_ratios_bar_invariant`), all four $q$-Zeilberger coefficients `(feA0, feA1, feA2, feB)` share the identical monomial multiplier $x^9 q^{-3}$, so `a_0/a_2, a_1/a_2, b/a_2` are strictly bar-even (`twist = 1`) and the Habiro–Newton odd ladder vanishes identically (`B_k = 0`).

2. **Exact Convention-D Value Mismatch (`convD_c2_strict_bounds_cleared`)**:
   - In canonical Convention D (`#10048`), the second even rung is an algebraic irrational in $\mathbb{Q}(\sqrt{3}) \setminus \mathbb{Q}$:
     $$c_2^{\mathrm{even}, D} = -\frac{887}{144} - \frac{3\sqrt{3}}{4} = -7.45876032789888019488\dots,$$
     separated from `-8` by $+0.5412396721\dots$ (`6.77%`; cleared integer bound $144 \cdot (-8) < -887 - 108\sqrt{3} < 144 \cdot (-7)$ proved over every strict ordered commutative ring) and from `-1` by $-6.4587603278\dots$ (note even legacy Convention C gave $c_2^{\mathrm{even}, C} = -8.0064100587\dots \neq -8$).

3. **Sign, Period-Weight, & Galois Mismatch of `4₁` Two-Saddle Cumulants (`four_one_saddle_cumulants_mismatch_targets`)**:
   - Under $\hbar \mapsto -\hbar$ (`conjugate_saddle_parity_projection`), the conjugate saddles $\sigma_\pm$ project onto pure bar-even $(\Phi + \bar{\Phi})/2$ (even $k$) and pure bar-odd $(\Phi - \bar{\Phi})/2$ (odd $k$) sectors, commuting with all `PolyJetCat R` Euler derivations (`reflectSeries_eulerThetaR`).
   - However, the `4₁` Kashaev saddle cumulants (`#10045`) are
     $$\omega_1(4_1) = \frac{11\sqrt{3}\,\pi}{108} = +0.5542164758\dots, \qquad \omega_2(4_1) = \frac{2\pi^2}{27} = +0.7310818113\dots,$$
     and the unlogged Dimofte–Garoufalidis saddle coefficients are $D_1 = \frac{11}{72} = +0.152777\dots > 0$, $D_2 = \frac{697}{10368} = +0.067226\dots > 0$: all are **strictly positive**, carry $\pi^k$ period weights (with $\omega_2 / \pi^2 \in \mathbb{Q}$ Galois-fixed under $\tau(\sqrt{3}) = -\sqrt{3}$, unlike $c_2^{\mathrm{even}, D} \notin \mathbb{Q}$), and match neither `-1` nor `-8`.

---

## 2. Summary of Formalised Lean Modules (`0 sorry`, `0` Warnings, `0 [Field]`, `0` Transcendental Tokens)

| Bean | Module | Key Proved Theorems (`[CommRing R]` / `PolyJetCat R`) | §3b Rule-13a Status |
| :--- | :--- | :--- | :--- |
| `cjo1` | `QOU/BraidsAndKnots/FourOneAJSaddleParityAndConvDRung.lean` | `feAPolynomial_at_meridian_one`, `feAPolynomial_at_longitude_pm_one`, `conjugate_saddle_parity_projection`, `reflectSeries_eulerThetaR`, `convD_cleared_var_bar_invariant`, `convD_rung_product_bar_prune`, `convD_c2_strict_bounds_cleared`, `four_one_saddle_cumulants_mismatch_targets` | Hypothesis tested & closed (honest negative) |
| `cj8c` | `BraidKnotOctonion/jet_convergence_classical_limit.lean` | `qPartitionZ3_at_one_eq_qFact3_at_one`, `std_channel_enhancement_cleared`, `std_channel_strictly_enhanced_of_one_lt`, `h4_to_h3_branching_defect_factorization`, `h4_to_h3_branching_nonfactorization_pos`, `qJetTwoDefect_jet_order_two`, `limit_unique`, `shifted_converges`, `succ_sub_converges_zero`, `seqOrderConverges_of_sq_rate_bound` | Instance-free §3b carrier (`baseline 378 -> 377`) |
| `cj1f2` | `QOU/InformationTheory/q_gl_classical_limit.lean` | `clearedHeckeQuad_unit_factorization`, `clearedHeckeQuad_at_one`, `qJet_mul_qJetInv`, `heckeJet_eigenbranches_annihilate_and_specialize`, `qCurvature_degeneration_and_first_order_obstruction`, `dual_involution_classical_coalescence`, `sym_ne_anti_of_two_ne_zero` | Instance-free §3b carrier |
| `cj463` | `QOU/InformationTheory/q_gl_fiber_functor.lean` | `natTrans_unique_of_whiskerRight_eq`, `iso_unique_of_isoWhiskerRight_eq`, `aut_eq_refl_of_fibre_refl`, `poly_eq_of_eval_nat_eq`, `spectralFibreFunctor_map_injective`, `polyJetRigidFibreMediation` | Instance-free §3b carrier |
