import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.FiniteType

/-!
# MathlibExt.DualFamily — a dual family of the right size gives coordinates

Over a commutative ring `K`, let `E` be a module isomorphic to `ι → K` for a finite set `ι`. If linear functions `l k` and
elements `R m` satisfy `l k (R m) = δ k m`, then `x = ∑ l m x • R m` for every `x`. The reason is that `x ↦ (l k x)` is a
surjection between free modules of the same finite rank, and such a map is injective
(`OrzechProperty.injective_of_surjective_endomorphism` in Mathlib).
-/

set_option autoImplicit false

namespace MathlibExt.DualFamily

/-- **Dual functions give coordinates.** -/
theorem eq_sum_of_dual {K E ι : Type*} [CommRing K] [AddCommGroup E] [Module K E] [Fintype ι] [DecidableEq ι]
    (he : Nonempty (E ≃ₗ[K] (ι → K))) {R : ι → E} {l : ι → E → K} (hl : ∀ k, IsLinearMap K (l k))
    (h : ∀ k m, l k (R m) = if k = m then 1 else 0) (x : E) : x = ∑ m, l m x • R m := by
  obtain ⟨e⟩ := he
  let L : ι → E →ₗ[K] K := fun k => (hl k).mk' _
  have hL : ∀ k y, L k y = l k y := fun k y => rfl
  have hk : ∀ (c : ι → K) k, L k (∑ m, c m • R m) = c k := fun c k => by
    rw [map_sum]
    simp only [map_smul]
    simp only [hL, h, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have hsurj : Function.Surjective ((LinearMap.pi L) ∘ₗ (e.symm : (ι → K) →ₗ[K] E)) := fun c =>
    ⟨e (∑ m, c m • R m), funext fun k => by simpa using hk c k⟩
  have hinj := OrzechProperty.injective_of_surjective_endomorphism _ hsurj
  exact e.injective (hinj (funext fun k => by simpa [-map_sum] using (hL k x).trans (hk (fun m => l m x) k).symm))

end MathlibExt.DualFamily
