import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-canonical-action",
  title: "Proof of the canonical action of a quantum observable universe",
  uses: [
    "prop:qou-canonical-action",
    "prop:categorical-action-exists",
    "def:categorical-lagrangian",
    "prop:dirac-power-expansion",
    "sec:categorical-action-notation",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «*What Lean records.* The Lean theorem `QOU.CanonicalAction.qou_canonical_action` proves the three-term expansion over any commutative ring, for a finite free algebra $A$ with the linear trace on $\\mathrm{End}_R(A)$, by the same two steps: the traced square of the Dirac operator (`QOU.DiracPowerExpansion.trace_twoTerm_sq`) and the rank-one trace of the state coupling (`trace_rankOne`). The uniqueness of the action up to a scalar is not part of the statement; it is the [uniqueness conjecture](#conj:qou-canonical-action-unique), recorded in Lean as the proposition `qou_canonical_action_unique_up_to_scalar` with no proof. $\\square$»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"; it is the [uniqueness conjecture](#conj:qou-canonical-action-unique), which has no proof\" (forward link; the conjecture, next in reading order, links back.)" },
  ],
});
