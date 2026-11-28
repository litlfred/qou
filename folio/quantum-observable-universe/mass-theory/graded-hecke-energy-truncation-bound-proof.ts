import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-hecke-energy-truncation-bound",
  title: "Proof of Graded Hecke energy truncation bound: $P_K(q)$ has at most $\\ell(K, q_0) + 1$ nonzero grades",
  uses: ["prop:graded-hecke-energy-truncation-bound"],
});
