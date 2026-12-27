import { proof } from "../../schema/builders";

export default proof({
  label: "prf:metastable-mean-exit-time",
  title: "Proof: Metastable mean exit time of a reversible chain",
  uses: ["thm:metastable-mean-exit-time"],
});
