import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:raising-coupling-range-near-one",
  title: "How far up the spectrum the raising coupling reaches as q tends to 1",
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreClassical.raising_coupling_range" },
  proofs: ["prf:raising-coupling-range-near-one"],
  uses: ["prop:little-q-legendre-norm-recurrence"],
  tags: ["triad", "little-q-legendre", "classical-limit", "infinitesimal"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.QLegendreClassical.raising_coupling_range. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Part (a) restated over a commutative ring (bean qou-aq30). Lean, sorry-free: `q_ns_qlegendre_classical_limit` (`nf_eq_nfc`, `coupling_raise_sq_eq_nfc`, `Rc_one_ring`, `Rc_one`, `Rc_one_ge`, `Rc_ge`, `Rc_le`), `q_ns_qlegendre_band_edge` (`Rcz_pow_eq_Rc`, `Rcz_bounds`, `Rcz_infinitesimal_iff`), `q_ns_qlegendre_surreal_band` (`Rc_ge_of_infinitesimal`, `Rc_not_infinitesimal`), `q_ns_qlegendre_scales` (`Rc_le_beyond`, `Rc_ge_before`: the edge near log2(1/δ)/δ without logarithms)." },
  ],
});
