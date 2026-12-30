import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-q-value-isospin-blind",
  of: "prop:alpha-q-value-isospin-blind",
  title: "Proof: A binding law $c\\,A + g(N - Z)$ gives every nucleus the same $\\alpha$-decay energy",
  uses: ["prop:alpha-q-value-isospin-blind"],
  lean: { ref: "qou:QOU.Nuclear.AlphaQInheritance.alpha_q_value_every_item" },
});
