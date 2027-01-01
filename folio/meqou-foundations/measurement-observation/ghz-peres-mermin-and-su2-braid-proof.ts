import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ghz-peres-mermin-and-su2-braid",
  proves: "thm:ghz-peres-mermin-and-su2-braid",
  title:
    "GHZ nonlocality, Peres--Mermin contextuality, and $\\mathrm{SU}(2)$ entanglement-braid Yang--Baxter gates",
  uses: [
    "thm:ghz-peres-mermin-and-su2-braid",
  ],
  tags: [
    "ghz",
    "peres-mermin",
    "contextuality",
    "yang-baxter",
  ],
});
