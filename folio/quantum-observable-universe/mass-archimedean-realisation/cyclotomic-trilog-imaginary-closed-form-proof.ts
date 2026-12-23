import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-trilog-imaginary-closed-form",
  title: "Proof of Trilogarithm imaginary part at $\\zeta_n$: closed form $(n - 1)(n - 2)\\pi^3 / (3 n^3)$ for every root of unity",
  uses: ["prop:cyclotomic-trilog-imaginary-closed-form"],
});
