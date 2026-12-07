import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-neutron-exists",
  title: "Proof of existence of the categorical neutron",
  uses: ["prop:categorical-neutron-exists", "def:categorical-neutron", "prop:categorical-proton-exists", "def:hecke-normal-form"],
});
