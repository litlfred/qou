import { example } from "../../schema/builders";

export default example({
  interprets: "def:fundamental-object",
  label: "ex:vacuum-algebra-quantum-plane",
  title: "The vacuum algebra of a rank-two cup is a quantum plane",
  lean: { ref: "qou:MathlibExt.VacuumAlgebra.quantumPlane_comm", validation: "not_checked" },
  uses: ["def:fundamental-object", "prop:self-dual-loop-sign"],
  tags: ["vacuum-algebra", "quantum-plane", "self-dual", "pre-transcription"],
});
