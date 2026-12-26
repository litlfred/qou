import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-plaquette-vanishes-proportional-equal-hops",
  of: "prop:ckm-plaquette-vanishes-proportional-equal-hops",
  title: "Proof of if the up Clebsches are a common multiple of the down Clebsches and the two down hops are equal, the Jarlskog plaquette of the Hodge-dual texture vanishes",
  lean: { ref: "qou:QOU.StandardModel.CkmPhaseSignOrientationField.plaquette_at_proportional_clebsches" },
  uses: ["prop:ckm-plaquette-vanishes-proportional-equal-hops"],
});
