/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.StateLineLocallyConst

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_const`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `stateLine_const`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

/-- **Turning the line**: the state integral does not change along a connected family of admissible lines. -/
theorem stateLine_const {z τ : ℂ} {A B : ι → ℂ} (h : τ ∈ slitPlane) {S : Set (ℂ × ℂ)} (hS : IsPreconnected S)
    (hadm : ∀ p ∈ S, Admissible z A B τ p ∧ p.2 ≠ 0) {p q : ℂ × ℂ} (hp : p ∈ S) (hq : q ∈ S) : stateLine p.1 p.2 z A B τ = stateLine q.1 q.2 z A B τ := by
  suffices hsub : S ⊆ {q | ∀ᶠ q' in 𝓝 q, stateLine p.1 p.2 z A B τ = stateLine q'.1 q'.2 z A B τ} from (hsub hq).self_of_nhds
  refine hS.subset_of_closure_inter_subset ?_ ⟨p, hp, ?_⟩ ?_
  · exact isOpen_iff_mem_nhds.2 fun q hq => hq.eventually_nhds
  · exact (stateLine_locally_const h (hadm p hp).1 (hadm p hp).2).mono fun _ h => h.symm
  · rintro x ⟨hxc, hxS⟩
    have h1 := stateLine_locally_const h (hadm x hxS).1 (hadm x hxS).2
    obtain ⟨y, hy1, hy2⟩ := (mem_closure_iff_frequently.1 hxc).and_eventually h1 |>.exists
    have := hy1.self_of_nhds
    exact h1.mono fun w hw => by rw [this, hy2, hw]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
