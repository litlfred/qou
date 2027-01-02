import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutron-normal-form-support",
  of: "prop:neutron-normal-form-support",
  title: "Proof of the neutron normal form",
  uses: ["prop:neutron-normal-form-support", "conj:optimal-normal-form-valley-coefficients"],
  lean: { ref: "qou:QOU.Molecular.NeutronSupport.neutron_normal_form_support" },
});
