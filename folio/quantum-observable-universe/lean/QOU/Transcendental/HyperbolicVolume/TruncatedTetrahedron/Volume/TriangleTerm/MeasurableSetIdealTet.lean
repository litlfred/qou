import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolShape
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv

/-!
# The term of a boundary triangle: `measurableSet_idealTet`

A step of `TriangleTerm.lean`.

Archimedean step: T3 measurableSet_idealTet
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

theorem measurableSet_idealTet (w : Fin 4 → Option ℂ) : MeasurableSet (idealTet w) := by
  have h1 : idealTet w = liftH ⁻¹' ⋃ n : ℕ,
      (fun μ : Fin 4 → ℝ => ∑ i, μ i • liftB (w i)) '' Icc 0 (fun _ => (n : ℝ)) := by
    ext p; simp only [idealTet, mem_setOf_eq, mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨μ, hμ, h⟩
      obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
      exact ⟨n, μ, ⟨fun i => hμ i, fun i =>
        (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn⟩, h.symm⟩
    · rintro ⟨n, μ, hμ, h⟩; exact ⟨μ, hμ.1, h.symm⟩
  rw [h1]
  exact measurable_liftH (MeasurableSet.iUnion fun n =>
    ((isCompact_Icc).image (by fun_prop)).isClosed.measurableSet)

end QOU.HyperbolicVolume.TruncatedTetrahedron
