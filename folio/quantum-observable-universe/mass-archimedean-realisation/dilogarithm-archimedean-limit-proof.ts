import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dilogarithm-archimedean-limit",
  of: "thm:dilogarithm-archimedean-limit",
  title: "Proof of the dilogarithm limit",
  uses: ["thm:dilogarithm-archimedean-limit", "def:q-pochhammer-partial-product"],
});
