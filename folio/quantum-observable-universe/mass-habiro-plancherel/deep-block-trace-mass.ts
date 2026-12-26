import { definition } from "../../schema/builders";

export default definition({
  label: "def:deep-block-trace-mass",
  tracking: ["qou-j4cz"],
  title: "The high-tower mass part $\\mathfrak{m}^{\\geq 4}_\\tau(x) = \\log|\\tau(E_{\\geq 4}x)|$ (log of the deep-block trace)",
  uses: ["prop:cell-depth-truncation", "prop:molien-weight-probability"],
  tags: ["gb-depth", "a-function", "trace", "molien", "mass", "lean"],
  lean: { ref: "qou:QOU.MassTheory.DeepBlockTraceMass.deepTrace_spec" },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner choice 2026-12-26 08:15Z on bean qou-j4cz (card option \"B: log of the deep-block trace\"). The Lean object is the ring-valued deep-block trace tau(E_{>=4} x), stated over a commutative ring (deep-block-trace-mass.lean, Mathlib only, for any family e_lambda and grading); only the final logarithm is archimedean and is stated in prose. The specialisation e = blockIdem, depth = aFun of QOU.MassTheory.Backing.CellDepthTruncationHecke is by substitution: depthIdem there is the same sum." },
  ],
});
