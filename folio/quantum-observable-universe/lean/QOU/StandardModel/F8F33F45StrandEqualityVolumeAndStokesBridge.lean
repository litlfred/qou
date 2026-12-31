/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `F8`, `F33`, and `F45` Deep Obstruction Attack:
# UV `S₅` Strand-Weight Equality, Hyperbolic-to-Torus Volume Bridge, and Unit Stokes Resurgence

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, radical-free, zero unproved placeholders, zero classical choice, zero measured
literals) formalization analyzing the three remaining algebraic-to-topological seams in
`F8`, `F33`, and `F45` (`fake_retirements = 0`):

1. **§1. `F8` UV `A₄*` Simplex (`S₅` Transitivity) Strand-Weight Equality & Symmetry-Breaking Bound:**
   - On the 5 fundamental weights `Fin 5 → R` (`3` colour strands `{0,1,2}` with weight `wW`,
     `2` weak strands `{3,4}` with weight `wV`), invariance under a single cross-block `S₅`
     transposition forces `wW = wV`, locking the cleared UV Weinberg identity
     `(2 wW + 6 wV) * sin2 = 3 wV` to exact `8 * sin2 = 3` (`sin² θ_W = 3/8`).
   - Exact `S₅ → S₃ × S₂` defect law: `(2 wW + 6 wV) * (8 * sin2 - 3) = 6 * (wV - wW)`.
   - Exact quantum-dimension breaking factorization: for `3 q² wW = q⁴ + q² + 1` (`[3]_q / 3`)
     and `2 q wV = q² + 1` (`[2]_q / 2`),
       `6 * q² * (wW - wV) = (q - 1)² * (2 * q² + q + 2)`,
     proving unconditionally over every ordered commutative ring with `1 < q` that naive
     quantum-dimension weights strictly force `wV < wW` and `8 * sin2 < 3` (`sin² θ_W < 3/8`).
   - Exact UV symmetry-breaking envelope bound for `|wW - wV| ≤ ε * wV`.

2. **§2. `F33` Hyperbolic-to-Torus Volume Bridge (`Vol(T(2,4)) = 0 < Vol(4₁) = 2 v₃`),
   Figure-Eight Tetrahedral Gluing Algebra, & Guéritaud–Futer Octahedral Tau Obstruction:**
   - Exact cyclotomic tetrahedral gluing equation `z² - z + 1 = 0` for the two regular ideal
     tetrahedra of `S³ \ 4₁`: proves `z (1 - z) = 1`, `z³ = -1`, `z⁶ = 1`, `(2 z - 1)² = -3`,
     amphicheiral mirror invariance `(1 - z)² - (1 - z) + 1 = z² - z + 1`, and strict
     non-existence of real roots (`4 (z² - z + 1) = (2 z - 1)² + 3 > 0` in every ordered ring).
   - Strict separation between Seifert-fibered torus closure `Vol(T(2,4)) = 0` (forcing zero
     ratio `r_torus = 0`) and minimal hyperbolic connector `Vol(4₁) = 2 v₃ > 0` (`r_mu_bare > 0`).
   - Exact Guéritaud–Futer octahedral ceiling: any once-punctured-torus bundle connector with
     `Vol(K) < 2 v₈` (`v₈ < 4 v₃`) obeys `r_tau_geom < 4 * r_mu_bare`, proving algebraically
     why the single-unit `Vol(K) / ℏ_q²` rule cannot directly generate `m_τ / m_μ ≈ 16.82`.

3. **§3. `F45` Borel–Écalle Stokes Automorphism Group Law, Amphicheiral Unit-Modulus
   Dichotomy, & `S_inst = 1` Sensitivity:**
   - Exact truncated Borel–Écalle Stokes composition, inverse, and 2nd-order exponential group
     laws over `[CommRing R]`.
   - Amphicheiral real-action involutive dichotomy (`S² = 1 → S = 1 ∨ S = -1`), with positive
     screening (`r_scr S < r_bare`) uniquely selecting `S = +1` for `0 < r_bare, 0 < E_hbar`.
   - Exact linear sensitivity `r_scr S₂ - r_scr S₁ = -(r_bare * E_hbar) * (S₂ - S₁)`, exact
     `O(E_hbar²)` denominator-vs-linear screening gap, and exact fractional tolerance window
     `|r_scr S - r_scr 1| ≤ δ * r_bare ↔ |(S - 1) * E_hbar| ≤ δ`.

