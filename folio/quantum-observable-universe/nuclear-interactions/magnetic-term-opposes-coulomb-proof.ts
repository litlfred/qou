import { proof } from "../../schema/builders";

export default proof({
  label: "prf:magnetic-term-opposes-coulomb",
  of: "prop:magnetic-term-opposes-coulomb",
  title: "Proof: For three quarks in one spatial state the magnetic and the Coulomb change from proton to neutron have opposite signs",
  uses: ["prop:magnetic-term-opposes-coulomb"],
  lean: { ref: "qou:QOU.Nuclear.NucleonEMMagneticSign.magnetic_opposes_coulomb" },
});
