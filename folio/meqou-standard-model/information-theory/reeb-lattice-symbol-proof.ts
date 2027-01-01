import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-lattice-symbol",
  of: "prop:reeb-lattice-symbol",
  title: "Proof: The symbol of the dilation lattice and the q-shell capacity",
  uses: ["prop:reeb-lattice-symbol"],
  lean: { ref: "qou:QOU.FluidDynamics.ValenceShellCapacity.reeb_lattice_symbol" },
});
