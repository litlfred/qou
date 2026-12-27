import QOU.Transcendental.MathlibExt.Kesten.RegularRepresentation
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The reduced norm is the least norm of a completion

Let `j : A → B` be a *-homomorphism into a C*-algebra, such that the Haar state extends to
a continuous functional on `B`. Then `‖λ(a)‖ ≤ ‖j(a)‖`.

*Why.* Let `c = a* a` and `μ(m) = h(x* c^m x)`. By Cauchy and Schwarz `μ(m)² ≤ μ(0) μ(2m)`, so
`μ(1)^(2^k) μ(0) ≤ μ(0)^(2^k) μ(2^k)`. The functional on `B` gives `μ(m) ≤ K ‖j(c)‖^m` with `K`
independent of `m`. For `k → ∞` this leaves `μ(1) ≤ μ(0) ‖j(c)‖`, that is, `‖λ(a) x‖² ≤ ‖j(a)‖²
‖x‖²`.

Archimedean step: T3 norm_lam_le

-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.3
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- The regular norm is at most the norm of a completion to which the Haar state extends. -/
theorem norm_lam_le (V : G.GNS) {B : Type*} [CStarAlgebra B] (j : A →⋆ₐ[ℂ] B)
    (φ : B →L[ℂ] ℂ) (hφ : ∀ a, φ (j a) = G.haar a) (a : A) : ‖V.lam a‖ ≤ ‖j a‖ := by
  have hvec : ∀ x, ‖V.vec x‖ ^ 2 = G.nsq x := fun x => by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), V.inner_vec]; rfl
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun x => ?_
  refine V.dense.induction_on x (isClosed_le (by fun_prop) (by fun_prop)) fun y => ?_
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [V.lam_vec, mul_pow, hvec, hvec]
  rcases (G.nsq_nonneg y).eq_or_lt with h0 | h0
  · have hy : y = 0 := by
      by_contra hy
      exact (G.haar_pos y hy).ne h0
    simp [hy, nsq, re]
  set c := star a * a with hc
  have hsa : ∀ m : ℕ, star (c ^ m) = c ^ m := fun m => by rw [star_pow, hc, star_mul, star_star]
  let g : ℕ → ℝ := fun m => G.re y (c ^ m * y)
  have hg0 : g 0 = G.nsq y := by simp only [g, pow_zero, one_mul]; rfl
  have hg1 : g 1 = G.nsq (a * y) := by
    simp only [g, pow_one, hc, nsq, re, star_mul, mul_assoc]
  have hsq : ∀ m, g m ^ 2 ≤ G.nsq y * g (2 * m) := fun m => by
    refine (G.re_sq_le _ _).trans_eq ?_
    congr 1
    simp only [g, nsq, re, star_mul, hsa, two_mul, pow_add, mul_assoc]
  have hg : ∀ m, 0 ≤ g (2 * m) := fun m => by
    have : g (2 * m) = G.nsq (c ^ m * y) := by
      simp only [g, nsq, re, star_mul, hsa, two_mul, pow_add, mul_assoc]
    rw [this]; exact G.nsq_nonneg _
  have hpow : ∀ k : ℕ, g 1 ^ 2 ^ k * G.nsq y ≤ G.nsq y ^ 2 ^ k * g (2 ^ k) := by
    intro k
    induction k with
    | zero => simp [mul_comm]
    | succ k ih =>
      have h1 : 0 ≤ g 1 ^ 2 ^ k * G.nsq y := by
        rw [hg1]; exact mul_nonneg (pow_nonneg (G.nsq_nonneg _) _) h0.le
      have h2 := (pow_le_pow_left₀ h1 ih 2).trans_eq (mul_pow _ _ _)
      have h3 := h2.trans (mul_le_mul_of_nonneg_left (hsq (2 ^ k)) (by positivity))
      refine le_of_mul_le_mul_right ?_ h0
      calc _ = (g 1 ^ 2 ^ k * G.nsq y) ^ 2 := by ring
        _ ≤ _ := h3
        _ = _ := by rw [pow_succ' 2 k]; ring
  set M := ‖φ‖ * (‖star (j y)‖ * ‖j y‖)
  have hK : ∀ m : ℕ, 0 < m → g m ≤ ‖j c‖ ^ m * M := fun m hm => by
    have h1 : g m = (φ (star (j y) * (j c ^ m * j y))).re := by
      rw [← map_star, ← map_pow, ← map_mul, ← map_mul, hφ]; rfl
    rw [h1]
    refine (Complex.re_le_norm _).trans ((φ.le_opNorm _).trans ?_)
    calc _ ≤ ‖φ‖ * (‖star (j y)‖ * (‖j c‖ ^ m * ‖j y‖)) := by
          gcongr
          refine (norm_mul_le _ _).trans ?_
          gcongr
          refine (norm_mul_le _ _).trans ?_
          gcongr
          exact norm_pow_le' _ hm
      _ = _ := by ring
  have hjc : ‖j c‖ = ‖j a‖ ^ 2 := by
    rw [hc, map_mul, map_star, CStarRing.norm_star_mul_self, sq]
  rw [← hg1, ← hjc]
  by_contra hlt
  rw [not_le] at hlt
  have hb : 0 ≤ ‖j c‖ * G.nsq y := by positivity
  have hpos := hb.trans_lt hlt
  set r := ‖j c‖ * G.nsq y / g 1
  have hr : Filter.Tendsto (fun k : ℕ => r ^ 2 ^ k * M) Filter.atTop (nhds (0 * M)) :=
    ((tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) ((div_lt_one hpos).2 hlt)).comp
      (Nat.tendsto_pow_atTop_atTop_of_one_lt one_lt_two)).mul_const M
  rw [zero_mul] at hr
  refine absurd (ge_of_tendsto' hr fun k => ?_) (not_le.2 h0)
  have h1 := (hpow k).trans (mul_le_mul_of_nonneg_left (hK _ (by positivity)) (by positivity))
  rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ (by positivity), mul_pow]
  linarith

end MathlibExt.CompactQuantumGroup
