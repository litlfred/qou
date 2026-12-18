import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-half-line",
  title: "Proof that the fundamental Reeb modes lie on the critical line",
  uses: ["cor:spectral-half-line", "quantum-observable-universe:thm:hasse-weil-bound"],
});
