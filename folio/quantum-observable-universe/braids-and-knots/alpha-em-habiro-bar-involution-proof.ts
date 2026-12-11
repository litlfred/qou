import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-em-habiro-bar-involution",
  of: "prop:alpha-em-habiro-bar-involution",
  title: "Proof that the α_EM Habiro element is bar-invariant, with its special values",
  uses: ["prop:alpha-em-habiro-bar-involution"],
  lean: { ref: "qou:QOU.BraidKnot.alphaEmHabiro_bar_invariant" },
});
