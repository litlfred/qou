import { proof } from "../../schema/builders";

export default proof({
  of: "prop:cellular-dirac-bridge",
  label: "prf:cellular-dirac-bridge",
  lean: {
    ref: "qou:MathlibExt.Electrical.CellDiracBridge.cell_dirac_bridge",
    validation: "leanok",
  },
  uses: ["prop:cellular-dirac-bridge", "thm:odd-dirac-square-laplacian"],
});
