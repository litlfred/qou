import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:viscosity-half-not-forced",
  title: "Conditions that do not single out the value of the viscosity",
  lean: { ref: "qou:QOU.FluidDynamics.ViscosityRoutes.viscosity_half_not_forced" },
  proofs: ["prf:viscosity-half-not-forced"],
  uses: ["rem:q-navier-stokes-viscosity", "prop:discrete-energy-circulation"],
  cites: ["bredberg2011", "bhattacharyya2008", "habiro2004cyclotomic"],
  tags: ["viscosity", "stability", "habiro-ring", "jackson-derivative"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ViscosityRoutes.viscosity_half_not_forced. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `ViscosityRegularityRoutes` (`explicit_mode_stable_iff`, `nu_eq_zero_of_stable_on_unbounded_ladder`, `two_mul_ne_one_add_I`), `JacksonTruncation` (`backward_jackson_monomial_truncation`, `forward_jackson_monomial_truncation`), `NuQWhichHalf` (`cv_eq_two_D_sq`, `hbar_mul_D`, `nelson_constant`, `chart_tP`, `chart_one`, `qhalf_sub_half`, `qhalf_ne_half`). Lean states (d) and (e) without division." },
  ],
});
