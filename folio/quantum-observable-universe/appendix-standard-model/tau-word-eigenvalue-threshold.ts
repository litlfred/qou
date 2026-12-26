import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tau-word-eigenvalue-threshold",
  title: "In the two-dimensional Hecke block, minus q to the fifth is an eigenvalue of the tau word exactly on an explicit palindromic locus",
  lean: { ref: "qou:QOU.StandardModel.TauPositivityThreshold.tau_threshold" },
  uses: ["def:mass-identity"],
  tags: ["tau", "hecke-algebra", "transfer-matrix", "bar-involution"],
  proofs: ["prf:tau-word-eigenvalue-threshold"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers TauPositivityThreshold (one-ordering sign-bits audit, bean qou-pm7s). Commutative ring with q qi = 1. Nothing adopts a convention; the numerical positivity statements of the audit are not part of this block. Sorry-free, no measured value." },
  ],
});
