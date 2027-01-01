import { proposition } from "../../schema/builders";

/**
 * Landé factors for j = l ± 1/2 on the two-dimensional weight block of V_l ⊗ V_{1/2},
 * for any g_l, g_s, over a commutative ring. Owner card 2026-12-15, bean qou-ktne.
 */
export default proposition({
  label: "prop:zeeman-lande-spin-half",
  title: "The Landé factor on the spin–orbit block",
  lean: {
    ref: "qou:QOU.Observations.ZeemanLande.zeeman_lande_statement",
    validation: "not_checked",
  },
  uses: ["meqou-standard-model:prop:rydberg-scale-balance"],
  cites: ["lande1921", "zeeman1897"],
  tags: ["zeeman", "lande", "spin-orbit", "g-factor", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.ZeemanLande` (sorry-free): `spinOrbit_split`, `Qplus_idem`, `Qminus_idem`, `Qminus_Qplus`, `Qplus_sub_Qminus`, `spinOrbit_Qplus`, `spinOrbit_Qminus`, `lande_plus`, `lande_minus`, `lande_formula_plus`, `lande_formula_minus`, `normal_zeeman`, bundled in `zeeman_lande_statement`. The off-diagonal ladder entry enters only through its square, so no square root is taken." },
  ],
});
