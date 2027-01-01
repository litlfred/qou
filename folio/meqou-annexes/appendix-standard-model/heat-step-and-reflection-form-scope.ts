import { remark } from "../../schema/builders";

export default remark({
  label: "rem:heat-step-and-reflection-form-scope",
  title: "Heat steps, the one-loop sign and a three-channel positive form: what they do not show",
  lean: { ref: "qou:QOU.EightfoldWay.HeatKernelBetaSignReflectionPositivityAndFramingV3.qLaplacian_heat_step_monotone_and_casimir_screening" },
  uses: ["prop:exact-two-loop-qcd-upward-compression", "conj:os-reflection-positivity-from-reeb", "meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity"],
  cites: ["gross-wilczek1973", "politzer1973", "nielsen1981", "hughes1980", "hughes1981"],
  tags: ["standard-model", "asymptotic-freedom", "heat-kernel", "reflection-positivity", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers HeatKernelBetaSignReflectionPositivityAndFramingV3. HeatKernelToLogRgBridgePremise, ContinuumLatticeQcdLimitPremise and SingleQuarkBalancedBraidWordPremise have consistency witnesses only and no global instance. Sorry-free." },
  ],
});
