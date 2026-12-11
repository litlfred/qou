import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weyl-colour-swap",
  lean: {
    ref: "qou:BraidKnotOctonion.QuantumWeylColourSwap.Tw_eps",
    validation: "not_checked",
  },
  title: "The quantum Weyl colour swap commutes with the braiding and fixes the colour singlet",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-braid-commuting-singlet", "prop:colour-relabel-singlet"],
  cites: ["lusztig1993"],
});
