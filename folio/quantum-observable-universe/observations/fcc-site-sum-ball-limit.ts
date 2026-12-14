import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-site-sum-ball-limit",
  title: "The FCC site-sum Coulomb energy has the uniform-ball limit $c_{\\mathrm{fcc}}$",
  lean: { ref: "qou:QOU.Nuclear.FccBallCoulombLimit.fccSiteSumBall_limit" },
  uses: ["conj:site-packed-charge", "conj:uniform-sphere-fcc-charge"],
  cites: ["lieb-narnhofer1975", "petrache-serfaty2017", "coldwell-horsfall-maradudin1960"],
  proofs: ["prf:fcc-site-sum-ball-limit"],
  tags: ["coulomb", "nuclear-radius", "fcc", "lattice-sum"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body:
        "Lean, sorry-free (axioms propext, Classical.choice, Quot.sound): `QOU/Transcendental/Nuclear/FccBallCoulombLimit.lean` (`fccSiteSumBall_limit`, the one archimedean step: the limit and the $A^{-2/3}$ rate from the $O(A)$ bound) and `QOU/Core/FccBallCoulombLimit.lean` (the algebra over an ordered field with $\pi$, $\sqrt2$ as parameters; the bound itself is the class `FccBallSiteSumBound`, no instance, proved in the narrative proof, and `FccBallSiteSumBound.bound_seq` feeds it to the limit theorem). A Lean proof of the bound needs Newton's shell theorem, which Mathlib lacks. Numerical check: `computations/probes/fcc_site_sum_ball_limit/` (point charges; agrees with the point arm Y0 of `sitesum.py`). Structural-gaps dossier item A, issue #14462. The Lean instance of the bound is tracked by bean qou-ver3.",
    },
  ],
});
