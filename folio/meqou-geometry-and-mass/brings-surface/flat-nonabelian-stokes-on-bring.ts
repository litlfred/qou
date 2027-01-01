import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flat-nonabelian-stokes-on-bring",
  renamedFrom: ["prop:stokes-area-on-bring"],
  title: "Flat non-abelian Stokes holonomy on Bring's surface gives the period pairing",
  uses: ["thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: ["yekutieli2015"],
  lean: {
    ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_on_bring",
    validation: "not_checked",
  },
  proofs: ["prf:flat-nonabelian-stokes-on-bring"],
  tags: ["brings-surface", "non-abelian-stokes", "holonomy", "period-pairing"],
});
