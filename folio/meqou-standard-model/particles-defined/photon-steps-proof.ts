import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-steps",
  title: "Proof: single steps form a quadric",
  of: "prop:photon-steps",
  uses: ["prop:photon-steps"],
});