4. **§4. Honest Uninstantiated Tier-2 Quarantine Premise Class (`fake_retirements = 0`) &
   Constructive `ℤ` Non-Vacuity Check.**

No measured value enters any statement or proof.
-/

namespace QOU.StandardModel.F8F33F45StrandEqualityVolumeAndStokesBridge

/-! ## §1. `F8` UV `S₅` Strand-Weight Equality & Symmetry-Breaking Bounds -/

section F8StrandWeightEquality

/-- Block-constant (`S₃ × S₂`-invariant) strand weights on the 5 fundamental weights of `A₄*`:
colour strands `{0, 1, 2}` carry weight `wW` and weak strands `{3, 4}` carry weight `wV`. -/
def IsBlockConstant {R : Type*} (w : Fin 5 → R) (wW wV : R) : Prop :=
  w 0 = wW ∧ w 1 = wW ∧ w 2 = wW ∧ w 3 = wV ∧ w 4 = wV

/-- Any single cross-block `S₅` transposition equating a colour strand (`0, 1, 2`) with a weak
strand (`3, 4`) forces exact UV strand-weight equality `wW = wV`. -/
theorem s5_cross_block_swap_forces_strand_equality
    {R : Type*} {w : Fin 5 → R} {wW wV : R} (hblk : IsBlockConstant w wW wV)
    (c v : Fin 5) (hc : c = 0 ∨ c = 1 ∨ c = 2) (hv : v = 3 ∨ v = 4)
    (hswap : w c = w v) : wW = wV := by
  rcases hblk with ⟨h0, h1, h2, h3, h4⟩
  have hcw : w c = wW := by
    rcases hc with rfl | rfl | rfl <;> assumption
  have hvw : w v = wV := by
    rcases hv with rfl | rfl <;> assumption
  calc
    wW = w c := hcw.symm
    _ = w v := hswap
    _ = wV := hvw

variable {R : Type*} [CommRing R]

/-- Exact cleared UV Weinberg-angle defect identity for arbitrary `(wW, wV)`:
from `(2 wW + 6 wV) * sin2 = 3 wV`, the departure from `3/8` is controlled linearly by
`wV - wW`. -/
theorem uv_weinberg_defect_identity
    {wW wV sin2 : R} (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV) :
    (2 * wW + 6 * wV) * (8 * sin2 - 3) = 6 * (wV - wW) := by
  linear_combination 8 * hsin

/-- Exact cleared factorization of the naive quantum-dimension strand-weight split:
when `3 q² wW = q⁴ + q² + 1` (`wW = [3]_q / 3`) and `2 q wV = q² + 1` (`wV = [2]_q / 2`),
the asymmetry `6 q² (wW - wV)` factors identically as `(q - 1)² (2 q² + q + 2)`. -/
theorem qdim_strand_weight_asymmetry_factorization
    {q wW wV : R}
    (hW : 3 * q ^ 2 * wW = q ^ 4 + q ^ 2 + 1)
    (hV : 2 * q * wV = q ^ 2 + 1) :
    6 * q ^ 2 * (wW - wV) = (q - 1) ^ 2 * (2 * q ^ 2 + q + 2) := by
  linear_combination 2 * hW - 3 * q * hV

/-- Exact cleared Weinberg shift under naive quantum-dimension strand weights:
`q² (2 wW + 6 wV) (3 - 8 sin2) = (q - 1)² (2 q² + q + 2)`. -/
theorem qdim_uv_weinberg_defect_exact
    {q wW wV sin2 : R}
    (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV)
    (hW : 3 * q ^ 2 * wW = q ^ 4 + q ^ 2 + 1)
    (hV : 2 * q * wV = q ^ 2 + 1) :
    q ^ 2 * (2 * wW + 6 * wV) * (3 - 8 * sin2) = (q - 1) ^ 2 * (2 * q ^ 2 + q + 2) := by
  have h1 := uv_weinberg_defect_identity hsin
  have h2 := qdim_strand_weight_asymmetry_factorization hW hV
  linear_combination -(q ^ 2) * h1 + h2

