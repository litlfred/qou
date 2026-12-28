import { remark } from "../../schema/builders";

export default remark({
  label: "rem:exchange-stokes-reading",
  title: "Meetings as curvature, edges of a triangulation, and the Borromean word",
  interprets: "prop:exchange-stokes",
  cites: ["yekutieli2015"],
  uses: [
    "prop:exchange-stokes",
    "prop:braiding-dirac-twist-defect",
    "prop:crossed-module-inertia-central",
    "prop:gluing-criterion",
    "thm:borromean-word-minimal",
  ],
  tags: ["braiding", "non-abelian-stokes", "gluing-equations", "borromean"],
});
