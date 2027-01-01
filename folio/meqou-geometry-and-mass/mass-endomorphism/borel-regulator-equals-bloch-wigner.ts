import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borel-regulator-equals-bloch-wigner",
  renamedFrom: ["thm:borel-regulator-bloch-wigner"],
  title: "Proportionality of Borel's $K_3$ regulator to the Bloch--Wigner dilogarithm",
  lean: { ref: "qou:IsNumberOrder.borel_regulator_eq_blochWigner", validation: "not_checked" },
  proofs: ["prf:borel-regulator-equals-bloch-wigner"],
  uses: ["thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["borel-theorem", "k-theory", "bloch-group", "bloch-suslin", "number-fields"],
});
