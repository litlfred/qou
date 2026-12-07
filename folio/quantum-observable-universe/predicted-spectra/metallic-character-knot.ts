import { remark } from "../../schema/builders";

export default remark({
  label: "rem:metallic-character-knot",
  renamedFrom: ["prop:metallic-character-knot"],
  lean: { ref: "qou:QOU.MassTheory.metallic_character_knot", validation: "not_checked" },
  title:
    "Metallic character from incomplete sub-Hopf links",
  tags: [
    "metal",
    "metallic-bonding",
    "hopf-link",
    "sub-link",
    "braid-word",
    "delocalization",
    "conductivity",
    "incomplete-shell",
  ],
  uses: ["rem:noble-gas-characterization"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from prop: to rem: (owner card 2026-12-07, 'Draft all fixes as PRs'). Condition (2), E_cross(R) << E_cross(S_k), is not a precise condition, and in Lean the whole biconditional is the class field claim_metallic_iff with no instance, so the iff is a descriptive criterion, not a theorem. The Lean ref is kept." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822): rebuilt on the electron word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link. Photon absorption is the strand-adding curl (Markov stabilisation), so the level is n = w - 2 (QOU.BraidKnot.ElectronLevelWord). Where a statement was built on the trefoil's own geometry it is now stated as not re-derived; the trefoil is kept as the backup reading." },
  ],
});
