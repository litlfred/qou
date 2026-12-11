import { conjecture } from "../../schema/builders";

/**
 * Conditional hypothesis coupling the four-strand Type-B (3, 1) strong nucleon split (#13260)
 * with the dispersive relativistic Cottingham electromagnetic self-energy (`qou-w4m3`).
 * Formalised as `CottinghamTypeBNucleonSplitClass` with zero global instances.
 */
export default conjecture({
  label: "conj:cottingham-np-split",
  title:
    "Two-scale Type-B $(3, 1)$ strong character split and dispersive Cottingham electromagnetic self-energy closure for the nucleon mass difference",
  lean: {
    ref: "qou:QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.CottinghamTypeBNucleonSplitClass",
  },
  uses: [
    "prop:cottingham-np-split",
    "prop:type-b-higgs-pole-split",
    "prop:borromean-diquark-quadrupole-split",
    "conj:proton-borromean-assembly",
  ],
  cites: [
    "cottingham1963",
    "gasser-leutwyler1975",
    "walker-loud-carlson-miller2012",
    "borsanyi-et-al-2015",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/cottingham_and_type_b_np_split_probe.py",
    witness: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["cottingham", "isospin", "type-b-hecke", "diquark", "beta-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w4m3 (RT-04, RT-05): packages the zero-instance hypothesis class `QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.CottinghamTypeBNucleonSplitClass` (constructive rational consistency `cottinghamTypeBNucleonSplitClass_rational_consistent` at `q = 2` and ordered-ring pullback theorem `cottingham_type_b_strong_pos_and_em_pullback`), Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamElasticBornReal.lean`, and 85-dps witness `computations/eightfold_way/cottingham-type-b-np-split.witness.json`.",
    },
  ],
});
