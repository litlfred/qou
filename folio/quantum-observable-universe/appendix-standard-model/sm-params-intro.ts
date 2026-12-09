import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-params-intro",
  title: "The 26 parameters of the Standard Model",
  uses: [
    "tbl:intro-sm-26-parameters",
    "def:three-calibration-discipline",
    "prose:sm-intro",
    "prop:transcription-fibre-rank-two",
    "prop:even-strand-generation",
    "prop:neutral-lepton-fixes-charges",
    "prop:koide-fibre-generation-weight",
  ],
  tags: ["appendix", "standard-model", "lagrangian", "parameters", "epistemic-status"],
});
