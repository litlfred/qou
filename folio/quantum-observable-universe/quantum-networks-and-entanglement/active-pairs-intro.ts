import { prose } from "../../schema/builders";

export default prose({
  label: "prose:active-pairs-intro",
  uses: ["def:fixed-strand-q-ilp", "prop:pair-activation", "prop:active-pair-crossings", "prop:active-pair-emission-test", "prop:active-pair-order"],
});
