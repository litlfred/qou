import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flat-nonabelian-stokes-on-bring",
  title: "Flat non-abelian Stokes holonomy on Bring's surface gives the period pairing",
  uses: ["thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: ["yekutieli2015"],
  lean: {
    ref: "qou:QOU.StandardModel.BringStokesArea.stokes_area_on_bring",
  },
  proofs: ["prf:flat-nonabelian-stokes-on-bring"],
  tags: ["brings-surface", "non-abelian-stokes", "holonomy", "period-pairing"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:stokes-area-on-bring`) under bean `qou-axp1` Tranche A3. Machine-checked over `[CommRing R]` (`0` `sorry`, standard axioms only) in `QOU/StandardModel/BringStokesArea.lean` (`stokes_area_on_bring`).",
    },
  ],
});
