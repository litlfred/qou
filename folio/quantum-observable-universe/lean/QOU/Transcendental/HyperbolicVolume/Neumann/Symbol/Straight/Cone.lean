import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Orientation
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.VolumeForm
import MathlibExt.OrderedConeCocycle

/-!
# The points of a straight simplex are those of the cone over its vertices

Archimedean step: T3 straightPt_cone
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree

/-- **A straight simplex** is the part of the upper half space in the cone over the vertices, and its barycentric coordinates are unique if the
vertices are independent. -/
theorem straightPt_cone (v : Fin 4 → Fin 3 → ℝ) :
    (∀ p : Fin 3 → ℝ, 0 < p 2 → (hermVec p ∈ cone (K := ℝ) (hermVec ∘ v) ↔ p ∈ straightPt v '' corner ℝ 3)) ∧
      (det4 (hermVec ∘ v) ≠ 0 → Set.InjOn (straightPt v) (corner ℝ 3)) := by
  have hr : ∀ q ∈ corner ℝ 3, 0 ≤ rad v q := fun q hq => by
    rw [rad_eq]
    exact Finset.sum_nonneg fun i _ => mul_nonneg (baryCoord_nonneg hq i) (by positivity)
  have hs : ∀ c : Fin 4 → ℝ, ∑ i, c i • hermVec (v i) = (∑ i, c i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2), ⟨∑ i, c i * v i 0, ∑ i, c i * v i 1⟩, ∑ i, c i) := fun c => by
    simp only [Fin.sum_univ_four, hermVec]
    refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp
  have hA : ∀ q ∈ corner ℝ 3, ∑ i, baryCoord q i • hermVec (v i) = hermVec (straightPt v q) := fun q hq => by
    rw [hs, sum_baryCoord]
    have h2 : straightPt v q 2 ^ 2 = rad v q := Real.sq_sqrt (hr q hq)
    refine Prod.ext ?_ rfl
    show _ = meanCoord v q 0 ^ 2 + meanCoord v q 1 ^ 2 + straightPt v q 2 ^ 2
    rw [h2, rad]; ring
  refine ⟨fun p hp => ⟨?_, ?_⟩, fun hD q hq q' hq' h => ?_⟩
  · rintro ⟨r, h0, c, hc, e⟩
    have e' : r • hermVec p = (r * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2), ⟨r * p 0, r * p 1⟩, r) := by
      refine Prod.ext rfl (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp [hermVec]
    rw [e', show ∑ i, c i • (hermVec ∘ v) i = ∑ i, c i • hermVec (v i) from rfl, hs] at e
    have e1 := congrArg Prod.fst e
    have e2 := congrArg (fun w => w.2.1.re) e
    have e3 := congrArg (fun w => w.2.1.im) e
    have e4 := congrArg (fun w => w.2.2) e
    simp only at e1 e2 e3 e4
    let q : Fin 3 → ℝ := fun j => c j.succ / r
    have hb : ∀ i, baryCoord q i = c i / r := fun i => by
      refine Fin.cases ?_ (fun j => rfl) i
      show 1 - ∑ j : Fin 3, c j.succ / r = c 0 / r
      rw [← Finset.sum_div, eq_div_iff h0.ne', sub_mul, one_mul, div_mul_cancel₀ _ h0.ne', e4, Fin.sum_univ_succ]; ring
    have hsum : ∀ f : Fin 4 → ℝ, ∑ i, baryCoord q i * f i = (∑ i, c i * f i) / r := fun f => by
      rw [Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [hb]; ring
    have hq : q ∈ corner ℝ 3 := ⟨fun j => div_nonneg (hc _) h0.le, sub_nonneg.1 (show 0 ≤ baryCoord q 0 by rw [hb]; exact div_nonneg (hc 0) h0.le)⟩
    have m0 : meanCoord v q 0 = p 0 := by rw [meanCoord, hsum, ← e2, mul_div_cancel_left₀ _ h0.ne']
    have m1 : meanCoord v q 1 = p 1 := by rw [meanCoord, hsum, ← e3, mul_div_cancel_left₀ _ h0.ne']
    have m2 : rad v q = p 2 ^ 2 := by rw [rad, m0, m1, hsum, ← e1, mul_div_cancel_left₀ _ h0.ne']; ring
    refine ⟨q, hq, funext fun k => ?_⟩
    fin_cases k
    · exact m0
    · exact m1
    · show Real.sqrt (rad v q) = p 2
      rw [m2, Real.sqrt_sq hp.le]
  · rintro ⟨q, hq, rfl⟩
    exact ⟨1, one_pos, baryCoord q, baryCoord_nonneg hq, (one_smul ℝ _).trans (hA q hq).symm⟩
  · have e : ∑ i, (baryCoord q i - baryCoord q' i) • (hermVec ∘ v) i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      exact sub_eq_zero.2 ((hA q hq).trans ((congrArg hermVec h).trans (hA q' hq').symm))
    funext j
    exact sub_eq_zero.1 ((mul_eq_zero.1 (apply_mul_eq_zero Hyperbolic.volForm e j.succ)).resolve_left hD)

end QOU.HyperbolicVolume.Neumann
