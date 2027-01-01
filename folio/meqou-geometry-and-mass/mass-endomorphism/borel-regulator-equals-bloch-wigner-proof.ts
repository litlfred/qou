import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borel-regulator-equals-bloch-wigner",
  renamedFrom: ["prf:borel-regulator-bloch-wigner"],
  title: "Proof that Borel's $K_3$ regulator is a nonzero multiple of the Bloch--Wigner map",
  of: "thm:borel-regulator-equals-bloch-wigner",
  uses: ["thm:borel-regulator-equals-bloch-wigner", "thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
});
