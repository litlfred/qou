import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-bloch-group-framework-connection",
  title:
    "Quantum Bloch group: framework connection and the pre-archimedean refinement",
  interprets: "def:quantum-bloch-group",
  lean: {
    ref: "qou:QOU.MassTheory.LiWangRegulatorPeriods.liWangThm33",
    validation: "leanok",
  },
  tags: ["quantum-bloch-group", "regulator", "habiro", "pre-archimedean"],
  uses: ["def:quantum-bloch-group", "def:habiro-ring"],
  cites: ["li-wang2006", "neumann2004", "wagner2025", "kashaev1996-heisenberg-double"],
});
