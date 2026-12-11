import { remark } from "../../schema/builders";

export default remark({
  label: "rem:filtration-by-degree",
  title: "Remark 4.2.10",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistFiltration.mem_filt_iff", validation: "leanok" },
  meta: { formalStatus: "states-remark" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean (`lean` 4.24.0, Mathlib `f897ebc`, `-DautoImplicit=false`; `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`): `mem_filt_iff` proves that a distribution kills every series of order `> n` iff it is supported on multi-indices with `|I| \\le n`. Order `> n` is used for $\\mathfrak{m}^{n+1}$ (equal for power series in finitely many variables; that identification is not formalised). The same file proves `conv_mem_filt`, $\\mathrm{Dist}_m(G)\\cdot\\mathrm{Dist}_n(G)\\subseteq\\mathrm{Dist}_{m+n}(G)$, for any formal group law over any commutative ring." },
  ],
  uses: ["def:additive-basis", "rem:dist-filtration"],
  cites: ["leitner2005"],
});
