import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:archimedean-remainder-exponential-decay",
  title:
    "Exponential decay of the archimedean brane-tower truncation remainder",
  lean: {
    ref: "qou:QOU.Interactions.ArchimedeanRemainderExponentialDecay",
    validation: "not_checked",
  },
  uses: [
    "prop:neutron-qvalue-symbolic",
  ],
  cites: [
    "jones1985",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/c_k_beta_decay_witness.py",
    witness: "computations/c-k-beta-decay-bound.witness.json",
    status: "verified",
  },
  tags: [
    "tier:primary-conjecture",
    "q-beta",
    "brane-tower",
    "truncation-remainder",
    "exponential-decay",
    "archimedean",
    "beta-decay",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: UNDERDEFINED + VACUOUS-LEAN. Class is over a free `remainder : ℕ → ℝ` (holds for 0). R_N is defined against an \"exact\" value whose existence is what convergence would prove, so the statement presupposes itself. The ceiling ħ_q^{2(N+1)}/(1−ħ_q²) is asserted, not derived.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
