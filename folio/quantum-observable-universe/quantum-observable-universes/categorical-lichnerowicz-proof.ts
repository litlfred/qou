import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lichnerowicz",
  title: "Argument for the reduction of the categorical Lichnerowicz conjecture",
  cites: ["lichnerowicz1963", "mesland-rennie2024"],
  uses: ["rem:categorical-lichnerowicz-reduction", "prop:podles-spinor-curvature-trace"],
});
