import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:jones-from-cup-and-cap",
  title: "A cup and a cap give the Markov trace and the Jones polynomial",
  lean: { ref: "qou:QOU.BraidsAndKnots.CupCapJones.cup_cap_jones", validation: "leanok" },
  proofs: ["prf:jones-from-cup-and-cap"],
  uses: ["def:snake-identity", "def:aether-parameter", "prop:tl-relations-from-self-dual-strand"],
  cites: ["jones1987", "kauffman-lins1994"],
  tags: ["temperley-lieb", "self-dual", "snake-identity", "markov-trace", "jones-polynomial"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Lean, sorry-free: `cup_cap_jones` (`lean/BraidKnotOctonion/CupCapJones.lean`), with the closure of strands in `lean/HeckeTemperleyLieb/CupCapClosure.lean`. No braiding, pivotal structure or trace is assumed; that closing strands is cyclic on braids is `closure_mul_comm`." },
  ],
});
