import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:hyperbolic-volume-not-linear",
  uses: ["meqou-geometry-and-mass:thm:closed-braid-simplicial-volume"],
  title: "The volume of closures is linear on the Hecke algebra only for at most two strands",
  lean: {
    ref: "qou:QOU.LinkCarrier.volume_linear_iff",
  },
  tracking: ["qou-hvnl"],
  tags: ["archimedean", "hyperbolic-volume", "borromean"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Proved in full (bean qou-hvnl, issue #18700), with nothing cited: the Borromean rings, whose volume 8G is proved, take the place of the figure-eight knot, and the case of two strands is now part of the statement. This supersedes the note of 2026-12-23 on what is cited." },
    { kind: "note", date: "2026-12-23", body: "Split from lem:degree-one-braid-trivial-volume, where it was the last clause, so that the lemma is proved in full. The proof no longer uses the Hopf link: sigma_1 sigma_2 sigma_1 is conjugate to sigma_1^2 sigma_2, which the quadratic relation puts into the span of the shorter words. Lean has this step over every commutative ring (eq_zero_of_conj_invariant). Cited, not in Lean: the figure-eight knot complement is hyperbolic with nonzero volume (bean qou-hvnl)." },
  ],
});
