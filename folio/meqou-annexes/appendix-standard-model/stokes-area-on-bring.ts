import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stokes-area-on-bring",
  title: "Non-abelian Stokes on Bring's surface gives the pairing of periods",
  lean: { ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_every_item", validation: "not_checked" },
  uses: ["meqou-geometry-and-mass:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: ["yekutieli2015"],
  tags: ["brings-surface", "non-abelian-stokes", "holonomy", "electroweak"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BringStokesArea.stokes_area_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
  ],
});
