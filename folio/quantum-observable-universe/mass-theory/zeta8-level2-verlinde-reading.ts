import { remark } from "../../schema/builders";

export default remark({
  label: "rem:zeta8-level2-verlinde-reading",
  title: "Level-2 SU(2) Verlinde reading of the $\\zeta_8$ witness",
  interprets: "prop:zeta8-witness-level2-su2",
  uses: ["prop:zeta8-witness-level2-su2"],
  cites: ["wenzl1988", "jones1987", "goodman-delaharpe-jones1989", "witten1989"],
  tags: ["level-2-su2", "verlinde-truncation", "wenzl-projector", "habiro-ring"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The truncation rule is Wenzl's (2,4)-diagram condition (wenzl1988, Definition 2.4): at most two rows and $\\lambda_1 - \\lambda_2 \\leq 2$. The bib key wenzl1987 is the Brauer-centraliser paper and does not state it. The negligibility reading and the $\\Delta a_m$ cancellation are not derived from items 1 to 3 of `prop:zeta8-witness-level2-su2`. The Lean predicate `wenzlAnnihilatorHolds` in zeta8-witness-level2-su2.lean still encodes a first-column-length >= 4 rule and cites wenzl1987; it needs restating to the (2,4)-diagram condition. It is a named target and is not proved." },
  ],
});
