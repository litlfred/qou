import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-orbit-sum-all-depths",
  title: "Proof of General orbit-sum at every depth: $\\sum_k \\mathrm{Cl}_n(2\\pi k/N) = (N^{1-n} - 1)\\zeta(n)$ for $n$ odd, $0$ for $n$ even",
  uses: ["prop:cyclotomic-orbit-sum-all-depths"],
});
