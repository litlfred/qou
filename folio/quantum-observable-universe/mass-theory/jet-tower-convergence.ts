import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-tower-convergence",
  title:
    "Geometric-series tail bound for the $\\hbar_q^2$ brane-tower sum",
  lean: { ref: "qou:QOU.MassEndomorphism.jet_tower_tail_bound",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-11-30", body: "Removed `conj:mass-endomorphism-tower` (formerly prop:mass-endomorphism-tower) from `uses[]`. The italic statement is a self-contained tail bound under its stated hypotheses (0 < ħ_q² < 1, |Δ⁽ⁿ⁾| ≤ Δ_max) and does not use the tower formula; the prose link that sets the context stays. That block became a conjecture on 2026-11-30 (owner: \"be honest in paper. if needs to be a conj. make it so\"). Front F9." },
  ],
  uses: ["prop:confinement-sdp"],
  cites: ["leitner2026"],
});
