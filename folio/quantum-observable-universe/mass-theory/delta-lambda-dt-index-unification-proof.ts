import { proof } from "../../schema/builders";

export default proof({
  label: "prf:delta-lambda-dt-index-unification",
  title: "Proof that $\\Delta_\\lambda$ is a DT/3d-index Euler characteristic with geometric chirality",
  uses: ["prop:delta-lambda-dt-index-unification"],
  cites: ["springer1976", "macdonald1995"],
});
