import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:nsi-q-deformed-kernel",
  lean: { ref: "qou:QOU.BraidsAndKnots.NsiKernel.nsi_kernel_every_item",
    validation: "not_checked",
  },
  title: "$q$-deformed commutator replaces $1/r^2$ with a hard kernel at $r = \\hbar_q$",
  tags: ["q-deformation", "r-matrix", "q-hodge-star", "quantum-exclusion"],
  uses: ["meqou-foundations:def:q-hodge-star"],
  proofs: ["prf:nsi-q-deformed-kernel"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidsAndKnots.NsiKernel.nsi_kernel_every_item (QOU/BraidsAndKnots/NsiKernelEveryItem.lean); before, it named nsi_q_deformed_kernel only. The order of the pole and the change of sign are now part of the theorem. The ring is a linearly ordered commutative ring with arbitrarily small positive elements, for example the real numbers. Axioms propext, Classical.choice, Quot.sound at most. Issue #21361." },
    { kind: "note", date: "2026-12-07", body: "(Superseded 2026-12-28.) Lean `nsi_q_deformed_kernel` (in `lean/QOU/BraidsAndKnots/nsi_q_deformed_kernel.lean`) matches the statement: $q$ lies in an ordered field (real $q$ is an instance) with $q \\neq 0, 1$, the kernel hypothesis (K) is the explicit hypothesis `hK` on the categorical-mass kernel `K_cat`, and the conclusion is the hard singularity of `K_cat` at chord separation $\\lvert\\hbar_q\\rvert$ (`nsi_q_kernel_hard_singularity_abs`; for $q < 1$, $\\hbar_q < 0$ and the kernel is even in $r$). Lean states the blow-up ($M < \\lvert K\\rvert$ near the pole); the order of the pole (simple, from $r^2 - \\hbar_q^2 = (r - \\lvert\\hbar_q\\rvert)(r + \\lvert\\hbar_q\\rvert)$) is not formalised. The `Filter.Tendsto` form over $\\mathbb{R}$ is in `QOU/Transcendental/BraidsAndKnots/NsiQDeformedKernelReal.lean`." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/BraidsKnots/nsi_q_deformed_kernel.lean` uses " +
        "`Filter.Tendsto`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
