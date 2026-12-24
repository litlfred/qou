import MathlibExt.DGBimodule.Homogeneous
import MathlibExt.DGBimodule.Lifting

/-!
# The map `1 - d s - s d`

For a homogeneous linear map `s` of degree `-1` on a complex, `hpi` is the map `1 - d s - s d`, which is homotopic to the identity.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- The map `π = 1 - d s - s d`. -/
def hpi (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) : X.X →ₗ[R] X.X := LinearMap.id - (X.d ∘ₗ s + s ∘ₗ X.d)

theorem hpi_apply (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) (x : X.X) : hpi X s x = x - (X.d (s x) + s (X.d x)) := rfl

theorem eq_hpi (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) (x : X.X) : x = hpi X s x + (X.d (s x) + s (X.d x)) :=
  (sub_add_cancel _ _).symm

theorem hpi_mem {X : BiCpx 𝒮 𝒯} {s : X.X →ₗ[R] X.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ X.gr (p, g), s x ∈ X.gr (p - 1, g))
    {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) : hpi X s x ∈ X.gr i := by
  have h1 := X.d_mem (hs i.1 i.2 x hx)
  have h2 := hs _ _ _ (X.d_mem (p := i.1) (g := i.2) hx)
  rw [sub_add_cancel] at h1
  rw [add_sub_cancel_right] at h2
  exact sub_mem hx (add_mem h1 h2)

end MathlibExt.DGBimodule
