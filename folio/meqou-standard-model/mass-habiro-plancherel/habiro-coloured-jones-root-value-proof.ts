import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-coloured-jones-root-value",
  title: "Proof: the colour-$N$ cyclotomic sum at a root of $\\Phi_N$ is the value of one Habiro element",
  uses: ["prop:habiro-coloured-jones-root-value", "prop:habiro-cyclotomic-series"],
});
