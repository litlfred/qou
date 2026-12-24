import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pauli-factor-wedderburn",
  title: "Proof of Pauli factor $F_{\\mathrm{Pauli}}$ is the alt/sym Wedderburn-block trace ratio",
  uses: ["prop:pauli-factor-wedderburn"],
});
