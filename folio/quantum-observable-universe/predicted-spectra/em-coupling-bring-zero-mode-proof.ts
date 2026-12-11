import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-coupling-bring-zero-mode",
  title:
    "Proof of the additive Bring zero-mode form $1/\\alpha_{EM} = q\\cdot[9]_q\\cdot[10]_q + 2g/(4\\pi(g-1))$ (conditional)",
  uses: [
    "prop:em-coupling-bring-zero-mode",
    "prop:em-coupling-projection",
    "prop:force-carrier-bring-uniqueness",
    "def:brings-surface",
  ],
  cites: ["riera-rodriguez-1992", "beardon1983", "ratcliffe"],
  lean: {
    ref: "qou:QOU.Archimedean.em_coupling_bring_zero_mode_additive",
    validation: "not_checked",
  },
});
