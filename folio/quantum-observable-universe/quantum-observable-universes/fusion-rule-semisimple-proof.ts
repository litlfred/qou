import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fusion-rule-semisimple",
  title: "Proof of the fusion rule with semisimplicity",
  uses: [
    "prop:fusion-rule-semisimple",
    "def:quantum-gauge-group",
    "prop:quantum-schur-weyl-duality",
    "prop:transcription-fibre-rank-two",
  ],
});
