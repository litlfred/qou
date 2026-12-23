import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diagonal-insertion-trace-expansion",
  title:
    "Proof of Tensor-picture diagonal-insertion expansion and $\\varepsilon$-adic jet truncation",
  uses: ["prop:diagonal-insertion-trace-expansion"],
  lean: {
    ref: "qou:QOU.MassTheory.hbar_jet_cubic_from_eps",
    validation: "not_checked",
  },
});
