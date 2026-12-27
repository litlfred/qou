import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functors-from-forms",
  title: "Proof of the fibre functors of every rank",
  uses: ["prop:fibre-functors-from-forms", "prop:temperley-lieb-comodule-maps"],
});
