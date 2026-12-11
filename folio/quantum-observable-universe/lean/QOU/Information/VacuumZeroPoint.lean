import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The vacuum zero point of the quantum pressure, and photon pressure (algebraic)

Docs: `docs/audits/2026-12-07-vacuum-quantum-pressure-language.md`. Over a commutative ring; no
field and no analysis. The archimedean half (pressure as a derivative) is
`QOU.Transcendental.Information.VacuumZeroPointPressure`.

1. **Vacuum zero point.** The excess action `τ x - τ 1` of `prop:quantum-ideal-gas-law`
   vanishes on the vacuum `1`; with the normalisation `τ 1 = 1` it is `τ x - 1`; the
   conjectured anomaly factor `1 + ħ² · (excess) / [2]` is `1` at the vacuum
   (`excessAction_one`, `excessAction_eq_sub_one`, `anomalyFactor_vacuum`).
3. **Photon pressure.** For a finite photon distribution, weights `w i` on null momenta
   `(E i, p i)` with `|p i|² = E i²` and `E i` a unit, the kinetic stress `T^{μν} = Σ w i k^μ k^ν / E i` has
   zero Minkowski trace whatever the distribution (`photonStress_trace_zero`). If it is
   isotropic, `3 P = u` (`photon_isotropic_pressure`). A vacuum (cosmological) stress has
   `P = -u`, so an isotropic photon distribution has vacuum stress only when `u = 0`
   (`photon_not_vacuum`).

Nothing here uses a measured value.
-/

namespace QOU.Information.VacuumZeroPoint

open Finset

/-! ## 1. Vacuum zero point -/

section ZeroPoint

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Excess action over the vacuum: `τ x - τ 1`. -/
def excessAction (τ : A →ₗ[R] R) (x : A) : R := τ x - τ 1

theorem excessAction_one (τ : A →ₗ[R] R) : excessAction τ 1 = 0 := sub_self _

/-- With the Markov normalisation `τ 1 = 1`, the excess action is `τ x - 1`. -/
theorem excessAction_eq_sub_one (τ : A →ₗ[R] R) (hτ : τ 1 = 1) (x : A) :
    excessAction τ x = τ x - 1 := by
  rw [excessAction, hτ]

end ZeroPoint

section Factor

variable {R : Type*} [CommRing R]

/-- The conjectured anomaly factor `1 + ħ² S / [2]` of `prop:quantum-ideal-gas-law`, with
`dinv` the inverse of `[2] = q + q⁻¹` (given, so no field is needed). -/
def anomalyFactor (hbar dinv S : R) : R := 1 + hbar ^ 2 * S * dinv

/-- The anomaly factor is `1` at zero excess action. -/
theorem anomalyFactor_zero (hbar dinv : R) : anomalyFactor hbar dinv 0 = 1 := by
  simp [anomalyFactor]

/-- A gas of vacuum knots gets no correction. -/
theorem anomalyFactor_vacuum {A : Type*} [Ring A] [Algebra R A] (τ : A →ₗ[R] R)
    (hbar dinv : R) : anomalyFactor hbar dinv (excessAction τ 1) = 1 := by
  rw [excessAction_one, anomalyFactor_zero]

end Factor

/-! ## 3. Photon pressure -/

section Photon

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]

/-- Energy density `T^{00} = Σ w E` of a photon distribution. -/
def energyDensity (w E : ι → R) : R := ∑ i, w i * E i

/-- Spatial stress `T^{jk} = Σ w p_j p_k / E`, with `Einv i` the inverse of `E i`. -/
def spatialStress (w Einv : ι → R) (p : ι → Fin 3 → R) (j k : Fin 3) : R :=
  ∑ i, w i * p i j * p i k * Einv i

/-- The Minkowski trace `-T^{00} + Σ_j T^{jj}` of the stress of photons is zero, for every
distribution of weights and null momenta. -/
theorem photonStress_trace_zero (w E Einv : ι → R) (p : ι → Fin 3 → R)
    (hinv : ∀ i, E i * Einv i = 1) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2) :
    -energyDensity w E + ∑ j, spatialStress w Einv p j j = 0 := by
  unfold energyDensity spatialStress
  rw [Finset.sum_comm, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun i _ => ?_
  have h : ∑ j, w i * p i j * p i j * Einv i = (∑ j, p i j ^ 2) * (w i * Einv i) := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [h, hnull i]
  linear_combination (w i * E i) * hinv i

/-- An isotropic photon distribution, `T^{jj} = P` for each `j`, has `3 P = u`. -/
theorem photon_isotropic_pressure (w E Einv : ι → R) (p : ι → Fin 3 → R)
    (hinv : ∀ i, E i * Einv i = 1) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2) (P : R)
    (hiso : ∀ j, spatialStress w Einv p j j = P) :
    3 * P = energyDensity w E := by
  have h := photonStress_trace_zero w E Einv p hinv hnull
  simp only [hiso, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  push_cast at h
  linear_combination h

/-- A vacuum (cosmological) stress has pressure `-u`. An isotropic photon distribution has
it only when `u = 0` (`2` a unit). -/
theorem photon_not_vacuum (w E Einv : ι → R) (p : ι → Fin 3 → R)
    (hinv : ∀ i, E i * Einv i = 1) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2)
    (h2 : IsUnit (2 : R)) (hiso : ∀ j, spatialStress w Einv p j j = -energyDensity w E) :
    energyDensity w E = 0 := by
  have h := photon_isotropic_pressure w E Einv p hinv hnull _ hiso
  have h4 : (2 : R) * (2 * energyDensity w E) = 0 := by linear_combination -h
  have h4' := (h2.mul_right_eq_zero).1 h4
  exact (h2.mul_right_eq_zero).1 h4'

end Photon

end QOU.Information.VacuumZeroPoint
