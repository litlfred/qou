import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "P versus NP Framing (Rung 1b)",
  label: "chap:p-vs-np-framing",
  sections: [
    section({
      title: "Skein resolution horizons, counting hardness, and bounded-width tractability",
      label: "sec:p-vs-np-framing",
      blocks: [
        "p-vs-np-framing-intro",
        "p-vs-np-boundary",
        "p-vs-np-boundary-table1-data",
        "p-vs-np-boundary-table2-data",
        "p-vs-np-boundary-interpretation",
        "p-vs-np-event-horizon",
        "p-vs-np-event-horizon-table1-data",
        "p-vs-np-event-horizon-table2-data",
      ],
    }),
    section({
      title: "Hochschild $HH_0/HH^1$ two-axis split, Toda--Valiant counting barriers, and cost identifications",
      label: "sec:pnp-hochschild-axes-and-barriers",
      blocks: [
        "pnp-hochschild-barriers-intro",
        "pnp-hochschild-two-axis-split",
        "pnp-toda-valiant-counting-barriers",
        "pnp-transseries-grade-vs-cancelled-surreal",
        "pnp-cost-model-identification",
        "qou-p-neq-np",
        "p-vs-np-conjecture",
        "p-vs-np-surreal-bound",
        "p-vs-np-open-problems",
      ],
    }),
  ],
});
