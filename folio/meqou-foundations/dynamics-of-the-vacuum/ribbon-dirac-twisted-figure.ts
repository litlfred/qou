import { generatedFigure } from "../../schema/figure-provenance";

/** The twist of a connection by a one-form, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-dirac-twisted",
  caption: "The twist of a connection by a one-form $a$, item 4. The first term is the Reeb term of the connection $\\nabla_E$ on the module $E$. In the second the one-form $a$ starts a strand of its own, the map $\\iota$ turns it into an element of $A$, and $E$ takes it in by its right action.",
  uses: ["prop:module-connection-twist"],
  tags: ["braid", "ribbon"],
});
