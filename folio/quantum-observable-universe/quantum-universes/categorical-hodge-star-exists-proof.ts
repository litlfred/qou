import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-hodge-star-exists",
  title: "Proof of existence of the categorical Hodge star",
  uses: [
    "prop:categorical-hodge-star-exists",
    "def:categorical-hodge-star",
    "def:quantum-universe",
    "def:frobenius-pairing",
    "def:snake-identity",
  ],
});
