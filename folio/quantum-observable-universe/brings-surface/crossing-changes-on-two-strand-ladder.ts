import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-changes-on-two-strand-ladder",
  title: "Crossing changes along the two-strand torus ladder",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.torusLinkBraid_exact_minimum_steps" },
  proofs: ["prf:crossing-changes-on-two-strand-ladder"],
  uses: ["thm:generation-completeness"],
  tags: ["brings-surface", "braids", "crossing-change", "unknotting"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 3 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting (qou-fk8s). Item 1 is torusLinkBraid_unknots_in_g_steps and torusKnotBraid_unknots_in_g_steps; item 2 is the lean.ref. The three-strand classification in the scope note is crossingChanges_reach_unlinkWord and crossingChanges_reach_unlinkWord_iff; that the six closures are unlinks is standard and not in Lean. Sorry-free." },
  ],
});