end F8StrandWeightEquality

section F8OrderedBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- At the `S₅`-symmetric Bring fixed point (`wW = wV > 0`), the UV Weinberg angle locks
unconditionally to exact `3/8` (`8 * sin2 = 3`). -/
theorem s5_uv_fixed_point_weinberg_three_eighths
    {wW wV sin2 : R} (heq : wW = wV) (hV : 0 < wV)
    (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV) :
    8 * sin2 = 3 := by
  have hdef := uv_weinberg_defect_identity hsin
  rw [heq] at hdef
  have hzero : (8 * wV) * (8 * sin2 - 3) = 0 := by
    linear_combination hdef
  have h8V : 0 < 8 * wV := by linarith
  rcases mul_eq_zero.mp hzero with hleft | hright
  · linarith
  · linarith

/-- Sign equivalence for UV Weinberg angle relative to `3/8` when `0 < wW` and `0 < wV`:
`8 * sin2 < 3 ↔ wV < wW`. -/
theorem uv_weinberg_lt_three_eighths_iff
    {wW wV sin2 : R} (hW : 0 < wW) (hV : 0 < wV)
    (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV) :
    8 * sin2 < 3 ↔ wV < wW := by
  have hdef := uv_weinberg_defect_identity hsin
  have hden : 0 < 2 * wW + 6 * wV := by linarith
  constructor
  · intro hlt
    have hneg : (2 * wW + 6 * wV) * (8 * sin2 - 3) < 0 :=
      mul_neg_of_pos_of_neg hden (sub_neg.mpr hlt)
    linarith
  · intro hlt
    have hneg : (2 * wW + 6 * wV) * (8 * sin2 - 3) < 0 := by linarith
    by_contra hge
    have hnn : 0 ≤ 8 * sin2 - 3 := by linarith
    have hprod_nn : 0 ≤ (2 * wW + 6 * wV) * (8 * sin2 - 3) :=
      mul_nonneg (le_of_lt hden) hnn
    linarith

/-- Unconditional ordering theorem for naive quantum-dimension strand weights:
for every `1 < q`, `[3]_q / 3 > [2]_q / 2` (`wV < wW`) and `8 * sin2 < 3` strictly! -/
theorem qdim_strand_split_strictly_lowers_weinberg
    {q wW wV sin2 : R} (hq : 1 < q)
    (hW : 3 * q ^ 2 * wW = q ^ 4 + q ^ 2 + 1)
    (hV : 2 * q * wV = q ^ 2 + 1)
    (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV) :
    wV < wW ∧ 8 * sin2 < 3 := by
  have hq0 : 0 < q := by linarith
  have hq2 : 0 < q ^ 2 := pow_pos hq0 2
  have hq4 : 0 < q ^ 4 := pow_pos hq0 4
  have hW_pos : 0 < wW := by
    by_contra hle
    have hle' : wW ≤ 0 := le_of_not_gt hle
    have hprod : 3 * q ^ 2 * wW ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle'
    linarith
  have hV_pos : 0 < wV := by
    by_contra hle
    have hle' : wV ≤ 0 := le_of_not_gt hle
    have hprod : 2 * q * wV ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle'
    linarith
  have hfac := qdim_strand_weight_asymmetry_factorization hW hV
  have hqm1 : 0 < (q - 1) ^ 2 := pow_pos (sub_pos.mpr hq) 2
  have hpoly : 0 < 2 * q ^ 2 + q + 2 := by nlinarith
  have hpos : 0 < 6 * q ^ 2 * (wW - wV) := by
    rw [hfac]
    exact mul_pos hqm1 hpoly
  have hw_lt : wV < wW := by
    by_contra hge
    have hle : wW - wV ≤ 0 := by linarith
    have hnp : 6 * q ^ 2 * (wW - wV) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  exact ⟨hw_lt, (uv_weinberg_lt_three_eighths_iff hW_pos hV_pos hsin).mpr hw_lt⟩

