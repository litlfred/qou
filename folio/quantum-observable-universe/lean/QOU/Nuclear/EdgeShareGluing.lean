import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Real.Irrational
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.Algebra.Polynomial
import QOU.Nuclear.EdgeLinkClosureShare

/-!
# The TF edge rule: what gluing derives, and why the dihedral-angle fraction is no trace value

Issue qou#12781, follow-up to qou#12610 / PR 12667. Audit
`docs/audits/2026-12-07-tf-edge-share-gluing.md`.

`EdgeShareLogAffineInClosure L a b` (reading TF) says the log edge share is affine in a closed
fraction `φ`. The probe of PR 12667 takes `φ` to be the **dihedral-angle** fraction
`φ(t, o) = (t·θ_tet + o·θ_oct) / 2π` of an FCC edge with `t` tetrahedra and `o` octahedra present.
This file proves three things, all exact, with no measured value anywhere.

1. **Gluing (§1).** If the edge weight is multiplicative over the cells around the edge (the
   Turaev–Viro gluing rule), the log share is affine in the cell *counts*,
   `L t o = a + t·x + o·y`, and closing the link fixes only `2x + 2y = b − a`. The closed
   fraction is then the count fraction `(t + o)/4` exactly when `2x = 2y`
   (`countForm_iff`), and in that case the rule is an instance of the class
   (`gluing_eq_affine_count`). Gluing derives the affine form; it does not fix the split between
   cell types.
2. **Irrationality (§2).** `arccos (1/3) / π` is irrational (`irrational_arccos_third_div_pi`),
   by the Chebyshev argument: `3ⁿ cos(nθ)` is an integer prime to 3. Hence the angle fraction is
   irrational on every partly closed class `t ≠ o` (`angleFraction_irrational`): t1o0, t2o0, t2o1.
3. **No-go (§3).** A function `t ↦ t^c · g t` with `g` continuous and nonzero at `0⁺` agrees with
   a rational function on `(0, ∞)` only if `c` is an integer (`exponent_int_of_eq_ratio`). So a
   share `A^(1−φ) B^φ` whose endpoints have different orders `α ≠ β` at `q = 0` is a rational
   function of `q^(1/N)` for no `N` when `φ` is irrational (`no_rational_share`). Hecke/Markov
   trace values with a rational trace parameter are rational functions of `q` (or of `q^(1/2)`),
   so the angle-fraction TF rule is no trace value, for each of the corpus's closed endpoints
   `1/2`, `1/[2]_q` and the bar average (orders `0`, `1`, `−1`, against `3` for `z_D`).

4. **Branch points (§4).** Even with the rational count fraction `k/4`, the closed endpoint
   `1/2` gives no rational function of any `q^(1/N)` (`tf_count_half_not_rational`): the ratio
   `z_D/(1/2) = 2q³/(q² + 1)` is not a monomial, and its `k/4`-th power branches at `q² = −1`
   (root multiplicities over `ℂ`, `4 ∤ 4 − k`).

What is left standing: the count form with equal cell factors and the mirror endpoint `1/[2]_q`,
where `z_D/(1/[2]_q) = q²` is a monomial. It reads `s = q^(2 − k/2)/[2]_q`, `k = t + o`, a
half-integer power of `q` per closed cell, and is a rational function of `q^(1/2)`
(`tf_count_mirror_rational`). Whether the Hecke/Markov structure singles out equal cell factors
is not proved here. The bridge "a trace value is a rational function of `q` or `q^(1/2)`" is the
standard fact that the Ocneanu trace of a Hecke algebra element over `ℤ[q^(±1)]` with a rational
trace parameter lies in `ℚ(q)`; it is used in prose only, the theorems are stated about rational
functions.
-/

namespace QOU.Nuclear.EdgeShareGluing

open QOU.Nuclear.EdgeLinkClosureShare

/-! ## §1 Gluing: multiplicative cell factors give the affine form in the cell counts -/

section Gluing

variable {K : Type*} [CommRing K]

/-- Gluing hypothesis, log form: the log edge share of an edge with `t` tetrahedra and `o`
octahedra present is the open value `a` plus one log factor `x` per tetrahedron and `y` per
octahedron. This is what a multiplicative (Turaev–Viro-type) gluing of cell weights gives. -/
structure CellGluing (L : ℕ → ℕ → K) (a x y : K) : Prop where
  log_additive : ∀ t o : ℕ, L t o = a + t * x + o * y

variable {L : ℕ → ℕ → K} {a x y : K}

/-- The closed link of an FCC edge has two tetrahedra and two octahedra: closing it fixes the
sum `2x + 2y` only. -/
theorem closed_value (h : CellGluing L a x y) : L 2 2 = a + (2 * x + 2 * y) := by
  rw [h.log_additive]; push_cast; ring

