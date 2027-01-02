import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shaped-tetrahedra-qsc-and-nonabelian-stokes-complements",
  title:
    "Characteristic-free square-zero deformation smoothness and matrix-free unipotent wall-crossing across $2 \\leftrightarrow 3$ bipyramids",
  interprets: "thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  uses: ["thm:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  cites: [
    "lichtenbaum-schlessinger1967",
    "schlessinger1968",
    "baez-schreiber2007",
    "gaiotto-moore-neitzke2013",
    "kashaev-luo-vartanov2016",
  ],
  tags: [
    "shaped-tetrahedra",
    "nonabelian-stokes",
    "wall-crossing",
    "q-schwarz-christoffel",
    "complements",
  ],
});
