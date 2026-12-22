import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cell-depth-truncation",
  title:
    "Cell-depth truncation of a trace: the depth-$k$ parts vanish above $k_\\star(x)$, any weighted sum stabilises there, and the truncated $\\Phi_q$ product never stabilises",
  lean: {
    ref: "qou:QOU.MassCore.CellDepthTruncation.cell_depth_truncation",
  },
  uses: ["prop:cellular-depth-filtration"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["phi-q", "truncation", "gb-depth", "a-function", "trace", "kazhdan-lusztig"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The Lean reference is the full statement, items 1-5. Items 1-4 are proved on H_n(q) itself, over any commutative ring with generic q and unit block separation, by the ring Wedderburn splitting (QOU/MassTheory/Backing/CellDepthTruncationHecke.lean); no Kazhdan-Lusztig cell theory is used. The statement's field hypothesis is characteristic 0 with q not a root of unity, where both ring hypotheses hold (notRootOfUnity_iff_genericUnits, contentPowSum_separates). Earlier only abstract weighted strata were formalised." },
    {
      kind: "status",
      date: "2026-11-16",
      body: "Proved core of the brane-tower truncation conjecture (issue #8094; retired to fsh-guts 2026-12-22 on the owner's card, since item 5 disproves its second equality), with GB-depth fixed as Lusztig's a-function (owner ruling 2026-11-16). Items 1-3 hold for any depth function; item 4 shows the truncation removes nothing on T_w and braid images; item 5 shows the per-level Phi_q identity of the conjecture cannot hold together with stabilisation. No production number moves: production evaluates the full Phi_q product and reads no k_star. Sibling .lean sorry-free, lean-direct exit 0.",
    },
  ],
});
