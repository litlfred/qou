import { proof } from "../../schema/builders";

export default proof({
  label: "prf:staircase-corner-hook",
  title: "Proof of Staircase corner hook $h_{\\mathrm{corner}}(\\rho_k) = 2k - 1$",
  uses: ["lem:staircase-corner-hook"],
});
