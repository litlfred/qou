import QOU.FluidDynamics.DiscreteQuantumPressure

/-!
# The discrete quantum pressure sees only whether the amplitude is invertible

The discrete quantum pressure `Q_A = −(Δa)_A / a_A`
(`QOU.FluidDynamics.DiscreteQuantumPressure`) is unchanged when the amplitude is
rescaled by a unit (`qp_smul`), and it collapses to `0` at a site where the
amplitude is not a unit (`qp_of_not_isUnit`). This is the same dichotomy as for
the Haar averaging: an invertible `c = ∫ ∘ η` can be normalised away
(`avg_rescaled_idem`), and `c = 0` degenerates (`avg_sq_zero`).

What is proved here is the pressure side only. That the pressure amplitude at
the vacuum is the Haar value `c` is NOT derived: the amplitude is an input of
`DiscreteQuantumPressure`.
-/

namespace QOU.VariationalBicomplex

open QOU.FluidDynamics.DiscreteQuantumPressure

variable {K V : Type*} [CommRing K] [Fintype V]

/-- **A non-invertible amplitude gives zero pressure.** -/
theorem qp_of_not_isUnit (κ : V → V → K) (a : V → K) (A : V) (h : ¬ IsUnit (a A)) :
    qp κ a A = 0 := by
  unfold qp
  rw [Ring.inverse_non_unit _ h, mul_zero]

/-- **The pressure does not see the normalisation.** Rescaling the amplitude by the
inverse of an invertible `c` (the normalising step) leaves the pressure unchanged. -/
theorem qp_normalise (κ : V → V → K) (a : V → K) (c : K) (hc : IsUnit c) (A : V) :
    qp κ (fun B => Ring.inverse c * a B) A = qp κ a A :=
  qp_smul κ a _ (by rw [← hc.unit_spec, Ring.inverse_unit]; exact Units.isUnit _) A

end QOU.VariationalBicomplex
