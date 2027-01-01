import { proof } from "../../schema/builders";

export default proof({
  label: "prf:huygens-abel-catalan-period-bridge",
  title: "Proof of the Huygens–Abel–Catalan period bridge",
  uses: [
    "thm:huygens-abel-catalan-period-bridge",
    "meqou-geometry-and-mass:prop:thurston-volume-additivity",
    "meqou-geometry-and-mass:prop:figure-eight-ideal-triangulation",
    "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume",
    "meqou-geometry-and-mass:thm:figure-eight-complement",
  ],
  cites: ["huygens1673", "abel1823"],
});
