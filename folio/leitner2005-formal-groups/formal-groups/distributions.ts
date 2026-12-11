import { definition } from "../../schema/builders";

export default definition({
  label: "def:distributions",
  title: "Definition 4.2.4 (Contravariant bialgebra, distributions)",
  lean: { ref: "leitner2005:Leitner2005.DistPresentation.DistConvAlg", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.DistPresentation.DistConvAlg G` is $\\mathrm{Dist}(G)$ of a formal group law $G$ in coordinates: finitely supported functionals on $k[[x]]$ with the convolution product, i.e. the continuous dual with the transposed co-multiplication (4.2.3.2). Existing declaration; `#print axioms` on 2026-11-28 (`lean` 4.24.0, cached qou oleans) shows no `sorryAx`." },
  ],
  tags: ["distribution-algebra", "hyperalgebra"],
  uses: ["rem:formal-group-bialgebra"],
  cites: ["leitner2005"],
});
