import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-self-duality-forces-lp-dual-extraction",
  title: "Proof sketch (not a proof; the claim is a conjecture): Frobenius self-duality of $(H_n(R,q),\\tau)$ forces $\\tau$-extraction to produce LP-dual variables",
  uses: ["conj:frobenius-self-duality-forces-lp-dual-extraction"],
});
