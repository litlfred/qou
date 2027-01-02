import { proof } from "../../schema/builders";

export default proof({
  label: "prf:triangle-surface-one-dimensional-representations",
  of: "prop:triangle-surface-one-dimensional-representations",
  title: "Proof of the area bound for one-dimensional representations",
  uses: ["prop:courant-two-nodal-domains"],
  cites: ["fortierbourque2023", "bourbaki1968"],
  tags: ["spectral-geometry", "triangle-groups", "nodal-domains"],
});
