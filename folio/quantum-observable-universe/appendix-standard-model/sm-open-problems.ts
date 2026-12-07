import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-open-problems",
  title: "Open problems",
  cites: ["todorov2018", "muger2000-galois", "dgno2010", "deligne2002-categories-tensorielles", "lohitsiri-tong2020-hypercharge-flt"],
  tags: ["appendix", "standard-model", "open-problem", "epistemic-status"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: The odd-winding route of earlier versions is retired." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The vacuity of the twist battery is proved in `QOU/StandardModel/TwistBatteryVacuity.lean`." },
  ],
});
