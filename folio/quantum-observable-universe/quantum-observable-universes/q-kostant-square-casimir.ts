import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-kostant-square-casimir",
  title: "The square of the q-Kostant operator under a third relation",
  lean: {
    ref: "qou:QOU.QuantumGroup.QKostantSquare.q_kostant_square_casimir",
    validation: "not_checked",
  },
  uses: [
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "def:super-time",
  ],
  cites: ["kostant1999"],
  proofs: ["prf:q-kostant-square-casimir"],
  tags: ["time", "dirac", "casimir", "q-deformation"],
});
