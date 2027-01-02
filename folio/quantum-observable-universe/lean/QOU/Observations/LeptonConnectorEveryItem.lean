import QOU.Observations.TauConnectorMonodromy

/-!
# The lepton connectors: every item of the page

One theorem for the page `particles-defined/lepton-connector-monodromy`, from the lemmas of
`QOU/Observations/TauConnectorMonodromy.lean`.
-/

set_option autoImplicit false

namespace QOU.Observations.TauConnectorMonodromy

open QOU.Observations.ConnectorVol41Chain
open QOU.Observations.LayeredTriangulation

/-- **Monodromy of the lepton connectors.**

1. Conjugation by `σ₀²` takes `σ₀^n σ₁⁻¹ e⁻¹` to `σ₀^(n-3) σ₁⁻¹`, for every integer `n`.
2. `ρ (σ₀^k σ₁⁻¹) = R^k L`.
3. The images of the two connectors are conjugate by `R²` to `R L` and to `R³ L`.
4. `τ μ⁻¹ = σ₀²`, with image `R²`.
5. The layering of `LLLR` has four tetrahedra, closing map `R³ L` with entries `4, 3, 1, 1` and trace
   `5`, all edges assigned and all faces matched.
6. The words `σ₀^(2g) σ₁⁻¹`: each is `σ₀²` times the one before, and the connector of number `g + 2`
   is conjugate by `σ₀²` to `σ₀^(2g+1) σ₁⁻¹`, with image conjugate by `R²` to `R^(2g+1) L`.
7. The layering of a word has one tetrahedron for each letter; the closing maps of `L⁵R` and `L⁷R`, and
   the edge and face checks for `L⁵R`.

Then: `R L` has trace `3`; and if one rule `h m = m_e vol` holds for both leptons with `h > 0` and
`m_e ≥ 0`, where the muon has twice and the tau at most four times one volume `v`, the mass of the tau
is at most twice the mass of the muon. -/
theorem lepton_connector_every_item :
    (∀ n : ℤ, (σ0 ^ 2)⁻¹ * (σ0 ^ n * σ1⁻¹ * e⁻¹) * σ0 ^ 2 = σ0 ^ (n - 3) * σ1⁻¹) ∧
    (∀ k : ℕ, ρ (σ0 ^ k * σ1⁻¹) = R ^ k * L) ∧
    (ρ (μ * e⁻¹) = R ^ 2 * (R * L) * (R ^ 2)⁻¹ ∧ IsConj (R * L) (ρ (μ * e⁻¹)) ∧
      ρ (tauR * e⁻¹) = R ^ 2 * (R ^ 3 * L) * (R ^ 2)⁻¹ ∧ IsConj (R ^ 3 * L) (ρ (tauR * e⁻¹))) ∧
    (tauR * μ⁻¹ = σ0 ^ 2 ∧ ρ (tauR * μ⁻¹) = R ^ 2) ∧
    ((layer wTau State.init).1.length = 4 ∧ monodromy wTau = ![![4, 3], ![1, 1]] ∧
      (∀ i j, (R ^ 3 * L).1 i j = monodromy wTau i j) ∧
      (R ^ 3 * L).1 0 0 + (R ^ 3 * L).1 1 1 = 5 ∧
      allEdgesAssigned wTau = true ∧ facesMatch wTau = true) ∧
    ((∀ g, lep g = σ0 ^ (2 * g) * σ1⁻¹) ∧ lep 2 = μ ∧ lep 3 = tauR ∧
      (∀ g, lep (g + 1) = σ0 ^ 2 * lep g) ∧
      ∀ g, (σ0 ^ 2)⁻¹ * (lep (g + 2) * e⁻¹) * σ0 ^ 2 = σ0 ^ (2 * g + 1) * σ1⁻¹ ∧
        ρ (lep (g + 2) * e⁻¹) = R ^ 2 * (R ^ (2 * g + 1) * L) * (R ^ 2)⁻¹) ∧
    ((∀ (w : List Letter) (st : State), (layer w st).1.length = w.length) ∧
      (∀ g, wGen (2 * g + 1) = List.replicate (2 * g + 1) .L ++ [.R] ∧
        (layer (wGen (2 * g + 1)) State.init).1.length = 2 * g + 2) ∧
      monodromy (wGen 5) = ![![6, 5], ![1, 1]] ∧ monodromy (wGen 7) = ![![8, 7], ![1, 1]] ∧
      allEdgesAssigned (wGen 5) = true ∧ facesMatch (wGen 5) = true) ∧
    (R * L).1 0 0 + (R * L).1 1 1 = 3 ∧
    ∀ {K : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
      (h mE mMu mTau v vMu vTau : K), 0 < h → 0 ≤ mE → h * mMu = mE * vMu → h * mTau = mE * vTau →
      vMu = 2 * v → vTau ≤ 4 * v → mTau ≤ 2 * mMu := by
  have hmu := rho_mu_einv
  rw [pow_one] at hmu
  refine ⟨connector_conj, rho_pow_mul_inv, ⟨hmu, isConj_iff.mpr ⟨R ^ 2, hmu.symm⟩, rho_tauR_einv,
    rho_tauR_einv_isConj_R3L⟩, ⟨tauR_mul_mu_inv, rho_tauR_muinv⟩,
    ⟨layer_tau_length, layer_tau_monodromy, R3L_entries, ?_, layer_tau_allEdgesAssigned,
      layer_tau_facesMatch⟩,
    ⟨fun _ => rfl, lep_two, lep_three, lep_succ, fun g => ⟨lep_connector_conj g, rho_lep_connector g⟩⟩,
    ⟨layer_length, fun g => ⟨rfl, layer_gen_length _⟩, layer_gen5_monodromy, layer_gen7_monodromy,
      layer_gen5_checks.1, layer_gen5_checks.2⟩, by decide,
    fun h mE mMu mTau v vMu vTau hh hmE h1 h2 h3 h4 => tau_le_two_mu hh hmE h1 h2 h3 h4⟩
  rw [R3L_entries, R3L_entries]
  exact layer_tau_trace

end QOU.Observations.TauConnectorMonodromy