/-- Gluing gives the count fraction `k/4` (division-free: `4 (L − a) = k (L₂₂ − a)`) on every
class exactly when the tetrahedral and octahedral factors agree up to 2-torsion. -/
theorem countForm_iff (h : CellGluing L a x y) :
    (∀ t o : ℕ, 4 * (L t o - a) = ((t : K) + o) * (L 2 2 - a)) ↔ 2 * x = 2 * y := by
  constructor
  · intro hc
    have h10 := hc 1 0
    rw [h.log_additive, h.log_additive] at h10
    push_cast at h10
    linear_combination h10
  · intro hxy t o
    rw [h.log_additive, h.log_additive]
    push_cast
    linear_combination ((t : K) - o) * hxy

/-- With `4` invertible and equal cell factors, the glued rule is the affine rule of
`EdgeShareLogAffineInClosure` evaluated at the count fraction `(t + o)/4`. -/
theorem gluing_eq_affine_count [Invertible (4 : K)] (h : CellGluing L a x y) (hxy : x = y)
    (t o : ℕ) : L t o = a + (((t : K) + o) * ⅟(4 : K)) * (L 2 2 - a) := by
  have h4 : (4 : K) * ⅟(4 : K) = 1 := mul_invOf_self _
  rw [h.log_additive, h.log_additive, hxy]
  push_cast
  linear_combination (-((t : K) + o) * y) * h4

/-- **The count-threshold rule L1 (`OneCellEdgeShareRule`) is not glued.** A rule that gives the
same log share to `t = 0` and `t = 1` tetrahedra, for some fixed octahedron count, but a
different one to `t = 2`, has no multiplicative cell factors: from `L 0 o = L 1 o` gluing
forces `x = 0`, hence `L 2 o = L 0 o`. -/
theorem threshold_not_glued (h : CellGluing L a x y) (o : ℕ) (h01 : L 0 o = L 1 o) :
    L 2 o = L 0 o := by
  rw [h.log_additive, h.log_additive] at h01 ⊢
  push_cast at h01 ⊢
  linear_combination -2 * h01

/-- The affine rule itself is an instance of the class: the class constrains only the
reading of `φ`, which §2–§3 test. -/
instance affine_instance (a b : K) [LinearOrder K] [IsStrictOrderedRing K] :
    EdgeShareLogAffineInClosure (fun φ : K => a + φ * (b - a)) a b :=
  ⟨fun _ => rfl⟩

end Gluing

/-! ## §2 The tetrahedral dihedral angle is an irrational multiple of `π` -/

section Irrational

open Real

/-- `u n = 3ⁿ cos (n θ)` for `cos θ = 1/3`, as an integer sequence:
`u (n+2) = 2 u (n+1) − 9 u n`. -/
def u : ℕ → ℤ
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * u (n + 1) - 9 * u n

theorem u_cos {θ : ℝ} (hθ : cos θ = 1 / 3) (n : ℕ) :
    (3 : ℝ) ^ n * cos (n * θ) = u n ∧ (3 : ℝ) ^ (n + 1) * cos ((n + 1 : ℕ) * θ) = u (n + 1) := by
  induction n with
  | zero => simp [u, hθ]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have hrec : cos (((n + 2 : ℕ) : ℝ) * θ) =
        2 * cos θ * cos (((n + 1 : ℕ) : ℝ) * θ) - cos ((n : ℝ) * θ) := by
      have e1 : ((n + 2 : ℕ) : ℝ) * θ = ((n + 1 : ℕ) : ℝ) * θ + θ := by push_cast; ring
      have e2 : (n : ℝ) * θ = ((n + 1 : ℕ) : ℝ) * θ - θ := by push_cast; ring
      rw [e1, e2, cos_add, cos_sub]; ring
    show (3 : ℝ) ^ (n + 2) * cos (((n + 2 : ℕ) : ℝ) * θ) = u (n + 2)
    rw [hrec, hθ]
    simp only [u, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]
    linear_combination 2 * ih.2 - 9 * ih.1

theorem u_ne_zero_mod_three (n : ℕ) : (u n : ZMod 3) ≠ 0 ∧ (u (n + 1) : ZMod 3) ≠ 0 := by
  induction n with
  | zero => simp [u]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    show ((2 * u (n + 1) - 9 * u n : ℤ) : ZMod 3) ≠ 0
    push_cast
    have h9 : (9 : ZMod 3) = 0 := by decide
    rw [h9, zero_mul, sub_zero]
    have key : ∀ z : ZMod 3, z ≠ 0 → 2 * z ≠ 0 := by decide
    exact key _ ih.2

