import { prose } from "../../schema/builders";

export default prose({
  label: "prose:confinement-ilp-intro",
  uses: ["def:electrical-network", "def:confinement-ilp", "prop:confinement-ilp-cone", "prop:q-ilp-crystal-limit"],
});
