import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surreal-infinitesimal-power-series",
  renamedFrom: ["prf:surreal-power-series"],
  title: "Proof of existence and non-uniqueness of surreal formal power-series values",
  of: "prop:surreal-infinitesimal-power-series",
  uses: ["prop:surreal-infinitesimal-power-series"],
});
