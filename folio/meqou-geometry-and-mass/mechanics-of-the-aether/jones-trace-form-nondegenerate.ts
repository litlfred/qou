import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-trace-form-nondegenerate",
  title: "When the Temperley–Lieb trace form is nondegenerate",
  lean: { ref: "qou:QOU.FluidDynamics.AetherTLCell.jones_trace_form_nondegenerate" },
  proofs: ["prf:jones-trace-form-nondegenerate"],
  uses: ["prop:jones-trace-from-link-states"],
  cites: ["jones1983", "wenzl1988"],
  tags: ["temperley-lieb", "markov-trace", "jones-wenzl", "root-of-unity"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, and the remark on zero divisors, in lean/QOU/FluidDynamics/JonesTraceFormStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `AetherTLCellMarkovTower` (`aetherMarkovTower`, `aether_tau_jw`, `nondegenerate_of_isUnit`, `not_nondegenerate_of_isUnit`, `aether_nondegenerate`, `aether_not_nondegenerate`, `aether_nondegenerate_iff_zmod`, `zmod3_not_nondegenerate`). Lean level n is M = n + 1 strands; the r of (c) is Lean's r + 1." },
  ],
});
