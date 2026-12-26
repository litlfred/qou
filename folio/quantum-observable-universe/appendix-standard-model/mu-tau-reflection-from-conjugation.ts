import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mu-tau-reflection-from-conjugation",
  title: "If the charged-lepton operator is real and a neutrino column is real, conjugation carries the mu row to the tau row and their moduli agree",
  lean: { ref: "qou:QOU.StandardModel.MuTauReflection.mu_tau_moduli_equal" },
  uses: ["prop:tm1-mixing-laws"],
  tags: ["pmns", "mu-tau-reflection", "cp", "residual-symmetry"],
  proofs: ["prf:mu-tau-reflection-from-conjugation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers MuTauReflectionRows (namespace QOU.StandardModel.MuTauReflection; audit docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-results.md, P10b). Commutative star-ring. The consequences maximal delta and theta_23 = 45 degrees are standard (Harrison-Scott 2002, Grimus-Lavoura 2004) and not restated. Sorry-free, no measured value." },
  ],
});
