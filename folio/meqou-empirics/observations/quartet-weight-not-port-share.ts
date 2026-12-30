import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quartet-weight-not-port-share",
  title: "The quartet weight is not a reallocation of ports",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.quartet_share_every_item", validation: "trivial" },
  uses: ["conj:bond-energy-counts-both-ends"],
  tags: ["nuclear-binding", "edge-share", "wigner-quartet"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The lean.ref `quartet_reallocation_lt_w4` proves only the final inequality of item 3, $4(1-w)b < w_4$ from $2w_4 = (4+2w)b$, $b > 0$ and $5w > 2$, by `linear_combination` and `linarith`; items 1, 2 and the first half of 3 are separate lemmas of the same module (listed in the 2026-12-18 note) and are not reached by the ref. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.QuartetK4Share.quartet_share_every_item (QOU/Nuclear/QuartetShareEveryItem.lean); before, it named quartet_reallocation_lt_w4 only. The bound of item 3 needs w at most 1, which the page now says. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.QuartetK4Share: total_end_share_le, bulk_production_saturates, w4_bulk_end_sum, w4_breaks_bulk_budget, reallocation_gain_le, bulk_production_energy, quartet_reallocation_lt_w4. Bean qou-h1e0. Audit docs/audits/2026-12-18-quartet-k4-share.md. Owner tap 2026-12-18 15:45Z (\"Derive W4 in Lean, then wire\")." },
  ],
});
