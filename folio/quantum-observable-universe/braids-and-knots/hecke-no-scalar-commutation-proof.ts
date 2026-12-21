import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-no-scalar-commutation",
  title: "Proof that adjacent Hecke generators satisfy no scalar commutation relation",
  uses: ["prop:hecke-no-scalar-commutation", "thm:markov-trace-ring-level"],
});
