import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:joint-galois-braid-figure-8-verified",
  title:
    "Bar intertwines the braid action on the figure-8 cell with its barred braid action",
  lean: {
    ref: "qou:QOU.BringsSurface.HoefsmitBarSelfDual.bar_braid_every_item",
    validation: "not_checked",
  },
  uses: [
    "thm:joint-galois-braid-cells",
    "def:hq-bi-filtration",
  ],
  cites: ["hoefsmit1974"],
  tags: [
    "joint-action",
    "figure-8-knot",
    "self-conjugate-cell",
    "bar-involution",
    "seminormal-form",
    "theorem-level",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BringsSurface.HoefsmitBarSelfDual.bar_braid_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Restated from conjecture to proposition (owner card 2026-12-15, \"Rewrite claim and wire Lean\"; beans mvy6, qou-xgt8). The Lean `QOU/BringsSurface/HoefsmitBarSelfDual.lean` proves, over any commutative ring with `q`, `q²+1` units and any ring endomorphism with `q ↦ q⁻¹`, that each Hoefsmit generator satisfies `*(S) = S − h = S⁻¹`, hence `*(ρ(w)x) = ρ(w̄)*(x)` for every word `w` on the `(2,2)` cell (`figure_8_bar_equivariant`) and on the `(3,1)`, `(2,1,1)` cells (`cell31_bar_equivariant`, `cell211_bar_equivariant`). The words are words in the free group on `σ₁, σ₂, σ₃`; the braid relations are not used. The earlier commutation wording and the `ζ₆`/`Li₂` sketch are in fsh-guts at superseded-wording/2026-12-15-joint-galois-braid-figure-8-twisted.",
    },
  ],
});
