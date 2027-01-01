import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-links-not-hyperbolic",
  title: "Torus links are not hyperbolic",
  lean: {
    ref: "qou:QOU.TorusLinks.torus_links_not_hyperbolic",
  },
  uses: ["prop:torus-link-simplicial-volume-zero"],
  tags: ["torus-link", "hyperbolic-volume", "circle-action", "trefoil", "archimedean"],
});
