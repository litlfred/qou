import { remark } from "../../schema/builders";

export default remark({
  label: "rem:zeta8-level2-verlinde-reading",
  title: "Level-2 SU(2) Verlinde reading of the $\\zeta_8$ witness",
  interprets: "prop:zeta8-witness-level2-su2",
  uses: ["prop:zeta8-witness-level2-su2"],
  cites: ["wenzl1987", "jones1987", "witten1989"],
  tags: ["level-2-su2", "verlinde-truncation", "wenzl-projector", "habiro-ring"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The negligibility claim and the $\\Delta a_m$ cancellation are not derived from items 1 to 3 of `prop:zeta8-witness-level2-su2`. The standard SU(2) level-$k$ truncation of the Temperley-Lieb quotient is usually stated on two-row partitions by $\\lambda_1 - \\lambda_2 \\leq k$; the first-column criterion used here should be checked against wenzl1987 before it is promoted. The Lean predicate `wenzlAnnihilatorHolds` names this target and is not proved." },
  ],
});
