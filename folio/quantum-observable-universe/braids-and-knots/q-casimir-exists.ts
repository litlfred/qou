import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring in which q and q − q⁻¹ are units (owner ruling 2026-12-23: reprove field proofs over a commutative ring); QOU/LiftingDescent/UqSl2Casimir.lean, qCasimir_mem_center." },
    { kind: "note", date: "2026-12-11", body: "Superseded 2026-12-23 (see the status note of that date). Statement narrowed (owner standing rule 2026-12-11, rules 2 and 3): it now names the Lean's hypotheses (a field k, q ≠ 0, q − q⁻¹ ≠ 0) and the presentation, and claims centrality only, which Uq.casimir_central proves. The eigenvalue on V_j and the general-ring reading moved to rem:q-casimir-eigenvalue." },
    { kind: "caveat", date: "2026-11-29", body: "Superseded 2026-12-23 (see the status note of that date). The Lean declaration Uq.casimir_central proves that FE + (qK + q⁻¹K⁻¹)/(q − q⁻¹)² is central in U_q(sl₂) over a field with q ≠ 0 and q − q⁻¹ ≠ 0; the action by [j]_q[j+1]_q on V_j and the case of a general ground ring are not formalised." },
    {
      kind: "caveat",
      date: "2026-11-15",
      body:
        "Superseded 2026-12-23 (see the status note of that date). The Lean link previously pointed at `QCasimir.exists`, a wrapper around an axiom that was false: `QuantumSu2` " +
        "allows q = 0, where `QCasimirData` (which needs q⁻¹) cannot exist. The axiom and wrapper were removed; the link " +
        "now points at the refutation. The prose claim (C_q is central in a genuine U_q(su(2)) at generic q) is open in Lean, bean qou-n2un.",
    },
  ],
  label: "prop:q-casimir-exists",
  title: "Existence of the $q$-Casimir element",
  lean: { ref: "qou:QOU.UqSl2.qCasimir_mem_center",
    validation: "not_checked",
  },
  uses: ["def:q-casimir"],
  proofs: ["prf:q-casimir-exists"],
  tags: ["existence", "casimir", "quantum-group", "central-element"],
});
