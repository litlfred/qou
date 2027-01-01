import { remark } from "../../schema/builders";

export default remark({
  label: "rem:energy-scale-planck",
  title: "Energy scale $E_0$ and the Planck time",
  interprets: "rem:beta-decay-energy-scale",
  uses: [
    "rem:beta-decay-energy-scale",
    "meqou-foundations:def:information-speed-of-light",
  ],
  tags: [
    "energy-scale",
    "planck-time",
    "calibration",
    "speed-of-light",
    "hecke-step",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(`QOU.Transcendental.Observations.E0ScaleChart`: `scale_ne_of_regular_electron`, `tauE_chart_ne_e0`, `massChart_ne_e0`)\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QOU.Observations.E0BraidClassUnit`) | (`QOU.Observations.E0ParityNoGo`) | (`QOU.Transcendental.Observations.E0PlanckReading.e0_not_energy`, `inv_hbar_not_time`) | (`energy_monomial_unique`) | (`planck_times_differ`) | (`e0_resolvent`)" },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Completed corpus-wide `qou-b7w0` epistemic reconciliation across `rem:beta-decay-energy-scale`, `rem:calibration-inputs`, `conj:three-calibration-inputs` (`prf:`/`rem:three-calibration-inputs-context`), `prose:notation-collisions`, and the two inline-`E_0` compute probes (`qbeta_option_e_order_dof_range_probe.py`, `classical_log_binding_cycle_count_probe.py`, now routed explicitly through `qbeta_e0`), accompanied by Stage-T2 `[CommRing R]` scale-chart and `(q - 1)` pole-order separation theorems in `QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean` (`u1_class_unit_vs_backup_e0_cleared`, `u1_strictly_exceeds_backup_e0_and_tower_pos`, `proton_scales_incompatible_pole_order_with_e0`).",
    },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: Since the owner ruling of 2026-12-04 it is the backup; (owner ruling 2026-12-04)" },
  ],
});
