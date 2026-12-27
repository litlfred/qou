import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Point
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Core.HyperbolicVolume.Coordinates

/-!
# The orientation of a straight simplex

The Jacobian determinant of the barycentric coordinates of a straight simplex is the orientation of the four vertices, divided by minus twice the height.

Archimedean step: T3 det_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume

/-- A point of the closed upper half space as a vector of the hyperboloid model. -/
noncomputable def hermVec (p : Fin 3 → ℝ) : ℝ × ℂ × ℝ := (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2, ⟨p 0, p 1⟩, 1)

/-- **The Jacobian determinant of a straight simplex.** -/
theorem det_straightPt {v : Fin 4 → Fin 3 → ℝ} {q : Fin 3 → ℝ} (hq : 0 < rad v q) :
    ∃ L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), HasFDerivAt (straightPt v) L q ∧ L.det * (2 * straightPt v q 2) = -det4 (hermVec ∘ v) := by
  obtain ⟨ho, hs, -⟩ := contDiffOn_straightPt v
  have hd := ((hs.contDiffAt (ho.mem_nhds hq)).differentiableAt (by simp)).hasFDerivAt
  refine ⟨_, hd, ?_⟩
  set L := fderiv ℝ (straightPt v) q
  let E : Fin 3 → Fin 3 → ℝ := fun j => Pi.single j 1
  have hl : ∀ j : Fin 3, HasDerivAt (fun t : ℝ => q + t • E j) (E j) 0 := fun j => by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (E j)).const_add q
  have hb : ∀ (f : Fin 4 → ℝ) (j : Fin 3) (t : ℝ), ∑ i, baryCoord (q + t • E j) i * f i = ∑ i, baryCoord q i * f i + t * (f j.succ - f 0) := fun f j t => by
    have e : ∀ r : Fin 3 → ℝ, ∑ i, baryCoord r i * f i = (1 - (r 0 + r 1 + r 2)) * f 0 + (r 0 * f 1 + r 1 * f 2 + r 2 * f 3) := fun r => by
      rw [Fin.sum_univ_succ, Fin.sum_univ_three, baryCoord, Fin.cons_zero, Fin.sum_univ_three]; rfl
    rw [e, e]
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    fin_cases j
    · rw [show E ⟨0, _⟩ 0 = 1 from rfl, show E ⟨0, _⟩ 1 = 0 from rfl, show E ⟨0, _⟩ 2 = 0 from rfl]; show _ = _ + t * (f 1 - f 0); ring
    · rw [show E ⟨1, _⟩ 0 = 0 from rfl, show E ⟨1, _⟩ 1 = 1 from rfl, show E ⟨1, _⟩ 2 = 0 from rfl]; show _ = _ + t * (f 2 - f 0); ring
    · rw [show E ⟨2, _⟩ 0 = 0 from rfl, show E ⟨2, _⟩ 1 = 0 from rfl, show E ⟨2, _⟩ 2 = 1 from rfl]; show _ = _ + t * (f 3 - f 0); ring
  have hm : ∀ (k : Fin 3) (j : Fin 3), HasDerivAt (fun t : ℝ => meanCoord v (q + t • E j) k) (v j.succ k - v 0 k) 0 := fun k j => by
    have : (fun t : ℝ => meanCoord v (q + t • E j) k) = fun t => meanCoord v q k + t * (v j.succ k - v 0 k) := funext fun t => hb (fun i => v i k) j t
    rw [this]; simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (v j.succ k - v 0 k)).const_add (meanCoord v q k)
  have hr : ∀ j : Fin 3, HasDerivAt (fun t : ℝ => rad v (q + t • E j)) ((v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2)) -
      2 * meanCoord v q 0 * (v j.succ 0 - v 0 0) - 2 * meanCoord v q 1 * (v j.succ 1 - v 0 1)) 0 := fun j => by
    have e : (fun t : ℝ => rad v (q + t • E j)) = fun t => (∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) + t * (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 -
        (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2))) - meanCoord v (q + t • E j) 0 ^ 2 - meanCoord v (q + t • E j) 1 ^ 2 :=
      funext fun t => by rw [rad, hb (fun i => v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) j t]
    rw [e]
    refine ((((hasDerivAt_id (0 : ℝ)).mul_const (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2))).const_add
      (∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2))).sub ((hm 0 j).pow 2) |>.sub ((hm 1 j).pow 2)).congr_deriv ?_
    simp
  have hc : ∀ j k, HasDerivAt (fun t : ℝ => straightPt v (q + t • E j) k) (L (E j) k) 0 := fun j k => by
    have h1 : HasFDerivAt (straightPt v) L (q + (0 : ℝ) • E j) := by simpa using hd
    exact hasDerivAt_pi.1 (h1.comp_hasDerivAt (0 : ℝ) (hl j)) k
  have h0 : ∀ j, L (E j) 0 = v j.succ 0 - v 0 0 := fun j => (hc j 0).unique (hm 0 j)
  have h1 : ∀ j, L (E j) 1 = v j.succ 1 - v 0 1 := fun j => (hc j 1).unique (hm 1 j)
  have ht : straightPt v q 2 ≠ 0 := (Real.sqrt_pos.2 hq).ne'
  have h2 : ∀ j, L (E j) 2 * (2 * straightPt v q 2) = (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2)) -
      2 * meanCoord v q 0 * (v j.succ 0 - v 0 0) - 2 * meanCoord v q 1 * (v j.succ 1 - v 0 1) := fun j => by
    have h3 : HasDerivAt (fun t : ℝ => straightPt v (q + t • E j) 2) _ 0 := (hr j).sqrt (by simpa using hq.ne')
    rw [(hc j 2).unique h3, zero_smul, add_zero]
    exact div_mul_cancel₀ _ (mul_ne_zero two_ne_zero ht)
  rw [det_fin_three_apply]
  change ∀ j, L (Pi.single j 1) 0 = _ at h0
  change ∀ j, L (Pi.single j 1) 1 = _ at h1
  change ∀ j, L (Pi.single j 1) 2 * _ = _ at h2
  have a0 := h2 0; have a1 := h2 1; have a2 := h2 2
  simp only [h0, h1, det4, d4, hermVec, Function.comp]
  simp only [show (0 : Fin 3).succ = (1 : Fin 4) from rfl, show (1 : Fin 3).succ = (2 : Fin 4) from rfl, show (2 : Fin 3).succ = (3 : Fin 4) from rfl] at a0 a1 a2 ⊢
  linear_combination ((v 2 0 - v 0 0) * (v 3 1 - v 0 1) - (v 2 1 - v 0 1) * (v 3 0 - v 0 0)) * a0 - ((v 1 0 - v 0 0) * (v 3 1 - v 0 1) - (v 1 1 - v 0 1) * (v 3 0 - v 0 0)) * a1 +
    ((v 1 0 - v 0 0) * (v 2 1 - v 0 1) - (v 1 1 - v 0 1) * (v 2 0 - v 0 0)) * a2

end QOU.HyperbolicVolume.Neumann
