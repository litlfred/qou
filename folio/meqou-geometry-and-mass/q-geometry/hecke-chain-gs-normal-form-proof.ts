import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-chain-gs-normal-form",
  renamedFrom: ["prf:tm-gs-normal-form"],
  title: "Proof of the Hecke-only Gröbner--Shirshov chain normal form",
  of: "prop:hecke-chain-gs-normal-form",
  uses: ["prop:hecke-chain-gs-normal-form", "meqou-foundations:def:hecke-normal-form"],
  cites: ["bergman1978"],
});
