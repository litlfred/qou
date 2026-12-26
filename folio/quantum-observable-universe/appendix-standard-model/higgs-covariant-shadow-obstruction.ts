import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-covariant-shadow-obstruction",
  title: "The corpus covariant derivative acts on the Higgs vacuum by a scalar, so it cannot be the chiral gauge word",
  lean: { ref: "qou:QOU.StandardModel.HiggsCovariantShadowObstruction.diagonal_ne_electroweak" },
  uses: ["def:higgs-bidoublet-vacuum", "prop:higgs-gauge-vertex-rho-one"],
  tags: ["higgs", "covariant-derivative", "temperley-lieb", "obstruction"],
  proofs: ["prf:higgs-covariant-shadow-obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsCovariantShadowObstruction (bean qou-huev, audit docs/audits/2026-12-25-huev-rho-custodial.md, discharge attempt). Algebra over a commutative ring; classical shadow in quaternions. ChiralProbeSplit and JMSingleProbe are classes with no instance. Sorry-free, no measured value." },
  ],
});
