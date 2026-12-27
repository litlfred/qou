import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:pentagon-uv-commutation",
  title:
    "Pentagon identity at adjacent jet levels: $\\widehat U \\widehat V = q\\,\\widehat V \\widehat U$",
  tags: [
    "pentagon",
    "quantum-dilogarithm",
    "quantum-torus",
    "hecke-algebra",
    "jet-tower",
    "brane-tower",
  ],
  lean: {
    ref: "qou:QOU.QuantumBloch.PentagonInterLevelDescent.pentagon_uv_commutation_inter_level",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-bloch-group",
    "prop:faddeev-kashaev-pentagon-quantum-plane",
    "lem:vhat-pair-commutation-trace",
    "prop:jet-tower-convergence",
    "prop:descended-level-zero",
  ],
  cites: ["kassel1995", "faddeev1994", "kashaev1997"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Owner, 2026-11-30: \"be honest in paper. if needs to be a conj. make it so\"; the lead applied option 1 of the F9 card (demote conj:descended-level-zero, audit its users one level down). Was conj:pentagon-uv-commutation. CONJECTURE: (i) the inter-level relation $\\widehat U\\widehat V = q\\widehat V\\widehat U$ is proved in Lean only under the hypothesis that the descended projection of the residual vanishes (`QOU.QuantumBloch.pentagon_uv_commutation_inter_level`, `PentagonInterLevelDescent`), and the operator quantisation of the descent involution is deferred; (ii) it rests on conj:descended-level-zero. The old ref `qou:QOU.StandardModel.pentagon_uv_commutation` named no declaration, so it is repointed to the conditional theorem. Caveat: for adjacent Hecke letters with equal non-zero values under the trivial character, no $q$-Weyl relation with $r \\ne 1$ holds (`QOU.MTowerF10.no_qWeyl_of_character`, front F10). The jet-level operators here are different objects, but the premise must be checked against this." },
    {
      kind: "status",
      body: "**Provable.** The level-internal half (scalars commute) is\n[`lem:vhat-pair-commutation-trace`](#lem\\:vhat-pair-commutation-trace).\nThe inter-level half (operator lift, $\\widehat U \\widehat V =\nq\\,\\widehat V \\widehat U$) is the operator content of the\nbrane-tower :refterm[descent]{#descent} involution; explicit Lean formalization\ndeferred to the :refterm[descent]{#descent} involution's quantization, where\n$\\hat\\tau_n$ is realized as a level-shift operator on\n$A_{n+1} = A_n \\otimes \\Omega^1(A_n)$.",
    },
  ],
});
