import BraidKnotOctonion.BraidTraceNeverZero
import BraidKnotOctonion.MassClassNotVacuumVolumeScale

/-!
# No element of the Hecke algebra completes the mass to a volume

Suppose that the mass of a braid class, plus the trace of some element of the Hecke algebra, equals
the vacuum volume scale `v / ħ ^ 2`. All traces lie in the ground ring, and the ground ring can be
evaluated at `q = 1`, where `ħ = 0`. So `v` vanishes at `q = 1` (`mass_add_trace_ne`). For a link of volume
zero the sum would be zero, so the added trace would be minus the mass (`trace_eq_neg_mass`), and it is not
zero (`trace_ne_zero_of_volume_zero`).
-/

set_option autoImplicit false

namespace QOU.Torsion.NoVolumeMassElement

open QCalculus.VolumeScale QOU.Torsion.MassTraceMarkovClass

variable {R K L E : Type*} [CommRing R] [CommRing K] [CommRing L] [AddCommGroup E] [Module R E]

/-- **No element completes the mass to a volume.** `E` is a module over the ground ring `R`, such as a
Hecke algebra, `τ` a linear form on it, such as a trace, and `ε` a coefficient, such as a sign. If `v` is not
zero at `q = 1`, then `ε` times the mass of `b` plus `τ Φ` is not `v / ħ ^ 2`, for every `Φ` in `E`. -/
theorem mass_add_trace_ne (q qi wi : R) (hqi : q * qi = 1) (w : Fin 2 → R)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (ev : R →+* K) (hev : ev q = 1)
    {i : R →+* L} (hi : Function.Injective i) {hbar : Lˣ} (hh : (hbar : L) = i (1 - qi))
    {v : R} (hv : ev v ≠ 0) (τ : E →ₗ[R] R) (b : BraidClass) (ε : R) (Φ : E) :
    i (ε * massClass q qi wi hqi w hw h0 h1 b + τ Φ) ≠ vacuumVolumeScale hbar (i v) :=
  ne_vacuumVolumeScale ev hi hqi hev hv hh _

/-- **Volume zero.** If the sum is the vacuum volume scale of `0`, then the added trace is minus `ε` times
the mass. -/
theorem trace_eq_neg_mass (q qi wi : R) (hqi : q * qi = 1) (w : Fin 2 → R)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    {i : R →+* L} (hi : Function.Injective i) (hbar : Lˣ) (τ : E →ₗ[R] R) (b : BraidClass) (ε : R)
    (Φ : E) (h : i (ε * massClass q qi wi hqi w hw h0 h1 b + τ Φ) = vacuumVolumeScale hbar 0) :
    τ Φ = -(ε * massClass q qi wi hqi w hw h0 h1 b) := by
  rw [vacuumVolumeScale, zero_mul, ← map_zero i] at h
  linear_combination hi h

/-- In the case of volume zero the added trace is not zero, for `ε` a unit and a ground ring with a map `φ`
to a nontrivial ring where `q ^ 2 - q + 1 = 0`. -/
theorem trace_ne_zero_of_volume_zero {S : Type*} [CommRing S] [Nontrivial S] (φ : R →+* S)
    (q qi wi : R) (hφ : φ q ^ 2 - φ q + 1 = 0) (hqi : q * qi = 1) (w : Fin 2 → R)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    {i : R →+* L} (hi : Function.Injective i) (hbar : Lˣ) (τ : E →ₗ[R] R) (b : BraidClass) {ε : R}
    (hε : IsUnit ε) (Φ : E)
    (h : i (ε * massClass q qi wi hqi w hw h0 h1 b + τ Φ) = vacuumVolumeScale hbar 0) : τ Φ ≠ 0 := by
  rw [trace_eq_neg_mass q qi wi hqi w hw h0 h1 hi hbar τ b ε Φ h, neg_ne_zero, Ne, hε.mul_right_eq_zero]
  exact BraidTraceNeverZero.massClass_ne_zero (q := q) (qi := qi) (wi := wi) (φ := φ) (hφ := hφ) hqi w hw h0 h1 b

end QOU.Torsion.NoVolumeMassElement
