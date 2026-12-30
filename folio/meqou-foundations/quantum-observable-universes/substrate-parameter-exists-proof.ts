import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-parameter-exists",
  renamedFrom: ["prf:substrate-parameter-exists"],
  title: "Proof of existence of the aether deformation parameter",
  lean: { ref: "qou:QOU.Core.ParameterOrdered.parameter_exists_every_item" },
  uses: [
    "thm:aether-parameter-exists",
    "prop:braiding-eigenvalue-extraction",
    "def:aether-parameter",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"is discussed in [a remark](#rem:aether-parameter-interpolation) and\" (forward link; the remark, next in reading order, links back to the theorem.)" },
  ],
});
