import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:discrete-quantum-pressure",
  label: "rem:fusion-graph-reeb-laplacian",
  title: "The quantum dimensions are an eigenvector of the fusion-graph Laplacian",
  uses: ["prop:discrete-quantum-pressure", "rem:reeb-pressure-braided-monodromy"],
  tags: ["quantum-pressure", "fusion-graph", "reeb", "laplacian"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Owner request 2026-12-12 (remarks for derived laws). Lean: " +
        "`QOU.FluidDynamics.ReebPressureFusionGraph.qint_lap` and `.qint_reeb`; the second difference of a " +
        "power is `QOU.FluidDynamics.ReebPressureIterated.secondDiff_pow`. Scope (a): narrows where a bond " +
        "length can live (issue 13793), does not fix it.",
    },
  ],
});
