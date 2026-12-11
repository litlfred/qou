import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cell-depth-truncation",
  title:
    "Cell-depth truncation of a trace: the depth-$k$ parts vanish above $k_\\star(x)$, any weighted sum stabilises there, and the truncated $\\Phi_q$ product never stabilises",
  lean: {
    ref: "qou:QOU.MassCore.CellDepthTruncation.tower_stable",
  },
  uses: ["prop:cellular-depth-filtration"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["phi-q", "truncation", "gb-depth", "a-function", "trace", "kazhdan-lusztig"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration tower_stable proves item 2 for abstract weighted strata (its file gives items 1 and 3 as stratum_eq_zero_of_gt and tower_total); the identification of the strata with τ(E_k x) in a split semisimple H_n(K, q) and item 4, k_⋆(x) = C(n,2) on braids, are not formalised." },
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): item 4 invokes Kazhdan–Lusztig cell facts cited in the proof that are not formalised in the Lean sibling." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Item 5 shows that the identification of the level-$K'$ partial sum with $\\sum_i\\Phi_q^{[\\le K']}(z_i)$ in [Brane-tower truncation depth = NF support depth (centre stratification)](#conj:phi-q-categorical-truncation) cannot hold together with items 1–2." },
    {
      kind: "status",
      date: "2026-11-16",
      body: "Proved core of conj:phi-q-categorical-truncation (issue #8094), with GB-depth fixed as Lusztig's a-function (owner ruling 2026-11-16). Items 1-3 hold for any depth function; item 4 shows the truncation removes nothing on T_w and braid images; item 5 shows the per-level Phi_q identity of the conjecture cannot hold together with stabilisation. No production number moves: production evaluates the full Phi_q product and reads no k_star. Sibling .lean sorry-free, lean-direct exit 0.",
    },
  ],
});
