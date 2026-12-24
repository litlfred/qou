/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.SamePlaneForm

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `arr`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `arr`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem arr [Nonempty ι] : Arrangement (UpperPart ι) planeMap planeConst (TruePole (ι := ι)) := by
  refine ⟨isOpen_lt continuous_const (by fun_prop), fun x hx => ?_, fun x hx => ?_, fun k hk h0 => ?_, fun x hx k k' h1 h2 hk hk' hne a ha => ?_⟩
  · have hx' : x.2.im ≠ 0 := (show 0 < x.2.im from hx).ne'
    exact Set.Finite.of_finite_image (f := planeForm) (Set.toFinite _) fun k hk k' hk' hf => same_planeForm hx' hk hk' hf
  · have hx' : x.2.im ≠ 0 := (show 0 < x.2.im from hx).ne'
    have : ∀ᶠ p in 𝓝 x, ∀ f : LinForm ι, ∀ m n : ℤ, linForm f p.1 = m + n * p.2 → linForm f x.1 = m + n * x.2 :=
      eventually_all.2 fun f => lattice_near (f := fun p => linForm f p.1) (by fun_prop) hx'
    filter_upwards [this] with p hp k hk
    rw [planeMap_eq_iff] at hk ⊢; exact hp _ _ _ hk
  · obtain ⟨f, hf⟩ := not_tr_planeForm hk
    have h1 : ∀ v, linForm (.inl f) v = 0 := fun v => by
      have := DFunLike.congr_fun h0 (v, 0)
      rw [planeMap_apply, hf] at this; simpa using this
    rcases f with ⟨⟨i, j⟩, hij⟩ | _ | _
    · have := h1 (0, 0, Pi.single i 1); simp only at hij; simp [linForm, hij.ne'] at this
    · have := h1 (1, 0, 0); simp [linForm] at this
    · have := h1 (1, 0, 0); simp [linForm] at this
  · obtain ⟨f', hf'⟩ := not_tr_planeForm hk'
    have hff : planeForm k ≠ .inl f' := fun h => hne (same_planeForm (show 0 < x.2.im from hx).ne' h1 h2 (h.trans hf'.symm))
    obtain ⟨v, h3, h4⟩ := indep f' (planeForm k) hff
    have := DFunLike.congr_fun ha (v, 0)
    rw [ContinuousLinearMap.smul_apply, planeMap_apply, planeMap_apply, hf'] at this
    simp only [h3, mul_zero, sub_zero, smul_zero] at this
    exact h4 this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
