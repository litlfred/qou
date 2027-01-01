import { remark } from "../../schema/builders";

export default remark({
  label: "rem:affine-chart-origin-of-i-and-q",
  title:
    "Affine-chart origin of the categorical coordinates $i$ and $q$",
  tags: [
    "categorical-coordinate",
    "affine-chart",
    "chart-transition",
    "projective-line",
    "imaginary-unit",
    "substrate-parameter",
    "braiding",
  ],
  uses: [
    "prop:spectral-chart-correspondence",
    "rem:i-as-braiding-orientation",
    "rem:braiding-unit-circle-convention",
    "def:commutative-qou",
    "def:quantum-gauge-group",
  ],
  interprets: "def:projective-line-object",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T19 integration (PR #22149; top-down exhaustion over [CommRing R], 14 Lean theorems, 135/130/95-dps dual-engine witness, 3.69e-127 parity, fake_retirements = 0): proves exact 1/2/4/8-square Hurwitz composition via Cayley-Dickson doubling, constructive sedenion (n = 16) zero divisor x = e_1 + e_10, y = e_4 - e_15, Herm_2(K) light-cone ladder SL(2,K) = Spin(1,d) at d = 2, 3, 5, 9, and double uniqueness of K = C (d = 3, D = 4).",
    },
  ],
});
