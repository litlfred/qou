import { prose } from "../../schema/builders";

export default prose({
  label: "prose:bring-levi-grading-witt-stokes-intro",
  title: "Levi gradings, elliptic strand quotients, Witt glue, and flat Stokes pairings",
  uses: [
    "lem:bring-map-euler-characteristic",
    "prop:bring-reflection-parity",
    "prop:bring-quotient-genus",
    "thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  tags: ["brings-surface", "levi-grading", "witt-group", "non-abelian-stokes"],
});
