import { proposition } from "../../schema/builders";

/**
 * No-go: the quantum-dimension (q-deformed so(4)) ladder 1/[n]_q² is not the
 * Rydberg ladder away from q = 1. Research for bean qou-ezhl.
 */
export default proposition({
  label: "prop:rydberg-qdim-ladder-not-rydberg",
  title: "The quantum-dimension ladder is not the Rydberg ladder away from $q = 1$",
  lean: {
    ref: "qou:QOU.Observations.RydbergContentLadder.qdim_ladder_every_item",
    validation: "not_checked",
  },
  uses: ["prop:rydberg-content-ladder", "prop:shell-capacity-self-square"],
  tags: ["hydrogen", "rydberg", "quantum-dimension", "no-go", "q-deformation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Observations.RydbergContentLadder.qdim_ladder_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): $E_2/E_1 \\ne 1/4$: Lean `knLevel_two_ne_four`, `kn_ratio_ne_rydberg`." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Thread 'Derive the hydrogen 1/n2 ladder', bean qou-ezhl. Rules out the q-deformed so(4) candidate in its naive form. Companion of `geometric_ne_rydberg` (route R1).",
    },
  ],
});
