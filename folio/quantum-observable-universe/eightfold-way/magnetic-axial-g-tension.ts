import { remark } from "../../schema/builders";

/**
 * Comparison of the constituent magnetic ratio and g_A under the shared-element
 * conjecture. Measured values enter only here (comparison boundary).
 */
export default remark({
  label: "rem:magnetic-axial-g-tension",
  title: "The magnetic ratio and the axial coupling ask for different elements",
  interprets: "prop:magnetic-axial-joint-closure",
  uses: ["conj:shared-spin-isospin-element"],
  cites: ["codata2022", "pdg2024"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/magnetic_moment_definition/magnetic_moment_definition_probe.py",
    status: "verified",
  },
  tags: ["magnetic-moment", "axial-coupling", "comparison"],
});
