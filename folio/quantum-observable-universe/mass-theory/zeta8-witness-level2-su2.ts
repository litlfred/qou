import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:zeta8-witness-level2-su2",
  title:
    "Level-2 SU(2) Verlinde witness at $q = \\zeta_8$: " +
    "$(\\zeta_8;\\zeta_8)_7 = 8$, $\\mathrm{ord}(\\sigma_i) = 8$, " +
    "and $[4]_q = 0$",
  lean: {
    ref: "qou:QOU.BraidKnot.Zeta8Witness.zeta8_witness",
  },
  uses: [
    "prop:cyclotomic-strand-doubling",
    "prop:habiro-pochhammer-bridge",
  ],
  cites: [
    "wenzl1987",
    "jones1987",
    "witten1989",
  ],
  tags: [
    "habiro-ring",
    "hecke",
    "wenzl-projector",
    "level-2-su2",
    "verlinde-truncation",
    "1ppQ",
    "categorical-witness",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Restricted to items 1 to 3 with the owner's approval (group B statement fixes). The level-2 Verlinde reading (negligibility of the representations with first-column length at least 4, the WZW level k = 2, and the Delta a_m cancellation) moved to rem:zeta8-level2-verlinde-reading, since nothing here derives it. The Lean zeta8_witness proves exactly items 1 to 3 (item 2 as zeta^k != 1 for 1 <= k <= 7); wenzlAnnihilatorHolds there is a named predicate, not a theorem." },
    {
      kind: "note",
      date: "2026-06-01",
      body: "The companion audit doc `docs/audits/2026-06-01-qbeta-habiro-phi8-interpretation.md` landed via PR #1579 (now on `main`).",
    },
  ],
});
