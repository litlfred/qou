import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.SummableDbl

/-!
# Uniform asymptotics of the infinite product: `qPochInf_half`

A step of `QPochAsymptotics`.

Archimedean step: T3 qPochInf_half
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

/-- The logarithm of `(x e^{-h/2}; e^{-h})_∞`. -/
theorem qPochInf_half {h x : ℂ} (hh : 0 < h.re) (hx : ‖x‖ ≤ 1) :
    ∃ L : ℂ, HasSum (fun m : ℕ => x ^ m / m * (2 * sinh (m * h / 2))⁻¹) L ∧
      qPochInf (x * exp (-(h / 2))) (exp (-h)) = exp (-L) := by
  have h2 := hasSum_geom_step hh x
  set y := x * exp (-(h / 2)) with hy
  set p := exp (-h) with hp
  have hy1 : ‖y‖ < 1 := norm_half_lt hh hx
  have hp1 : ‖p‖ < 1 := norm_exp_neg_lt hh
  have hyn : ∀ n : ℕ, ‖y * p ^ n‖ < 1 := fun n => by
    rw [norm_mul, norm_pow]
    exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hp1.le)).trans_lt hy1
  have hF := summable_dbl hy1 hp1
  have h1 : ∀ n : ℕ, HasSum (fun m : ℕ => (y * p ^ n) ^ m / (m : ℂ)) (-log (1 - y * p ^ n)) :=
    fun n => Complex.hasSum_taylorSeries_neg_log (hyn n)
  have hS := hF.hasSum
  have h3 := hS.prod_fiberwise h1
  have h4 : HasSum (fun m : ℕ => x ^ m / m * (2 * sinh (m * h / 2))⁻¹) (∑' a : ℕ × ℕ,
      (y * p ^ a.1) ^ a.2 / (a.2 : ℂ)) := by
    have := (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hS
    exact this.prod_fiberwise h2
  refine ⟨_, h4, ?_⟩
  have h5 := h3.neg.cexp
  unfold qPochInf
  rw [← h5.tprod_eq]
  refine tprod_congr fun n => ?_
  simp only [Function.comp, neg_neg]
  rw [Complex.exp_log]
  intro h0
  have := hyn n
  rw [← sub_eq_zero.1 h0] at this; simp at this

end MathlibExt.FigureEightGrowth
