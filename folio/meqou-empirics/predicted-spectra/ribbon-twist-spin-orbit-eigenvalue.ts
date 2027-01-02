import { proposition } from "../../schema/builders";

/**
 * The Jones-Wenzl ribbon balancing ratios on the two spin-orbit channels are q to the
 * eigenvalues of 2 L.S. Owner card 2026-12-15 "All of these, one at a time" (switch to the
 * twisted Dirac operator, group 1: ribbon spin-orbit vs Dirac spin-orbit).
 */
export default proposition({
  label: "prop:ribbon-twist-spin-orbit-eigenvalue",
  title: "The ribbon balancing ratio is q to the power 2L·S",
  lean: {
    ref: "qou:QOU.Observations.RibbonSpinOrbit.ribbon_spin_orbit_statement",
    validation: "not_checked",
  },
  uses: [
    "meqou-standard-model:prop:framing-spin-orbit-belt-scale",
    "prop:zeeman-lande-spin-half",
    "prop:dirac-coulomb-first-order",
  ],
  cites: ["kauffman-lins1994", "reshetikhin-turaev1990", "wenzl1988", "foldy-wouthuysen1950"],
  tags: ["spin-orbit", "ribbon-twist", "jones-wenzl", "fine-structure"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.RibbonSpinOrbit` (sorry-free): `twist_balance_plus`, `twist_balance_minus`, with `ZeemanLande.spinOrbit_Qplus` and `spinOrbit_Qminus`, bundled in `ribbon_spin_orbit_statement`. Answers audit item 7 of the Dirac-twist audit (2026-12-15): the ribbon route and the Dirac route are two factors of one spin-orbit term." },
  ],
});
