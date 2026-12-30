import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:muon-n5-connector-and-frechet",
  lean: {
    ref: "qou:QOU.MassTheory.MuonN5ConnectorAndFrechet.muon_n5_connector_and_frechet_package",
    validation: "leanok",
  },
  title:
    "Artin $B_3$ conjugation of the muon--electron transition connector to the figure-eight and Borromean words, and division-free first-order jet Fréchet Jacobian of the proton-calibrated muon carrier",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
  ],
  cites: [
    "wenzl1988",
    "jones1987",
    "kashaev1997",
    "murakami-murakami2001",
    "manin-marcolli2002",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/muon_n5_connector_and_frechet_probe.py",
    witness:
      "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:muon-n5-connector-and-frechet"],
  tags: [
    "artin-braid",
    "figure-eight",
    "borromean",
    "muon-mass",
    "frechet-derivative",
    "volume-conjecture",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved across strict pre-transcription boundaries Stage T0 (ring-free `[Group G]` + universal `ArtinB3Group` + every `[BraidedCategory C]` via `braidedCategoryArtinB3Target`) and Stage T2 (pre-fibre `[CommRing R]` via `DualJet R`, `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`) in `QOU/MassTheory/MuonN5ConnectorAndFrechet.lean` (`muonElectronConnector_reduced`, `conj_muonElectronConnector_eq_V`, `conj_muonElectronConnector_pow`, `conj_muonElectronConnector_sq_eq_figureEight`, `conj_muonElectronConnector_cube_eq_borromean`, `tauMuonConnector_eq_sig0_sq`, `braidedCategoryArtinB3Target`, `muonCarrier_jet_differential`, `muonCarrier_log_derivative_cleared`, `proton_pin_frechet_jacobian_cleared`, `borromeanProtonCarrier_cleared_and_at_one`, `typeB_markov_counterterm_cleared`, `primary_scale_sign_trichotomy`, `typeB_poleSplit_induces_negative_dM_mu`, and bundled `muon_n5_connector_and_frechet_package`). Certified at 85 decimal places (`0` float64) in `computations/probes/muon-n5-connector-and-frechet-probe.witness.json` and `computations/probes/li2q-habiro-miller-speedup-benchmark-probe.witness.json` for beans `qou-5p4m` and `qou-ca2a`.",
    },
  ],
});
