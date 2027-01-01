import { definition } from "../../schema/builders";

/**
 * Conditional hypothesis coupling the four-strand Type-B (3, 1) strong nucleon split (#13260)
 * with the dispersive relativistic Cottingham electromagnetic self-energy (`qou-w4m3`).
 * Formalised as `CottinghamTypeBNucleonSplitClass` with zero global instances.
 */
export default definition({
  label: "def:cottingham-np-split",
  renamedFrom: ["conj:cottingham-np-split"],
  title: "Two-scale Type-B $(3, 1)$ strong character split and dispersive Cottingham electromagnetic self-energy for the nucleon mass difference (a choice of the model)",
  lean: {
    ref: "qou:QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.CottinghamTypeBNucleonSplitClass",
  },
  uses: [
    "meqou-standard-model:prop:cottingham-np-split",
    "meqou-standard-model:prop:type-b-higgs-pole-split",
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
    "meqou-standard-model:conj:proton-borromean-assembly",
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
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:cottingham-np-split. The strong split at the Type-B (3,1) character and the Cottingham self-energy at the Reeb dipole scale are choices of scale, combined additively: a definition. The proved pieces already sit in prop:type-b-higgs-pole-split and prop:cottingham-np-split. No Conditional accuracy row names it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (69289c4a7f). Bean qou-ef88. No number changes." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w4m3 (RT-04, RT-05): packages the zero-instance hypothesis class `QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.CottinghamTypeBNucleonSplitClass` (constructive rational consistency `cottinghamTypeBNucleonSplitClass_rational_consistent` at `q = 2` and ordered-ring pullback theorem `cottingham_type_b_strong_pos_and_em_pullback`), Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamElasticBornReal.lean`, and 85-dps witness `computations/eightfold_way/cottingham-type-b-np-split.witness.json`.",
    },
  ],
});
