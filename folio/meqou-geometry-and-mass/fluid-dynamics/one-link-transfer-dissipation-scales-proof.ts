import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-link-transfer-dissipation-scales",
  of: "prop:one-link-transfer-dissipation-scales",
  title: "Proof: Transfer against dissipation on one triad link: two scales",
  uses: ["prop:one-link-transfer-dissipation-scales"],
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreClassical.one_link_transfer_dissipation" },
});
