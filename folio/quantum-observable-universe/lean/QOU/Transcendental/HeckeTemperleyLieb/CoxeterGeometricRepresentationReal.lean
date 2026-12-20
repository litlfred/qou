import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.CoxeterGeometricGeneric

/-!
# The real form of the geometric representation of a Coxeter system

Lean for `prop:coxeter-geometric-representation-real-form` (bean qou-kc16; Humphreys,
*Reflection Groups and Coxeter Groups*, §5.3–5.4).

The construction is `QOU.Core.CoxeterGeometricGeneric` over any commutative ring, given form
coefficients with a Chebyshev periodicity certificate at each bond. This file supplies the
classical real coefficients `⟨αᵢ, αⱼ⟩ = −cos(π/mᵢⱼ)` (`−1` at `mᵢⱼ = ∞`): the certificate at a
bond `m ≥ 3` is the trigonometric solution `u(k) sin θ = u(0) sin θ cos kθ + (u(1) − u(0) cos θ)
sin kθ` of the recursion with trace `4cos²(π/m) − 2 = 2cos θ`, `θ = 2π/m`, which returns to
`u(0)` at `k = m`. This is the one archimedean step.

Archimedean step: T3 coxeter_geometric_representation_real
-/

namespace QOU.Core.CoxeterGeometricGeneric

