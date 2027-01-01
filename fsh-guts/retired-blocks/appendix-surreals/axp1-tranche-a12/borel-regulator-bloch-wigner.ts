import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borel-regulator-bloch-wigner",
  title: "Borel's regulator on $K_3$ is the Bloch–Wigner function",
  lean: { ref: "qou:IsNumberOrder.borel_regulator_eq_blochWigner", validation: "not_checked" },
  uses: ["meqou-geometry-and-mass:thm:borel-regulator-equals-bloch-wigner", "thm:suslin-bloch-group", "thm:borel-rank-theorem"],
  proofs: ["prf:borel-regulator-bloch-wigner"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["borel-theorem", "k-theory", "bloch-group", "bloch-suslin", "number-fields"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-1bdm). The regulator is `IsNumberOrder.borelRegulator`, the Bloch–Wigner function at the complex places is `IsNumberOrder.blochWignerRegulator`, the class on $\\mathrm{GL}_N(R)$ is `MathlibExt.BorelRegulator.levelStraight` with the linear form `imAt`, and the Bloch map is `SuslinTheorem.indBloch`." },
  ],
});
