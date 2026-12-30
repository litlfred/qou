import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stokes-area-on-bring",
  title: "Proof of the pairing of periods from non-abelian Stokes",
  lean: { ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_every_item" },
  uses: ["prop:stokes-area-on-bring", "meqou-geometry-and-mass:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: ["yekutieli2015"],
});
