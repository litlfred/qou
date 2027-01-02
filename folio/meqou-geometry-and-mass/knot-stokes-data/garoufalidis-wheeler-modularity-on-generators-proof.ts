import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-wheeler-modularity-on-generators",
  renamedFrom: ["meqou-annexes:prf:garoufalidis-wheeler-modularity-on-generators"],
  title:
    "Proof: modularity on $S$ and $T$, and extension of a cocycle trivial at $T$",
  uses: ["prop:garoufalidis-wheeler-modularity-on-generators"],
  lean: { ref: "qou:QOU.QCalculus.GaroufalidisWheelerSlash.modularity_on_generators" },
});