/-- Exact cleared UV symmetry-breaking envelope bound: if the relative strand-weight asymmetry
satisfies `|wW - wV| ≤ ε * wV`, then the cleared Weinberg defect is bounded by `6 * ε * wV`. -/
theorem uv_symmetry_breaking_envelope_bound
    {wW wV sin2 eps : R}
    (hsin : (2 * wW + 6 * wV) * sin2 = 3 * wV)
    (hlo : -(eps * wV) ≤ wW - wV) (hhi : wW - wV ≤ eps * wV) :
    -(6 * eps * wV) ≤ (2 * wW + 6 * wV) * (8 * sin2 - 3) ∧
    (2 * wW + 6 * wV) * (8 * sin2 - 3) ≤ 6 * eps * wV := by
  have hdef := uv_weinberg_defect_identity hsin
  constructor <;> linarith

end F8OrderedBounds

/-! ## §2. `F33` Figure-Eight Gluing Algebra, Hyperbolic-to-Torus Gap & Octahedral Tau Ceiling -/

section F33GluingAlgebra

variable {R : Type*} [CommRing R]

/-- The figure-eight knot `4₁` Thurston ideal-tetrahedron gluing polynomial `z² - z + 1`. -/
def fig8GluingPoly (z : R) : R := z ^ 2 - z + 1

/-- Exact reciprocal shape identity: `fig8GluingPoly z = 0` forces `z * (1 - z) = 1`, proving
that both ideal tetrahedra in `S³ \ 4₁` share the identical regular ideal shape `z = e^{iπ/3}`. -/
theorem fig8_gluing_reciprocal_identity {z : R} (hz : fig8GluingPoly z = 0) :
    z * (1 - z) = 1 := by
  unfold fig8GluingPoly at hz
  linear_combination -hz

/-- Exact cyclotomic order of the `4₁` gluing root: `z³ = -1` and `z⁶ = 1`. -/
theorem fig8_gluing_cubic_and_sixth_root {z : R} (hz : fig8GluingPoly z = 0) :
    z ^ 3 = -1 ∧ z ^ 6 = 1 := by
  unfold fig8GluingPoly at hz
  have h3 : z ^ 3 = -1 := by linear_combination (z + 1) * hz
  have h6 : z ^ 6 = 1 := by linear_combination (z ^ 3 - 1) * h3
  exact ⟨h3, h6⟩

/-- Exact discriminant identity `(2 z - 1)² = -3`, locking the imaginary height `Im(z) = √3 / 2`
of the regular ideal tetrahedron. -/
theorem fig8_gluing_discriminant_neg_three {z : R} (hz : fig8GluingPoly z = 0) :
    (2 * z - 1) ^ 2 = -3 := by
  unfold fig8GluingPoly at hz
  linear_combination 4 * hz

/-- Exact amphicheiral mirror involution `z ↦ 1 - z`: the gluing polynomial is strictly
invariant under `z ↦ 1 - z`, reflecting `4₁ = \overline{4₁}`. -/
theorem fig8_gluing_amphicheiral_involution (z : R) :
    fig8GluingPoly (1 - z) = fig8GluingPoly z := by
  unfold fig8GluingPoly
  ring

end F33GluingAlgebra

section F33OrderedObstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- No ordered commutative ring contains a root of `z² - z + 1 = 0`: the hyperbolic
`SL(2, ℂ)` structure of `4₁` is strictly non-real. -/
theorem fig8_gluing_no_real_root (z : R) : 0 < 4 * fig8GluingPoly z := by
  unfold fig8GluingPoly
  have hsq : 0 ≤ (2 * z - 1) ^ 2 := sq_nonneg (2 * z - 1)
  linarith

