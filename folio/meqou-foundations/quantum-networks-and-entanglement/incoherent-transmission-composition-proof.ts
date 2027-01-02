import { proof } from "../../schema/builders";

export default proof({
  label: "prf:incoherent-transmission-composition",
  of: "prop:incoherent-transmission-composition",
  title: "Proof of the incoherent composition proposition",
  uses: ["prop:incoherent-transmission-composition"],
  lean: { ref: "qou:MathlibExt.Electrical.Transmission.incoherent_transmission_composition" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): the Lean proof checks this as a polynomial identity" },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Lean, sorry-free: `incoherent_transmission_composition` bundles the six items; by item. Item 1: `denom_pos`, `incoh_pos`, `incoh_le_left`, `incoh_le_right`. Item 2: `refl_add`. Item 3: `whole_resistances_not_additive`. Item 4: `chain_tail`, `chain_pos`, `chain_le_one`, `chain_antitone`, `chain_succ_incoh`. Item 5: `channel_sum_bounds`. Item 6: `series_le_left`.",
    },
  ],
});
