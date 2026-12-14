import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-su2",
  defines: ["quantum-su2"],
  lean: { ref: "qou:QOU.QuantumSu2", validation: "not_checked" },
  title: "Quantum group $\\mathcal{U}_q(\\mathfrak{su}(2))$",
  tags: ["quantum-group", "hopf-algebra", "su2"],
  uses: [],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/quantum-su2-0.svg", blockIndex: 0, hash: "e090dbcaa151" },
  ],

});
