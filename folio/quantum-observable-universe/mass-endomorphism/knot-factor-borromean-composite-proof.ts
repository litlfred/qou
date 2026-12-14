import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-factor-borromean-composite",
  title: "Proof of Borromean-$k$ composite knot factor is $a = (1 - h^2)^k$",
  uses: ["cor:knot-factor-borromean-composite"],
});
