import { example } from "../../schema/builders";

export default example({
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.small_cases_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxy. Lean: CompactQuantumMetrics/OqSU2DualizingSmallCases.lean, over every commutative ring and for every unit q; BraidKnotOctonion/SL2BraneBoundary.lean and MathlibExt/AlgebraicDeRhamPullback.lean for the left translations of forms; MathlibExt/QuantumKoszul/TwistedBimodules.lean for the isomorphisms and tensor products of twisted regular bimodules of any algebra. The page now states the exact conditions (1 - q^2 or 1 - q divides r; q^4 = 1)." },
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "The label is kept so that links stay valid. The example is about $\\mathcal{O}_q(\\mathrm{SU}(2))$ only. Bring's coordinate ring of " +
        "`def:brings-coordinate-ring` is a different algebra, a quotient of a quantum $\\mathbb{P}^4$, and no dualizing complex is computed " +
        "for it here.",
    },
  ],
  interprets: "def:rigid-dualizing-complex",
  label: "ex:rigid-dualizing-brings",
  title: "The rigid dualizing complex of $\\mathcal{O}_q(\\mathrm{SU}(2))$ in small cases",
  tags: [
    "dualizing-complex",
    "constructive",
    "hochschild",
  ],
  uses: [
    "def:rigid-dualizing-complex",
    "thm:rigid-dualizing-oq-su2",
    "thm:rigid-dualizing-examples",
  ],
});
