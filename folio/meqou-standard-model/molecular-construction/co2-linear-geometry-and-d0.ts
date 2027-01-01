import { remark } from "../../schema/builders";

/**
 * Follow-on to prop:co2-lp-dual-binding: where the straight shape comes from,
 * and the observed D₀ ≈ 16.56 eV. Carries the molecular-experimental-refs
 * witness consumed by the :val directive.
 */
export default remark({
  label: "rem:co2-linear-geometry-and-d0",
  title: "The straight shape of $CO_2$ and its observed dissociation energy",
  interprets: "prop:co2-lp-dual-binding",
  uses: ["def:co2-molecular-braid", "prop:co2-lp-dual-binding"],
  computation: {
    engine: "python",
    script: "computations/molecular_experimental_refs.py",
    witness: [
      "computations/molecular-experimental-refs.witness.json",
    ],
    status: "experimental",
  },
  tags: ["CO2", "linear", "geometry", "LP-dual", "dissociation-energy"],
});
