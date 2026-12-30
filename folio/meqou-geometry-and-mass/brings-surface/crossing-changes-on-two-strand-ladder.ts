import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-changes-on-two-strand-ladder",
  title: "Crossing changes along the two-strand torus ladder",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.two_strand_ladder_every_item" },
  proofs: ["prf:crossing-changes-on-two-strand-ladder"],
  uses: ["thm:generation-completeness"],
  tags: ["brings-surface", "braids", "crossing-change", "unknotting"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.two_strand_ladder_every_item (QOU/EightfoldWay/TwoStrandLadderEveryItem.lean); before, it named two_strand_ladder_distance only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    { kind: "status", date: "2026-12-27", body: "(Superseded 2026-12-28.) lean.ref is two_strand_ladder_distance (bean qou-tcat), both items for both families and any two rungs. It follows from repeatS0_append_distance, which holds for every tail word." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-8imb, cluster 10). Section 3 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting (qou-fk8s). Item 1 is torusLinkBraid_unknots_in_g_steps and torusKnotBraid_unknots_in_g_steps; item 2 for the target beta_0 is torusLinkBraid_exact_minimum_steps. The three-strand classification in the scope note is crossingChanges_reach_unlinkWord and crossingChangesTo_iff_strandPerm_eq; that the six closures are unlinks is standard and not in Lean. Sorry-free." },
  ],
});
