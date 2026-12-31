import { remark } from "../../schema/builders";

export default remark({
  label: "rem:derived-mass-formula-light-isotopes-comparison",
  interprets: "meqou-standard-model:def:derived-mass-formula-light-isotopes",
  title: "Comparison of the derived light-isotope mass formula with measurement",
  uses: ["meqou-standard-model:def:derived-mass-formula-light-isotopes"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 Target 5 Mission 6 zero-fit nuclear mass table (#22065, explicitly tagged as downstream macroscopic consistency F29/F49): Gauss-law proton Coulomb harmonic softening + positive S_4 + exact 3D Fermi-gas kinetic symmetry achieves 4/4 heavy bands < 1.50 MeV across three independent zero-fit arms, crushes Z = 83-85 from 2.732 to 1.026 MeV, and achieves first sub-1.40 MeV zero-fit global RMS 1.3683 MeV (0.0983 percent / 8.57 ppm across 2,542 nuclides, bit-exact 0.0 MeV mirror symmetry). Backed by ActinideCoulombDiffusenessAndShellQuenchingBridge (23 Lean theorems) and 105/95-dps dual-engine witness (max_flint_mp_diff 7.90e-97, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
