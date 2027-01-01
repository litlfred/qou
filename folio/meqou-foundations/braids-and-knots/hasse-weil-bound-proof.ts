import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hasse-weil-bound",
  renamedFrom: ["speculative-open-problems:prf:hasse-weil-bound"],
  of: "thm:hasse-weil-bound",
  title: "Proof of the Hasse--Weil bound for curves over a finite field",
  uses: ["thm:hasse-weil-bound", "def:local-q-zeta-function"],
  cites: ["rosen2002"],
  citedSteps: [{ cite: "rosen2002" }],
});
