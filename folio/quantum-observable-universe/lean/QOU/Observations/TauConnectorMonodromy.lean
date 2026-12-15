/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Observations.ConnectorVol41Chain
import QOU.Observations.LayeredTriangulation

/-!
# The connector monodromies of the ruled lepton words

`QOU.Observations.ConnectorVol41Chain` uses the older tau word `σ₀²σ₁⁻¹σ₀σ₁⁻¹`. The ruled tau word
is `σ₀⁶σ₁⁻¹` (owner ruling 2026-12-04), so the muon and tau words are both of the form
`σ₀ⁿσ₁⁻¹` (`n = 4, 6`). This file computes their connectors to the electron `e = σ₀σ₁σ₀` with
the same `B₃ → SL(2, ℤ)` map `ρ` (`σ₀ ↦ R`, `σ₁ ↦ L⁻¹`).

* `connector_conj`: for every integer `n`, `σ₀⁻² (σ₀ⁿσ₁⁻¹ e⁻¹) σ₀² = σ₀ⁿ⁻³σ₁⁻¹` in `B₃`. One
  conjugator works for every word of this form.
* `rho_pow_mul_Li_inv`: `ρ(σ₀ᵏσ₁⁻¹) = Rᵏ L = [[k+1, k], [1, 1]]`, of trace `k + 2`.
* So the muon connector is conjugate to `RL` (trace 3, the cat map) and the tau connector to
  `R³L` (trace 5, a word of length 4): `tauR_connector_isConj`, `trace_ρ_tauR_einv`.
* `tauR_mul_mu_inv`: `τ μ⁻¹ = σ₀²`, whose image `R²` is parabolic (trace 2).
* `layer_tau_length`, `layer_tau_monodromy`, `layer_tau_allEdgesAssigned`, `layer_tau_facesMatch`:
  the layering of the word `LLLR` (`QOU.Observations.LayeredTriangulation`) has four tetrahedra,
  closing map exactly `R³L`, every edge assigned and every face pairing matching.

These are statements about words and integer matrices. The volume bound for the mapping torus
of `R³L` (at most four regular ideal tetrahedra, from its layered triangulation) is a cited
geometric fact and stays in the audit, as does any comparison with a measured mass.

`tau_le_two_mu` turns the cited bound into a statement with no `q`: under one rule for both
leptons, `m_τ ≤ 2 m_μ`.

Ring-level (`ℤ`), no `sorry`, no axioms beyond the core three.
-/

set_option autoImplicit false

namespace QOU.Observations.TauConnectorMonodromy

open Matrix QOU.Observations.ConnectorVol41Chain

/-- The ruled tau word `σ₀⁶σ₁⁻¹` (owner ruling 2026-12-04). -/
def tauR : B3 := σ0 ^ 6 * σ1⁻¹

/-- The key braid identity `e⁻¹ σ₀² = σ₁ σ₀⁻¹ σ₁⁻¹`, from one braid relation. -/
theorem e_inv_mul_sq : e⁻¹ * σ0 ^ 2 = σ1 * σ0⁻¹ * σ1⁻¹ := by
  rw [inv_mul_eq_iff_eq_mul]
  have h : σ1 * σ0 * σ1 = σ0 * σ1 * σ0 := braid_relation.symm
  calc σ0 ^ 2 = σ0 * (σ0 * σ1 * σ0) * σ0⁻¹ * σ1⁻¹ := by rw [sq]; group
    _ = σ0 * (σ1 * σ0 * σ1) * σ0⁻¹ * σ1⁻¹ := by rw [h]
    _ = e * (σ1 * σ0⁻¹ * σ1⁻¹) := by simp only [e]; group

/-- **One conjugator for every connector.** For every integer `n`,
`σ₀⁻² (σ₀ⁿσ₁⁻¹ e⁻¹) σ₀² = σ₀ⁿ⁻³σ₁⁻¹`. -/
theorem connector_conj (n : ℤ) :
    (σ0 ^ 2)⁻¹ * (σ0 ^ n * σ1⁻¹ * e⁻¹) * σ0 ^ 2 = σ0 ^ (n - 3) * σ1⁻¹ := by
  have h : (σ0 ^ 2)⁻¹ * (σ0 ^ n * σ1⁻¹ * e⁻¹) * σ0 ^ 2
      = (σ0 ^ 2)⁻¹ * σ0 ^ n * σ1⁻¹ * (e⁻¹ * σ0 ^ 2) := by group
  rw [h, e_inv_mul_sq]
  group

