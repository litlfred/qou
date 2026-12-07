import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from prop: to rem: (owner card 2026-12-07, 'Draft all fixes as PRs'). The inline derivation is the Sommerfeld/Fermi factor of Coulomb wavefunctions with alpha replaced by alpha_EM(q) and uses the electron velocity; the step from Skein crossing weights to the Coulomb phase shift is not derived. It also called the electron-proton crossing one between like-charge constituents, which is corrected." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:skein-coulomb-enhancement",
  renamedFrom: ["prop:skein-coulomb-enhancement"],
  title:
    "Coulomb enhancement from electron-proton Skein crossings",
  tags: [
    "coulomb",
    "fermi-function",
    "sommerfeld",
    "skein",
    "beta-decay",
    "half-life",
    "electron",
    "crossing",
  ],
  lean: { ref: "qou:QOU.Archimedean.skein_coulomb_enhancement",
    validation: "not_checked",
  },
});
