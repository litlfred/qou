import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table-pairs-sketch",
  sketch: true,
  of: "conj:symbolic-character-table-pairs",
  title: "Argument for the $[3,1,1]$ pair and triple characters",
  uses: ["conj:symbolic-character-table-pairs", "prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Missing step: Lean only. The narrative (parabolic restriction by Tits deformation, the H_3 branching, the hook Coxeter character) is complete and an exact symbolic computation of the 6x6 seminormal matrices agrees (bean qou-skf0)." },
  ],
  cites: ["geckpfeiffer2000", "hoefsmit1974"],
});
