import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observability-q-independent",
  title: "Proof of Observability is a base property: $\\mathrm{Hom}(\\mathbf{1}, \\mathrm{Ad}(A)) = 0$ is independent of the aether section",
  uses: ["thm:observability-q-independent"],
});
