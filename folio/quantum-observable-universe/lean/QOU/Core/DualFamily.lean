import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.RingTheory.FiniteType

/-!
# QOU.Core.DualFamily — a dual family of the right size gives coordinates

Over a commutative ring `K`, let `E` be a free module with a basis indexed by the finite set `ι`. If functionals `l k` and
vectors `R m` satisfy `l k (R m) = δ k m`, then `x = ∑ l m x • R m` for every `x`. The reason is that `x ↦ (l k x)` is a
surjection between free modules of the same finite rank, and such a map is injective (Orzech).
-/

set_option autoImplicit false

namespace QOU.Core.DualFamily


/-- **Dual functionals give coordinates.** -/
theorem eq_sum_of_dual {K E ι : Type*} [CommRing K] [AddCommGroup E] [Module K E] [Fintype ι] [DecidableEq ι]
    (e : E ≃ₗ[K] (ι → K)) {R : ι → E} {l : ι → E →ₗ[K] K} (h : ∀ k m, l k (R m) = if k = m then 1 else 0) (x : E) :
    x = ∑ m, l m x • R m := by
  have hk : ∀ (c : ι → K) k, l k (∑ m, c m • R m) = c k := fun c k => by simp [h]
  have hsurj : Function.Surjective ((LinearMap.pi l) ∘ₗ (e.symm : (ι → K) →ₗ[K] E)) := fun c =>
    ⟨e (∑ m, c m • R m), funext fun k => by simp [h]⟩
  have hinj := OrzechProperty.injective_of_surjective_endomorphism _ hsurj
  have h1 : e x = e (∑ m, l m x • R m) := hinj (funext fun k => by simp [h])
  exact e.injective h1

end QOU.Core.DualFamily
