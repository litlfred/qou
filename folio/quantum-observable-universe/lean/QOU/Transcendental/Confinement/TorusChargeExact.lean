import QOU.StandardModel.TorusChargeOrthogonal
import QOU.Transcendental.Confinement.TorusChargeMean

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The mean square of the plaquette charge without a weight, exactly

For any invariant mean on the links of `(ZMod L)⁴`, `L ≥ 2`, and any gauge group with a design,

  `⟨(Q + c)²⟩ = (2 / 3) L⁴ + c²`   (`mean_charge_sq_eq`).

So `Q` has mean `0` and variance `(2 / 3) L⁴`. The charge is a sum of `3 L⁴` terms. By
`TorusChargeOrthogonal`, each has mean `0`, different ones are orthogonal, and each has mean
square `2 / 9`. An invariant mean may be averaged over the moves of a link, so these finite
averages are its values.

Archimedean step: T3 `mean_charge_sq_eq`
-/

namespace QOU.Transcendental.Confinement.TorusChargeMean

open Finset UnitaryDesign
open QOU.StandardModel.TorusPlaquetteCharge
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] {t : Trace A}
  {ρ : G →* A} {ι : Type*} [Fintype ι] [Nonempty ι]
  [TopologicalSpace A] [IsTopologicalRing A] [ContinuousStar A] [ContinuousSMul ℂ A]

/-- A term of the charge, as a continuous function of the links. -/
noncomputable def termC (hτ : Continuous t.τ) (hρ' : Continuous ρ) (L : ℕ) (p : Site L × Fin 3) :
    C(Link L → G, ℝ) :=
  ⟨termAt t ρ p, continuous_const.mul (continuous_const.mul (Complex.continuous_re.comp (hτ.comp
    ((skewC t ρ hτ hρ' L (p.1, p.2, true)).continuous.mul
      (skewC t ρ hτ hρ' L (p.1, p.2, false)).continuous))))⟩

/-- `‖skew P'‖²` for the second plaquette of a term, as a continuous function of the links. -/
noncomputable def magC (hτ : Continuous t.τ) (hρ' : Continuous ρ) (L : ℕ) (p : Site L × Fin 3) :
    C(Link L → G, ℝ) :=
  ⟨fun U => t.hs (t.skew (ρ (pl U (p.1, p.2, false)))), by
    have h := (skewC t ρ hτ hρ' L (p.1, p.2, false)).continuous
    exact Complex.continuous_re.comp (hτ.comp ((continuous_star.comp h).mul h))⟩

/-- **The mean square of the charge about any constant, without a weight.** -/
theorem mean_charge_sq_eq (hτ : Continuous t.τ) (hρ' : Continuous ρ) {L : ℕ} [NeZero L]
    (hL : 1 < L) (I : LinkMean (Link L) G) (hρ : ∀ a : G, star (ρ a) = ρ a⁻¹) (d : Design t ι)
    (g : ι → G) (hg : ∀ i, ρ (g i) = d.h i) (c : ℝ) :
    I.mean ((chargeC t ρ hτ hρ' L + algebraMap ℝ C(Link L → G, ℝ) c) ^ 2) =
      2 / 3 * (L : ℝ) ^ 4 + c ^ 2 := by
  have hn : (Fintype.card ι : ℝ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  -- averaging over the moves of a link
  have avg : ∀ (l : Link L) (F F' : C(Link L → G, ℝ)) (k : ℝ),
      (∀ U, ∑ i, F (moveOne l (g i) U) = Fintype.card ι * (k * F' U)) →
        I.mean F = k * I.mean F' := fun l F F' k h => by
    let m : ι → Link L → G := fun i l' => if l' = l then g i else 1
    have h1 : ∑ i, shift (m i) F =
        algebraMap ℝ C(Link L → G, ℝ) (Fintype.card ι * k) * F' := by
      ext U
      rw [ContinuousMap.sum_apply]
      change ∑ i, F (moveOne l (g i) U) = Fintype.card ι * k * F' U
      rw [h U, mul_assoc]
    have h2 := congrArg I.mean h1
    rw [map_sum, sum_congr rfl fun i _ => I.shift_eq _ _, sum_const, card_univ, nsmul_eq_mul,
      I.smul, mul_assoc] at h2
    exact mul_left_cancel₀ hn h2
  let T := termC (t := t) (ρ := ρ) hτ hρ' L
  have hone : ∀ k : ℝ, I.mean (algebraMap ℝ C(Link L → G, ℝ) k) = k := fun k => by
    have := I.smul k 1
    rwa [mul_one, I.one, mul_one] at this
  have h1 : ∀ p, I.mean (T p) = 0 := fun p => by
    refine (avg (p.1, 0) (T p) 1 0 fun U => ?_).trans (zero_mul _)
    rw [zero_mul, mul_zero]
    exact sum_termAt ρ U d hg hL p (Or.inl rfl)
  have h2 : ∀ p q, p ≠ q → I.mean (T p * T q) = 0 := fun p q hpq => by
    obtain ⟨l, hl⟩ := sum_termAt_mul ρ d hg hL hpq
    refine (avg l (T p * T q) 1 0 fun U => ?_).trans (zero_mul _)
    rw [zero_mul, mul_zero]
    exact hl U
  have h3 : ∀ p, I.mean (T p * T p) = 2 / 9 := fun p => by
    rw [avg (p.1, 0) (T p * T p) (magC hτ hρ' L p) (1 / 24) fun U =>
        (sum_congr rfl fun i _ => (sq _).symm).trans (sum_termAt_sq ρ U d hg hρ hL p),
      avg (p.1, mag p.2) (magC hτ hρ' L p) 1 (16 / 3) fun U =>
        (sum_hs_skew_magnetic ρ U d hg hρ hL p).trans (by
          change _ = (Fintype.card ι : ℝ) * (16 / 3 * 1); rw [mul_one]), I.one]
    norm_num
  have hQ : chargeC t ρ hτ hρ' L = ∑ p, T p := by
    ext U
    rw [ContinuousMap.sum_apply]
    exact charge_eq_sum t ρ U
  have h4 : I.mean ((∑ p, T p) * ∑ q, T q) = 2 / 3 * (L : ℝ) ^ 4 := by
    rw [sum_mul_sum, map_sum]
    have h5 : ∀ p, I.mean (∑ q, T p * T q) = 2 / 9 := fun p => by
      rw [map_sum, sum_eq_single p (fun q _ hq => h2 p q hq.symm)
        fun h => absurd (mem_univ p) h, h3]
    rw [sum_congr rfl fun p _ => h5 p, sum_const, card_univ, nsmul_eq_mul]
    simp only [Fintype.card_prod, Fintype.card_fun, ZMod.card, Fintype.card_fin]
    push_cast; ring
  have hc : (∑ p, T p + algebraMap ℝ C(Link L → G, ℝ) c) ^ 2 = (∑ p, T p) * (∑ q, T q) +
      algebraMap ℝ C(Link L → G, ℝ) (2 * c) * ∑ p, T p +
        algebraMap ℝ C(Link L → G, ℝ) (c ^ 2) := by
    rw [map_mul, map_pow, map_ofNat]; ring
  rw [hQ, hc, map_add, map_add, h4, I.smul, map_sum, sum_eq_zero fun p _ => h1 p, hone, mul_zero,
    add_zero]

end QOU.Transcendental.Confinement.TorusChargeMean
