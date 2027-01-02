import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:two-component-seifert-orbital-and-spin-stats",
  title:
    "Two-cycle permutation, Euler-relation arithmetic, Chebyshev shell " +
    "eigenvalues and spin parity on the Hopf-electron family",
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
    ref: "qou:QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats.two_component_seifert_orbital_and_spin_stats_complete",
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
    "seifert1935",
    "reshetikhin-turaev1990",
    "kassel1995",
  ],
  proofs: ["prf:two-component-seifert-orbital-and-spin-stats"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The remarks on the surface and on the modules are proved in Lean as well: two_component_seifert_every_item in the same namespace proves, for the closed braid and its Seifert surface, the number of components, the genus and the rank of the first homology, and, over a domain in which q is not a root of unity, the sign of every spin module that occurs in the tensor product. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Items 2 and 4 narrowed to what the cited Lean proves (owner card 2027-01-01, \"A Narrow it\"): item 2 is the arithmetic of the two Euler relations, item 4 the parity of spins reached by the Clebsch-Gordan rule. The surface and the modules are cited input below the theorem, and the species list is a reading. The title and opening paragraph were narrowed to match on a second card of the same day. No number changed. The 2026-12-30 and 2026-11-28 notes describe the former wording. Bean qou-cj90.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Promoted to Stage-`T2` library module `QOU/BraidsAndKnots/TwoComponentSeifertOrbitalAndSpinStatsComplete.lean` (`two_component_seifert_orbital_and_spin_stats_complete`, bean qou-rlct), bundling all four items over `[CommRing R]` (`0 sorry`), deriving $g = \\ell$ and $b_1 = 2\\ell + 1$ from the connected bordered disk-band cellular Seifert surface (`SeifertDiskBandComplex`), and deriving $\\varepsilon_{2\\pi}(2j) = (-1)^{m_{\\mathrm{matter}}}$ by induction over iterated `IsAdmissibleClebschGordan` couplings (`IteratedClebschGordanSpin`).",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Closes Beans qou-bwor and qou-bwst (and the Hopf-electron orbital and fermion-classification gaps recorded in hydrogen-shell-writhe, electron-shells-hopf, hydrogen-orbitals, and knot-centric-table / Issue #8822) via QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats: braidPerm_levelWord_val, levelWord_two_orbit_partition, braidPerm_decoratedOrbitalWord, seifert_orbital_readout_two_component, two_component_orbital_sum_eq_sq, dipole_skein_selection_rule, photonElectronTransferMatrix_algebraic_laws, compositeMatterBoson_ribbon2PiSign_eq, electron_hopf_and_excited_shells_fermionic, and torus_B2_vs_hopf_B3_spin_comparison.",
    },
  ],
});
