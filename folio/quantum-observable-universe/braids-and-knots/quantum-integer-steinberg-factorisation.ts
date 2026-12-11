import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integer-steinberg-factorisation",
  title: "Steinberg factorisation of quantum integers",
  lean: { ref: "qou:QOU.QuantumGroup.u_steinberg",
    validation: "not_checked",
  },
  uses: ["def:q-casimir"],
  tags: ["quantum-group", "root-of-unity", "steinberg", "weyl-character", "quantum-integer"],
});
