import { remark } from "../../schema/builders";

export default remark({
  label: "rem:observability-duality-degree-one",
  title: "Observability and duality as degree-one variational exactness",
  interprets: "def:quantum-observable-universe",
  cites: ["giachetta-mangiarotti-sardanashvily2000"],
  uses: ["def:quantum-observable-universe", "thm:comodule-universe", "thm:aether-filtration"],
  lean: { ref: "qou:QOU.VariationalBicomplex.observability_duality_every_item" },
  tags: ["variational-bicomplex", "inverse-problem", "observability", "duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxe. Lean: QOU/VariationalBicomplex/ObservabilityDualityEveryItem.lean, one theorem for every claim. The theorem of Giachetta, Mangiarotti and Sardanashvily is cited. Corrected: the contraction has k d + d k = 1 in positive degrees only (in degree 0 the unit remains), and the Lie-algebra statement needs a form that identifies the algebra with its dual, so finite dimension is now stated. The self-duality of the levels is cited from thm:aether-filtration with its condition on q." },
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "Owner ruling 2026-12-13 (card, option \"Add the remark\"). Lean: " +
        "`QOU/VariationalBicomplex/ObservabilityDualityH1.lean` " +
        "(`homUnitEquivOfSelfDual`, `hom_unit_eq_zero_of_observable`, " +
        "`lie_h1_eq_zero_iff_center_trivial`) and " +
        "`QOU/VariationalBicomplex/UniversalCalculusContraction.lean` " +
        "(`bar_homotopy`). Audit: `docs/audits/2026-12-13-variational-bicomplex-on-the-aether.md`. " +
        "PR #14117, issue #14116.",
    },
  ],
});
