import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:few-body-nuclei-intro",
  uses: [
    "prop:light-nuclei-v3-bond-deficit",
    "prop:kirchhoff-tellegen-ckm-light-binding",
    "prop:deuteron-and-hall-post-three-body",
    "prop:fujita-miyazawa-3n-bbn-qvalues",
  ],
  tags: ["few-body", "light-nuclei"],
});
