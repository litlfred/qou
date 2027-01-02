import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shapes-of-two-punctured-torus-bundles",
  of: "prop:shapes-of-two-punctured-torus-bundles",
  title: "Proof: Exact shapes of the punctured-torus bundles $R^4L$ and $R^6L$",
  uses: ["prop:shapes-of-two-punctured-torus-bundles"],
  lean: { ref: "qou:QOU.Archimedean.LeptonBundleNahm.tauClass_mem_blochGroup" },
});
