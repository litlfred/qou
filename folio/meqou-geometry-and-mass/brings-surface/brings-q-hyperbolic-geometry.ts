import { remark } from "../../schema/builders";

export default remark({
  label: "rem:brings-q-hyperbolic-geometry",
  title: "q-Hyperbolic Geometry on Bring's Curve",
  interprets: "meqou-foundations:prop:jackson-q-bessel-contiguity-recurrence",
  tags: ["brings-curve", "q-bessel", "quantum-hyperbolic-plane"],
  cites: ["jackson1905"],
  uses: [
    "rem:brings-curve",
    "meqou-foundations:prop:jackson-q-bessel-contiguity-recurrence"
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Provenance: Jackson (1905, Proc. London Math. Soc. s2-2(1), 192-220, DOI 10.1112/plms/s2-2.1.192) defines the first- and second-kind basic Bessel functions J_nu^{(1)}(x;q) and J_nu^{(2)}(x;q) via basic hypergeometric power series.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 General Tower Pillar T1 integration (PR #22129, GeneralTowerPeriodMatrixCalibrationsThetaAndSchottkyBridge; top-down exhaustion, zero SM assumptions, fake_retirements = 0): dual-tower B_N (N = 3..9) and H_g (g = 0..6) period-matrix and 2g calibration-channel accounting, exact Schottky codimension (g-2)(g-3)/2 = 1 iff g = 4, theta-characteristic lock N_odd(4) = 120 = |S_5|, all-g palindromic Gorenstein pluricanonical Hilbert series, and strict rigidity hierarchy 0 < 2g-1 < 3g-3 < g(g+1)/2.",
    },
  ],
});
