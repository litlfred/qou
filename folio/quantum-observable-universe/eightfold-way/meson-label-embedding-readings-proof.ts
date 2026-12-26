import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-label-embedding-readings",
  of: "prop:meson-label-embedding-readings",
  title: "Proof of the label-embedding readings",
  uses: ["prop:meson-label-embedding-readings"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonLabelEmbeddings.no_meson_total_ratio_twelve" },
});
