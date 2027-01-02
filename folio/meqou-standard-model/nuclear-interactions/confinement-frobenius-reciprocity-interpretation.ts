import { remark } from "../../schema/builders";

export default remark({
  interprets: "ident:confinement-frobenius-reciprocity",
  label: "rem:confinement-frobenius-reciprocity-interpretation",
  title: "Master formula: ingredients, corollaries, computational protocol",
  tags: [
    "frobenius-pairing",
    "lp-duality",
    "shadow-price",
    "bound-state",
    "axial-coupling",
    "computational-protocol",
  ],
  uses: [
    "ident:confinement-frobenius-reciprocity",
    "def:knot-factor-frobenius-pairing",
    "meqou-foundations:rem:yekutieli-stokes",
    "meqou-geometry-and-mass:prop:confinement-operator-selection",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-17 Track-2 Pillar 7 generic-QOU sphaleron, Sakharov, and ADM cogenesis pullback (#22098): added exact (r_V, N_g, N_H) sphaleron envelope 4/(3 r_V + 4) < C_sph < 4/(3 r_V + 2), universal nu_R equilibrium 1/(r_V + 1), algebraic Sakharov three-condition and CPT/unitarity uniform-B no-go exhaustion, and unique (r_V, r_D) = (3, 7) cogenesis lock straddling Planck Omega_DM/Omega_b = 5.364. Backed by QOU.StandardModel.GenericQOUSphaleronSakharovAndCogenesisPullbackBridge and dual-engine witness (max_rel_diff 5.30e-117, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave17-track2-bring-and-ae.md",
    },
  ],
});
