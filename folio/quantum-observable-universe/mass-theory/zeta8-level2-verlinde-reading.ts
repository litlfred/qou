import { remark } from "../../schema/builders";

export default remark({
  label: "rem:zeta8-level2-verlinde-reading",
  title: "Level-2 SU(2) Verlinde reading of the $\\zeta_8$ witness",
  interprets: "prop:zeta8-witness-level2-su2",
  uses: ["prop:zeta8-witness-level2-su2"],
  cites: ["wenzl1987", "jones1987", "witten1989"],
  tags: ["level-2-su2", "verlinde-truncation", "wenzl-projector", "habiro-ring"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved here from prop:zeta8-witness-level2-su2 with the owner's approval (group B statement fixes): the negligibility claim and the Delta a_m cancellation are not derived from items 1 to 3. For the formaliser and for review: the standard SU(2) level-k truncation of the Temperley-Lieb quotient is usually stated on two-row partitions by lambda_1 - lambda_2 <= k; the first-column criterion used here should be checked against wenzl1987 before it is promoted. The Lean predicate wenzlAnnihilatorHolds names this target and is not proved." },
    { kind: "note", date: "2026-12-07", body: "Text moved from the statement block's former closing section: an earlier reading ruled the level-2 SU(2) hypothesis (a) out as FALSE in naive form; the hypothesis holds provided the framing is the Wenzl annihilator forcing Delta a_m interference rather than level-2 truncation acting directly on (D - n), which is not how the truncation interacts with Habiro elements." },
  ],
});