/-- The dihedral angle `arccos (1/3)` of the regular tetrahedron is not a rational multiple of
`π`. -/
theorem irrational_arccos_third_div_pi : Irrational (arccos (1 / 3) / π) := by
  rintro ⟨r, hr⟩
  set θ := arccos (1 / 3) with hθdef
  have hcos : cos θ = 1 / 3 := cos_arccos (by norm_num) (by norm_num)
  have hden : (r.den : ℝ) ≠ 0 := by exact_mod_cast r.den_nz
  have hmul : (r.den : ℝ) * θ = (r.num : ℝ) * π := by
    have : (r : ℝ) = r.num / r.den := by exact_mod_cast (Rat.num_div_den r).symm
    have hπ : π ≠ 0 := pi_ne_zero
    field_simp at hr
    rw [this] at hr
    field_simp at hr
    linarith
  have hsin : sin ((r.den : ℝ) * θ) = 0 := by rw [hmul]; exact sin_int_mul_pi _
  have hsq : cos ((r.den : ℝ) * θ) ^ 2 = 1 := by nlinarith [sin_sq_add_cos_sq ((r.den : ℝ) * θ)]
  have hu := (u_cos hcos r.den).1
  have hint : (u r.den : ℝ) ^ 2 = (9 : ℝ) ^ r.den := by
    rw [← hu, mul_pow, hsq, mul_one, ← pow_mul, show (9 : ℝ) = 3 ^ 2 by norm_num, ← pow_mul, mul_comm]
  have hintZ : (u r.den) ^ 2 = (9 : ℤ) ^ r.den := by exact_mod_cast hint
  have hmod := congrArg (fun z : ℤ => (z : ZMod 3)) hintZ
  simp only [Int.cast_pow] at hmod
  have h9 : ((9 : ℤ) : ZMod 3) = 0 := by decide
  rw [h9, zero_pow r.den_nz] at hmod
  have key : ∀ z : ZMod 3, z ^ 2 = 0 → z = 0 := by decide
  exact (u_ne_zero_mod_three r.den).1 (key _ hmod)

/-- The dihedral-angle closed fraction of an FCC edge with `t` tetrahedra and `o` octahedra
(`θ_oct = π − θ_tet`). -/
noncomputable def angleFraction (t o : ℕ) : ℝ :=
  ((t : ℝ) * arccos (1 / 3) + (o : ℝ) * (π - arccos (1 / 3))) / (2 * π)

theorem angleFraction_eq (t o : ℕ) :
    angleFraction t o = ((o : ℚ) / 2 : ℚ) + (((t : ℚ) - o) / 2 : ℚ) * (arccos (1 / 3) / π) := by
  unfold angleFraction
  have hπ : π ≠ 0 := pi_ne_zero
  push_cast
  field_simp
  ring

/-- On every partly closed class with `t ≠ o` (t1o0, t2o0, t2o1) the angle fraction is
irrational. -/
theorem angleFraction_irrational {t o : ℕ} (hto : t ≠ o) : Irrational (angleFraction t o) := by
  rw [angleFraction_eq]
  have hq : (((t : ℚ) - o) / 2 : ℚ) ≠ 0 := by
    have : (t : ℚ) ≠ o := by exact_mod_cast hto
    intro h; apply this; linarith [h]
  exact (irrational_arccos_third_div_pi.ratCast_mul hq).ratCast_add _

end Irrational

/-! ## §3 No-go: an irrational closed fraction gives no rational function of `q^(1/N)` -/

section NoGo

open Filter Topology Polynomial

/-- Split off the power of `X` dividing a nonzero real polynomial. -/
theorem poly_split {P : ℝ[X]} (hP : P ≠ 0) :
    ∃ (a : ℕ) (P1 : ℝ[X]), P = X ^ a * P1 ∧ P1.eval 0 ≠ 0 := by
  obtain ⟨P1, hP1, hnd⟩ := P.exists_eq_pow_rootMultiplicity_mul_and_not_dvd hP 0
  refine ⟨_, P1, by simpa using hP1, ?_⟩
  intro h0
  apply hnd
  simpa [X_dvd_iff, coeff_zero_eq_eval_zero] using h0