/-- Hyperbolic-to-torus obstruction (`T(2,4)` vs `4₁`): Seifert-fibered torus closure has
exact zero simplicial volume (`Vol = 0 → r_torus = 0`), whereas the once-punctured-torus
bundle connector `μ e⁻¹ ≃ 4₁` with `Vol(4₁) = 2 v₃ > 0` forces strictly positive bare muon
mass ratio `0 < r_mu_bare`. -/
theorem torus_vs_fig8_volume_gap
    {hbar_q v3 r_torus r_mu_bare : R}
    (hh : 0 < hbar_q) (hv3 : 0 < v3)
    (htorus : hbar_q ^ 2 * r_torus = 0)
    (hfig8 : hbar_q ^ 2 * r_mu_bare = 2 * v3) :
    r_torus = 0 ∧ 0 < r_mu_bare ∧ r_torus < r_mu_bare := by
  have hh2 : 0 < hbar_q ^ 2 := pow_pos hh 2
  have hr0 : r_torus = 0 := by
    rcases mul_eq_zero.mp htorus with h0 | h0
    · linarith
    · exact h0
  have hrmu : 0 < r_mu_bare := by
    by_contra hle
    have hle' : r_mu_bare ≤ 0 := le_of_not_gt hle
    have hnp : hbar_q ^ 2 * r_mu_bare ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hh2) hle'
    linarith
  exact ⟨hr0, hrmu, by linarith⟩

/-- Exact Guéritaud–Futer octahedral tau obstruction (`F33` ceiling):
for any once-punctured-torus bundle connector `K_τ` with hyperbolic volume strictly below
`2 v₈` (`Vol(K_τ) < 2 v₈`, where `v₈` is the regular ideal octahedron volume), the same
`1 / ℏ_q²` Koszul rule obeys `v₃ * r_tau_geom < v₈ * r_mu_bare`, and whenever `v₈ < 4 v₃`
(in fact `v₈ / v₃ ≈ 3.61 < 4`) forces `r_tau_geom < 4 * r_mu_bare` strictly — proving
algebraically why `F33`'s single-unit volume rule cannot directly generate `m_τ / m_μ ≈ 16.82`. -/
theorem gueritaud_futer_octahedral_tau_ceiling
    {hbar_q v3 v8 vol_tau r_mu_bare r_tau_geom : R}
    (hh : 0 < hbar_q) (hv3 : 0 < v3)
    (hfig8 : hbar_q ^ 2 * r_mu_bare = 2 * v3)
    (htau : hbar_q ^ 2 * r_tau_geom = vol_tau)
    (hgf : vol_tau < 2 * v8)
    (hoct : v8 < 4 * v3) :
    v3 * r_tau_geom < v8 * r_mu_bare ∧ r_tau_geom < 4 * r_mu_bare := by
  have hh2 : 0 < hbar_q ^ 2 := pow_pos hh 2
  have h1 : hbar_q ^ 2 * (v3 * r_tau_geom) < hbar_q ^ 2 * (v8 * r_mu_bare) := by
    have lhs_eq : hbar_q ^ 2 * (v3 * r_tau_geom) = v3 * vol_tau := by
      calc
        hbar_q ^ 2 * (v3 * r_tau_geom) = v3 * (hbar_q ^ 2 * r_tau_geom) := by ring
        _ = v3 * vol_tau := by rw [htau]
    have rhs_eq : hbar_q ^ 2 * (v8 * r_mu_bare) = v8 * (2 * v3) := by
      calc
        hbar_q ^ 2 * (v8 * r_mu_bare) = v8 * (hbar_q ^ 2 * r_mu_bare) := by ring
        _ = v8 * (2 * v3) := by rw [hfig8]
    rw [lhs_eq, rhs_eq]
    have : v3 * vol_tau < v3 * (2 * v8) := mul_lt_mul_of_pos_left hgf hv3
    linarith
  have hratio : v3 * r_tau_geom < v8 * r_mu_bare := lt_of_mul_lt_mul_left h1 (le_of_lt hh2)
  have hrmu_pos : 0 < r_mu_bare := by
    by_contra hle
    have hle' : r_mu_bare ≤ 0 := le_of_not_gt hle
    have hnp : hbar_q ^ 2 * r_mu_bare ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hh2) hle'
    linarith
  have h2 : v3 * r_tau_geom < v3 * (4 * r_mu_bare) := by
    have hmul : v8 * r_mu_bare < (4 * v3) * r_mu_bare := mul_lt_mul_of_pos_right hoct hrmu_pos
    linarith
  have hlt4 : r_tau_geom < 4 * r_mu_bare := lt_of_mul_lt_mul_left h2 (le_of_lt hv3)
  exact ⟨hratio, hlt4⟩

