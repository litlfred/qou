import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-particle-calculus",
  title: "Every comodule of $\\mathcal{O}_q(\\mathrm{SU}(2))$ satisfies the third relation",
  lean: {
    ref: "qou:QOU.QuantumGroup.OqSU2ParticleCalculus.oq_su2_particle_calculus",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-gauge-group",
    "lem:oq-su2-twisted-derivation-relations",
    "prop:oq-su2-hopf-bijective-antipode",
    "thm:comodule-universe",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "prop:q-kostant-square-casimir",
    "prop:q-kostant-relation-quantum-group",
    "prop:quantum-observable-universe-exists",
  ],
  proofs: ["prf:oq-su2-particle-calculus"],
  tags: ["time", "dirac", "quantum-group", "comodule", "q-deformation"],
});
