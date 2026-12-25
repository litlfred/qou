import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierScale

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 energy_strictAnti
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

/-- **A larger decay energy lowers the barrier integral** at a given radius. The integral runs to
any common end `M`; beyond the turning point the root of a negative number is `0`. -/
theorem energy_strictAnti {κ Q Q' R M : ℝ} (hR : 0 < R) (hM : R < M) (hQ : Q < Q')
    (hsub : Q < κ / R) :
    ∫ r in R..M, √(κ / r - Q') < ∫ r in R..M, √(κ / r - Q) := by
  have hc : ∀ q : ℝ, ContinuousOn (fun r => √(κ / r - q)) (Icc R M) := fun q =>
    ((continuousOn_const.div continuousOn_id fun r hr => (hR.trans_le hr.1).ne').sub
      continuousOn_const).sqrt
  refine integral_lt_integral_of_continuousOn_of_le_of_exists_lt hM (hc Q') (hc Q)
    (fun r _ => sqrt_le_sqrt (by linarith)) ⟨R, left_mem_Icc.mpr hM.le, ?_⟩
  exact sqrt_lt_sqrt_iff_of_pos (by linarith) |>.mpr (by linarith)

end QOU.Transcendental.Nuclear.CoulombBarrierReal
