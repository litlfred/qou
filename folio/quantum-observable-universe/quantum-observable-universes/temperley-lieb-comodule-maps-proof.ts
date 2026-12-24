import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-comodule-maps",
  title: "Proof that the Temperley--Lieb diagrams are a basis of the comodule maps",
  of: "prop:temperley-lieb-comodule-maps",
  uses: ["prop:temperley-lieb-comodule-maps"],
});
