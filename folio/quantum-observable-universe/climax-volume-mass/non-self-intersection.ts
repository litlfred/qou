import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:non-self-intersection",
  lean: { ref: "qou:QOU.Transcendental.BraidsAndKnots.NonSelfIntersection.non_self_intersection_of_kernel",
    validation: "not_checked",
  },
  title: "Obstruction to self-intersection",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `QOU.Braiding.non_self_intersection` returns the divergence of the Möbius energy as the field claim_energy_diverges of the context class NonSelfIntersectionContext, so it assumes the conclusion and does not take (K) or (B) as separate hypotheses; a derivation of the divergence from the non-cocommutativity of the Hopf structure at $q \\neq 1$ is not formalised." },
  ],
  tags: ["self-avoidance", "r-matrix", "non-cocommutativity", "knot-energy"],
  uses: [
    "prop:mobius-energy",
    "rem:r-matrix-braiding",
    "lem:nsi-q-deformed-kernel",
  ],
  proofs: ["prf:non-self-intersection"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/non-self-intersection-0.svg", blockIndex: 0, hash: "5471f3de17cb" },
  ],
});
