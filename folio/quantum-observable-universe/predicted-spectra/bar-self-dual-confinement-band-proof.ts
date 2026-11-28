import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-self-dual-confinement-band",
  title: "Proof of the open interval $(1/\\varphi^2,\\,\\varphi^2)$ is the maximal bar-self-dual confinement band",
  uses: ["prop:bar-self-dual-confinement-band"],
});
