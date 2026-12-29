import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-kummer-filtration",
  renamedFrom: ["conj:q-gl-kummer-filtration"],
  title: "Kummer filtration on $q$-local systems of rank one",
  lean: { ref: "qou:QOU.QGeometricLanglands.RankOne.level_iff_dvd", validation: "leanok" },
  uses: ["conj:q-geometric-langlands"],
  cites: ["baranovsky-ginzburg1996"],
  tags: ["geometric-langlands", "kummer", "filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was a conjecture for every rank whose level condition was not defined; restated and proved in rank one on owner card 2026-12-27. The former text is in the Recycle Bin, fsh-guts/retired-blocks/six-conjecture-classes." },
  ],
});