/-- **Exponent integrality.** If `t^c · g t` agrees with a rational function `P/Q` on `(0, ∞)`,
where `g` is continuous within `(0, ∞)` at `0` with `g 0 ≠ 0`, then `c` is an integer. -/
theorem exponent_int_of_eq_ratio {c : ℝ} {g : ℝ → ℝ}
    (hg : ContinuousWithinAt g (Set.Ioi 0) 0) (hg0 : g 0 ≠ 0) {P Q : ℝ[X]} (hQ : Q ≠ 0)
    (h : ∀ t : ℝ, 0 < t → t ^ c * g t * Q.eval t = P.eval t) : ∃ k : ℤ, c = k := by
  obtain ⟨b, Q1, rfl, hQ1⟩ := poly_split hQ
  have hQ1c : Tendsto (fun t => Q1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (Q1.eval 0)) :=
    (Q1.continuous.tendsto 0).mono_left nhdsWithin_le_nhds
  have hH : Tendsto (fun t => g t * Q1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (g 0 * Q1.eval 0)) :=
    hg.tendsto.mul hQ1c
  have hH0 : g 0 * Q1.eval 0 ≠ 0 := mul_ne_zero hg0 hQ1
  have hpos : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
  have hP : P ≠ 0 := by
    rintro rfl
    obtain ⟨t, ht0, htne⟩ := (hpos.and (hH.eventually_ne hH0)).exists
    have h1 := h t ht0
    simp only [eval_zero, eval_mul, eval_pow, eval_X] at h1
    have h2 : t ^ c * t ^ b * (g t * Q1.eval t) = 0 := by rw [← h1]; ring
    rcases mul_eq_zero.mp h2 with h3 | h3
    · exact mul_ne_zero (Real.rpow_pos_of_pos ht0 c).ne' (pow_ne_zero _ ht0.ne') h3
    · exact htne h3
  obtain ⟨a, P1, rfl, hP1⟩ := poly_split hP
  have hP1T : Tendsto (fun t => P1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (P1.eval 0)) :=
    (P1.continuous.tendsto 0).mono_left nhdsWithin_le_nhds
  have key : ∀ t : ℝ, 0 < t →
      t ^ (c + b - a) * (g t * Q1.eval t) = P1.eval t := by
    intro t ht
    have h1 := h t ht
    simp only [eval_mul, eval_pow, eval_X] at h1
    have hd : t ^ (c + b - a) * t ^ a = t ^ c * t ^ b := by
      rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_add ht, ← Real.rpow_add ht]
      congr 1; ring
    apply mul_left_cancel₀ (pow_ne_zero a ht.ne')
    calc t ^ a * (t ^ (c + b - a) * (g t * Q1.eval t))
        = (t ^ (c + b - a) * t ^ a) * (g t * Q1.eval t) := by ring
      _ = t ^ c * g t * (t ^ b * Q1.eval t) := by rw [hd]; ring
      _ = t ^ a * P1.eval t := h1
  have rpow_tendsto : ∀ e : ℝ, 0 < e → Tendsto (fun t : ℝ => t ^ e) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    intro e he
    have h1 := (Real.continuousAt_rpow_const 0 e (Or.inr he.le)).tendsto
    rw [Real.zero_rpow he.ne'] at h1
    exact h1.mono_left nhdsWithin_le_nhds
  rcases lt_trichotomy (c + b - a) 0 with hneg | hzero | hposd
  · have h2 : Tendsto (fun t => t ^ (-(c + b - a)) * P1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
      simpa using (rpow_tendsto _ (by linarith)).mul hP1T
    have h3 : (fun t => g t * Q1.eval t) =ᶠ[𝓝[>] (0 : ℝ)]
        (fun t => t ^ (-(c + b - a)) * P1.eval t) := by
      filter_upwards [hpos] with t ht
      rw [← key t ht, ← mul_assoc, ← Real.rpow_add ht]; simp
    exact absurd (tendsto_nhds_unique hH (h2.congr' h3.symm)) hH0
  · exact ⟨(a : ℤ) - b, by push_cast; linarith⟩
  · have h2 : Tendsto (fun t => t ^ (c + b - a) * (g t * Q1.eval t)) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
      simpa using (rpow_tendsto _ hposd).mul hH
    have h3 : (fun t => t ^ (c + b - a) * (g t * Q1.eval t)) =ᶠ[𝓝[>] (0 : ℝ)]
        (fun t => P1.eval t) := by
      filter_upwards [hpos] with t ht using key t ht
    exact absurd (tendsto_nhds_unique (h2.congr' h3) hP1T).symm hP1

/-- **No-go for a geometric interpolation with an irrational fraction.** Let the open and closed
endpoints have orders `α ≠ β` at `q = 0` after the substitution `q = t^N`
(`A (t^N) = t^α · gA t`, `B (t^N) = t^β · gB t`, `gA`, `gB` positive and continuous at `0⁺`).
If `φ` is irrational, `A^(1−φ) B^φ` is not a rational function of `t = q^(1/N)`. -/
theorem no_rational_share {N : ℕ} {α β : ℤ} (hαβ : α ≠ β) {φ : ℝ} (hφ : Irrational φ)
    {A B gA gB : ℝ → ℝ}
    (hA : ∀ t : ℝ, 0 < t → A (t ^ N) = t ^ α * gA t)
    (hB : ∀ t : ℝ, 0 < t → B (t ^ N) = t ^ β * gB t)
    (hgA : ∀ t : ℝ, 0 < t → 0 < gA t) (hgB : ∀ t : ℝ, 0 < t → 0 < gB t)
    (hgA0 : 0 < gA 0) (hgB0 : 0 < gB 0)
    (cA : ContinuousWithinAt gA (Set.Ioi 0) 0) (cB : ContinuousWithinAt gB (Set.Ioi 0) 0) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ t : ℝ, 0 < t →
      A (t ^ N) ^ (1 - φ) * B (t ^ N) ^ φ * Q.eval t = P.eval t := by
  rintro ⟨P, Q, hQ, hPQ⟩
  have hg : ContinuousWithinAt (fun t => gA t ^ (1 - φ) * gB t ^ φ) (Set.Ioi 0) 0 :=
    (cA.rpow_const (Or.inl hgA0.ne')).mul (cB.rpow_const (Or.inl hgB0.ne'))
  have hg0 : gA 0 ^ (1 - φ) * gB 0 ^ φ ≠ 0 :=
    (mul_pos (Real.rpow_pos_of_pos hgA0 _) (Real.rpow_pos_of_pos hgB0 _)).ne'
  obtain ⟨k, hk⟩ := exponent_int_of_eq_ratio (c := α * (1 - φ) + β * φ) hg hg0 hQ (by
    intro t ht
    rw [← hPQ t ht, hA t ht, hB t ht, ← Real.rpow_intCast, ← Real.rpow_intCast,
      Real.mul_rpow (Real.rpow_pos_of_pos ht _).le (hgA t ht).le,
      Real.mul_rpow (Real.rpow_pos_of_pos ht _).le (hgB t ht).le,
      ← Real.rpow_mul ht.le, ← Real.rpow_mul ht.le, Real.rpow_add ht]
    ring)
  apply hφ
  refine ⟨((k - α : ℤ) : ℚ) / ((β - α : ℤ) : ℚ), ?_⟩
  have hne : ((β : ℝ) - α) ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hαβ.symm)
  push_cast
  rw [div_eq_iff hne]
  linear_combination -hk

/-! ### The corpus's endpoints -/

/-- The open-link share `z_D = q²/[2]_q = q³/(q² + 1)` (PR 12417). -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- The mirror endpoint `1/[2]_q = q/(q² + 1)` (PR 12776). -/
noncomputable def invQ2 (q : ℝ) : ℝ := q / (q ^ 2 + 1)

/-- The bar average `(z_D + z̄_D)/2 = (q⁴ + 1)/(2q(q² + 1))`. -/
noncomputable def barMean (q : ℝ) : ℝ := (q ^ 4 + 1) / (2 * q * (q ^ 2 + 1))

/-- **The production bulk share `1/2` versus the mirror endpoint.** For `q > 0`, `q ≠ 1`,
`1/[2]_q = q/(q² + 1) < 1/2`; equality only at the classical point `q = 1`. So under gluing with
the mirror endpoint the bulk share is strictly below the production value `1/2` of
`BondShareIsContactCount`. -/
theorem invQ2_lt_half {q : ℝ} (hq : 0 < q) (hq1 : q ≠ 1) : invQ2 q < 1 / 2 := by
  unfold invQ2
  rw [div_lt_iff₀ (by positivity)]
  have : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
    positivity
  nlinarith

theorem invQ2_one : invQ2 1 = 1 / 2 := by norm_num [invQ2]

theorem zD_factor (N : ℕ) {t : ℝ} (ht : 0 < t) :
    zD (t ^ N) = t ^ ((3 * N : ℕ) : ℤ) * (1 / ((t ^ N) ^ 2 + 1)) := by
  unfold zD; rw [zpow_natCast, pow_mul']; field_simp

theorem invQ2_factor (N : ℕ) {t : ℝ} (ht : 0 < t) :
    invQ2 (t ^ N) = t ^ ((N : ℕ) : ℤ) * (1 / ((t ^ N) ^ 2 + 1)) := by
  unfold invQ2; rw [zpow_natCast]; field_simp

theorem barMean_factor (N : ℕ) {t : ℝ} (ht : 0 < t) :
    barMean (t ^ N) = t ^ (-((N : ℕ) : ℤ)) * (((t ^ N) ^ 4 + 1) / (2 * ((t ^ N) ^ 2 + 1))) := by
  have htN : t ^ N ≠ 0 := pow_ne_zero _ ht.ne'
  unfold barMean; rw [zpow_neg, zpow_natCast]; field_simp

theorem cont_inv (N : ℕ) : ContinuousWithinAt (fun t : ℝ => 1 / ((t ^ N) ^ 2 + 1)) (Set.Ioi 0) 0 :=
  (Continuous.div continuous_const (by fun_prop) (fun t => by positivity)).continuousWithinAt

/-- **The angle-fraction TF rule is no rational function of `q^(1/N)`**, for each of the three
closed endpoints the corpus has used: `1/2` (PR 12667), `1/[2]_q` (mirror, PR 12776) and the bar
average. Here `t ≠ o` is every partly closed FCC edge class (t1o0, t2o0, t2o1). -/
theorem tf_angle_not_rational {t o : ℕ} (hto : t ≠ o) {N : ℕ} (hN : 0 < N) :
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * (fun _ : ℝ => (1 / 2 : ℝ)) (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) ∧
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * invQ2 (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) ∧
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * barMean (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) := by
  have hφ := angleFraction_irrational hto
  have hN' : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
  have hbm : ∀ x : ℝ, 0 < (x ^ 4 + 1) / (2 * (x ^ 2 + 1)) := fun x => by positivity
  refine ⟨?_, ?_, ?_⟩
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := 0) (B := fun _ => 1 / 2) ?_ hφ
      (fun s hs => zD_factor N hs) (gB := fun _ => 1 / 2) (fun s _ => by simp)
      (fun s _ => by positivity) (fun _ _ => by norm_num) (by positivity) (by norm_num)
      (cont_inv N) continuousWithinAt_const
    push_cast; omega
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := ((N : ℕ) : ℤ)) ?_ hφ
      (fun s hs => zD_factor N hs) (fun s hs => invQ2_factor N hs)
      (fun s _ => by positivity) (fun s _ => by positivity) (by positivity) (by positivity)
      (cont_inv N) (cont_inv N)
    push_cast; omega
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := -((N : ℕ) : ℤ)) ?_ hφ
      (fun s hs => zD_factor N hs) (fun s hs => barMean_factor N hs)
      (fun s _ => by positivity) (fun s _ => hbm _) (by positivity) (hbm _)
      (cont_inv N)
      ((Continuous.div (by fun_prop) (by fun_prop) (fun t => by positivity)).continuousWithinAt)
    push_cast; omega

/-- **A Markov power with irrational exponent is no trace value**: for irrational `r`,
`z_D^r` is a rational function of `q^(1/N)` for no `N ≥ 1`. With `r = √2` this applies to the
alternative bulk share `BulkShareIsMarkovPowerSqrtTwo` (`QOU/Core/BulkShareUnknownMechanism.lean`). -/
theorem markovPower_not_rational {r : ℝ} (hr : Irrational r) {N : ℕ} (hN : 0 < N) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s → zD (s ^ N) ^ r * Q.eval s = P.eval s := by
  rintro ⟨P, Q, hQ, hPQ⟩
  have h := no_rational_share (N := N) (α := 0) (β := ((3 * N : ℕ) : ℤ)) (φ := r)
    (by push_cast; omega) hr (A := fun _ => 1) (gA := fun _ => 1) (B := zD)
    (gB := fun t => 1 / ((t ^ N) ^ 2 + 1)) (fun _ _ => by simp) (fun s hs => zD_factor N hs)
    (fun _ _ => one_pos) (fun s _ => by positivity) one_pos (by positivity)
    continuousWithinAt_const (cont_inv N)
  exact h ⟨P, Q, hQ, fun s hs => by simpa using hPQ s hs⟩

theorem markovPower_sqrtTwo_not_rational {N : ℕ} (hN : 0 < N) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ Real.sqrt 2 * Q.eval s = P.eval s :=
  markovPower_not_rational irrational_sqrt_two hN

end NoGo

/-! ## §4 Branch points: with the endpoint `1/2` even the count form is no trace value

`z_D / (1/2) = 2q³/(q² + 1)` is not a monomial, so a fractional power of it carries a fractional
power of `q² + 1`, which branches at the roots of `q² + 1`. Over `ℂ` the root multiplicity at a
simple root of `X^(2N) + 1` detects this: `4 ∤ 4 − k` for `k = 1, 2, 3`. By contrast
`z_D / (1/[2]_q) = q²` is a monomial, which is why the mirror endpoint survives. -/

section Branch

open Polynomial

theorem rootMultiplicity_pow' {k : Type*} [Field k] {p : k[X]} (hp : p ≠ 0) (x : k) (n : ℕ) :
    (p ^ n).rootMultiplicity x = n * p.rootMultiplicity x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ hp) hp), ih]; ring

/-- **Multiplicity core.** If `P^m F^e G = Q^m H` with `F` having a simple root `ζ` at which
`G` and `H` do not vanish, then `m ∣ e`. -/
theorem dvd_of_pow_eq {k : Type*} [Field k] {P Q F G H : k[X]} {ζ : k} {m e : ℕ}
    (hP : P ≠ 0) (hQ : Q ≠ 0) (hF : F ≠ 0) (hG : G ≠ 0)
    (hFζ : F.rootMultiplicity ζ = 1) (hGζ : ¬ G.IsRoot ζ) (hHζ : ¬ H.IsRoot ζ)
    (h : P ^ m * F ^ e * G = Q ^ m * H) : m ∣ e := by
  have hL : P ^ m * F ^ e * G ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero _ hP) (pow_ne_zero _ hF)) hG
  have h1 := congrArg (rootMultiplicity ζ) h
  rw [rootMultiplicity_mul hL, rootMultiplicity_mul (left_ne_zero_of_mul hL),
    rootMultiplicity_mul (h ▸ hL), rootMultiplicity_pow' hP, rootMultiplicity_pow' hF,
    rootMultiplicity_pow' hQ, hFζ, rootMultiplicity_eq_zero hGζ,
    rootMultiplicity_eq_zero hHζ] at h1
  have : e = m * rootMultiplicity ζ Q - m * rootMultiplicity ζ P := by omega
  rw [this]
  exact Nat.dvd_sub (dvd_mul_right _ _) (dvd_mul_right _ _)

