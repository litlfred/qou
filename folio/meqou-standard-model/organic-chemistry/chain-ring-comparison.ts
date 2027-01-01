import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to remark under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). The weight facts moved to prop:chain-ring-linking-weights; the energy scale of 1 to 2 eV is a reading and is not derived. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-mass-organic/." },
    { kind: "caveat", date: "2026-11-16", body: "**Demoted to conjecture (owner, 2026-11-16).** The predicted $193\\text{--}386$ kJ/mol uses a molecular energy quantum $|q+q^{-1}|_{\\mathrm{mol}} \\sim 1\\text{--}2$ eV that is chosen, not derived from $q_0$. The agreement with the observed $200\\text{--}400$ kJ/mol is therefore a calibrated comparison, not a parameter-free prediction. The cited Lean lemma `benzene_weights` checks only the integer arithmetic $6-1=5$, $6/2=3$, $5-3=2$." },
  ],
  label: "rem:chain-ring-comparison",
  renamedFrom: ["conj:chain-ring-comparison"],
  interprets: "prop:chain-ring-linking-weights",
  tracking: ["qou-lg07"],
  title:
    "Reading: the $\\mathrm{C}_6$ ring-closure barrier against observation",
  tags: [
    "comparison",
    "experimental",
    "theoretical",
    "activation-energy",
    "benzene",
    "carbyne",
    "ring-closure",
    "substrate-parameter",
  ],
  lean: { ref: "qou:QOU.Organic.benzene_weights",
    validation: "not_checked",
  },
  uses: ["prop:chain-ring-linking-weights", "rem:chain-ring-energy"],
});
