import QOU.Transcendental.QCalculus.CyclicDilogPentagon
import MathlibExt.PeriodLatticeBasis
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal
import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.EqConstMulOfEntireRatio

/-!
# `FaddeevRigidityReduction`, step 1 of 2: `uniqueUpToScalar_of_entire`

Split from `QOU.Transcendental.QCalculus.FaddeevRigidityReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRigidityReduction.lean`.

Archimedean step: T3 uniqueUpToScalar_of_entire
-/

open Complex Module
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.CyclicDilogPentagon
open PeriodLatticeBasis
open DoublyPeriodicLiouville
namespace QOU.QBeta.FaddeevRigidityReduction

/-- **Reduction of Faddeev–Volkov rigidity to entireness of the two solutions.**
For two `FaddeevPhi` solutions `Ψ, Φ` at the same `b` with `Φ` nowhere zero and
both entire, `∃ c, Ψ = c·Φ` follows from a basis `bas` of `ℂ` realizing the two
periods `⟨ib, i/b⟩` plus the dual `i/b`-periodicity of the ratio. The compact
`ib`-periodicity is **derived** here (nowhere-zero forces the quasi-period
prefactor nonzero), then upstream `ratio_const_of_doublyPeriodic` finishes. -/
theorem uniqueUpToScalar_of_entire
    {b : ℂ} {Φ Ψ : ℂ → ℂ} [FaddeevPhi b Φ] [FaddeevPhi b Ψ]
    (hΦe : Differentiable ℂ Φ) (hΨe : Differentiable ℂ Ψ)
    (hΦ0 : ∀ z, Φ z ≠ 0)
    (bas : Basis (Fin 2) ℝ ℂ) (hb0 : bas 0 = I * b) (hb1 : bas 1 = I / b)
    (hibinv : ∀ z, Ψ (z + I / b) / Φ (z + I / b) = Ψ z / Φ z) :
    ∃ c, ∀ z, Ψ z = c * Φ z := by
  -- ib-periodicity of the ratio, DERIVED (nowhere-zero ⇒ prefactor nonzero)
  have hib : ∀ z, Ψ (z + I * b) / Φ (z + I * b) = Ψ z / Φ z := by
    intro z
    have hP : (1 : ℂ) + Complex.exp (I * (Real.pi : ℂ) * (b : ℂ) ^ 2)
                * Complex.exp (2 * (Real.pi : ℂ) * b * z) ≠ 0 := by
      intro hP0
      have hq := phi_b_quasiperiod (b := b) (Φ := Φ) z
      rw [hP0, zero_mul] at hq
      exact hΦ0 z hq
    exact (ratio_ib_periodic (b := b) (Φ₁ := Ψ) (Φ₂ := Φ) z hP).symm
  -- feed both periods to the upstream doubly-periodic ratio Liouville lemma
  refine ratio_const_of_doublyPeriodic (b := bas) hΦe hΨe hΦ0 ?_
  rw [Fin.forall_fin_two]
  exact ⟨fun z => by rw [hb0]; exact hib z, fun z => by rw [hb1]; exact hibinv z⟩

end QOU.QBeta.FaddeevRigidityReduction
