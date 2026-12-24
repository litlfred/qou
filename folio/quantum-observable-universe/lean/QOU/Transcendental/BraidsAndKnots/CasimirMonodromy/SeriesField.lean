import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenericPoints
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The field of fractions of `ℂ⟦h⟧`

`KS` is the field of fractions of `ℂ⟦h⟧`. It contains the convergent power series (`toK`), so also `s = e^{2πih}`, and `sK_mul`: `s · e^{−2πih} = 1`.

Archimedean step: T3 `sK_mul`
-/

set_option autoImplicit false

namespace KZHolonomy

open ConvergentSeries PowerSeries KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl

/-- The field of fractions of `ℂ⟦h⟧`. -/
abbrev KS : Type := FractionRing ℂ⟦X⟧

/-- The inclusion of the convergent power series. -/
noncomputable def toK {r : ℝ} (hr : 0 ≤ r) : Conv r hr →+* KS := (algebraMap ℂ⟦X⟧ KS).comp (Conv r hr).val.toRingHom

/-- `s = e^{2πih}` in `K`. -/
noncomputable def sK : KS := toK zero_le_one (sS 1 zero_le_one)

/-- `s⁻¹` in `K`. -/
noncomputable def siK : KS := toK zero_le_one (siS 1 zero_le_one)

theorem sK_mul : sK * siK = 1 := by rw [sK, siK, ← map_mul, sS_mul one_pos, map_one]

/-- The inclusion of the constants. -/
noncomputable def cK : ℂ →+* KS := (algebraMap ℂ⟦X⟧ KS).comp C

instance : CharZero KS := charZero_of_injective_ringHom cK.injective

end KZHolonomy
