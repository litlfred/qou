import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-characteristic-classes",
  defines: ["quantum-characteristic-classes"],
  lean: { ref: "qou:QOU.QuantumCharacteristicClass", validation: "leanok" },
  title: "Quantum Characteristic Classes",
  tags: ["yekutieli", "obstruction", "cohomology"],
  examples: ["ex:quantum-characteristic-classes-su2"],
  uses: [
    "def:yekutieli-lifting-condition",
  ],
  cites: [
    "yekutieli2010",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The classes are defined for any sequence of central extensions of gerbes with chosen objects. The previous text took the extensions from the jet prolongation of the brane tower. The brane tower supplies no central extension: the kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, and the extension splits (`prop:tangent-torsor-lifting`; bean qou-plof)." },
  ],
});
