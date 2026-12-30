import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mtower-radial-trace-log",
  title: "Proof of the symmetric Jackson and Verma trace-log identities",
  uses: ["prop:mtower-radial-trace-log", "prop:mtower-q-base"],
  lean: { ref: "qou:QOU.MTowerF10.RadialTraceLog.mtower_jackson_trace_log_statement" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"In Lean, `mtower_radial_trace_log` (sibling `mtower-radial-trace-log.lean`) proves each step for real $q > 1$: `towerSum_symm_qdiff`, `towerSum_unique`, the forced coefficient, `midpoint_weight`, `dot_action_fixed_iff`, `verma_trace_log`, `verma_power_sum_hasSum`, `verma_coeff_real`, `qint_bar`, `verma_bar_iff`, `framing_iff` and `per_strand_bar_iff`.\"" },
  ],
});
