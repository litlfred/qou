import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-open-problems",
  title: "Open problems",
  cites: ["todorov2018", "muger2000-galois", "dgno2010", "deligne2002-categories-tensorielles", "lohitsiri-tong2020-hypercharge-flt"],
  tags: ["appendix", "standard-model", "open-problem", "epistemic-status"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Anomaly constraint date stamp 2026-11-27; mod-16 anomaly equivalence k \u2261 N (mod 16) proved in Lean." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: The odd-winding route of earlier versions is retired." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The vacuity of the twist battery is proved in `QOU/StandardModel/TwistBatteryVacuity.lean`." },
  ],
});
