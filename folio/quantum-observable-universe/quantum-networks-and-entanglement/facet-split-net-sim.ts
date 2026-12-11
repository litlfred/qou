import { simulator } from "../../schema/builders";

/**
 * Facet split net: the chiral q-tetrahedron with every facet split 1→3 at its
 * Kennelly q-barycentre, folded, unfolded and as a single facet. q is a free
 * symbol; no measured value enters. Figures made from it carry a provenance
 * record in figures/ (see folio/schema/figure-provenance.ts).
 */
export default simulator({
  label: "sim:facet-split-net",
  title: "Facet split net",
  html: "simulators/facet_split_net.html",
  uses: ["prop:facet-stellar-area-split"],
  tags: ["electrical-network", "refinement", "cotangent-weights", "simulation"],
  defaultView: {
    name: "default",
    title: "All three views, depth 1, Kennelly q-barycentre, $q = 1.1$",
    params: { view: "all", depth: 1, centre: "qbary", q: 1.1 },
  },
  views: [
    {
      name: "net-depth-2",
      title: "Unfolded net, depth 2, Kennelly q-barycentre, $q = 1.1$",
      params: { view: "net", depth: 2, centre: "qbary", q: 1.1 },
    },
  ],
});