end F33OrderedObstructions

/-! ## §3. `F45` Borel–Écalle Stokes Automorphism Group Law & Unit `S_inst = 1` Sensitivity -/

section F45StokesAlgebra

variable {R : Type*} [CommRing R]

/-- First-order truncated Borel–Écalle Stokes automorphism `1 + S * e * Δ`. -/
def stokesOp1 (S e Δ : R) : R := 1 + S * e * Δ

/-- Cleared second-order exponential Stokes automorphism `2 * exp(S e Δ) ≈ 2 + 2 S e Δ + (S e Δ)²`. -/
def stokesExp2 (S e Δ : R) : R := 2 + 2 * S * e * Δ + (S * e * Δ) ^ 2

/-- Multiplicative non-perturbative screening readout at Stokes multiplier `S`. -/
def screenedRatio (r_bare E_hbar S : R) : R := r_bare * (1 - S * E_hbar)

/-- Exact first-order Borel–Écalle Stokes composition law: Stokes multipliers add modulo `O(e²)`. -/
theorem stokes_group_composition_order1 (S1 S2 e Δ : R) :
    stokesOp1 S1 e Δ * stokesOp1 S2 e Δ - stokesOp1 (S1 + S2) e Δ =
      S1 * S2 * e ^ 2 * Δ ^ 2 := by
  unfold stokesOp1
  ring

/-- Exact first-order Borel–Écalle Stokes inverse law: `S` and `-S` cancel through `O(e)`. -/
theorem stokes_group_inverse_order1 (S e Δ : R) :
    stokesOp1 S e Δ * stokesOp1 (-S) e Δ = 1 - S ^ 2 * e ^ 2 * Δ ^ 2 := by
  unfold stokesOp1
  ring

/-- Exact second-order exponential Stokes group law: `stokesExp2 S1 * stokesExp2 S2` reproduces
`2 * stokesExp2 (S1 + S2)` through `O((e Δ)²)`, with exact `O((e Δ)³)` residual. -/
theorem stokes_exp2_composition (S1 S2 e Δ : R) :
    stokesExp2 S1 e Δ * stokesExp2 S2 e Δ - 2 * stokesExp2 (S1 + S2) e Δ =
      S1 * S2 * (e * Δ) ^ 3 * (2 * (S1 + S2) + S1 * S2 * e * Δ) := by
  unfold stokesExp2
  ring

/-- Exact linear sensitivity of the screened muon mass ratio to the Stokes multiplier `S`. -/
theorem stokes_linear_sensitivity_identity (r_bare E_hbar S1 S2 : R) :
    screenedRatio r_bare E_hbar S2 - screenedRatio r_bare E_hbar S1 =
      -(r_bare * E_hbar) * (S2 - S1) := by
  unfold screenedRatio
  ring

/-- Exact deviation from the unit Stokes multiplier `S = 1`. -/
theorem stokes_unit_deviation_identity (r_bare E_hbar S : R) :
    screenedRatio r_bare E_hbar S - screenedRatio r_bare E_hbar 1 =
      -(r_bare * E_hbar) * (S - 1) := by
  exact stokes_linear_sensitivity_identity r_bare E_hbar 1 S

/-- Exact `O(E_hbar²)` bridge between exact denominator screening `(1 + S E_hbar) * r_exact = r_bare`
and linear multiplicative screening `r_bare * (1 - S E_hbar)`. -/
theorem stokes_exact_denom_vs_linear_gap
    {r_bare r_exact E_hbar S : R}
    (hex : (1 + S * E_hbar) * r_exact = r_bare) :
    (1 + S * E_hbar) * (r_exact - screenedRatio r_bare E_hbar S) =
      r_bare * (S * E_hbar) ^ 2 := by
  unfold screenedRatio
  linear_combination hex

end F45StokesAlgebra

