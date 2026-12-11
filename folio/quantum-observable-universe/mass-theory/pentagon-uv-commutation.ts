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
  lean: { ref: "qou:QOU.QuantumBloch.PentagonInterLevelCommutation", validation: "not_checked" },
  uses: [
    "def:quantum-bloch-group",
    "prop:faddeev-kashaev-pentagon-quantum-plane",
    "lem:vhat-pair-commutation-trace",
    "prop:jet-tower-convergence",
    "conj:descended-level-zero",
  ],
  cites: ["kassel1995", "faddeev1994", "kashaev1997"],
  tracking: ["qou-m2tr", "qou-g30z"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the circular theorem pentagon_uv_commutation_inter_level is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/partial-sources/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The link now points at QOU.QuantumBloch.PentagonInterLevelCommutation, the statement u v = q v u named as a Prop over a descent datum and not asserted. The operator lifts it should be applied to are tracked by qou-g30z." },
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (\"Fix errors + stale (Recommended)\"), after the tie-break review (agent:tiebreak-2026-12-11). The block is a conjecture, so its \"## Proof\" section is replaced by a \"## Heuristic\" section and the statement now reads as conjectured. **The Lean is circular.** `QOU.QuantumBloch.PentagonInterLevelDescent.pentagon_uv_commutation_inter_level` takes a structure `d : PentagonInterLevelDescent R A` whose field `residual_in_descended` says `τ_desc R_q = R_q` (with `R_q = u v − q • (v u)`) and a hypothesis `hker : τ_desc R_q = 0`; the two together give `R_q = 0`, which is the conclusion. Likewise `pentagon_uv_commutation_on_transient` follows from the field alone. The Lean is therefore no evidence for the conjecture; only the reflection lemmas (`tau_hat_involutive`, `tau_hat_tau_desc`, `tau_hat_tau_trans`) are genuine. Tracking: qou-m2tr (the conjecture conj:descended-level-zero it rests on). Still needed and not yet filed: a bean for the operator quantisation of the descent involution and for a non-circular statement (the residual is transient, derived rather than assumed)." },
    { kind: "status", date: "2026-11-30", body: "Owner, 2026-11-30: \"be honest in paper. if needs to be a conj. make it so\"; the lead applied option 1 of the F9 card (demote conj:descended-level-zero, audit its users one level down). Was conj:pentagon-uv-commutation. CONJECTURE: (i) the inter-level relation $\\widehat U\\widehat V = q\\widehat V\\widehat U$ is proved in Lean only under the hypothesis that the descended projection of the residual vanishes (`QOU.QuantumBloch.pentagon_uv_commutation_inter_level`, `PentagonInterLevelDescent`), and the operator quantisation of the descent involution is deferred; (ii) it rests on conj:descended-level-zero. The old ref `qou:QOU.StandardModel.pentagon_uv_commutation` named no declaration, so it is repointed to the conditional theorem. Caveat: for adjacent Hecke letters with equal non-zero values under the trivial character, no $q$-Weyl relation with $r \\ne 1$ holds (`QOU.MTowerF10.no_qWeyl_of_character`, front F10). The jet-level operators here are different objects, but the premise must be checked against this." },
    {
      kind: "status",
      body: "**Superseded 2026-12-11** (the inter-level half is a conjecture and its Lean is circular; see the 2026-12-11 note). Earlier text: **Provable.** The level-internal half (scalars commute) is\n[`lem:vhat-pair-commutation-trace`](#lem\\:vhat-pair-commutation-trace).\nThe inter-level half (operator lift, $\\widehat U \\widehat V =\nq\\,\\widehat V \\widehat U$) is the operator content of the\nbrane-tower :refterm[descent]{#descent} involution; explicit Lean formalization\ndeferred to the :refterm[descent]{#descent} involution's quantization, where\n$\\hat\\tau_n$ is realized as a level-shift operator on\n$A_{n+1} = A_n \\otimes \\Omega^1(A_n)$.",
    },
  ],
});
