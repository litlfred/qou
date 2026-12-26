import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-endomorphism-jet-tower",
  uses: ["def:quantum-bloch-group"],
  interprets: "conj:mass-endomorphism",
  uses: ["def:quantum-bloch-group"],
  title: "Jet-brane reformulation of the mass tower",
  tags: ["mass-tower", "jet-stratification", "audit"],
});
