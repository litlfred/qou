import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-hypercharge-from-determinant",
  title: "The quark-doublet hypercharge from the trivialised determinant and one neutral lepton",
  lean: { ref: "qou:QOU.StandardModel.QuarkHyperchargeFromDeterminant.neutral_lepton_iff_six_yQ" },
  uses: ["prop:anomaly-free-neutral-forces-hypercharge", "prop:hypercharge-glue-witt-class", "def:coulomb-charge"],
  cites: ["georgi-glashow1974", "geng-marshak1989", "marciano-sirlin2006"],
  tags: ["appendix", "standard-model", "hypercharge", "determinant", "nucleon-charge"],
  proofs: ["prf:quark-hypercharge-from-determinant"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers QuarkHyperchargeFromDeterminant and NucleonChargeFromStabiliser. Inputs: Lambda^2 V and Lambda^3 W trivial (axiom data), matter = even half (open, bean qou-qvpl; the odd half gives the same relation), Q = T3 + Y with T3 = +-1/2 on V, one neutral member of L, sign convention Q_e = -1. HyperchargeInputs has one instance, over Q at (yV, yW, h) = (1/2, -1/3, 1/2) (HyperchargeClassInstances.hyperchargeInputs_rat, non-vacuity), and Q_l = -1 forces those values in any commutative ring (hyperchargeInputs_unique). Commutative ring throughout. Sorry-free." },
  ],
});
