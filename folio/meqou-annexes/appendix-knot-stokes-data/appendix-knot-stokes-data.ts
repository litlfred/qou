import { chapter, section } from "../../schema/builders";

/**
 * Annex H: The $q$-Series Stokes Data of $4_1$ and $5_2$ (Signpost).
 *
 * All 31 particle-free non-proof blocks and 25 companion proofs were promoted
 * into Volume 1 (`folio/meqou-geometry-and-mass/knot-stokes-data/`,
 * `chap:knot-stokes-data`) under bean `qou-axp1` Tranche A6a. This thin
 * signpost preserves `app:knot-stokes-data` and the 11-annex lettering.
 */
export default chapter({
  tabLabel: "H",
  title: "The $q$-Series Stokes Data of $4_1$ and $5_2$",
  label: "app:knot-stokes-data",
  sections: [
    section({
      title: "Promoted to Volume 1",
      label: "sec:knot-stokes-data-signpost",
      blocks: ["knot-stokes-data-signpost"],
    }),
  ],
});