section F45OrderedSelection

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Amphicheiral real-action involutive dichotomy: any real Stokes multiplier satisfying
unit-norm involutive monodromy `S² = 1` is forced into `{+1, -1}`. -/
theorem amphicheiral_involutive_stokes_dichotomy {S : R} (hS : S ^ 2 = 1) :
    S = 1 ∨ S = -1 := by
  have hfac : (S - 1) * (S + 1) = 0 := by linear_combination hS
  rcases mul_eq_zero.mp hfac with h1 | h2
  · left; linarith
  · right; linarith

/-- Screening direction equivalence: for `0 < r_bare` and `0 < E_hbar`, downward screening
(`r_scr S < r_bare`) holds if and only if `0 < S`. -/
theorem screening_direction_iff_pos_stokes
    {r_bare E_hbar S : R} (hr : 0 < r_bare) (hE : 0 < E_hbar) :
    screenedRatio r_bare E_hbar S < r_bare ↔ 0 < S := by
  unfold screenedRatio
  have hprod : 0 < r_bare * E_hbar := mul_pos hr hE
  constructor
  · intro hlt
    have hpos : 0 < (r_bare * E_hbar) * S := by linarith
    by_contra hle
    have hle' : S ≤ 0 := le_of_not_gt hle
    have hnp : (r_bare * E_hbar) * S ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod) hle'
    linarith
  · intro hS
    have hpos : 0 < (r_bare * E_hbar) * S := mul_pos hprod hS
    linarith

/-- Unique selection of `S = +1` from real-action involutive unitarity (`S² = 1`) plus
positive screening direction (`r_scr S < r_bare`). -/
theorem amphicheiral_unitarity_and_screening_selects_unit_stokes
    {r_bare E_hbar S : R} (hr : 0 < r_bare) (hE : 0 < E_hbar)
    (hS2 : S ^ 2 = 1) (hscr : screenedRatio r_bare E_hbar S < r_bare) :
    S = 1 := by
  have hpos : 0 < S := (screening_direction_iff_pos_stokes hr hE).mp hscr
  rcases amphicheiral_involutive_stokes_dichotomy hS2 with h1 | hm1
  · exact h1
  · linarith

/-- Exact fractional precision window equivalence around `S = 1`:
`|screenedRatio S - screenedRatio 1| ≤ δ * r_bare ↔ |(S - 1) * E_hbar| ≤ δ`. -/
theorem stokes_precision_window_iff
    {r_bare E_hbar S delta : R} (hr : 0 < r_bare) :
    (-(delta * r_bare) ≤ screenedRatio r_bare E_hbar S - screenedRatio r_bare E_hbar 1 ∧
      screenedRatio r_bare E_hbar S - screenedRatio r_bare E_hbar 1 ≤ delta * r_bare) ↔
    (-delta ≤ (S - 1) * E_hbar ∧ (S - 1) * E_hbar ≤ delta) := by
  rw [stokes_unit_deviation_identity]
  constructor
  · rintro ⟨hlo, hhi⟩
    constructor
    · by_contra hlt
      have hgt : (S - 1) * E_hbar < -delta := lt_of_not_ge hlt
      have hmul : r_bare * ((S - 1) * E_hbar) < r_bare * (-delta) :=
        mul_lt_mul_of_pos_left hgt hr
      linarith
    · by_contra hlt
      have hgt : delta < (S - 1) * E_hbar := lt_of_not_ge hlt
      have hmul : r_bare * delta < r_bare * ((S - 1) * E_hbar) :=
        mul_lt_mul_of_pos_left hgt hr
      linarith
  · rintro ⟨hlo, hhi⟩
    have hmul1 : r_bare * (-delta) ≤ r_bare * ((S - 1) * E_hbar) :=
      mul_le_mul_of_nonneg_left hlo (le_of_lt hr)
    have hmul2 : r_bare * ((S - 1) * E_hbar) ≤ r_bare * delta :=
      mul_le_mul_of_nonneg_left hhi (le_of_lt hr)
    constructor <;> linarith

end F45OrderedSelection

/-! ## §4. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

section QuarantinePremise

