import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-changes-on-two-strand-ladder",
  title: "Crossing changes along the two-strand torus ladder",
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.torusLinkBraid_exact_minimum_steps" },
  proofs: ["prf:crossing-changes-on-two-strand-ladder"],
  uses: ["thm:generation-completeness"],
  tags: ["brings-surface", "braids", "crossing-change", "unknotting"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 3 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting (qou-fk8s). Item 1 is torusLinkBraid_unknots_in_g_steps and torusKnotBraid_unknots_in_g_steps; item 2 is the lean.ref. The unsatisfiability of GeneralBraidUnknottingCompletenessPremise is an argument in the block and is not in Lean; the Lean docstring calls it open. Sorry-free." },
  ],
});
