import Mathlib.RepresentationTheory.Basic
import Mathlib.LinearAlgebra.BilinearMap

/-!
# Coadjoint orbits through an invariant form, and observability by Schur's lemma

Block: `prop:fiber-adjoint-orbit-observability`.
-/

namespace QOU.FiberAdjointOrbit

variable {K G W : Type*} [CommRing K] [Group G] [AddCommGroup W] [Module K W]

/-- The functional `B(x, ·)`, with the coadjoint action `(g · ℓ)(y) = ℓ(g⁻¹ y)`. -/
theorem form_equivariant (Ad : Representation K G W) (B : W →ₗ[K] W →ₗ[K] K)
    (hB : ∀ g x y, B (Ad g x) (Ad g y) = B x y) (g : G) (x : W) :
    B (Ad g x) = (B x) ∘ₗ Ad g⁻¹ := by
  ext y
  have h := hB g x (Ad g⁻¹ y)
  rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply] at h
  exact h

/-- A `G`-stable submodule property of invariants: with `W` irreducible and the action
non-trivial, an invariant vector is zero. -/
theorem invariant_eq_zero (Ad : Representation K G W)
    (hirr : ∀ N : Submodule K W, (∀ g, ∀ x ∈ N, Ad g x ∈ N) → N = ⊥ ∨ N = ⊤)
    (hnt : ∃ g x, Ad g x ≠ x) (v : W) (hv : ∀ g, Ad g v = v) : v = 0 := by
  let N : Submodule K W :=
    { carrier := {x | ∀ g, Ad g x = x}
      add_mem' := fun {a b} ha hb g => by rw [map_add, ha g, hb g]
      zero_mem' := fun g => map_zero _
      smul_mem' := fun c x hx g => by rw [map_smul, hx g] }
  rcases hirr N (fun g x hx => by rw [hx g]; exact hx) with h | h
  · have : v ∈ N := hv
    rwa [h, Submodule.mem_bot] at this
  · obtain ⟨g, x, hx⟩ := hnt
    have : x ∈ N := h ▸ Submodule.mem_top
    exact absurd (this g) hx

/-- **Orbits and observability** (`prop:fiber-adjoint-orbit-observability`).

1. Let `B` be a `G`-invariant bilinear form on `Ad` with `x ↦ B(x, ·)` injective. This map
   is equivariant for the coadjoint action and carries the orbit of `x` bijectively onto the
   coadjoint orbit of `B(x, ·)`.
2. If `G` acts irreducibly and non-trivially on `Ad`, every intertwiner from the trivial
   representation to `Ad` is zero. -/
theorem orbit_observability (Ad : Representation K G W) :
    (∀ B : W →ₗ[K] W →ₗ[K] K, (∀ g x y, B (Ad g x) (Ad g y) = B x y) →
      Function.Injective B →
      ∀ x, Set.BijOn B {y | ∃ g, y = Ad g x} {ℓ | ∃ g, ℓ = (B x) ∘ₗ Ad g⁻¹}) ∧
    ((∀ N : Submodule K W, (∀ g, ∀ x ∈ N, Ad g x ∈ N) → N = ⊥ ∨ N = ⊤) →
      (∃ g x, Ad g x ≠ x) →
      ∀ f : K →ₗ[K] W, (∀ g c, Ad g (f c) = f c) → f = 0) := by
  refine ⟨fun B hB hinj x => ⟨?_, hinj.injOn, ?_⟩, fun hirr hnt f hf => ?_⟩
  · rintro y ⟨g, rfl⟩
    exact ⟨g, form_equivariant Ad B hB g x⟩
  · rintro ℓ ⟨g, rfl⟩
    exact ⟨Ad g x, ⟨g, rfl⟩, form_equivariant Ad B hB g x⟩
  · ext
    exact invariant_eq_zero Ad hirr hnt (f 1) (fun g => hf g 1)

end QOU.FiberAdjointOrbit
