import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cup-eigenspace-vacuum-algebra",
  title: "Proof that the cup eigenspace is Rη and the vacuum algebra is the quantum symmetric algebra",
  of: "prop:cup-eigenspace-vacuum-algebra",
  uses: [
    "prop:cup-eigenspace-vacuum-algebra",
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "conj:fibre-rank-naturality",
  ],
});
