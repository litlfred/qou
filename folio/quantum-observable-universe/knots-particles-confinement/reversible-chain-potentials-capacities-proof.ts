import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reversible-chain-potentials-capacities",
  title: "Proof: Symmetry of capacities for a reversible chain",
  uses: ["thm:reversible-chain-potentials-capacities"],
  lean: { ref: "qou:MathlibExt.ReversibleChain.capacity_symm" },
});
