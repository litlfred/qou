import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flat-nonabelian-stokes-on-bring",
  renamedFrom: ["prop:stokes-area-on-bring"],
  title: "Flat non-abelian Stokes holonomy on Bring's surface gives the period pairing",
  uses: ["thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: ["yekutieli2015"],
  lean: {
    ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_every_item",
    validation: "not_checked",
  },
  proofs: ["prf:flat-nonabelian-stokes-on-bring"],
  tags: ["brings-surface", "non-abelian-stokes", "holonomy", "period-pairing"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BringStokesArea.stokes_area_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
  ],
});
