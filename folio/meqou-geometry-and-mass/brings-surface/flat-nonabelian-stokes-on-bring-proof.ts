import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flat-nonabelian-stokes-on-bring",
  renamedFrom: ["prf:stokes-area-on-bring"],
  of: "prop:flat-nonabelian-stokes-on-bring",
  title: "Proof: Flat non-abelian Stokes holonomy on Bring's surface gives the period pairing",
  uses: [
    "prop:flat-nonabelian-stokes-on-bring",
    "thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  cites: ["yekutieli2015"],
  lean: { ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_every_item" },
});
