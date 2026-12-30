import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:yang-mills-framing-intro",
  uses: [
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-annexes:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "meqou-foundations:prop:crossing-energy-gap",
    "meqou-geometry-and-mass:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  cites: ["jaffe2006", "leitner2026"],
  tags: ["yang-mills", "mass-gap", "quantum-pressure", "rung-3a"],
});
