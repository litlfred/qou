import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-gauge-vertex-rho-one",
  title: "On the bidoublet vacuum the Higgs–gauge vertex words obey ρ = 1, and a triplet vev breaks it",
  lean: { ref: "qou:QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho.rho_eq_one_ring_form" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["higgs", "custodial-symmetry", "rho-parameter", "quaternion"],
  proofs: ["prf:higgs-gauge-vertex-rho-one"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsGaugeVertexWordsCustodialRho (bean qou-huev, audit docs/audits/2026-12-25-huev-rho-custodial.md). Quaternion algebra over a commutative ring at the classical shadow q = 1; no matrix type, no field. The covariant-word premise (HiggsCovariantWordCustodialShadow) is the subject of prop:higgs-covariant-shadow-obstruction. Sorry-free, no measured value." },
  ],
});
