import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic

/-!
# Invariant closed one-forms and the Ricci tensor

In Lemma 5.1 Butruille uses Myers' theorem: a homogeneous nearly Kähler space has positive Ricci
tensor, so its fundamental group is finite, and the list of Lie algebras is cut down by this. For an
invariant metric the part about closed one-forms is algebra, and this file proves that part.

Let `𝔤 = 𝔥 ⊕ 𝔪` be a reductive pair with an invariant metric `g` on `𝔪`. The Levi-Civita connection
is a map `Λ : 𝔪 → End 𝔪` with skew values and `Λ x y - Λ y x = [x, y]_𝔪`. The curvature is
`R(x, y) z = Λ x (Λ y z) - Λ y (Λ x z) - Λ [x, y]_𝔪 z - [[x, y]_𝔥, z]`. An invariant one-form is
`g(v, ·)` for a `v` with `[𝔥, v] = 0`. It is closed exactly if `g(Λ x v, y)` is symmetric in `x` and
`y`.

* `ricci_of_closed`: for such a `v`, `Ric(v, v) = -tr (A ∘ A)` with `A x = Λ x v`. This is Bochner's
  formula. No integral is needed, because an invariant function is constant.
* `eq_zero_of_ricci`: if `Ric(v, v) = c g(v, v)`, where `c g(v, v) + tr (A ∘ A)` is anisotropic, as
  it is over `ℝ` for `c > 0`, then `v = 0`.

`ThreeSymmetricEinstein` proves that a nearly Kähler metric in dimension 6 has such a Ricci tensor.
-/

namespace MathlibExt.ThreeSymmetric

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The map `x ↦ Λ x v`, the covariant derivative of the invariant vector `v`. -/
def covariant (Λ : M →ₗ[R] Module.End R M) (v : M) : Module.End R M := Λ.flip v

/-- The map `x ↦ R(x, v) v`, whose trace is `Ric(v, v)`. The map `ρ` is `x ↦ [[x, v]_𝔥, v]`. -/
def jacobi (Λ : M →ₗ[R] Module.End R M) (ρ : Module.End R M) (v : M) : Module.End R M :=
  covariant Λ (Λ v v) - Λ v * covariant Λ v - covariant Λ v * (covariant Λ v - Λ v) - ρ

theorem jacobi_apply (Λ : M →ₗ[R] Module.End R M) (ρ : Module.End R M) (v x : M) :
    jacobi Λ ρ v x = Λ x (Λ v v) - Λ v (Λ x v) - Λ (Λ x v - Λ v x) v - ρ x := rfl

variable {g : LinearMap.BilinForm R M} {Λ : M →ₗ[R] Module.End R M} {v : M}

/-- **Bochner's formula for an invariant closed one-form.** -/
theorem ricci_of_closed (hg : ∀ x, (∀ y, g x y = 0) → x = 0)
    (hskew : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (h2 : IsUnit (2 : R))
    (hsymm : ∀ x y, g x y = g y x) (hclosed : ∀ x y, g (Λ x v) y = g (Λ y v) x) :
    LinearMap.trace R M (jacobi Λ 0 v) =
      -LinearMap.trace R M (covariant Λ v * covariant Λ v) := by
  have h0 : Λ v v = 0 := hg _ fun y => by
    have h1 : 2 * g (Λ y v) v = 0 := by
      linear_combination hskew y v v - hsymm v (Λ y v)
    rw [hclosed]
    exact h2.mul_right_eq_zero.1 h1
  have h3 : covariant Λ (Λ v v) = 0 := by rw [h0]; exact map_zero _
  rw [jacobi, h3, mul_sub, map_sub, map_sub, map_sub, map_sub, map_zero,
    LinearMap.trace_mul_comm R (Λ v)]
  ring

/-- If the Ricci tensor is a multiple `c` of the metric, an invariant closed one-form is zero. The
hypothesis `hpos` holds over `ℝ` for `c > 0`: `A` is symmetric, so the trace of `A ∘ A` is a sum of
squares. -/
theorem eq_zero_of_ricci (hg : ∀ x, (∀ y, g x y = 0) → x = 0)
    (hskew : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (h2 : IsUnit (2 : R))
    (hsymm : ∀ x y, g x y = g y x) (hclosed : ∀ x y, g (Λ x v) y = g (Λ y v) x) {c : R}
    (hric : LinearMap.trace R M (jacobi Λ 0 v) = c * g v v)
    (hpos : ∀ (A : Module.End R M) (w : M), (∀ x y, g (A x) y = g (A y) x) →
      c * g w w + LinearMap.trace R M (A * A) = 0 → w = 0) : v = 0 := by
  refine hpos (covariant Λ v) v hclosed ?_
  rw [← hric, ricci_of_closed hg hskew h2 hsymm hclosed, neg_add_cancel]

end MathlibExt.ThreeSymmetric