/-- The muon case `n = 4` recovers `g = μ e⁻¹ ~ σ₀σ₁⁻¹ = V`. -/
theorem mu_connector_conj : (σ0 ^ 2)⁻¹ * (μ * e⁻¹) * σ0 ^ 2 = σ0 * σ1⁻¹ := by
  have := connector_conj 4
  simp only [μ] at *
  rw [show σ0 ^ (4 : ℕ) = σ0 ^ (4 : ℤ) by norm_cast, this]
  norm_num

/-- The tau case `n = 6`: `σ₀⁻² (τ e⁻¹) σ₀² = σ₀³σ₁⁻¹`. -/
theorem tauR_connector_conj : (σ0 ^ 2)⁻¹ * (tauR * e⁻¹) * σ0 ^ 2 = σ0 ^ 3 * σ1⁻¹ := by
  have := connector_conj 6
  simp only [tauR]
  rw [show σ0 ^ (6 : ℕ) = σ0 ^ (6 : ℤ) by norm_cast, this,
    show (6 : ℤ) - 3 = ((3 : ℕ) : ℤ) by norm_num, zpow_natCast]

/-- `τ e⁻¹` is conjugate to `σ₀³σ₁⁻¹` in `B₃`. -/
theorem tauR_connector_isConj : IsConj (σ0 ^ 3 * σ1⁻¹) (tauR * e⁻¹) :=
  isConj_iff.mpr ⟨σ0 ^ 2, by rw [← tauR_connector_conj]; group⟩

/-- **The tau-to-muon connector is a pure twist:** `τ μ⁻¹ = σ₀²`. -/
theorem tauR_mul_mu_inv : tauR * μ⁻¹ = σ0 ^ 2 := by
  simp only [tauR, μ]; group

/-! ### Images in `SL(2, ℤ)` -/

