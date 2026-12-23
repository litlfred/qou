import { definition } from "../../schema/builders";

export default definition({
  label: "def:connected-sum-links",
  title: "The connected sum of polygonal links",
  defines: ["connected-sum"],
  lean: { ref: "qou:QOU.MathlibExt.PL.IsConnectedSum" },
  uses: ["def:polygonal-link-type"],
  cites: ["lickorish1997"],
  tags: ["connected-sum", "polygonal-link", "link-type", "pl-topology"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: `PlaneSplit` is the splitting by a plane, `IsConnectedSum` the relation up to Δ-equivalence. `IsConnectedSum.congr` proves that it depends only on the link types and `IsConnectedSum.symm` that it is symmetric (`BraidKnotOctonion/Topology/PL/ConnectedSum/Basic.lean`).",
    },
  ],
});
