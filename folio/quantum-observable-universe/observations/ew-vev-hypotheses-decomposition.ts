import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-vev-hypotheses-decomposition",
  title: "The electroweak vev fixed point splits into named inputs, and no single zero-mode rule serves both couplings",
  lean: { ref: "qou:QOU.StandardModel.EwVevDecomposition.ewVevHypothesesP_imp_class" },
  uses: ["ident:electroweak-vev-fixed-point", "prop:ew-vev-custodial-closure"],
  tags: ["electroweak", "higgs-vev", "fixed-point", "zero-mode", "bring-surface"],
  proofs: ["prf:ew-vev-hypotheses-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers ElectroweakVevFixedPointDecomposition (namespace QOU.StandardModel.EwVevDecomposition). Field of characteristic zero with a symbolic period p; monotonicity over a strictly ordered field. EwVevHypothesesP is a premise class with no instance; the real-number root lives in QOU.Transcendental. Sorry-free." },
  ],
});
