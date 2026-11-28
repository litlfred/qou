import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-u1-chart-swap",
  title: "Proof of Chart-swap $U(1)$ equals the Reeb $U(1)$ as subgroups of $\\mathrm{Aut}(\\mathbb{P}(V))$",
  uses: ["prop:reeb-u1-chart-swap"],
});
