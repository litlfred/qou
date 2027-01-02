import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-spectator-free-bond",
  of: "prop:no-spectator-free-bond",
  title: "Three directions in space cannot all be far apart",
  lean: { ref: "qou:QOU.Nuclear.SpectatorFreeBond.sum_sq" },
  uses: ["prop:no-spectator-free-bond"],
});
