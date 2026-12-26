import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jucys-murphy-departure",
  of: "prop:jucys-murphy-departure",
  title: "Proof of the multiplicative Jucys–Murphy element departs from the identity by a multiple of h, and its leading symbol is the additive Jucys–Murphy element",
  lean: { ref: "qou:QOU.StandardModel.JucysMurphyClassical.jm_leading_symbol" },
  uses: ["prop:jucys-murphy-departure"],
});
