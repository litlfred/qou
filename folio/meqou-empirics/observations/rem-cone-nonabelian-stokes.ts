import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cone-nonabelian-stokes",
  title: "The cone identity as the scalar case of non-abelian lattice Stokes",
  interprets: "rem:hbar-square-cone-jackson",
  uses: ["rem:hbar-square-cone-jackson"],
  cites: ["yekutieli2015"],
  lean: { ref: "qou:QOU.MassTheory.NonAbelianLatticeStokes.nonabelian_lattice_stokes" },
  tags: ["cal-q", "muon", "non-abelian-stokes", "lattice-gauge", "holonomy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner 2026-12-14: \"and can we tie to non-abelian Stokes directly and the vertex operators?\", \"look at non-abelean stokes/yekutieli\", card \"Lean non-abelian lattice Stokes\" (20:28Z), \"go\" on card \"Lean plus a remark PR\" (20:32Z), \"lean prove all assertions\" (20:32Z). Every statement is a theorem of `QOU/MassTheory/NonAbelianLatticeStokes.lean` (no sorry; axioms propext, Classical.choice, Quot.sound) except the cited continuous theorem of Yekutieli. Vertex-operator links are not studied here.",
    },
  ],
});
