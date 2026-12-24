import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:kirillov-ostrik-ade-bring",
  label: "rem:kirillov-ostrik-ade-bring-icosahedral-reading",
  title: "The icosahedral symmetry of Bring's curve at $q = e^{\\pi i/30}$",
  uses: [
    "prop:kirillov-ostrik-ade-bring",
    "conj:klein-bring-icosahedral-bridge",
  ],
  tags: ["icosahedral", "fibonacci", "conjectural-framing"],
});
