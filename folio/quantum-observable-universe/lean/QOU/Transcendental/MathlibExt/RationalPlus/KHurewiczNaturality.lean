import QOU.Transcendental.MathlibExt.RationalPlus.BijOnKHurewicz

/-!
# RationalPlus: `kHurewicz_naturality`

* `kPrimitiveEquiv`: the isomorphism of `k ⊗ K_n(R)` with the primitive homology of `GL(R)`, for
  `n ≥ 2`.
* `kHurewicz_naturality`: the Hurewicz map is natural in the ring.

Archimedean step: T3 `kHurewicz_naturality`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

/-- The isomorphism of `k ⊗ K_n(R)` with the primitive homology of `GL(R)`, for `n ≥ 2`. -/
noncomputable def kPrimitiveEquiv (n : ℕ) : k ⊗[ℤ] Additive (KGroupSucc R (n + 1)) ≃ₗ[k]
    primitiveHomology k (stableGL R) (n + 2) :=
  LinearEquiv.ofBijective ((kHurewicz R k n).codRestrict _ fun t =>
    (bijOn_kHurewicz R k hk n).mapsTo (Set.mem_univ t))
    ⟨fun _ _ h => (bijOn_kHurewicz R k hk n).injOn (Set.mem_univ _) (Set.mem_univ _)
      (congrArg Subtype.val h), fun y => by
      obtain ⟨t, -, ht⟩ := (bijOn_kHurewicz R k hk n).surjOn y.2
      exact ⟨t, Subtype.ext ht⟩⟩

omit [Algebra ℚ k] [IsSemisimpleRing k] in
variable {R} in
/-- The Hurewicz map is natural in the ring. -/
theorem kHurewicz_naturality {S : Type u} [Ring S] (f : R →+* S) (n : ℕ)
    (t : k ⊗[ℤ] Additive (KGroupSucc R (n + 1))) :
    kHurewicz S k n (piTensor k (bglPlusMap f) (plusSpace.map_pt _) n t) =
      homologyMap k (mapStableGL f) (n + 2) (kHurewicz R k n t) :=
  (congrArg (plusSpace.homologyEquiv k (stableGL S) (n + 2))
    (hurewiczPi_naturality k (bglPlusMap f) (plusSpace.map_pt _) n t)).trans
    (plusSpace.homologyEquiv_naturality k (mapStableGL f) (n + 2) _)

end KTheory
