/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Observations.ConnectorVol41Chain
import QOU.Observations.LayeredTriangulation

/-!
# The connector monodromies of the ruled lepton words

`QOU.Observations.ConnectorVol41Chain` treats the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹`. The tau word
is `σ₀⁶σ₁⁻¹` (owner ruling 2026-12-04), so the muon and tau words are both of the form
`σ₀ⁿσ₁⁻¹` (`n = 4, 6`). This file computes their connectors to the electron `e = σ₀σ₁σ₀` with
the same `B₃ → SL(2, ℤ)` map `ρ` (`σ₀ ↦ R`, `σ₁ ↦ L⁻¹`).

* `connector_conj`: for every integer `n`, `σ₀⁻² (σ₀ⁿσ₁⁻¹ e⁻¹) σ₀² = σ₀ⁿ⁻³σ₁⁻¹` in `B₃`. One
  conjugator works for every word of this form.
* `rho_pow_mul_inv`: `ρ(σ₀ᵏσ₁⁻¹) = Rᵏ L`.
* So the muon connector's monodromy is `R²(RL)R⁻²` and the tau connector's is `R²(R³L)R⁻²`
  (`rho_mu_einv`, `rho_tauR_einv`): the cat map and a word of length 4.
* `tauR_mul_mu_inv`: `τ μ⁻¹ = σ₀²`, whose image is the parabolic `R²`.
* `layer_tau_length`, `layer_tau_monodromy`, `layer_tau_allEdgesAssigned`, `layer_tau_facesMatch`:
  the layering of the word `LLLR` (`QOU.Observations.LayeredTriangulation`) has four tetrahedra,
  closing map exactly `R³L` (trace 5), every edge assigned and every face pairing matching.

All `SL(2, ℤ)` statements are group equations; the only entries are those of the layering's
integer closing map, so no coordinate matrix is introduced. The volume bound for the mapping torus
of `R³L` (at most four regular ideal tetrahedra, from its layered triangulation) is a cited
geometric fact and stays in the audit, as does any comparison with a measured mass.

`tau_le_two_mu` turns the cited bound into a statement with no `q`: under one rule for both
leptons, `m_τ ≤ 2 m_μ`.

Group- and ring-level, no `sorry`, no axioms beyond the core three.
-/

set_option autoImplicit false

namespace QOU.Observations.TauConnectorMonodromy

open QOU.Observations.ConnectorVol41Chain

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

/-! ### Images in `SL(2, ℤ)`, as group equations -/

/-- `ρ(σ₀ᵏσ₁⁻¹) = Rᵏ L`. -/
theorem rho_pow_mul_inv (k : ℕ) : ρ (σ0 ^ k * σ1⁻¹) = R ^ k * L := by
  rw [map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1, Li_eq, inv_inv]

/-- `ρ τ = R⁶L`. -/
theorem rho_tauR : ρ tauR = R ^ 6 * L := rho_pow_mul_inv 6

/-- **The tau connector's monodromy is `R² (R³L) R⁻²`.** -/
theorem rho_tauR_einv : ρ (tauR * e⁻¹) = R ^ 2 * (R ^ 3 * L) * (R ^ 2)⁻¹ := by
  have h : tauR * e⁻¹ = σ0 ^ 2 * (σ0 ^ 3 * σ1⁻¹) * (σ0 ^ 2)⁻¹ := by
    rw [← tauR_connector_conj]; group
  rw [h, map_mul, map_mul, map_inv, map_pow, ρ_σ0, rho_pow_mul_inv]

/-- The tau connector's monodromy is conjugate to `R³L`. -/
theorem rho_tauR_einv_isConj_R3L : IsConj (R ^ 3 * L) (ρ (tauR * e⁻¹)) :=
  isConj_iff.mpr ⟨R ^ 2, rho_tauR_einv.symm⟩

/-- The muon connector's monodromy is `R² (RL) R⁻²`: the same conjugator. -/
theorem rho_mu_einv : ρ (μ * e⁻¹) = R ^ 2 * (R ^ 1 * L) * (R ^ 2)⁻¹ := by
  have h : μ * e⁻¹ = σ0 ^ 2 * (σ0 ^ 1 * σ1⁻¹) * (σ0 ^ 2)⁻¹ := by
    rw [pow_one, ← mu_connector_conj]; group
  rw [h, map_mul, map_mul, map_inv, map_pow, ρ_σ0, rho_pow_mul_inv]

/-- `ρ(τ μ⁻¹) = R²`. -/
theorem rho_tauR_muinv : ρ (tauR * μ⁻¹) = R ^ 2 := by
  rw [tauR_mul_mu_inv, map_pow, ρ_σ0]

/-! ### Every generation: `σ₀^(2g) σ₁⁻¹` -/

/-- The lepton word of generation `g` in the family of the muon (`g = 2`) and tau (`g = 3`). -/
def lep (g : ℕ) : B3 := σ0 ^ (2 * g) * σ1⁻¹

theorem lep_two : lep 2 = μ := by simp [lep, μ]

theorem lep_three : lep 3 = tauR := by simp [lep, tauR]

/-- **The generation step is the two-strand full twist:** `lep (g + 1) = σ₀² · lep g`. -/
theorem lep_succ (g : ℕ) : lep (g + 1) = σ0 ^ 2 * lep g := by
  simp only [lep, ← mul_assoc, ← pow_add]; ring_nf

/-- Consecutive generations differ by `σ₀²`: `lep (g+1) · (lep g)⁻¹ = σ₀²`. -/
theorem lep_succ_mul_inv (g : ℕ) : lep (g + 1) * (lep g)⁻¹ = σ0 ^ 2 := by
  rw [lep_succ]; group

/-- **The connector of generation `g + 2`** is conjugate, by `σ₀²`, to `σ₀^(2g+1) σ₁⁻¹`. -/
theorem lep_connector_conj (g : ℕ) :
    (σ0 ^ 2)⁻¹ * (lep (g + 2) * e⁻¹) * σ0 ^ 2 = σ0 ^ (2 * g + 1) * σ1⁻¹ := by
  have h := connector_conj ((2 * (g + 2) : ℕ) : ℤ)
  rw [zpow_natCast] at h
  simp only [lep]
  rw [h, show ((2 * (g + 2) : ℕ) : ℤ) - 3 = ((2 * g + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast]

/-- Its monodromy is `R² (R^(2g+1) L) R⁻²`: a word of `2g + 2` letters. -/
theorem rho_lep_connector (g : ℕ) :
    ρ (lep (g + 2) * e⁻¹) = R ^ 2 * (R ^ (2 * g + 1) * L) * (R ^ 2)⁻¹ := by
  have h : lep (g + 2) * e⁻¹ = σ0 ^ 2 * (σ0 ^ (2 * g + 1) * σ1⁻¹) * (σ0 ^ 2)⁻¹ := by
    rw [← lep_connector_conj]; group
  rw [h, map_mul, map_mul, map_inv, map_pow, ρ_σ0, rho_pow_mul_inv]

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
theorem R3L_entries (i j : Fin 2) : (R ^ 3 * L).1 i j = monodromy wTau i j := by
  rw [layer_tau_monodromy]; fin_cases i <;> fin_cases j <;> decide

/-- The closing map has trace `5`: it is hyperbolic (Anosov). -/
theorem layer_tau_trace : monodromy wTau 0 0 + monodromy wTau 1 1 = 5 := by decide

theorem layer_tau_allEdgesAssigned : allEdgesAssigned wTau = true := by decide

theorem layer_tau_facesMatch : facesMatch wTau = true := by decide

/-- **One tetrahedron per letter**, for every word and every starting triangle. -/
theorem layer_length (w : List Letter) (st : State) : (layer w st).1.length = w.length := by
  induction w generalizing st with
  | nil => rfl
  | cons l w ih => simp [layer, ih]

/-- The layering word `Lᵏ R` of the generation connector `R^k L`. -/
def wGen (k : ℕ) : List Letter := List.replicate k .L ++ [.R]

/-- It has `k + 1` tetrahedra: two per generation step. -/
theorem layer_gen_length (k : ℕ) : (layer (wGen k) State.init).1.length = k + 1 := by
  simp [layer_length, wGen]

theorem wGen_three : wGen 3 = wTau := rfl

/-- The closing maps for the next two generations (`k = 5, 7`): `[[k+1, k], [1, 1]]`. -/
theorem layer_gen5_monodromy : monodromy (wGen 5) = ![![6, 5], ![1, 1]] := by decide

theorem layer_gen7_monodromy : monodromy (wGen 7) = ![![8, 7], ![1, 1]] := by decide

theorem layer_gen5_checks : allEdgesAssigned (wGen 5) = true ∧ facesMatch (wGen 5) = true := by
  decide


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
