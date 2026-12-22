import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hasse-weil-bound",
  renamedFrom: ["speculative-open-problems:prf:hasse-weil-bound"],
  of: "thm:hasse-weil-bound",
  title: "Proof of Hasse--Weil bound for the fundamental eigenvalues",
  uses: ["thm:hasse-weil-bound"],
});
