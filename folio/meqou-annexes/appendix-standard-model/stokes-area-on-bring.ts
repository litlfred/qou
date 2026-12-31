import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stokes-area-on-bring",
  title: "Non-abelian Stokes on Bring's surface gives the pairing of periods",
  lean: { ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_on_bring" },
  proofs: ["prf:stokes-area-on-bring"],
  uses: [
    "meqou-geometry-and-mass:prop:flat-nonabelian-stokes-on-bring",
    "meqou-geometry-and-mass:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  cites: ["yekutieli2015"],
  tags: ["brings-surface", "non-abelian-stokes", "holonomy", "electroweak"],
});
