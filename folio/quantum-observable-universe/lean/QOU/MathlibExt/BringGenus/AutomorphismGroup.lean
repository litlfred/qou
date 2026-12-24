import QOU.MathlibExt.BringGenus.PermutationAutomorphisms
import QOU.MathlibExt.BringGenus.Automorphisms

/-!
# `Aut(F/k) ≅ S₅` for Bring's curve

`IsBring.autEquivPerm`: for `IsBring k z` with a primitive fifth root of unity in `k` and
`30 ≠ 0`, there is a group isomorphism `S₅ ≃* Aut(F/k)` sending `π` to the automorphism with
`zᵢ / zⱼ ↦ z_{π i} / z_{π j}`. Every automorphism permutes the coordinates
(`IsBring.automorphism`, Y3); every permutation comes from exactly one automorphism, and only
the identity fixes all ratios (N4).
-/

set_option autoImplicit false

namespace RiemannRoch

namespace Hyperelliptic

/-- **The automorphism group of Bring's curve is `S₅`.** -/
theorem IsBring.autEquivPerm {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    {z : Fin 5 → F} (h : IsBring k z) {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) :
    ∃ φ : Equiv.Perm (Fin 5) ≃* (F ≃ₐ[k] F), ∀ π i j, φ π (z i / z j) = z (π i) / z (π j) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  exact IsBring.exists_mulEquiv h h2 h5 fun σ => RiemannRoch.IsBring.automorphism h hζ h30 σ

end Hyperelliptic

end RiemannRoch
