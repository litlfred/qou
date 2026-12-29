/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# An equivariant map to the cusps

Let a group `Γ` act freely on a set `Y`, and let `B c` be disjoint subsets of `Y`, one for each element `c` of a `Γ`-set `S`, that
`Γ` permutes. Then there is a map `Y → S` that commutes with `Γ` and takes `B c` to `c`.

**Why.** Choose one point in each orbit, and a value for it. As the action is free, this determines the map.
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Set

variable {Γ S Y : Type*} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

/-- **The equivariant map to the cusps.** -/
theorem exists_cuspMap [Nonempty S] {B : S → Set Y} (hsmul : ∀ (γ : Γ) {c y}, y ∈ B c → γ • y ∈ B (γ • c))
    (hdisj : ∀ {c c' y}, y ∈ B c → y ∈ B c' → c = c')
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) :
    ∃ k : Y → S, (∀ (γ : Γ) y, k (γ • y) = γ • k y) ∧ ∀ c, ∀ y ∈ B c, k y = c := by
  obtain ⟨s₀⟩ := ‹Nonempty S›
  -- a point of each orbit, and the element that leads from it to `y`
  letI := MulAction.orbitRel Γ Y
  let r : Y → Y := fun y => (Quotient.mk (MulAction.orbitRel Γ Y) y).out
  have hr : ∀ y, ∃ γ : Γ, γ • r y = y := fun y =>
    MulAction.orbitRel_apply.1 (Setoid.symm (Quotient.mk_out (s := MulAction.orbitRel Γ Y) y))
  have hr' : ∀ (γ : Γ) y, r (γ • y) = r y := fun γ y =>
    congrArg Quotient.out (Quotient.sound (s := MulAction.orbitRel Γ Y) ⟨γ, rfl⟩)
  choose g hg using hr
  have hgs : ∀ (γ : Γ) y, g (γ • y) = γ * g y := fun γ y => by
    have h1 : (γ * g y)⁻¹ • g (γ • y) • r y = r y := by
      have h2 := hg (γ • y)
      rw [hr'] at h2
      rw [inv_smul_eq_iff, h2, mul_smul, hg]
    rw [smul_smul] at h1
    exact (inv_mul_eq_one.1 (hfree _ _ h1)).symm
  -- the cusp of the chosen point
  have hc : ∀ y, ∃ c : S, ∀ c', r y ∈ B c' → c = c' := fun y => by
    by_cases hy : ∃ c, r y ∈ B c
    · obtain ⟨c, hc⟩ := hy
      exact ⟨c, fun c' hc' => hdisj hc hc'⟩
    · exact ⟨s₀, fun c' hc' => absurd ⟨c', hc'⟩ hy⟩
  choose f hf using fun q : Quotient (MulAction.orbitRel Γ Y) => hc q.out
  have hrr : ∀ y, r (r y) = r y := fun y => by
    conv_rhs => rw [← hr' (g y)⁻¹ y]
    rw [inv_smul_eq_iff.2 (hg y).symm]
  refine ⟨fun y => g y • f (Quotient.mk _ y), fun γ y => ?_, fun c y hy => ?_⟩
  · have h1 : (Quotient.mk (MulAction.orbitRel Γ Y) (γ • y)) = Quotient.mk _ y := Quotient.sound ⟨γ, rfl⟩
    show g (γ • y) • f _ = γ • g y • f _
    rw [hgs, h1, mul_smul]
  · have h1 : r y ∈ B ((g y)⁻¹ • c) := by
      have := hsmul (g y)⁻¹ hy
      rwa [inv_smul_eq_iff.2 (hg y).symm] at this
    show g y • f _ = c
    have h2 := hf (Quotient.mk _ y) ((g y)⁻¹ • c) (by
      show r (r y) ∈ _
      rw [hrr]; exact h1)
    rw [h2, smul_inv_smul]

end MathlibExt.CuspChains
