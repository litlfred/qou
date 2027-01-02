import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-which-blow-up",
  caption:
    "What replaces a point depends on the space that is blown up. A point of a smooth curve stays a point. A point of the plane becomes a sphere of directions. The vertex of Bring's cone becomes Bring's surface. The vertex of the complex light cone, the cone of $2 \\times 2$ matrices of determinant $0$, becomes a product of two spheres, in which Bring's surface is a curve of bidegree $(3,3)$. Each line of the product meets that curve three times, counted with multiplicity, because some lines are tangent to it. Schematic: one real dimension is drawn for each complex one.",
  uses: ["rem:bring-and-exceptional-divisor"],
  tags: ["brings-surface", "exceptional-divisor", "blow-up"],
});
