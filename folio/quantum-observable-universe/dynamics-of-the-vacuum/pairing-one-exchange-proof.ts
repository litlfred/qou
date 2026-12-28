import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pairing-one-exchange",
  title: "The pairing with one exchange",
  uses: ["prop:braiding-dirac-twist-defect"],
});
