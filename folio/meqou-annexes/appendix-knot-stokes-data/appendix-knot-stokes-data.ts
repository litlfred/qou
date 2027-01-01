import { chapter, section } from "../../schema/builders";

/**
 * Annex H: The $q$-Series Stokes Data of $4_1$ and $5_2$ (cross-reference signpost to Volume 1).
 */
export default chapter({
  tabLabel: "H",
  title: "The $q$-Series Stokes Data of $4_1$ and $5_2$",
  label: "app:knot-stokes-data",
  sections: [
    section({
      title: "The $q$-series Stokes data of $4_1$ and $5_2$ in Volume 1",
      label: "sec:knot-stokes-data-signpost",
      blocks: ["knot-stokes-data-signpost"],
    }),
  ],
});
