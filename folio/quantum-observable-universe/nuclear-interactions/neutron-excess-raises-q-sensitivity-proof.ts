import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutron-excess-raises-q-sensitivity",
  of: "prop:neutron-excess-raises-q-sensitivity",
  title: "Proof: Neutron excess raises the sensitivity of the asymmetry energy to q",
  uses: ["prop:neutron-excess-raises-q-sensitivity"],
  lean: { ref: "qou:QOU.EightfoldWay.rprocess_qbeta_and_s2n_neutron_excess_q_sensitivity" },
});
