import { proof } from "../../schema/builders";

export default proof({
  label: "prf:p-shell-term-ratio",
  title: "Proof of the p-shell term ratio statement",
  uses: ["prop:p-shell-term-ratio"],
  lean: {
    ref: "qou:QOU.Observations.PShellTermRatio.p_shell_term_ratio_statement",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean proofs are `one_config_ratio_shift`, `carbon_D_eq_shift` (with `carbon_trace_shift`, `carbon_det_shift`), `fock_pole_chordal` and `chordal_to_pole`." },
  ],
  citedSteps: [{ cite: "fock1935" }],
});
