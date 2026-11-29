import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-self-duality-forces-lp-dual-extraction",
  title: "Proof of Frobenius self-duality of $(H_n(R,q),\\tau)$ forces $\\tau$-extraction to produce LP-dual variables",
  uses: ["prop:frobenius-self-duality-forces-lp-dual-extraction"],
});
