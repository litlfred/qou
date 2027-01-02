import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-obstruction-calc",
  proofs: ["prf:q-gl-obstruction-calc"],
  renamedFrom: ["conj:q-gl-obstruction-calc"],
  lean: { ref: "qou:QOU.QGeometricLanglands.RankOne.perpetual_obstruction", validation: "leanok" },
  title: "The degree of a rank-one $q$-local system blocks almost every level",
  uses: ["def:q-local-system", "prop:q-gl-kummer-filtration"],
  cites: ["baranovsky-ginzburg1996"],
  tags: ["geometric-langlands", "kummer", "obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Restated and proved in rank one (bean qou-skf0). The earlier conjecture took the obstruction class in H^2(S, G_m) and assumed that the trace of this group is an isomorphism onto the integers (H-tr); the group is zero for a smooth projective curve, so the hypothesis could not hold. The class is a degree, and prop:q-gl-kummer-filtration gives the divisibility without a hypothesis. The claim on the intrinsic curvature in HH^2(U_q, Ad) rested on (H-HKR) and is dropped." },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Restated as a conjecture per q-geometric-langlands.ts:19 ('Nothing in this chapter is a proved Langlands result') and result-completeness.md after independent review (agent:research-64af9829): items 1 and 2 of QGlObstructionCalcContext project assumed context fields intrinsic_curvature_nonzero and q_flatness_equiv directly, while (H-HKR), (H-tr), and the brane-tower lifting criterion are unformalised.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration q_gl_obstruction_calc takes the Kummer bridge $\\kappa_0 \\bmod n = 0 \\iff \\chi(A) \\equiv 0 \\pmod n$ as a field of its context and derives items 3 and 4 from it; the hypotheses (H-HKR) and (H-tr) and the bridge itself are not formalised.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Owner ruling (card, 2026-11-15: fix, keep H^2). The HKR identification of HH^2(U_q, Ad) with H^2(S, G_m) and the trace isomorphism are now named hypotheses (H-HKR), (H-tr), not consequences of HKR. Intrinsic and connection-dependent curvature are kept apart, so q-flat connections can exist when kappa_0 != 0, in line with item 4. The reduction kappa_0 mod n stays in H^2(S, G_m)/n; the earlier reading in H^2(mu_n) is dropped, since Kummer puts H^2(G_m)/n inside H^3(mu_n). The Lean sibling was not changed.",
    },
  ],
});
