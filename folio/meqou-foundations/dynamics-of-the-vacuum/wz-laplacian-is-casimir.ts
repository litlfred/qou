import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wz-laplacian-is-casimir",
  title: "Why the $q$-Laplacian of the quantum plane is the Casimir",
  interprets: "def:covariant-q-laplacian",
  uses: [
    "def:covariant-q-laplacian",
    "prop:wz-eps-laplacian-vanishes",
    "prop:quantum-plane-invariant-form",
    "prop:q-casimir-from-dilatation",
  ],
  cites: ["wess-zumino1991"],
  tags: ["quantum-plane", "laplacian", "casimir", "heuristic"],
});
