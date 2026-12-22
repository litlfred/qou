import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symbolic-character-table-pairs",
  sketch: false,
  of: "prop:symbolic-character-table-pairs",
  renamedFrom: ["prf:symbolic-character-table-pairs-sketch"],
  title: "Proof of the $[3,1,1]$ pair and triple characters",
  uses: ["prop:symbolic-character-table-pairs", "prop:symbolic-character-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Full proof, Steps 1 to 4, matching the Lean ProductTrace and ThreeOneOneTraces (bean qou-skf0). The parabolic-restriction argument is kept as a second argument." },
    { kind: "status", date: "2026-12-18", body: "Missing step: Lean only. The narrative (parabolic restriction by Tits deformation, the H_3 branching, the hook Coxeter character) is complete and an exact symbolic computation of the 6x6 seminormal matrices agrees (bean qou-skf0)." },
  ],
  cites: ["geckpfeiffer2000", "hoefsmit1974"],
});
