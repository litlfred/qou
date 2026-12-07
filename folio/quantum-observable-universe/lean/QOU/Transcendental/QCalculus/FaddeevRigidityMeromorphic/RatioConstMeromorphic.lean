import QOU.Transcendental.QCalculus.FaddeevRigidityMeromorphic.UniqueUpToScalarMeromorphic

/-!
# `FaddeevRigidityMeromorphic`, step 2 of 3: `ratio_const_meromorphic`

Split from `QOU.Transcendental.QCalculus.FaddeevRigidityMeromorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRigidityMeromorphic.lean`.

Archimedean step: T1 ratio_const_meromorphic
-/

open Complex Module
open DoublyPeriodicLiouville
namespace QOU.QBeta.FaddeevRigidityMeromorphic

/-- **Corollary — proportionality of the entire ratio itself.** Under the same
hypotheses the ratio `r` is the constant `c`, so on the nonvanishing locus of `Φ`
the two solutions agree up to that one scalar. This is the form fed back into the
`FaddeevPhi` rigidity statement once bricks (b/c) pin `hr_entire` for `Φ_b`. -/
theorem ratio_const_meromorphic
    {Φ Ψ r : ℂ → ℂ} {bas : Basis (Fin 2) ℝ ℂ}
    (hr_entire : Differentiable ℂ r)
    (hr_ratio : ∀ z, Φ z ≠ 0 → r z = Ψ z / Φ z)
    (hper : ∀ i, ∀ z, r (z + bas i) = r z) :
    ∃ c, (∀ z, r z = c) ∧ (∀ z, Φ z ≠ 0 → Ψ z = c * Φ z) := by
  obtain ⟨c, hc⟩ := const_of_doublyPeriodic hr_entire hper
  refine ⟨c, hc, fun z hz => ?_⟩
  have hratio : Ψ z / Φ z = c := by rw [← hr_ratio z hz, hc z]
  exact (div_eq_iff hz).mp hratio

end QOU.QBeta.FaddeevRigidityMeromorphic
