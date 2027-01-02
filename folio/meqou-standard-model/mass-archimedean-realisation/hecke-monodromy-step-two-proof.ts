import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-monodromy-step-two",
  title: "Around a branch point two roots make a half turn",
  uses: ["prop:hecke-monodromy-step-two", "prop:kz-flat-every-n"],
  cites: ["kohno1987"],
});
