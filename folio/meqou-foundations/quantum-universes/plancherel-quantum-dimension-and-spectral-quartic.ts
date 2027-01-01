import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:plancherel-quantum-dimension-and-spectral-quartic",
  title:
    "Plancherel quantum-dimension identities, seven-term Lagrange identity, and cleared spectral quartic",
  lean: {
    ref: "qou:QOU.StandardModel.HiggsPlancherelAndSpectralTrace.higgs_plancherel_and_spectral_quartic_package",
  },
  proofs: ["prf:plancherel-quantum-dimension-and-spectral-quartic"],
  uses: [
    "def:categorical-lagrangian",
    "def:gauge-action-groupoid",
  ],
  cites: [
    "woronowicz1987",
    "chamseddine-connes-marcolli2007",
  ],
  tags: [
    "plancherel",
    "spectral-quartic",
    "quantum-dimensions",
    "lagrange-identity",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_mtau_higgs_phaseinv_probe.py",
    witness:
      "computations/eightfold_way/eightfold-mtau-higgs-phaseinv.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A5-prep) from Annex C thm:higgs-plancherel-and-spectral-quartic. Proved constructively over arbitrary [CommRing R] in QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean:234 (0 sorry, 0 classical, 0 [Field]).",
    },
  ],
});
