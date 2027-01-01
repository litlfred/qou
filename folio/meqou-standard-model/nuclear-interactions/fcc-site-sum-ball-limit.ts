import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-site-sum-ball-limit",
  title: "The FCC site-sum Coulomb energy has the uniform-ball limit $c_{\\mathrm{fcc}}$",
  lean: { ref: "qou:QOU.Nuclear.FccBallCoulombLimit.fccSiteSumBall_limit" },
  uses: ["conj:site-packed-charge"],
  cites: ["lieb-narnhofer1975", "petrache-serfaty2017", "coldwell-horsfall-maradudin1960"],
  proofs: ["prf:fcc-site-sum-ball-limit"],
  tags: ["coulomb", "nuclear-radius", "fcc", "lattice-sum"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "2026-12-23: the constant is stated in the block. `fccBall_siteSum_bound` bounds the ordered-pair sum, `|5ρ·2S_A − 6A²| ≤ 5(52·17·32⁴ + 740π)Aρ`, which is `|S_A − (3/5)A²/ρ| ≤ (442·2²⁰ + 370π)A`." },
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "Lean, sorry-free (axioms propext, Classical.choice, Quot.sound), with no premise left: `QOU/Transcendental/Nuclear/FccBallCoulombLimit.lean` (`fccSiteSumBall_limit`: the limit and the $A^{-2/3}$ rate from the $O(A)$ bound) and `QOU/Core/FccBallCoulombLimit.lean` (the algebra; the bound is the class `FccBallSiteSumBound`). The class has its instance `FccBallSiteSumBound ℝ π (1/√m)` in `QOU/Transcendental/Nuclear/FccBallSiteSumBound.lean` (`fccBall_siteSum_bound`, constant $K = 5(52\\cdot17\\cdot32^4 + 740\\pi)$), built on Newton's ball potential (`NewtonBallPotential.lean`, `newton_ball`), the cube cross as a probability measure (`FccCubeCrossMeasure.lean`), its pair multipole bound (`FccPairMultipole.lean`, with the exact $19/480$ hexadecapole of `Core/FccCrossMultipole.lean`) and the sup-norm shell count of ℤ³. Each Transcendental module has one archimedean step (T3). Numerical check: `computations/probes/fcc_site_sum_ball_limit/` (point charges; agrees with the point arm Y0 of `sitesum.py`). Structural-gaps dossier item A, issue #14462; bean qou-ver3.",
    },
  ],
});
