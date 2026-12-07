import QOU.Transcendental.Information.IdealGasFreeEnergy
import Mathlib.Algebra.BigOperators.Fin

/-!
# The vacuum zero point of the quantum pressure, and photon pressure

Docs: `docs/audits/2026-12-07-vacuum-quantum-pressure-language.md`.

1. **Vacuum zero point** (ring level). The excess action `τ x - τ 1` of
   `prop:quantum-ideal-gas-law` vanishes on the vacuum `1` once the trace is normalised,
   `τ 1 = 1`, and the conjectured anomaly factor `1 + ħ² · (excess) / [2]` is then `1`
   (`excessAction_one`, `anomalyFactor_vacuum`).
2. **Pressure of the vacuum and of an unknot gas** (archimedean). With no knots, `P V = 0`
   (`pV_vacuum`). A gas of `N` vacuum knots still has `P V = N T`: the leading law does not
   see the action at all (`pV_independent_of_action`). So "the unknot is the vacuum" and
   "a gas of unknots" cannot both hold with the unknot counted in `N`.
3. **Photon pressure** (any field). For a finite photon distribution, weights `w i` on null
   momenta `(E i, p i)` with `|p i|² = E i²`, the kinetic stress
   `T^{μν} = Σ w i k^μ k^ν / E i` has zero Minkowski trace whatever the distribution
   (`photonStress_trace_zero`). If it is isotropic, `3 P = u` (`photon_isotropic_pressure`).
   A vacuum (cosmological) stress has `P = -u`, so an isotropic photon distribution has
   vacuum stress only when `u = 0` (`photon_not_vacuum`).

Nothing here uses a measured value. `T` is a free parameter.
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

variable {K : Type*} [Field K]

/-- The conjectured anomaly factor `1 + ħ² S / (q + q⁻¹)` of `prop:quantum-ideal-gas-law`. -/
def anomalyFactor (hbar q S : K) : K := 1 + hbar ^ 2 * S / (q + q⁻¹)

/-- The anomaly factor is `1` at zero excess action. -/
theorem anomalyFactor_zero (hbar q : K) : anomalyFactor hbar q 0 = 1 := by
  simp [anomalyFactor]

/-- A gas of vacuum knots gets no correction. -/
theorem anomalyFactor_vacuum {A : Type*} [Ring A] [Algebra K A] (τ : A →ₗ[K] K)
    (hbar q : K) : anomalyFactor hbar q (excessAction τ 1) = 1 := by
  rw [excessAction_one, anomalyFactor_zero]

end Factor

/-! ## 2. Pressure of the vacuum and of an unknot gas -/

section Archimedean

open IdealGasSiteCounting

/-- No knots: `P V = 0`. -/
theorem pV_vacuum (T c x : ℝ) (hx : 0 < x) :
    -x * deriv (freeEnergyExt T 0 c) x = 0 := by
  simpa using pV_eq_NT T 0 c x hx

/-- The leading law does not depend on the single-knot weight `c = log γ_N(z)`, so a gas
of `N` vacuum knots, whose action is zero, still has `P V = N T`. -/
theorem pV_independent_of_action (T : ℝ) (N : ℕ) (c c' x : ℝ) (hx : 0 < x) :
    -x * deriv (freeEnergyExt T N c) x = -x * deriv (freeEnergyExt T N c') x := by
  rw [pV_eq_NT T N c x hx, pV_eq_NT T N c' x hx]

end Archimedean

/-! ## 3. Photon pressure -/

section Photon

variable {K : Type*} [Field K] {ι : Type*} [Fintype ι]

/-- Energy density `T^{00} = Σ w E` of a photon distribution. -/
def energyDensity (w E : ι → K) : K := ∑ i, w i * E i

/-- Spatial stress `T^{jk} = Σ w p_j p_k / E`. -/
def spatialStress (w E : ι → K) (p : ι → Fin 3 → K) (j k : Fin 3) : K :=
  ∑ i, w i * p i j * p i k / E i

/-- The Minkowski trace `-T^{00} + Σ_j T^{jj}` of the stress of photons is zero, for every
distribution of weights and null momenta. -/
theorem photonStress_trace_zero (w E : ι → K) (p : ι → Fin 3 → K)
    (hE : ∀ i, E i ≠ 0) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2) :
    -energyDensity w E + ∑ j, spatialStress w E p j j = 0 := by
  unfold energyDensity spatialStress
  rw [Finset.sum_comm, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun i _ => ?_
  have h : ∑ j, w i * p i j * p i j / E i = (∑ j, p i j ^ 2) * (w i / E i) := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [h, hnull i]
  field_simp [hE i]
  ring

/-- An isotropic photon distribution, `T^{jj} = P` for each `j`, has `3 P = u`. -/
theorem photon_isotropic_pressure (w E : ι → K) (p : ι → Fin 3 → K)
    (hE : ∀ i, E i ≠ 0) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2) (P : K)
    (hiso : ∀ j, spatialStress w E p j j = P) :
    3 * P = energyDensity w E := by
  have h := photonStress_trace_zero w E p hE hnull
  simp only [hiso, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  push_cast at h
  linear_combination h

/-- A vacuum (cosmological) stress has pressure `-u`. An isotropic photon distribution has
it only when `u = 0`. -/
theorem photon_not_vacuum (w E : ι → K) (p : ι → Fin 3 → K)
    (hE : ∀ i, E i ≠ 0) (hnull : ∀ i, ∑ j, p i j ^ 2 = E i ^ 2)
    (h2 : (2 : K) ≠ 0) (hiso : ∀ j, spatialStress w E p j j = -energyDensity w E) :
    energyDensity w E = 0 := by
  have h := photon_isotropic_pressure w E p hE hnull _ hiso
  have h4 : (2 : K) * 2 * energyDensity w E = 0 := by linear_combination -h
  rcases mul_eq_zero.1 h4 with h | h
  · exact absurd (mul_self_eq_zero.1 h) h2
  · exact h

end Photon

end QOU.Information.VacuumZeroPoint
