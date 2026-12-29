import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ContDiffOnChart

/-!
# Piecewise `C¹` curves as finitely many edges: `preg_of_piecewise`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 preg_of_piecewise
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **The pieces of a piecewise `C¹` curve are regular in every chart.** -/
theorem preg_of_piecewise {b : ℝ → M} (hb : PiecewiseC1 I b 1) : PReg I b := by
  intro u v hu huv hv k hk hs
  have hvu : 0 < v - u := sub_pos.2 huv
  have hbc := continuousOn_of_piecewise hb
  have hs' : ∀ r ∈ Icc u v, b r ∈ k.source := fun r hr => by
    have h1 := hs ((r - u) / (v - u)) ⟨div_nonneg (by linarith [hr.1]) hvu.le,
      (div_le_one hvu).2 (by linarith [hr.2])⟩
    have h2 : u + (r - u) / (v - u) * (v - u) = r := by rw [div_mul_cancel₀ _ hvu.ne']; ring
    change b (u + (r - u) / (v - u) * (v - u)) ∈ k.source at h1
    rwa [h2] at h1
  -- a bound for the derivative on `(u, v)`
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb (P := fun x y => ∃ B : ℝ,
      ∀ r ∈ Ioo x y, r ∈ Ioo u v → DifferentiableAt ℝ (fun t => k (b t)) r ∧
        ‖deriv (fun t => k (b t)) r‖ ≤ B) fun t _ => ⟨1, one_pos, fun x y _ _ _ _ _ h => by
    have h1 : ContDiffOn ℝ 1 (fun t => k (b t)) (Icc x y ∩ Icc u v) :=
      contDiffOn_chart hk (h.mono inter_subset_left) fun r hr => hs' r hr.2
    rw [Icc_inter_Icc] at h1
    rcases lt_or_ge (max x u) (min y v) with hlt | hge
    · obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn
        (h1.continuousOn_derivWithin (uniqueDiffOn_Icc hlt) le_rfl)
      refine ⟨B, fun r hr hr' => ?_⟩
      have h2 : r ∈ Ioo (max x u) (min y v) := ⟨max_lt hr.1 hr'.1, lt_min hr.2 hr'.2⟩
      have h3 := Icc_mem_nhds h2.1 h2.2
      refine ⟨(h1.contDiffAt h3).differentiableAt one_ne_zero, ?_⟩
      rw [← derivWithin_of_mem_nhds h3]
      exact hB r (Ioo_subset_Icc_self h2)
    · exact ⟨0, fun r hr hr' => absurd ((max_lt hr.1 hr'.1).trans (lt_min hr.2 hr'.2))
        (not_lt.2 hge)⟩⟩
  have hB : ∃ B : ℝ, ∀ p ∈ F, ∀ r ∈ Ioo p.1 p.2, r ∈ Ioo u v →
      DifferentiableAt ℝ (fun t => k (b t)) r ∧ ‖deriv (fun t => k (b t)) r‖ ≤ B := by
    have h1 : ∀ p ∈ F, ∃ B : ℝ, ∀ r ∈ Ioo p.1 p.2, r ∈ Ioo u v →
      DifferentiableAt ℝ (fun t => k (b t)) r ∧ ‖deriv (fun t => k (b t)) r‖ ≤ B :=
      fun p hp => (hF1 p hp).2.2.2
    choose! B hB using h1
    obtain ⟨B', hB'⟩ := (hF.image B).bddAbove
    exact ⟨B', fun p hp r hr hr' => ⟨(hB p hp r hr hr').1,
      (hB p hp r hr hr').2.trans (hB' ⟨p, hp, rfl⟩)⟩⟩
  obtain ⟨B, hB⟩ := hB
  let C : Set ℝ := Prod.fst '' F ∪ Prod.snd '' F
  have hC : C.Countable := ((hF.image _).union (hF.image _)).countable
  have hinj : Function.Injective fun s : ℝ => u + s * (v - u) := fun s s' h => by
    have : s * (v - u) = s' * (v - u) := by simpa using h
    exact mul_right_cancel₀ hvu.ne' this
  refine ⟨?_, _, hC.preimage hinj, |v - u| * B, fun s hsC => ?_⟩
  · refine k.continuousOn.comp (hbc.comp (by fun_prop) fun s hs => ?_) hs
    have h1 := piece_mem huv.le hs
    exact ⟨hu.trans h1.1, h1.2.trans hv⟩
  · obtain ⟨hs1, hs2⟩ := hsC
    have h1 : u + s * (v - u) ∈ Ioo u v := ⟨by nlinarith [hs1.1], by nlinarith [hs1.2]⟩
    obtain ⟨p, hp, h2⟩ := hF2 (u + s * (v - u)) ⟨hu.trans h1.1.le, h1.2.le.trans hv⟩
    have hs2' : u + s * (v - u) ∉ C := hs2
    rw [mem_union, not_or] at hs2'
    have h3 : p.1 < u + s * (v - u) := lt_of_le_of_ne h2.1 fun h => hs2'.1 ⟨p, hp, h⟩
    have h4 : u + s * (v - u) < p.2 := lt_of_le_of_ne h2.2 fun h => hs2'.2 ⟨p, hp, h.symm⟩
    obtain ⟨h5, h6⟩ := hB p hp _ ⟨h3, h4⟩ h1
    have h7 : HasDerivAt (fun s => u + s * (v - u)) (v - u) s := by
      simpa using ((hasDerivAt_id s).mul_const (v - u)).const_add u
    have h8 := h5.hasDerivAt.scomp s h7
    refine ⟨h8.differentiableAt, ?_⟩
    have h9 : deriv (fun s => k (piece b u v s)) s =
        (v - u) • deriv (fun t => k (b t)) (u + s * (v - u)) := h8.deriv
    rw [h9, norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left h6 (abs_nonneg _)

end MathlibExt.KhesinClosed
