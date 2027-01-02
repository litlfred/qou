import { proof } from "../../schema/builders";

export default proof({
  label: "prf:muon-n5-connector-and-frechet",
  of: "thm:muon-n5-connector-and-frechet",
  title:
    "Proof of the Artin $B_3$ muon--electron connector conjugation and the division-free first-order jet Fréchet Jacobian",
  uses: [
    "thm:muon-n5-connector-and-frechet",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.MuonN5ConnectorAndFrechet.muon_n5_connector_and_frechet_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved item-by-item in `QOU/MassTheory/MuonN5ConnectorAndFrechet.lean` (`0` `sorry`, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `[Field]`, standard axioms only): Item 1 at Stage T0 (`0` `[CommRing R]`) via `inv_braid_rel`, `muonBraid_eq_sig0_cube_mul_V`, `tauBraid_eq_sig0_sq_mul_muon`, `muonElectronConnector_reduced`, `conj_muonElectronConnector_eq_V`, `conj_muonElectronConnector_pow`, `conj_muonElectronConnector_sq_eq_figureEight`, `conj_muonElectronConnector_cube_eq_borromean`, and `tauMuonConnector_eq_sig0_sq` (with concrete Stage-T0 realizations `universalArtinB3Target` and `braidedCategoryArtinB3Target`); Item 2 at Stage T2 over `[CommRing R]` via `DualJet`, `muonCarrier_jet_differential`, `muonCarrier_log_derivative_cleared`, `proton_pin_frechet_jacobian_cleared`, `borromeanProtonCarrier_cleared_and_at_one`, and `typeB_markov_counterterm_cleared`.",
    },
  ],
});
