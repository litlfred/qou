import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:non-self-intersection",
  lean: { ref: "qou:QOU.BraidsAndKnots.non_self_intersection_of_uniform_contact",
    validation: "not_checked",
  },
  title: "Obstruction to self-intersection",
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-22", body: "Hypothesis (C), uniform contact along the approach, added: without it the statement fails for arcs that sharpen to two corners meeting tip to tip, where the closest-pair integral stays bounded. lean.ref moved to `non_self_intersection_of_uniform_contact` (`lean/QOU/Transcendental/BraidsAndKnots/NonSelfIntersectionDivergence/UniformContact.lean`), which proves the divergence of the closest-pair integral from (C) instead of assuming it. The previous proof estimated the integral over a small disc as $\\frac{\\pi}{\\sqrt{\\det Q}}\\log\\frac{1}{\\eta}$ for a quadratic form $Q$ allowed to vary with $d$. The two notes of 2026-12-07 describe the earlier targets." },
    { kind: "note", date: "2026-12-07", body: "lean.ref moved from `non_self_intersection_of_kernel`, which assumed the mass dominates the kernel value $[2]_q/(d^2 - \\hbar_q^2)$ at the closest pair (stronger than (K) and (B)), to `non_self_intersection_of_divergent_bound`, which starts from the divergent lower bound the proof derives from the disc estimate." },
    { kind: "note", date: "2026-12-07", body: "Lean `QOU.BraidsAndKnots.non_self_intersection` (in `lean/QOU/Transcendental/BraidsAndKnots/NonSelfIntersectionDivergence.lean`, behind the transcendental boundary since it is a limit over ℝ) takes real $q > 0$, $q \\neq 1$, splits the categorical mass into the closest-pair integral and the remainder, takes (B) as the hypothesis `hB`, and concludes $\\mathfrak{m}(\\varrho) \\to \\infty$ as $d \\downarrow \\lvert\\hbar_q\\rvert$. The consequence of (K) that the closest-pair integral diverges logarithmically (the two-dimensional estimate of the narrative proof) is not formalised and enters as the hypothesis `hpair`. The older context projection `QOU.Braiding.non_self_intersection` in `lean/QOU/BraidsAndKnots/non_self_intersection.lean` is not the linked declaration." },
  ],
  tags: ["self-avoidance", "r-matrix", "non-cocommutativity", "knot-energy"],
  uses: [
    "prop:mobius-energy",
    "meqou-foundations:rem:r-matrix-braiding",
    "lem:nsi-q-deformed-kernel",
  ],
  proofs: ["prf:non-self-intersection"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/non-self-intersection-0.svg", blockIndex: 0, hash: "5471f3de17cb" },
  ],
});
