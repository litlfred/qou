import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wave-step-photon-directions",
  title: "Proof that the ordered wave steps span the photon directions",
  of: "prop:wave-step-photon-directions",
  uses: ["prop:wave-step-photon-directions"],
});
