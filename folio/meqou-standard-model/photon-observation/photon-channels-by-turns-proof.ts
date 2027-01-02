import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-channels-by-turns",
  title: "Turns sort the channels of a photon",
  uses: ["prop:twist-block-constraints"],
});
