import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-factor-per-baryon",
  title: "Proof that the scaling of the singlet is one factor for each baryon",
  uses: ["prop:colour-factor-per-baryon"],
});
