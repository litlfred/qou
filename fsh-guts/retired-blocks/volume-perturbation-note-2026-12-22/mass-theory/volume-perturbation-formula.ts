import { remark } from "../../schema/builders";
export default remark({
  label: "rem:volume-perturbation-formula",
  title: "Volume perturbation: $\\delta\\Phi_k = z^2 \\cdot \\mathrm{Vol}(4_1) \\cdot [k{-}3]_q$",
  lean: { ref: "qou:QOU.BraidsAndKnots.volume_perturbation", validation: "not_checked" },
  uses: ["rem:hecke-convergence-bound"],
  tags: ["volume-perturbation", "figure-eight", "markov-parameter", "jet-level"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/BraidKnot/volume_perturbation.lean` " +
        "uses `Real.sqrt`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
