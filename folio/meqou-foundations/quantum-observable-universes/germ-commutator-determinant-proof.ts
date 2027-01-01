import { proof } from "../../schema/builders";

export default proof({
  label: "prf:germ-commutator-determinant",
  title: "Proof of the determinant criterion for two observations",
  uses: ["prop:germ-commutator-determinant", "prop:germ-commutator-q-curvature"],
  cites: ["iwahori1964"],
});
