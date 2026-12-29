import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Point
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply

/-!
# The partial derivatives of a straight simplex

Archimedean step: T1 fderiv_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint

/-- **The partial derivatives of the barycentric coordinates** of a straight simplex. -/
theorem fderiv_straightPt {n : ℕ} {v : Fin (n + 1) → Fin 3 → ℝ} {q : Fin n → ℝ} (hq : 0 < rad v q) (j : Fin n) :
    fderiv ℝ (straightPt v) q (Pi.single j 1) 0 = v j.succ 0 - v 0 0 ∧ fderiv ℝ (straightPt v) q (Pi.single j 1) 1 = v j.succ 1 - v 0 1 ∧
      fderiv ℝ (straightPt v) q (Pi.single j 1) 2 * (2 * straightPt v q 2) =
        (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2)) -
          2 * meanCoord v q 0 * (v j.succ 0 - v 0 0) - 2 * meanCoord v q 1 * (v j.succ 1 - v 0 1) := by
  obtain ⟨ho, hs, -⟩ := contDiffOn_straightPt v
  have hd := ((hs.contDiffAt (ho.mem_nhds hq)).differentiableAt (by simp)).hasFDerivAt
  set L := fderiv ℝ (straightPt v) q
  let E : Fin n → ℝ := Pi.single j 1
  have hl : HasDerivAt (fun t : ℝ => q + t • E) E 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const E).const_add q
  have hb : ∀ (f : Fin (n + 1) → ℝ) (t : ℝ), ∑ i, baryCoord (q + t • E) i * f i = ∑ i, baryCoord q i * f i + t * (f j.succ - f 0) := fun f t => by
    have e : ∀ r : Fin n → ℝ, ∑ i, baryCoord r i * f i = (1 - ∑ k, r k) * f 0 + ∑ k, r k * f k.succ := fun r => by
      rw [Fin.sum_univ_succ]; rfl
    have e1 : ∀ g : Fin n → ℝ, ∑ k, E k * g k = g j := fun g => by simp [E, Pi.single_apply]
    have e2 : ∑ k, (q + t • E) k = ∑ k, q k + t := by
      have := e1 fun _ => 1
      simp only [mul_one] at this
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib, ← Finset.mul_sum, this, mul_one]
    have e3 : ∑ k, (q + t • E) k * f k.succ = ∑ k, q k * f k.succ + t * f j.succ := by
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, e1 fun k => f k.succ]
    rw [e, e, e2, e3]; ring
  have hm : ∀ k : Fin 3, HasDerivAt (fun t : ℝ => meanCoord v (q + t • E) k) (v j.succ k - v 0 k) 0 := fun k => by
    have : (fun t : ℝ => meanCoord v (q + t • E) k) = fun t => meanCoord v q k + t * (v j.succ k - v 0 k) := funext fun t => hb (fun i => v i k) t
    rw [this]; simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (v j.succ k - v 0 k)).const_add (meanCoord v q k)
  have hr : HasDerivAt (fun t : ℝ => rad v (q + t • E)) ((v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2)) -
      2 * meanCoord v q 0 * (v j.succ 0 - v 0 0) - 2 * meanCoord v q 1 * (v j.succ 1 - v 0 1)) 0 := by
    have e : (fun t : ℝ => rad v (q + t • E)) = fun t => (∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) + t * (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 -
        (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2))) - meanCoord v (q + t • E) 0 ^ 2 - meanCoord v (q + t • E) 1 ^ 2 :=
      funext fun t => by rw [rad, hb (fun i => v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) t]
    rw [e]
    refine ((((hasDerivAt_id (0 : ℝ)).mul_const (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2))).const_add
      (∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2))).sub ((hm 0).pow 2) |>.sub ((hm 1).pow 2)).congr_deriv ?_
    simp
  have hc : ∀ k, HasDerivAt (fun t : ℝ => straightPt v (q + t • E) k) (L E k) 0 := fun k => by
    have h1 : HasFDerivAt (straightPt v) L (q + (0 : ℝ) • E) := by simpa using hd
    exact hasDerivAt_pi.1 (h1.comp_hasDerivAt (0 : ℝ) hl) k
  refine ⟨(hc 0).unique (hm 0), (hc 1).unique (hm 1), ?_⟩
  have ht : straightPt v q 2 ≠ 0 := (Real.sqrt_pos.2 hq).ne'
  have h3 : HasDerivAt (fun t : ℝ => straightPt v (q + t • E) 2) _ 0 := hr.sqrt (by simpa using hq.ne')
  show L E 2 * _ = _
  rw [(hc 2).unique h3, zero_smul, add_zero]
  exact div_mul_cancel₀ _ (mul_ne_zero two_ne_zero ht)

end QOU.HyperbolicVolume.Neumann
