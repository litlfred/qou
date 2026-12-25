import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-cl3-orbit-sum-general",
  title: "Proof of General orbit-sum identity: $\\sum_k \\mathrm{Cl}_3(2\\pi k/N) = -(N^2-1)/N^2 \\cdot \\zeta(3)$ at every $N \\geq 2$",
  uses: ["prop:cyclotomic-cl3-orbit-sum-general"],
});
