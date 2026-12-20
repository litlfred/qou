import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:yang-mills-framing-intro",
  uses: [
    "quantum-observable-universe:prop:discrete-quantum-pressure",
    "quantum-observable-universe:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "quantum-observable-universe:prop:crossing-energy-gap",
    "quantum-observable-universe:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  cites: ["jaffe2006", "leitner2026"],
  tags: ["yang-mills", "mass-gap", "quantum-pressure", "rung-3a"],
});
