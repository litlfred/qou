import { proposition } from "../../schema/builders";

/**
 * Pauli's relation from the self-square and a two-term scale balance:
 * L·M = 0 and L² + M² + 1 = n² hold identically on End(V_j); the minimum of
 * K/s² − κ/s with K = τ(4C+1) is −κ²/(4τn²). Research for bean qou-ezhl.
 */
export default proposition({
  label: "prop:rydberg-scale-balance",
  title: "Pauli's relation from the self-square and a two-term scale balance",
  lean: {
    ref: "qou:QOU.Observations.RydbergContentLadder.rydberg_of_scale_balance",
    validation: "not_checked",
  },
  uses: ["prop:rydberg-content-ladder", "prop:shell-capacity-self-square", "prop:rydberg-qdim-ladder-not-rydberg"],
  tags: ["hydrogen", "rydberg", "pauli", "runge-lenz", "virial", "scale-balance", "self-square"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Thread 'Derive the hydrogen 1/n2 ladder', bean qou-ezhl, owner route 'Runge–Lenz, Fock as fallback'. Lean: `selfSquare_LdotM_zero`, `selfSquare_LsqMsq`, `scaleEnergy_ge`, `scaleEnergy_at_min`, `rydberg_of_scale_balance`, `fock_coulomb_eigenvalue` in `QOU.Observations.RydbergContentLadder`. Literature: Kibler–Négadi (1991, arXiv quant-ph/0408151) and Castro–Kullock (arXiv 1211.6578) postulate the Pauli relation and substitute q-Casimirs; neither derives it.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Two inputs remain: the degrees −2 and −1 of the two terms, and the identification of the degree −2 coefficient with τ(4C+1). Neither is derived from the Hecke algebra here.",
    },
  ],
});
