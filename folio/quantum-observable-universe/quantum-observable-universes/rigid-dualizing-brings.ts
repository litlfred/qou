import { example } from "../../schema/builders";

export default example({
  authorNotes: [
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
