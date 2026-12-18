import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-coupling-bring-zero-mode-sketch",
  sketch: true,
  of: "conj:em-coupling-bring-zero-mode",
  renamedFrom: ["prf:em-coupling-bring-zero-mode", "rem:em-coupling-bring-zero-mode-argument"],
  title:
    "Proof of the additive Bring zero-mode form $1/\\alpha_{EM} = q\\cdot[9]_q\\cdot[10]_q + 2g/(4\\pi(g-1))$ (conditional)",
  uses: [
    "conj:em-coupling-bring-zero-mode",
    "prop:em-coupling-projection",
    "prop:force-carrier-bring-uniqueness",
    "def:brings-surface",
  ],
  cites: ["riera-rodriguez-1992", "beardon1983", "ratcliffe"],
  lean: {
    ref: "qou:QOU.Archimedean.bring_zero_mode_additive_form",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:em-coupling-bring-zero-mode. The block is now conj:em-coupling-bring-zero-mode (bean qou-rfj2), so this text is the argument towards it, not a proof." },
  ],
});