theorem coe_R_pow (k : ℕ) : ((R ^ k : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    Matrix (Fin 2) (Fin 2) ℤ) = !![1, (k : ℤ); 0, 1] := by
  induction k with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
  | succ k ih =>
    rw [pow_succ, Matrix.SpecialLinearGroup.coe_mul, ih, coe_R]
    ext i j; fin_cases i <;> fin_cases j <;> simp [add_comm]

/-- `ρ(σ₀ᵏσ₁⁻¹) = Rᵏ L = [[k+1, k], [1, 1]]`. -/
theorem rho_pow_mul_Li_inv (k : ℕ) :
    (ρ (σ0 ^ k * σ1⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![(k : ℤ) + 1, k; 1, 1] := by
  rw [map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1, Li_eq, inv_inv,
    Matrix.SpecialLinearGroup.coe_mul, coe_R_pow, coe_L]
  ext i j; fin_cases i <;> fin_cases j <;> simp [add_comm]

/-- `tr ρ(σ₀ᵏσ₁⁻¹) = k + 2`. -/
theorem trace_rho_pow_mul_Li_inv (k : ℕ) :
    trace (ρ (σ0 ^ k * σ1⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = k + 2 := by
  rw [rho_pow_mul_Li_inv, trace_fin_two_of]; ring

/-- `ρ τ = R⁶L = [[7,6],[1,1]]`. -/
theorem coe_ρ_tauR : (ρ tauR : Matrix (Fin 2) (Fin 2) ℤ) = !![7, 6; 1, 1] := by
  rw [tauR, rho_pow_mul_Li_inv]; norm_num

/-- `ρ(τ e⁻¹) = [[6,-7],[1,-1]]`. -/
theorem coe_ρ_tauR_einv : (ρ (tauR * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![6, -7; 1, -1] := by
  rw [map_mul, map_inv, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv,
    coe_ρ_tauR, coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `tr ρ(τ e⁻¹) = 5`: hyperbolic (Anosov), unlike the parabolic connector of the old word. -/
theorem trace_ρ_tauR_einv : trace (ρ (tauR * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 5 := by
  rw [coe_ρ_tauR_einv, trace_fin_two_of]; norm_num

/-- `R³L = [[4,3],[1,1]]`. -/
theorem coe_R3L : ((R ^ 3 * L : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    Matrix (Fin 2) (Fin 2) ℤ) = !![4, 3; 1, 1] := by
  rw [Matrix.SpecialLinearGroup.coe_mul, coe_R_pow, coe_L]
  ext i j; fin_cases i <;> fin_cases j <;> simp

/-- `ρ(σ₀³σ₁⁻¹) = R³L`. -/
theorem rho_tau_normal_form : ρ (σ0 ^ 3 * σ1⁻¹) = R ^ 3 * L := by
  rw [map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1, Li_eq, inv_inv]

/-- **The tau connector's monodromy is conjugate to `R³L`** (by `R²`). -/
theorem rho_tauR_einv_isConj_R3L : IsConj (R ^ 3 * L) (ρ (tauR * e⁻¹)) := by
  rw [← rho_tau_normal_form]
  exact ρ.map_isConj tauR_connector_isConj

/-- `ρ(τ μ⁻¹) = R² = [[1,2],[0,1]]`: parabolic, trace 2. -/
theorem coe_ρ_tauR_muinv : (ρ (tauR * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 2; 0, 1] := by
  rw [tauR_mul_mu_inv, map_pow, ρ_σ0, coe_R_pow]; norm_num

theorem trace_ρ_tauR_muinv : trace (ρ (tauR * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [coe_ρ_tauR_muinv, trace_fin_two_of]; norm_num

/-! ### The layered triangulation of `R³L`

The Floyd–Hatcher layering of `QOU.Observations.LayeredTriangulation`, run on the word `LLLR`. -/

section Layering

open QOU.Observations.LayeredTriangulation

/-- The layering word whose closing map is `R³L`. -/
def wTau : List Letter := [.L, .L, .L, .R]

/-- **Four tetrahedra.** -/
theorem layer_tau_length : (layer wTau State.init).1.length = 4 := by decide

/-- The closing map of the layering is `[[4,3],[1,1]]`. -/
theorem layer_tau_monodromy : monodromy wTau = ![![4, 3], ![1, 1]] := by decide

/-- The closing map has the entries of `R³L`. -/
theorem R3L_entries (i j : Fin 2) :
    ((R ^ 3 * L : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) i j
      = monodromy wTau i j := by
  rw [coe_R3L, layer_tau_monodromy]; fin_cases i <;> fin_cases j <;> rfl

theorem layer_tau_allEdgesAssigned : allEdgesAssigned wTau = true := by decide

theorem layer_tau_facesMatch : facesMatch wTau = true := by decide

end Layering

/-! ### The bound, as an implication

The cited geometric input is `vol ≤ n · v` for the mapping torus of a word of length `n` in `R`, `L`
(`v` the regular ideal tetrahedron; layered triangulation). Under the uniform rule
`ħ² m = m_e · vol` this bounds `ħ² m`. Nothing here is an instance: `vol`, `v` and the masses are
parameters. -/

theorem rule_bound {K : Type*} [CommRing K] [PartialOrder K] [IsOrderedRing K]
    {h2 m mE vol v : K} (n : K) (hrule : h2 * m = mE * vol) (hvol : vol ≤ n * v) (hmE : 0 ≤ mE) :
    h2 * m ≤ mE * (n * v) := by
  rw [hrule]; exact mul_le_mul_of_nonneg_left hvol hmE

/-- **The bound without `q`.** If the uniform rule holds for the muon and the tau with the same
`ħ²` (`h2 > 0`), the muon's volume is two tetrahedra (`vμ = 2v`, the figure-eight complement) and
the tau's is at most four (`vτ ≤ 4v`), then `m_τ ≤ 2 m_μ`. The step `q` cancels. -/
theorem tau_le_two_mu {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {h2 mE mMu mTau v vMu vTau : K} (hh : 0 < h2) (hmE : 0 ≤ mE)
    (hMu : h2 * mMu = mE * vMu) (hTau : h2 * mTau = mE * vTau)
    (hvMu : vMu = 2 * v) (hvTau : vTau ≤ 4 * v) : mTau ≤ 2 * mMu := by
  have h1 : h2 * mTau ≤ h2 * (2 * mMu) := by
    have := mul_le_mul_of_nonneg_left hvTau hmE
    nlinarith
  exact le_of_mul_le_mul_left h1 hh

end QOU.Observations.TauConnectorMonodromy
