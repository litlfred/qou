import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:grothendieck-period-proton-pin-bridge",
  title:
    "Unconditional transcendence transfer through a rational volume relation and conditional " +
    "Grothendieck period independence across the Kummer–Bloch tuple",
  tags: [
    "transcendental-accounting",
    "grothendieck-period-conjecture",
    "schanuel-conjecture",
    "motivic-periods",
    "figure-eight-knot",
    "tate-motives",
  ],
  lean: {
    ref: "qou:QOU.AppendixSurreals.grothendieck_period_proton_pin_bridge",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:rational-volume-transcendence-transfer", ],
  cites: ["zagier1986", "bloch2000", "thurston1978", "lindemann1882", "kontsevich-zagier2001"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `rem:transcendental-accounting` from uses: the ledger is cited for context; parts 1-2 are unconditional (Lean `unconditional_cds1_transcendental_iff`) and part 3 is conditional only on the Grothendieck period conjecture, stated as an explicit antecedent (owner: propagation runs both ways)." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block for QOU.Core.GrothendieckPeriodConjecture and QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge (PR #10055): unconditional_cds1_transcendental_iff, unconditional_artin_gpc, unconditional_tate_collapses_and_trdeg_one, baker_prime_logs_linearIndependent, unconditional_formalJet_polylog_gpc, schanuel_implies_hermite_lindemann, and conditional gpc_discharges_proton_pin_q0_transcendental_and_cds1 (encoded via uninstantiated §3b Prop classes with zero custom axioms).",
    },
  ],
});
