import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:beta-step-scale-additivity",
  title: "An additive braid energy gives each crossing the same step, and leaves the step free",
  lean: { ref: "qou:QOU.Nuclear.BetaStepScale.electron_eq" },
  proofs: ["prf:beta-step-scale-additivity"],
  tags: ["beta-decay", "transfer-matrix", "energy-scale"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:beta-transfer-matrix-per-quark-scale by the one-rule ruling of 2027-01-01 (owner card tap 18:23:13Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB, \"Yes, the eight, one PR each\"). Items 1-3 are step_eq and electron_eq, exists_additive, and not_both_scales in QOU/Nuclear/BetaStepScale.lean, already on main. Bean qou-78fk. No number changes." },
  ],
});
