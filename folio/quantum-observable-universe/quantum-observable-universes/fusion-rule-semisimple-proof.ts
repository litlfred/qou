import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fusion-rule-semisimple",
  title: "Proof of the fusion rule with semisimplicity",
  uses: [
    "prop:fusion-rule-semisimple",
    "conj:fundamental-object-simple",
    "def:quantum-gauge-group",
    "prop:quantum-schur-weyl-duality",
    "prop:tannaka-krein-reconstruction",
    "prop:transcription-fibre-rank-two",
  ],
  cites: ["podles1995"],
});
