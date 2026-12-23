import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-enstrophy-gap",
  title: "Enstrophy decay on the Bring map at the exact rate $5 - \\sqrt5$",
  lean: { ref: "qou:QOU.Brings.EnstrophyGap.bring_enstrophy_decay" },
  uses: ["lem:bring-map-euler-characteristic", "rem:bring-tree-cotree"],
  tags: ["brings-surface", "discrete-navier-stokes", "enstrophy", "spectral-gap", "established"],
  proofs: ["prf:bring-enstrophy-gap"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner card 2026-12-23 14:22:39Z (\"Draft it for my review\"). Lean: QOU/BringsSurface/BringEnstrophyGap.lean (bring_gap, gap_attained, bring_enstrophy_decay), merged in PR #17226; the general decay theorem is QOU.FluidDynamics.DECNavierStokes.enstrophy_decay_of_spectral_gap. Bean qou-hr80." },
  ],
});
