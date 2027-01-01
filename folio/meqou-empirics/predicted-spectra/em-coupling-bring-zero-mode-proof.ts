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
    "meqou-standard-model:prop:em-coupling-projection",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "meqou-foundations:def:brings-surface",
  ],
  cites: ["riera-rodriguez-1992", "beardon1983", "ratcliffe"],
  lean: {
    ref: "qou:QOU.Archimedean.bring_zero_mode_additive_form",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). Both terms are computed exactly, but the argument rests on the additive postulate and on the [10]_q coefficient, neither of which is derived. Those are the missing steps." },
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:em-coupling-bring-zero-mode. The block is now conj:em-coupling-bring-zero-mode (bean qou-rfj2), so this text is the argument towards it, not a proof." },
  ],
});
