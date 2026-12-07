import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:nsi-q-deformed-kernel",
  lean: { ref: "qou:QOU.BraidsAndKnots.nsi_q_deformed_kernel",
    validation: "not_checked",
  },
  title: "$q$-deformed commutator replaces $1/r^2$ with a hard kernel at $r = \\hbar_q$",
  tags: ["q-deformation", "r-matrix", "q-hodge-star", "quantum-exclusion"],
  uses: ["def:q-hodge-star"],
  proofs: ["prf:nsi-q-deformed-kernel"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Kernel identification named as hypothesis (K) in the statement, and the range q real, q != 0, 1 made explicit (owner card, group B statement fixes). Lean `nsi_q_deformed_kernel` takes (K) from a field of its context structure, which matches; it places the pole at r = hbar_q, while the statement says |hbar_q| (for q < 1, hbar_q < 0 and a distance r >= 0 reaches only -hbar_q)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `nsi_q_deformed_kernel` proves the hard singularity of $[2]_q/(r^2 - \\hbar_q^2)$ at $r = \\hbar_q$, and obtains the kernel identification from an assumed context field equating the categorical-mass kernel with the $q$-deformed commutator; that the categorical mass of a vortex filament inherits this kernel is not formalised." },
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
