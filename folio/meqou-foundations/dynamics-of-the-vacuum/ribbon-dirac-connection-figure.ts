import { generatedFigure } from "../../schema/figure-provenance";

/** The Dirac operator of a connection, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-dirac-connection",
  caption: "The Dirac operator of a connection, the weighted sum of $N$ and the Reeb term $P$ in the definition. In the first term the aether strand $A$ passes through $N$. In the second the connection gives off a one-form strand $\\Omega$, the map $\\iota$ turns it into an aether strand, and multiplication takes it back. Nothing crosses, so there is no tetrahedron. The picture is read from bottom to top.",
  uses: ["def:categorical-dirac-operator"],
  tags: ["braid", "ribbon"],
});
