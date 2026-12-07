import { remark } from "../../schema/builders";

export default remark({
  label: "rem:noble-gas-characterization-sketch",
  renamedFrom: ["prf:noble-gas-characterization"],
  interprets: "rem:noble-gas-characterization",
  title: "Argument sketch linking closed sub-Hopf partitions to chemical inertness",
  uses: ["rem:noble-gas-characterization"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Was a proof block; the block it argued for is now rem:noble-gas-characterization (owner card 2026-12-07, 'Draft all fixes as PRs'), so the argument is kept as a sketch, not a proof." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822): rebuilt on the electron word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link. Photon absorption is the strand-adding curl (Markov stabilisation), so the level is n = w - 2 (QOU.BraidKnot.ElectronLevelWord). Where a statement was built on the trefoil's own geometry it is now stated as not re-derived; the trefoil is kept as the backup reading." },
  ],
});
