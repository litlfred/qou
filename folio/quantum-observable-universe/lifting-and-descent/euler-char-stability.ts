import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:euler-char-stability",
  title: "Stability of the categorical trace and of the base Euler characteristic",
  tags: ["euler-characteristic", "brane-tower", "frobenius-trace"],
  lean: { ref: "qou:QOU.LiftingDescent.trace_id_tower_pivotal",
    validation: "not_checked",
  },
  uses: ["def:quantum-characteristic-classes"],
  foreshadows: ["rem:three-euler-characteristics"],
  tracking: ["qou-e4fb"],
  proofs: ["prf:euler-char-stability", "prf:euler-char-stability-C"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Relink R1 (bean qou-whlc): the doubling $\\chi_{\\mathrm{eu}}(\\mathcal{S}_{n+1}) = 2\\,\\chi_{\\mathrm{eu}}(\\mathcal{S}_n)$ is formalised as the theorem `MathlibExt.FibreEulerTower.euler_two_sphere_tower`, now the lean.ref of prf:euler-char-stability-C (a block has one lean.ref, and this one stays `trace_id_tower_pivotal` for item 1). It gives $\\chi(\\mathcal{S}_n) = 2^n \\chi(\\mathcal{S}_0)$ in singular homology with coefficients in an Artinian commutative ring, for locally trivial $S^2$-bundles over an $\\mathcal{S}_0$ homeomorphic to a linearly triangulated subset of $\\mathbb{R}^m$, which is the statement's doubling iterated. So the 2026-12-22 sentence \"Not formalised, tracked by qou-e4fb: the multiplicativity ... used for the doubling\" no longer holds for the doubling (as the 2026-12-24 note already says); that $\\mathcal{S}_0$ is triangulated is not formalised. The 2026-12-22 note is kept as history. Bean qou-e4fb can be reviewed for closure; the tracking entry is left in place. Statement text unchanged: it does not contradict the Lean." },
    { kind: "status", date: "2026-12-24", body: "The doubling clause no longer rests on hatcher2002: the archimedean proof gives the argument, and Lean proves it as `euler_two_sphere_tower` (PR 18679, issue #18677) for a triangulated $\\mathcal{S}_0$. This supersedes \"Not formalised\" in the notes of 2026-12-22, 2026-12-07 and 2026-11-29 for that clause. The `provedIn` entry, which named hatcher2002 for the doubling clause only, is removed." },
    { kind: "status", date: "2026-12-22", body: "lean.ref moved from the module model `trace_id_tower` to `trace_id_tower_pivotal` (`lean/QOU/LiftingDescent/EulerCharStabilityPivotal.lean`): item 1 for the trace of any pivotal category with additive tensor product, as stated. The additivity and cyclicity of that trace are `MathlibExt.qTrRight_add` and `MathlibExt.qTrRight_comp_comm`. Not formalised, tracked by qou-e4fb: the multiplicativity of the Euler characteristic in a fibre bundle, used for the doubling of $\\chi_{\\mathrm{eu}}(\\mathcal{S}_n)$, which the archimedean proof derives in prose." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs item 1 in the category of finite free $R$-modules: `QOU.Torsion.trace_id_tower` proves $\\mathrm{tr}(\\mathrm{id}_{A_{n+1}}) = \\mathrm{tr}(\\mathrm{id}_{A_n}) + \\mathrm{tr}(\\mathrm{id}_{C_n})$ from a splitting $A_{n+1} \\cong A_n \\oplus C_n$, and constancy when every complement has trace $0$. The pivotal-category trace and the fibration doubling of $\\chi_{\\mathrm{eu}}(\\mathcal{S}_n)$ are not formalised. The 2026-11-29 caveat refers to the previous target `euler_char_constant`, which is kept." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration euler_char_constant proves $\\mathrm{tr}_n = \\mathrm{tr}_0$ by induction from an assumed one-step stability $\\mathrm{tr}_{n+1} = \\mathrm{tr}_n$; that prolongation preserves the rigidity data, the stability of $\\chi_{\\mathrm{eu}}(M_0)$ and the doubling $\\chi_{\\mathrm{eu}}(\\mathcal{S}_{n+1}) = 2\\chi_{\\mathrm{eu}}(\\mathcal{S}_n)$ are not formalised.",
    },
    {
      kind: "status",
      date: "2026-09-15",
      body:
        "**RESTATED 2026-09-15.** The previous statement identified the categorical trace `tr(id_{A_n})` with the topological Euler characteristic of the total space `S_n`. Its own archimedean proof computed `chi(S_{n+1}) = chi(S_n) * chi(S^2) = 2 chi(S_n)` and then asserted stability anyway, switching to the base `M_0` in its last sentence. The statement now separates the two stable quantities — the categorical trace (a quantum dimension, q-dependent) and `chi_eu(M_0)` — and records that the total space's Euler characteristic doubles. The Lean carrier `QOU.Torsion.euler_char_constant` proves abstract stability from a `stable` field and is unaffected. Analysis: `docs/audits/2026-09-15-chi-as-a-component-of-the-chern-character.md` §4.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The invariant the [Descartes condition](#def:archimedean-condition) refers to is $\\chi_{\\mathrm{eu}}(M_0)$, and the two stable quantities are related to each other only through the [three Euler characteristics](#rem:three-euler-characteristics)." },
  ],
});