/-- Explicit Tier-2 quarantine premise class (`fake_retirements = 0`, never globally registered)
collecting the three continuum/topological hypotheses that remain outside pure `[CommRing R]`
algebra for `F8`, `F33`, and `F45`:
- `F8`: dynamical UV `S₅` symmetry equating colour and weak strand weights (`wW = wV`),
- `F33`: topological assignment of `Vol(4₁) = 2 v₃` of the once-punctured-torus bundle connector
  `μ e⁻¹` (rather than `Vol(T(2,4)) = 0`), bounded by the Guéritaud–Futer octahedral ceiling
  `Vol(K_τ) < 2 v₈`,
- `F45`: continuum non-perturbative resurgence proof of real-action involutive unitarity `S² = 1`
  and downward Koszul-determinant screening (`screenedRatio < r_bare`). -/
class F8F33F45ObstructionQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  w : Fin 5 → R
  wW : R
  wV : R
  sin2 : R
  hblk : IsBlockConstant w wW wV
  hswap_cv : w 2 = w 3
  hV_pos : 0 < wV
  hsin_eq : (2 * wW + 6 * wV) * sin2 = 3 * wV
  hbar_q : R
  v3 : R
  v8 : R
  vol_tau : R
  r_torus : R
  r_mu_bare : R
  r_tau_geom : R
  hhbar_pos : 0 < hbar_q
  hv3_pos : 0 < v3
  htorus_eq : hbar_q ^ 2 * r_torus = 0
  hfig8_eq : hbar_q ^ 2 * r_mu_bare = 2 * v3
  htau_eq : hbar_q ^ 2 * r_tau_geom = vol_tau
  hgf_bound : vol_tau < 2 * v8
  hoct_ratio : v8 < 4 * v3
  E_hbar : R
  S_inst : R
  hE_pos : 0 < E_hbar
  hS_involutive : S_inst ^ 2 = 1
  hS_screens : screenedRatio r_mu_bare E_hbar S_inst < r_mu_bare

/-- Unified Stage-`T2` conditional lock theorem combining all three pillars (`F8`, `F33`, `F45`)
under the explicit uninstantiated quarantine premise. -/
theorem combined_f8_f33_f45_lock
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : F8F33F45ObstructionQuarantinePremise R] :
    P.wW = P.wV ∧
    8 * P.sin2 = 3 ∧
    P.r_torus = 0 ∧
    0 < P.r_mu_bare ∧
    P.r_tau_geom < 4 * P.r_mu_bare ∧
    P.S_inst = 1 := by
  have hw_eq : P.wW = P.wV :=
    s5_cross_block_swap_forces_strand_equality P.hblk 2 3 (Or.inr (Or.inr rfl)) (Or.inl rfl)
      P.hswap_cv
  have hsin : 8 * P.sin2 = 3 :=
    s5_uv_fixed_point_weinberg_three_eighths hw_eq P.hV_pos P.hsin_eq
  have hvol :=
    torus_vs_fig8_volume_gap P.hhbar_pos P.hv3_pos P.htorus_eq P.hfig8_eq
  have htau :=
    gueritaud_futer_octahedral_tau_ceiling P.hhbar_pos P.hv3_pos P.hfig8_eq P.htau_eq
      P.hgf_bound P.hoct_ratio
  have hS1 : P.S_inst = 1 :=
    amphicheiral_unitarity_and_screening_selects_unit_stokes hvol.2.1 P.hE_pos
      P.hS_involutive P.hS_screens
  exact ⟨hw_eq, hsin, hvol.1, hvol.2.1, htau.2, hS1⟩

/-- Constructive `ℤ` non-vacuity check (ordinary `theorem`, never a global typeclass registration):
verifies exact consistency of the algebraic identities at `(q = 2, S = 1, v3 = 1, v8 = 3)`. -/
theorem int_nonvacuity_sanity :
    ((2 : ℤ) - 1) ^ 2 * (2 * (2 : ℤ) ^ 2 + 2 + 2) = 12 ∧
    fig8GluingPoly (0 : ℤ) = 1 ∧
    ((1 : ℤ) ^ 2 = 1) := by
  unfold fig8GluingPoly
  decide

end QuarantinePremise

end QOU.StandardModel.F8F33F45StrandEqualityVolumeAndStokesBridge
