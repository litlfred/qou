import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-jucys-murphy-central-spectrum",
  title: "Elementary symmetric polynomials in multiplicative Jucys--Murphy elements are central in $H_n(q)$ with closed-form content spectrum",
  lean: {
    ref: "qou:QOU.SchurWeyl.JucysMurphySpectrum.jm_commute_central_spectrum",
    validation: "leanok",
  },
  uses: ["rem:hecke-algebra-from-braiding", "prop:hoefsmit-seminormal-form"],
  proofs: ["prf:hecke-jucys-murphy-central-spectrum"],
  cites: ["murphy1992", "jucys1974", "kassel1995", "mathas1999"],
  tags: ["jucys-murphy", "central-element", "hecke-algebra", "wedderburn-block", "cell-content"],
});
