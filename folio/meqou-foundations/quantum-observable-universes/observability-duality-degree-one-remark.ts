import { remark } from "../../schema/builders";

export default remark({
  label: "rem:observability-duality-degree-one",
  title: "Observability and duality as degree-one variational exactness",
  interprets: "def:quantum-observable-universe",
  cites: ["giachetta-mangiarotti-sardanashvily2000"],
  uses: ["def:quantum-observable-universe"],
  tags: ["variational-bicomplex", "inverse-problem", "observability", "duality"],
  authorNotes: [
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
