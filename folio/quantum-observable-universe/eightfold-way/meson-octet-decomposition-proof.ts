import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-octet-decomposition",
  lean: { ref: "qou:QOU.Eightfold.TraceSplitting.proj_idem" },
  title: "Proof of the meson octet via $\\mathbf{3} \\otimes \\bar{\\mathbf{3}}$",
  uses: ["prop:meson-octet-decomposition", "prop:a2-from-three-strands"],
});
