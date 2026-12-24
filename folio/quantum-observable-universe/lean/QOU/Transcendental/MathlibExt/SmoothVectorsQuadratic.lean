import QOU.Transcendental.MathlibExt.SmoothVectorsQuadratic.SmoothingComm

/-!
# Invariant quadratic elements act on the smooth vectors and commute with the smoothing operators

Let `A` be a real Banach algebra of finite dimension and let `π` be a strongly continuous orthogonal
representation of `Aˣ` in a real Hilbert space.  A tensor `t` in `A ⊗ A` acts on the smooth vectors
by the products `ρ(x) ρ(y)`.  If `t` is invariant under conjugation by the units, such as the
Casimir tensor of an invariant bilinear form, then its action commutes with `π(g)` for all units
`g`, and with the smoothing operators `v ↦ ∫ f(w) π(w) v dw`.  The second statement contains no
estimate of a derivative.  It follows from the first by the density of the smooth vectors.

* `SmoothVectors.quad`: the action of `A ⊗ A`.
* `SmoothVectors.inner_quad_left`: the adjoint of the action of a tensor.
* `SmoothVectors.quad_apply_comm`: an invariant tensor commutes with the group.
* `SmoothVectors.quad_smoothing_comm`: an invariant tensor commutes with the smoothing operators.

Archimedean step: T3 `SmoothVectors.quad_smoothing_comm`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology TensorProduct InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

/-- **An invariant tensor commutes with the smoothing operators.** -/
theorem quad_smoothing_comm [FiniteDimensional ℝ A] [CompleteSpace H] [IsFiniteMeasureOnCompacts l]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    (hf : Continuous f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) {t : A ⊗[ℝ] A}
    (ht : ∀ g : Aˣ, TensorProduct.map (conj g) (conj g) t = t) (v : smoothVectors π)
    (hv : smoothing π l f v ∈ smoothVectors π) :
    (quad π t ⟨smoothing π l f v, hv⟩ : H) = smoothing π l f (quad π t v) :=
  smoothing_comm hπc hf hK hKu hfK (inner_quad_left hπ t) (fun g v => quad_apply_comm π (ht g) v) v hv

end MathlibExt.SmoothVectors
