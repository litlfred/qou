import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.DblRay
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.HasStrictDerivAtLob
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.HasStrictFDerivAtRate
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.QOfRay
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.SqSumRay
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.TriSumRay

/-!
# The derivative of the growth rate

Along the segment of colours `1/2 + s v`, whose dihedral angles are `2π s |v e|`, the largest value
of the growth rate has the derivative that Schläfli's formula gives for twice the volume.

The other steps are in the modules of `RateDerivative/`, one theorem in each.

Archimedean step: T3 hasDerivAt_rate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

/-- **The derivative of the growth rate.** -/
theorem hasDerivAt_rate {v : Fin 6 → ℝ} {t : ℝ} {X : ℝ → ℝ} (ht : 0 < t)
    (hh : ∀ᶠ s in 𝓝 t, IsHyperbolicType (ray v s)) (hv : ∀ e, |t * v e| < 1 / 2)
    (hX : ContinuousAt X t)
    (hS : ∀ᶠ s in 𝓝 t, Split (aOf (ray v s) (X s)) (bOf (ray v s) (X s)) ∧
      Crit (aOf (ray v s) (X s)) (bOf (ray v s) (X s)))
    {Y : Fin 6 → ℝ} (hY : Signs Y) (hYd : ∀ e, Y e = -cos (2 * π * ray v t e)) :
    HasDerivAt (fun s => rate (aOf (ray v s) (X s)) (bOf (ray v s) (X s)))
      (2 * π * |v 0| * log (expNeg Y 0 1) + 2 * π * |v 1| * log (expNeg Y 0 2) +
        2 * π * |v 2| * log (expNeg Y 0 3) + 2 * π * |v 5| * log (expNeg Y 1 2) +
        2 * π * |v 4| * log (expNeg Y 1 3) + 2 * π * |v 3| * log (expNeg Y 2 3)) t := by
  obtain ⟨hSt, hCt⟩ := hS.self_of_nhds
  set a : Fin 4 → ℝ × ℝ → ℝ := fun i p => aOf (ray v p.1) p.2 i with hadef
  set b : Fin 4 → ℝ × ℝ → ℝ := fun j p => bOf (ray v p.1) p.2 j with hbdef
  have h1 : HasStrictFDerivAt (Prod.fst : ℝ × ℝ → ℝ) (ContinuousLinearMap.fst ℝ ℝ ℝ) (t, X t) :=
    hasStrictFDerivAt_fst
  have h2 : HasStrictFDerivAt (Prod.snd : ℝ × ℝ → ℝ) (ContinuousLinearMap.snd ℝ ℝ ℝ) (t, X t) :=
    hasStrictFDerivAt_snd
  have ha : ∀ i, HasStrictFDerivAt (a i) (π • (ContinuousLinearMap.snd ℝ ℝ ℝ -
      triSum v i • ContinuousLinearMap.fst ℝ ℝ ℝ)) (t, X t) := fun i => by
    simp only [hadef, aOf, triSum_ray]
    exact (h2.sub ((h1.mul_const (triSum v i)).const_add (3 / 2))).const_mul π
  have hb : ∀ j, HasStrictFDerivAt (b j) (π • (qVel v j • ContinuousLinearMap.fst ℝ ℝ ℝ -
      ContinuousLinearMap.snd ℝ ℝ ℝ)) (t, X t) := fun j => by
    simp only [hbdef, bOf_eq, qOf_ray]
    exact (((h1.mul_const (qVel v j)).const_add 2).sub h2).const_mul π
  have key := hasStrictFDerivAt_rate (p := (t, X t)) hSt ha hb
  have hmax : ∀ s y, IsHyperbolicType (ray v s) →
      Split (aOf (ray v s) (X s)) (bOf (ray v s) (X s)) →
      Crit (aOf (ray v s) (X s)) (bOf (ray v s) (X s)) →
      Split (aOf (ray v s) y) (bOf (ray v s) y) →
      rate (aOf (ray v s) y) (bOf (ray v s) y) ≤
        rate (aOf (ray v s) (X s)) (bOf (ray v s) (X s)) := by
    intro s y h hs hc hy
    rw [← sixJRate_eq, ← sixJRate_eq, sixJRate, sixJRate]
    obtain ⟨y1, y2⟩ := (split_iff h y).1 hy
    have := (isMaxOn_of_crit h hs hc).2 (show y ∈ racahInterval (ray v s) from
      ⟨fun i => (y1 i).le, fun j => by
        fin_cases j
        · exact (y2 0).le
        · exact (y2 1).le
        · exact (y2 2).le, (y2 3).le⟩)
    have h4 : phase (ray v s) y ≤ phase (ray v s) (X s) := this
    linarith
  have hsplit : ∀ {g : ℝ → ℝ × ℝ}, Tendsto g (𝓝 t) (𝓝 (t, X t)) →
      ∀ᶠ s in 𝓝 t, Split (fun i => a i (g s)) (fun j => b j (g s)) := by
    intro g hg
    have e1 : ∀ᶠ s in 𝓝 t, ∀ i, 0 < a i (g s) := eventually_all.2 fun i =>
      ((ha i).continuousAt.tendsto.comp hg).eventually_const_lt (hSt.1 i)
    have e2 : ∀ᶠ s in 𝓝 t, ∀ i, 0 < b i (g s) := eventually_all.2 fun i =>
      ((hb i).continuousAt.tendsto.comp hg).eventually_const_lt (hSt.2.1 i)
    have e3 : ∀ᶠ s in 𝓝 t, ∀ i j, a i (g s) + b j (g s) < π := eventually_all.2 fun i =>
      eventually_all.2 fun j => (((ha i).continuousAt.tendsto.comp hg).add
        ((hb j).continuousAt.tendsto.comp hg)).eventually_lt_const (hSt.2.2.1 i j)
    filter_upwards [e1, e2, e3] with s s1 s2 s3
    exact ⟨s1, s2, s3, sum_aOf_add_bOf _ _⟩
  have hd := hasDerivAt_max key hX (by
      filter_upwards [hh, hS, hsplit (tendsto_id.prodMk_nhds tendsto_const_nhds)] with s s1 s2 s3
      exact hmax s (X t) s1 s2.1 s2.2 s3) (by
      filter_upwards [hsplit (tendsto_const_nhds.prodMk_nhds hX)] with s s1
      exact hmax t (X s) hh.self_of_nhds hSt hCt s1)
  refine hd.congr_deriv ?_
  obtain ⟨g0, g1, g2, g3, g4, g5⟩ := edge_table hSt hCt (v := fun e => t * v e) hv
    (fun e => by rw [dbl_ray, ray]; ring) hY (fun e => by rw [dbl_ray, hYd])
  have habs : ∀ e, |t * v e| = t * |v e| := fun e => by rw [abs_mul, abs_of_pos ht]
  rw [habs] at g0 g1 g2 g3 g4 g5
  have q0 : triSum v 0 = v 0 + v 1 + v 2 := by rw [triSum, Fin.sum_univ_three]; rfl
  have q1 : triSum v 1 = v 0 + v 4 + v 5 := by rw [triSum, Fin.sum_univ_three]; rfl
  have q2 : triSum v 2 = v 3 + v 1 + v 5 := by rw [triSum, Fin.sum_univ_three]; rfl
  have q3 : triSum v 3 = v 3 + v 4 + v 2 := by rw [triSum, Fin.sum_univ_three]; rfl
  have r0 : qVel v 0 = v 0 + v 3 + v 1 + v 4 := by
    show sqSum v 0 = _; rw [sqSum, Fin.sum_univ_four]; rfl
  have r1 : qVel v 1 = v 0 + v 3 + v 2 + v 5 := by
    show sqSum v 1 = _; rw [sqSum, Fin.sum_univ_four]; rfl
  have r2 : qVel v 2 = v 1 + v 4 + v 2 + v 5 := by
    show sqSum v 2 = _; rw [sqSum, Fin.sum_univ_four]; rfl
  have r3 : qVel v 3 = 0 := rfl
  have hL : ((2 : ℝ) • (∑ i, (-(log 2 + ls (a i (t, X t)))) • π • (ContinuousLinearMap.snd ℝ ℝ ℝ -
        triSum v i • ContinuousLinearMap.fst ℝ ℝ ℝ) + ∑ j, (-(log 2 + ls (b j (t, X t)))) • π •
          (qVel v j • ContinuousLinearMap.fst ℝ ℝ ℝ - ContinuousLinearMap.snd ℝ ℝ ℝ)) -
        ∑ i, ∑ j, (-(log 2 + ls (a i (t, X t) + b j (t, X t)))) •
          (π • (ContinuousLinearMap.snd ℝ ℝ ℝ - triSum v i • ContinuousLinearMap.fst ℝ ℝ ℝ) +
            π • (qVel v j • ContinuousLinearMap.fst ℝ ℝ ℝ - ContinuousLinearMap.snd ℝ ℝ ℝ)))
          (1, 0) =
      2 * (∑ i, (-(log 2 + ls (a i (t, X t)))) * (π * -triSum v i) +
        ∑ j, (-(log 2 + ls (b j (t, X t)))) * (π * qVel v j)) -
        ∑ i, ∑ j, (-(log 2 + ls (a i (t, X t) + b j (t, X t)))) *
          (π * -triSum v i + π * qVel v j) := by
    simp only [ContinuousLinearMap.sum_apply, ContinuousLinearMap.sub_apply,
      ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.coe_fst',
      ContinuousLinearMap.coe_snd', smul_eq_mul, mul_one, zero_sub, sub_zero]
  refine hL.trans ?_
  simp only [Fin.sum_univ_four, q0, q1, q2, q3, r0, r1, r2, r3]
  refine mul_left_cancel₀ ht.ne' ?_
  linear_combination (-π) * (g0 + g1 + g2 + g3 + g4 + g5)

end QOU.HyperbolicVolume.TruncatedTetrahedron
