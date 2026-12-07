import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transcription-fibre-rank-two",
  title: "Proof that classical specialization forces fibre rank two and rational emergent unitarity",
  uses: [
    "prop:transcription-fibre-rank-two",
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "conj:fibre-rank-naturality",
  ],
});
