import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:two-component-seifert-orbital-and-spin-stats",
  title:
    "Direct braid-word Seifert genus and first-Betti orbital readout, " +
    "exact Chebyshev shell eigenvalues, and Reshetikhin–Turaev $2\\pi$-ribbon " +
    "spin–statistics on the Hopf-electron family",
  tags: [
    "hydrogen",
    "orbital",
    "shell",
    "seifert-genus",
    "braid-word",
    "hopf-link",
    "spin-statistics",
    "selection-rules",
  ],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats.two_component_seifert_every_item",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script:
      "computations/probes/two_component_seifert_orbital_spin_stats_probe.py",
    witness:
      "computations/probes/two-component-seifert-orbital-spin-stats-probe.witness.json",
    status: "verified",
  },
  uses: [
    "def:electron-knot",
    "prop:fermion-boson-knot-link",
    "prop:torus-hopf-stability",
  ],
  cites: [
    "kassel2008",
    "bennequin1983",
    "reshetikhin-turaev1990",
    "kassel1995",
    "morton-2001-skein-murphy",
  ],
  proofs: ["prf:two-component-seifert-orbital-and-spin-stats"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats.two_component_seifert_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Bundled all four items in `two-component-seifert-orbital-and-spin-stats.lean` (`two_component_seifert_orbital_and_spin_stats_complete`), deriving $g = \\ell$ and $b_1 = 2\\ell + 1$ from the connected bordered disk-band cellular Seifert surface (`SeifertDiskBandComplex`) and deriving $\\varepsilon_{2\\pi}(2j) = (-1)^{m_{\\mathrm{matter}}}$ by induction over iterated `IsAdmissibleClebschGordan` couplings (`IteratedClebschGordanSpin`).",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Closes Beans qou-bwor and qou-bwst (and the Hopf-electron orbital and fermion-classification gaps recorded in hydrogen-shell-writhe, electron-shells-hopf, hydrogen-orbitals, and knot-centric-table / Issue #8822) via QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats: braidPerm_levelWord_val, levelWord_two_orbit_partition, braidPerm_decoratedOrbitalWord, seifert_orbital_readout_two_component, two_component_orbital_sum_eq_sq, dipole_skein_selection_rule, photonElectronTransferMatrix_algebraic_laws, compositeMatterBoson_ribbon2PiSign_eq, electron_hopf_and_excited_shells_fermionic, and torus_B2_vs_hopf_B3_spin_comparison.",
    },
  ],
});
