import BraidKnotOctonion.NoVolumeMassElement

/-! # No element of the algebra completes the mass to the volume scale: the whole statement -/

set_option autoImplicit false

namespace QOU.Torsion.NoVolumeMassElement

open QCalculus.VolumeScale QOU.Torsion.MassTraceMarkovClass

/-- **No mass element for the volume, every item.** Let `R` be a commutative ring with `q qi = 1`
and `(1 + q²) wi = 1`, contained in `L` where `ħ = 1 - qi` is a unit, let `ev : R →+* K` send `q` to
`1`, let `τ` be a linear form on a module `E` and `𝔪` the mass of a braid class. (1) If
`ev v ≠ 0`, no `Φ` has `ε 𝔪 + τ Φ = v / ħ²` in `L`. (2) If `ε 𝔪 + τ Φ = 0`, then `τ Φ = -ε 𝔪`, and
for a unit `ε` this is not `0` when `R` maps to a nonzero ring in which `q² - q + 1 = 0`. -/
theorem no_volume_mass_every_item {R K L E : Type*} [CommRing R] [CommRing K] [CommRing L]
    [AddCommGroup E] [Module R E] (q qi wi : R) (hqi : q * qi = 1) (w : Fin 2 → R)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (ev : R →+* K) (hev : ev q = 1)
    {i : R →+* L} (hi : Function.Injective i) {hbar : Lˣ} (hh : (hbar : L) = i (1 - qi))
    (τ : E →ₗ[R] R) (b : BraidClass) (ε : Rˣ) :
    (∀ v : R, ev v ≠ 0 →
      ¬ ∃ Φ : E, i (ε * massClass q qi wi hqi w hw h0 h1 b + τ Φ) * (hbar : L) ^ 2 = i v) ∧
    ∀ Φ : E, (ε : R) * massClass q qi wi hqi w hw h0 h1 b + τ Φ = 0 →
      τ Φ = -(ε * massClass q qi wi hqi w hw h0 h1 b) ∧
      ∀ {S : Type*} [CommRing S] [Nontrivial S] (φ : R →+* S), φ q ^ 2 - φ q + 1 = 0 → τ Φ ≠ 0 := by
  refine ⟨fun v hv ⟨Φ, h⟩ => mass_add_trace_ne q qi wi hqi w hw h0 h1 ev hev hi hh hv τ b ε Φ ?_,
    fun Φ h => ⟨by linear_combination h, fun {S} _ _ φ hφ => ?_⟩⟩
  · rw [vacuumVolumeScale, ← h, mul_assoc, ← mul_pow, Units.mul_inv, one_pow, mul_one]
  · refine trace_ne_zero_of_volume_zero φ q qi wi hφ hqi w hw h0 h1 hi hbar τ b ε.isUnit Φ ?_
    rw [h, map_zero, vacuumVolumeScale, zero_mul]

end QOU.Torsion.NoVolumeMassElement
