import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:thm:qu-to-qou",
  label: "rem:lattice-qcd-from-qou",
  title:
    "Lattice gauge theory as a proposed $q\\to 1$ shadow of the $q$-deformed surface state-sum",
  tags: ["yekutieli", "brings-surface", "non-abelian-stokes", "lattice-gauge"],
  cites: ["broda2002", "regge1961"],
  uses: [
    "meqou-foundations:thm:qu-to-qou",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-08-02",
      body:
        "Empirical-tier interpretive remark, not a derivation. The state-sum / " +
        "lattice-gauge correspondence is conjectural; numerical agreement with " +
        "lattice-QCD is an evidence-tier cross-check (below a Lean proof). " +
        "Formalization is tracked in bean `qou-1puy`.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Provenance: Regge (1961, Nuovo Cimento 19(3), 558-571, DOI 10.1007/BF02733251) introduces coordinate-free piecewise-linear curvature via hinge deficit angles on simplicial triangulations, providing the classical simplicial-discretisation counterpart referenced alongside cellular gauge holonomy.",
    },
  ],
});
