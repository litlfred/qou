import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:quantum-planck-constant",
  label: "rem:proton-radius-puzzle",
  title: "The Proton Radius Puzzle",
  uses: ["meqou-foundations:def:quantum-planck-constant"],
  tags: ["proton-radius", "generation", "observation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 F28 bag-free Zemach/21-cm HFS and F37 exact FCC Helmholtz-Yukawa Green's function (#22067): severed F28 from F20/R_Bor giving r_Z = 1.0484-1.0603 fm (+0.21 to +0.96 sigma Distler/Friar) and bag-free 21-cm HFS 1425.497 MHz (+0.358 percent, halving Cloudy-Bag residual), and proved unique 1D decaying Helmholtz-Yukawa semigroup plus exact 3D FCC second moment <r^2> = 6/m^2 with zero discretization error (continuum form-factor and crossing-operator identifications quarantined). Backed by BagFreeZemachHFSAndLatticeYukawaF28F37Bridge and 130/120-dps dual-engine witness (max_diff 5.86e-118, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
  ],
});
