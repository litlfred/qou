import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wigner-np-pairing-comparison",
  interprets: "prop:wigner-np-pairing",
  title: "Comparison of the Wigner np-pairing term with measurement",
  uses: ["prop:wigner-np-pairing"],
});
