import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:three-knot-jet-order-independence",
  title: "Jet-order algebraic independence (QOU-attackable reduction)",
  tags: [
    "hyperbolic-volume",
    "transcendence",
    "jet-order",
    "habiro-ring",
    "groebner-shirshov",
    "surreal-error-bound",
    "open-problem",
  ],
  uses: [
    "conj:hyperbolic-volume-transcendence",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.JetOrderIndependence",
    validation: "stub",
  },
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE as written; INTENT-MISMATCH.** Algebraic independence modulo (q;q)_{N+1} over ℚ[q^{±1}] is impossible for every N: the quotient is a quotient of the coefficient ring, so every element is algebraic over it (`truncatedHabiro_not_algebraicIndependent`). The \"Jacobian has full rank 3\" form is a different (linear) claim; the Lean carrier takes `jacobianRank` free. The volume formula quoted is the Volume Conjecture, open in general (proved for 4₁). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): , `jetOrder3_certificate`)" },
  ],
});
