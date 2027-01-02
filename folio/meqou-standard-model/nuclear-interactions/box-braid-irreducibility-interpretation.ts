import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:positive-full-twist-braid-minimality",
  label: "rem:box-braid-irreducibility-interpretation",
  title: "Box-braid vertex structure and suppression of neutrino decay",
  tags: [
    "neutrino",
    "stability",
    "box-diagram",
    "skein-relation",
    "weak-force",
    "photon",
  ],
  uses: [
    "meqou-foundations:prop:positive-full-twist-braid-minimality",
    "def:confined-particle",
    "ex:photon-wavefront",
    "rem:force-knot-identification",
    "rem:electron-immortality",
    "rem:unmapped-torus-knots",
    "def:beta-decay-skein",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-18 Track-2 Pillar 9 generic-(N_g, N_H) Yukawa/flavor exhaustion (#22112): added single-doublet counts (20 Dirac / 22 Majorana, unique N_CP = 1 iff N_g = 3), Glashow-Weinberg-Paschos zero-FCNC lock at N_H = 1 vs +72-parameter FCNC commutator explosion at N_H >= 2, and exact 3x3 Jarlskog determinant CP-parity theorem (downstream F3/F9/F10 kept open). Backed by GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge and 130/120-dps dual-engine witness (max_diff 2.85e-116, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave18-general-tower-and-pillars.md",
    },
  ],
});
