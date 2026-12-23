import QOU.Transcendental.MathlibExt.SmoothingDerivative.LieHomSmoothing

/-!
# The Lie algebra action on smoothed vectors

Let `A` be a real Banach algebra of finite dimension and `π` a strongly continuous orthogonal
representation of `Aˣ`.  For a smooth vector `v` and `x` in `A` the Lie algebra element `x` can be
applied under the integral that defines the smoothing of `v`.  The function that is integrated,
`g ↦ ρ(x) π(g) v`, is continuous, so along weights that concentrate at `1` the vectors
`ρ(x) (smoothing of v)` converge to `ρ(x) v`.

* `SmoothVectors.continuous_lieHom_apply`: the continuity.
* `SmoothVectors.lieHom_smoothing`: the Lie algebra acts under the integral.
* `SmoothVectors.tendsto_lieHom_smoothing`: the convergence.

Archimedean step: T3 `SmoothVectors.tendsto_lieHom_smoothing`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory Filter EquivariantDecomposition
open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable [FiniteDimensional ℝ A] [CompleteSpace H] [MeasurableSpace A] [BorelSpace A]
  {l : Measure Aˣ} [IsFiniteMeasureOnCompacts l] {U : Subgroup Aˣ}

/-- **The Lie algebra action on the smoothings of a smooth vector converges** to its action on the
vector. -/
theorem tendsto_lieHom_smoothing [l.IsMulLeftInvariant]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v) {ι : Type*}
    {r : Filter ι} (w : ι → Weight U) (hw : ∀ {h : Aˣ → H}, Continuous h →
      Tendsto (fun i => ∫ g : Aˣ, (w i).f g • h g ∂l) r (𝓝 (h 1))) (x : A) (v : smoothVectors π) :
    Tendsto (fun i => (lieHom π x ⟨smoothing π l (w i).f v, smoothing_mem hπc _ (w i).contDiff
      (w i).isCompact (w i).subset (w i).eq_zero⟩ : H)) r (𝓝 (lieHom π x v)) := by
  have h := hw (continuous_lieHom_apply x v)
  have h₁ : restrict π 1 v = v := Subtype.ext (by
    change π 1 v = v
    rw [map_one]
    rfl)
  rw [h₁] at h
  exact h.congr fun i => (lieHom_smoothing hπ hπc (w i) x v).symm

end MathlibExt.SmoothVectors
