import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-compact-vs-noncompact-duality",
  title:
    "Two operator lifts of the quantum tetrahedron ($\\boxtimes_q$ versus $\\mathcal{W}_q(\\Delta)$) and the bulk--peripheral Lagrangian dictionary",
  interprets: "prop:tetrahedron-edge-q-weyl-bridge",
  uses: [
    "prop:tetrahedron-edge-q-weyl-bridge",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:categorical-action",
    "def:skein-binding-lagrangian",
    "meqou-geometry-and-mass:rem:channel-rotation-askey-lit",
  ],
  cites: [
    "terwilliger2001",
    "kashaev1998",
    "chekhov-fock1999",
    "dimofte-gaiotto-gukov2013",
    "neumann-zagier1985",
  ],
  tags: [
    "tetrahedron",
    "q-weyl-algebra",
    "leonard-duality",
    "peripheral-lagrangian",
    "hamilton-jacobi",
    "ahat-polynomial",
  ],
});
