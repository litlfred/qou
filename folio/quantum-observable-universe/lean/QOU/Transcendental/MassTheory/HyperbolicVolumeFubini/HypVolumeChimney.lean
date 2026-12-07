import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.MeasurePreservingSplitEquiv

/-!
# `HyperbolicVolumeFubini`, step 5 of 9: `hypVolume_chimney`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T3 hypVolume_chimney
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-! ### The vertical fibre mass

The `ℝ≥0∞` mass a single vertical fibre of a chimney carries.  `chimney_fibre`
(H3) is what says this ray IS the fibre; H4-1 is what evaluates it. -/

/-- **The hyperbolic mass of one vertical fibre** over the base point `w`, above
the radius-`R` hemisphere. -/
noncomputable def fibreMass (R : ℝ) (w : ℝ × ℝ) : ENNReal :=
  ∫⁻ z in Ioi (Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)), ENNReal.ofReal (1 / z ^ 3)

/-! ### H4-2a — Fubini

The reduction itself: three dimensions collapse to two.  No hypothesis on where
the base sits; both sides may be `⊤`. -/

/-- **H4-2a (Fubini) — a chimney's hyperbolic volume is the base integral of
its fibre masses.**

Unconditional: no assumption that the base lies inside the disk, so both sides
are permitted to be `⊤` (and by `fibreMass_eq_top` they are, as soon as the base
meets the exterior of the circle). -/
theorem hypVolume_chimney {T : Set (ℝ × ℝ)} (hT : MeasurableSet T) (R : ℝ) :
    hypVolume (chimney T R) = ∫⁻ w in T, fibreMass R w := by
  have hchim : MeasurableSet (chimney T R) := measurableSet_chimney hT R
  set F : (Fin 3 → ℝ) → ENNReal := (chimney T R).indicator hypDensity with hF_def
  have hF : Measurable F := measurable_hypDensity.indicator hchim
  have hFsplit : Measurable fun q : ℝ × (ℝ × ℝ) => F (splitEquiv.symm q) :=
    hF.comp splitEquiv.symm.measurable
  -- (1) the set integral as an indicator integral
  have step1 : hypVolume (chimney T R) = ∫⁻ p, F p ∂(volume : Measure (Fin 3 → ℝ)) := by
    rw [hypVolume_apply hchim, hF_def, lintegral_indicator hchim]
  -- (2) transport to split coordinates
  have step2 : ∫⁻ p, F p ∂(volume : Measure (Fin 3 → ℝ))
      = ∫⁻ q, F (splitEquiv.symm q) ∂(volume : Measure (ℝ × (ℝ × ℝ))) := by
    have h := measurePreserving_splitEquiv.lintegral_comp (f := fun q => F (splitEquiv.symm q))
      hFsplit
    simpa using h
  -- (3) Tonelli, base integral outermost
  have step3 : ∫⁻ q, F (splitEquiv.symm q) ∂(volume : Measure (ℝ × (ℝ × ℝ)))
      = ∫⁻ w, ∫⁻ z, F (splitEquiv.symm (z, w)) ∂(volume : Measure ℝ)
          ∂(volume : Measure (ℝ × ℝ)) := by
    have h := lintegral_prod_symm (μ := (volume : Measure ℝ)) (ν := (volume : Measure (ℝ × ℝ)))
      (fun q => F (splitEquiv.symm q)) hFsplit.aemeasurable
    rw [← Measure.volume_eq_prod] at h
    exact h
  -- (4) the inner integral is the fibre mass, cut off by the base
  have inner : ∀ w : ℝ × ℝ, ∫⁻ z, F (splitEquiv.symm (z, w)) ∂(volume : Measure ℝ)
      = T.indicator (fibreMass R) w := by
    intro w
    by_cases hw : w ∈ T
    · rw [Set.indicator_of_mem hw, fibreMass,
        ← lintegral_indicator (measurableSet_Ioi (a := Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)))]
      refine lintegral_congr fun z => ?_
      by_cases hz : Real.sqrt (R ^ 2 - w.1 ^ 2 - w.2 ^ 2) < z
      · rw [Set.indicator_of_mem (Set.mem_Ioi.mpr hz), hF_def,
          Set.indicator_of_mem (show splitEquiv.symm (z, w) ∈ chimney T R from
            ⟨by simpa using hw, by simpa using hz⟩)]
        simp [hypDensity]
      · rw [Set.indicator_of_notMem (by simpa using hz), hF_def, Set.indicator_of_notMem]
        rintro ⟨-, h⟩
        exact hz (by simpa using h)
    · rw [Set.indicator_of_notMem hw]
      have : ∀ z : ℝ, F (splitEquiv.symm (z, w)) = 0 := by
        intro z
        rw [hF_def, Set.indicator_of_notMem]
        rintro ⟨h, -⟩
        exact hw (by simpa using h)
      simp [this]
  rw [step1, step2, step3]
  simp only [inner]
  rw [lintegral_indicator hT]

end QOU.Archimedean.HyperbolicVolume