/-- `X^n + 1` (`n ≥ 1`) has a nonzero simple complex root. -/
theorem exists_simple_root (n : ℕ) (hn : 0 < n) :
    ∃ ζ : ℂ, ζ ≠ 0 ∧ ((X : ℂ[X]) ^ n + 1).rootMultiplicity ζ = 1 := by
  have hdeg : ((X : ℂ[X]) ^ n + 1).natDegree = n := by
    rw [natDegree_add_eq_left_of_natDegree_lt] <;> simp [hn]
  have hne : ((X : ℂ[X]) ^ n + 1) ≠ 0 := by
    intro h; rw [h, natDegree_zero] at hdeg; omega
  obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root ((X : ℂ[X]) ^ n + 1)
    (by rw [degree_eq_natDegree hne, hdeg]; exact_mod_cast hn.ne')
  have hζ0 : ζ ≠ 0 := by rintro rfl; simp [zero_pow hn.ne'] at hζ
  refine ⟨ζ, hζ0, le_antisymm ?_ ((rootMultiplicity_pos hne).mpr hζ)⟩
  by_contra hlt
  have h2 := ((one_lt_rootMultiplicity_iff_isRoot (t := ζ) hne).mp (by omega)).2
  have hd : (derivative ((X : ℂ[X]) ^ n + 1)).eval ζ = (n : ℂ) * ζ ^ (n - 1) := by
    simp [derivative_X_pow]
  rw [IsRoot, hd] at h2
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact hn.ne' (by exact_mod_cast h3)
  · exact hζ0 (pow_eq_zero h3)

/-- Agreement on `(0, ∞)` is a polynomial identity. -/
theorem poly_eq_of_pos {p q : ℝ[X]} (h : ∀ t : ℝ, 0 < t → p.eval t = q.eval t) : p = q :=
  eq_of_infinite_eval_eq p q ((Set.Ioi_infinite (0 : ℝ)).mono fun t ht => h t ht)

/-- **The count-form TF rule with the closed endpoint `1/2` is no rational function of
`q^(1/N)`** for `k = 1, 2, 3` closed cells of the four. -/
theorem tf_count_half_not_rational {N : ℕ} (hN : 0 < N) {k : ℕ} (hk1 : 1 ≤ k) (hk3 : k ≤ 3) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - (k : ℝ) / 4) * (1 / 2 : ℝ) ^ ((k : ℝ) / 4) * Q.eval s = P.eval s := by
  rintro ⟨P, Q, hQ, hPQ⟩
  -- fourth powers: P⁴ · 2^k · (X^(2N)+1)^(4−k) = X^(3N(4−k)) · Q⁴ on (0, ∞)
  have hid : P ^ 4 * (X ^ (2 * N) + 1) ^ (4 - k) * C ((2 : ℝ) ^ k) =
      Q ^ 4 * X ^ (3 * N * (4 - k)) := by
    apply poly_eq_of_pos
    intro t ht
    have h := hPQ t ht
    have hz : 0 ≤ zD (t ^ N) := by unfold zD; positivity
    have e1 : (zD (t ^ N) ^ (1 - (k : ℝ) / 4)) ^ (4 : ℕ) = zD (t ^ N) ^ (4 - k) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hz, ← Real.rpow_natCast (zD (t ^ N)) (4 - k)]
      congr 1; push_cast [Nat.cast_sub (by omega : k ≤ 4)]; try ring
    have e2 : ((1 / 2 : ℝ) ^ ((k : ℝ) / 4)) ^ (4 : ℕ) = (1 / 2 : ℝ) ^ k := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_natCast (1 / 2 : ℝ) k]
      congr 1; push_cast; ring
    have h4 : (zD (t ^ N) ^ (1 - (k : ℝ) / 4) * (1 / 2 : ℝ) ^ ((k : ℝ) / 4)) ^ 4 =
        zD (t ^ N) ^ (4 - k) * (1 / 2 : ℝ) ^ k := by
      rw [mul_pow, e1, e2]
    have hP4 : P.eval t ^ 4 = zD (t ^ N) ^ (4 - k) * (1 / 2 : ℝ) ^ k * Q.eval t ^ 4 := by
      rw [← h, mul_pow, h4]
    simp only [eval_mul, eval_pow, eval_add, eval_X, eval_one, eval_C]
    rw [hP4]
    unfold zD
    have hd : (t ^ N) ^ 2 + 1 ≠ 0 := by positivity
    rw [div_pow, ← pow_mul, ← pow_mul, show 2 * N = N * 2 by ring]
    field_simp
    have h2k : (1 / 2 : ℝ) ^ k * 2 ^ k = 1 := by rw [← mul_pow]; norm_num
    linear_combination (t ^ (N * (4 - k) * 3) * eval t Q ^ 4 * (1 + t ^ (N * 2)) ^ (4 - k)) * h2k
  have hP : P ≠ 0 := by
    rintro rfl
    have h0 : Q ^ 4 * X ^ (3 * N * (4 - k)) = 0 := by rw [← hid]; simp
    rcases mul_eq_zero.mp h0 with h | h
    · exact hQ (pow_eq_zero h)
    · exact X_ne_zero (pow_eq_zero h)
  -- map to ℂ and compare root multiplicities at a simple root of X^(2N) + 1
  obtain ⟨ζ, hζ0, hζ⟩ := exists_simple_root (2 * N) (by omega)
  have hidC := congrArg (Polynomial.map (algebraMap ℝ ℂ)) hid
  simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_add, Polynomial.map_X,
    Polynomial.map_one, Polynomial.map_C] at hidC
  have hF : ((X : ℂ[X]) ^ (2 * N) + 1) ≠ 0 := by
    intro h; rw [h] at hζ; simp at hζ
  have hdvd := dvd_of_pow_eq (P := P.map (algebraMap ℝ ℂ)) (Q := Q.map (algebraMap ℝ ℂ))
    (ζ := ζ) (e := 4 - k)
    ((Polynomial.map_ne_zero_iff (algebraMap ℝ ℂ).injective).mpr hP)
    ((Polynomial.map_ne_zero_iff (algebraMap ℝ ℂ).injective).mpr hQ) hF
    (by simp) hζ (by simp) (by simp [hζ0]) hidC
  omega

