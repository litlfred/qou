import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-identity-C",
  title: "Proof of archimedean mass identity",
  uses: ["def:mass-identity-C"],
  cites: [
    "yekutieli2015",
  ],
});