/-- **The real geometric representation.** For every Coxeter system `(W, S)` with Coxeter
matrix `M` there are form coefficients over `ℝ` with `⟨αᵢ, αᵢ⟩ = 1`,
`⟨αᵢ, αⱼ⟩ = −cos(π/mᵢⱼ)` at a finite bond and `−1` at an infinite one, whose reflections
`fᵢ v = v − 2⟨αᵢ, v⟩ αᵢ` are `ℝ`-linear and satisfy every Coxeter relation, so `σᵢ ↦ fᵢ` is a
representation of `W` on `ℝ^{(S)}` (`geomRepG`, valued in additive endomorphisms, each a product
of the linear involutions `fᵢ`); and on each plane `ℝαᵢ ⊕ ℝαⱼ` with `mᵢⱼ < ∞` the form is positive
definite. -/
theorem coxeter_geometric_representation_real {B W : Type*} [DecidableEq B] [Group W]
    {M : CoxeterMatrix B}
    (cs : CoxeterSystem M W) :
    ∃ G : GeomCoeff M ℝ,
      (∀ i j, G.b i j = if i = j then 1 else if M i j = 0 then -1
        else -Real.cos (Real.pi / M i j)) ∧
      (∀ i, geomRepG G cs (cs.simple i) = reflEndG G i) ∧
      (∀ i (r : ℝ) v, reflEndG G i (r • v) = r • reflEndG G i v) ∧
      (∀ i, reflEndG G i * reflEndG G i = 1) ∧
      (∀ i j, (reflEndG G i * reflEndG G j) ^ M i j = 1) ∧
      (∀ i j, i ≠ j → M i j ≠ 0 → ∀ x y : ℝ, (x, y) ≠ (0, 0) →
        0 < x ^ 2 + 2 * G.b i j * x * y + y ^ 2) := by
  set b : B → B → ℝ := fun i j => if i = j then 1 else if M i j = 0 then -1
    else -Real.cos (Real.pi / M i j) with hb
  -- the cosine of `π/m` for a finite bond
  have hcos : ∀ m : ℕ, 2 ≤ m → 0 ≤ Real.cos (Real.pi / m) ∧ Real.cos (Real.pi / m) < 1 := by
    intro m hm
    have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
    have h1 : 0 < Real.pi / m := div_pos Real.pi_pos hm0
    have h2 : Real.pi / m ≤ Real.pi / 2 :=
      div_le_div_of_nonneg_left Real.pi_pos.le two_pos (by exact_mod_cast hm)
    refine ⟨Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos], h2⟩, ?_⟩
    have hs : 0 < Real.sin (Real.pi / m) :=
      Real.sin_pos_of_pos_of_lt_pi h1 (by linarith [Real.pi_pos])
    nlinarith [Real.sin_sq_add_cos_sq (Real.pi / m)]
  -- `|c| < 1` at a finite off-diagonal bond
  have habs : ∀ i j, i ≠ j → M i j ≠ 0 → b i j ^ 2 < 1 := by
    intro i j hij hm
    have h2 : 2 ≤ M i j := by have := M.off_diagonal i j hij; omega
    obtain ⟨h0, h1⟩ := hcos (M i j) h2
    simp only [hb, if_neg hij, if_neg hm]
    nlinarith
  have hcheb : ∀ θ a : ℝ, Real.cos (a + 2 * θ) = 2 * Real.cos θ * Real.cos (a + θ) - Real.cos a ∧
      Real.sin (a + 2 * θ) = 2 * Real.cos θ * Real.sin (a + θ) - Real.sin a := by
    intro θ a
    have e1 : a + 2 * θ = (a + θ) + θ := by ring
    have e2 : a = (a + θ) - θ := by ring
    constructor
    · conv_rhs => rw [e2]
      rw [e1, Real.cos_add, Real.cos_sub]; ring_nf
    · conv_rhs => rw [e2]
      rw [e1, Real.sin_add, Real.sin_sub]; ring_nf
  refine ⟨{
    b := b
    diag := fun i => by simp [hb]
    symm := fun i j => by
      simp only [hb]
      by_cases h : i = j
      · subst h; rfl
      · rw [if_neg h, if_neg (Ne.symm h), M.symmetric]
    of_two := fun i j hij hm => by
      simp only [hb, if_neg hij, hm]
      norm_num
    periodic := fun i j hij hm3 u hu => by
      have hm0 : M i j ≠ 0 := by omega
      have hmR : (0 : ℝ) < M i j := by exact_mod_cast (by omega : 0 < M i j)
      set θ := 2 * Real.pi / M i j with hθ
      have hT : 4 * b i j ^ 2 - 2 = 2 * Real.cos θ := by
        simp only [hb, if_neg hij, if_neg hm0]
        rw [hθ, show 2 * Real.pi / M i j = 2 * (Real.pi / M i j) by ring, Real.cos_two_mul]
        ring
      have hsin : Real.sin θ ≠ 0 := by
        apply (Real.sin_pos_of_pos_of_lt_pi (by positivity) _).ne'
        rw [hθ, div_lt_iff₀ hmR]
        have : (3 : ℝ) ≤ M i j := by exact_mod_cast hm3
        nlinarith [Real.pi_pos]
      have key : ∀ k : ℕ, u k * Real.sin θ = u 0 * Real.sin θ * Real.cos (k * θ) +
          (u 1 - u 0 * Real.cos θ) * Real.sin (k * θ) := by
        intro k
        induction k using Nat.strong_induction_on with
        | _ k ih =>
          match k with
          | 0 => simp
          | 1 => simp; ring
          | (k + 2) =>
            have h1 := ih (k + 1) (by omega)
            have h0 := ih k (by omega)
            obtain ⟨hc, hs⟩ := hcheb θ (k * θ)
            have ek : ((k + 2 : ℕ) : ℝ) * θ = k * θ + 2 * θ := by push_cast; ring
            have ek1 : ((k + 1 : ℕ) : ℝ) * θ = k * θ + θ := by push_cast; ring
            rw [ek1] at h1
            rw [ek, hc, hs, hu k, hT]
            linear_combination 2 * Real.cos θ * h1 - h0
      have hm := key (M i j)
      have e : ((M i j : ℕ) : ℝ) * θ = 2 * Real.pi := by rw [hθ]; field_simp
      rw [e, Real.cos_two_pi, Real.sin_two_pi] at hm
      exact mul_right_cancel₀ hsin (by linarith)
    regular := fun i j hij hm3 x hx => by
      have hlt := habs i j hij (by omega)
      have hpos : 0 < 2 - 2 * b i j ^ 2 := by linarith
      exact (mul_eq_zero.mp hx).resolve_left hpos.ne'
    two_regular := fun x hx => by linarith }, fun i j => rfl, geomRepG_simple _ cs,
    reflEndG_smul _, reflEndG_mul_self _, fun i j => reflEndG_isLiftable _ i j, ?_⟩
  intro i j hij hm x y hxy
  have hlt : b i j ^ 2 < 1 := habs i j hij hm
  show 0 < x ^ 2 + 2 * b i j * x * y + y ^ 2
  have hsq : x ^ 2 + 2 * b i j * x * y + y ^ 2 = (x + b i j * y) ^ 2 + (1 - b i j ^ 2) * y ^ 2 := by
    ring
  rw [hsq]
  by_cases hy : y = 0
  · have hx : x ≠ 0 := by rintro rfl; exact hxy (by rw [hy])
    subst hy; simp; positivity
  · have : 0 < (1 - b i j ^ 2) * y ^ 2 := mul_pos (by linarith) (by positivity)
    nlinarith [sq_nonneg (x + b i j * y)]

end QOU.Core.CoxeterGeometricGeneric
