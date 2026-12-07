import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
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

What is left standing: the count form with equal cell factors. With the mirror endpoint
`1/[2]_q` it reads `s = q^(2 − k/2)/[2]_q`, `k = t + o`, a half-integer power of `q` per closed
cell. Whether the Hecke/Markov structure singles out equal cell factors is not proved here.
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

end QOU.Nuclear.EdgeShareGluing
