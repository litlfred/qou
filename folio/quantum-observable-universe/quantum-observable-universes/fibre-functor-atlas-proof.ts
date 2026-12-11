import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functor-atlas",
  title: "Proof of Fibre functors as an affine atlas with $G$-torsor transitions",
  uses: ["prop:fibre-functor-atlas", "prop:reeb-u1-chart-swap"],
});
