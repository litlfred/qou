import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:higgs-plancherel-and-spectral-quartic",
  title:
    "Pre-fibre spin-one Plancherel Higgs ratio, spectral quartic trace, and near-critical boundary lock",
  lean: {
    ref: "qou:QOU.StandardModel.HiggsPlancherelAndSpectralTrace.higgs_plancherel_and_spectral_quartic_package",
    validation: "leanok",
  },
  proofs: ["prf:higgs-plancherel-and-spectral-quartic"],
  uses: [
    "def:categorical-lagrangian",
    "def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "ident:electroweak-higgs-torus-link-triplet",
  ],
  cites: [
    "woronowicz1987",
    "coleman-weinberg1973",
    "chamseddine-connes-marcolli2007",
    "degrassi2012",
  ],
  tags: [
    "appendix",
    "standard-model",
    "higgs",
    "plancherel",
    "spectral-action",
    "quantum-su2",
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
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Constructively formalized pre-fibre over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` in `QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean` (`0 sorry`, `0` custom axioms, `0` `classical`, `0` `field_simp`, `0` `[Field]`, `0` `Real` or `Complex` imports, `0` `Matrix`, `0` `ModuleCat`; bean qou-w6s3). Physical tree-level Plancherel and chiral UV boundary identifications are isolated in `HiggsPlancherelAndCriticalityClass` (`0` global instances, constructive `ℤ` non-vacuity witness).",
    },
  ],
});