/-- **The survivor.** With the mirror endpoint `1/[2]_q`, the count-form rule is a rational
function of `q^(1/2)`: at `q = t²`, `z_D^(1 − k/4) · (1/[2]_q)^(k/4) = t^(6 − k)/(t⁴ + 1)`,
i.e. `s = q^(2 − k/2)/[2]_q`. -/
theorem tf_count_mirror_rational {k : ℕ} (hk : k ≤ 4) {t : ℝ} (ht : 0 < t) :
    zD (t ^ 2) ^ (1 - (k : ℝ) / 4) * invQ2 (t ^ 2) ^ ((k : ℝ) / 4) =
      t ^ (6 - k) / ((t ^ 2) ^ 2 + 1) := by
  have hc : 0 < (t ^ 2) ^ 2 + 1 := by positivity
  unfold zD invQ2
  rw [Real.div_rpow (by positivity) hc.le, Real.div_rpow (by positivity) hc.le]
  have hsplit : ((t ^ 2) ^ 2 + 1) ^ (1 - (k : ℝ) / 4) * ((t ^ 2) ^ 2 + 1) ^ ((k : ℝ) / 4) =
      (t ^ 2) ^ 2 + 1 := by
    rw [← Real.rpow_add hc]; simp
  generalize (t ^ 2) ^ 2 + 1 = c at hsplit ⊢
  rw [div_mul_div_comm, hsplit]
  congr 1
  rw [← pow_mul, ← Real.rpow_natCast t (2 * 3), ← Real.rpow_natCast t 2,
    ← Real.rpow_mul ht.le, ← Real.rpow_mul ht.le, ← Real.rpow_add ht,
    ← Real.rpow_natCast t (6 - k)]
  congr 1
  push_cast [Nat.cast_sub (by omega : k ≤ 6)]; ring

end Branch

end QOU.Nuclear.EdgeShareGluing
