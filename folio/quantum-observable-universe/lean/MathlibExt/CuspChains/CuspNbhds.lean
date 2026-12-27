/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Neighbourhoods of the cusps of a group action

Let a group `Γ` act on a space `Y`. *Cusp neighbourhoods* are disjoint open subsets `B c` of `Y`, one for each element `c` of
a `Γ`-set `S`, that `Γ` permutes, such that the part of `Y` outside them is compact modulo `Γ`. The example is the universal
cover of the interior of a compact manifold: `S` is the set of the boundary components of the cover, and `B c` lies over a
collar of the boundary. The horoballs of a hyperbolic manifold of finite volume are another example. No metric is used.

If the action is free, there is a map `Y → S` that commutes with `Γ` and takes `B c` to `c` (`exists_cuspMap`).
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Set

variable {Γ S Y : Type*} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

variable (Γ) in
/-- **Cusp neighbourhoods**: disjoint open sets, permuted by `Γ`, with a complement that is compact modulo `Γ`. -/
structure CuspNbhds [TopologicalSpace Y] (B : S → Set Y) : Prop where
  isOpen : ∀ c, IsOpen (B c)
  smul_mem : ∀ (γ : Γ) {c y}, y ∈ B c → γ • y ∈ B (γ • c)
  eq_of_mem : ∀ {c c' y}, y ∈ B c → y ∈ B c' → c = c'
  thick : ∃ A : Set Y, IsCompact A ∧ ∀ y, (∀ c, y ∉ B c) → ∃ γ : Γ, γ • y ∈ A

/-- **The equivariant map to the cusps.** -/
theorem CuspNbhds.exists_cuspMap [TopologicalSpace Y] [Nonempty S] {B : S → Set Y} (h : CuspNbhds Γ B)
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
      exact ⟨c, fun c' hc' => h.eq_of_mem hc hc'⟩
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
      have := h.smul_mem (g y)⁻¹ hy
      rwa [inv_smul_eq_iff.2 (hg y).symm] at this
    show g y • f _ = c
    have h2 := hf (Quotient.mk _ y) ((g y)⁻¹ • c) (by
      show r (r y) ∈ _
      rw [hrr]; exact h1)
    rw [h2, smul_inv_smul]

end MathlibExt.CuspChains
