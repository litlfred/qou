import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chirality-trefoil-electron-positron",
  title:
    "Electron and positron words: a mirror pair",
  interprets: "prop:antiparticle-crossing-reversal",
  tags: [
    "trefoil",
    "chirality",
    "electron",
    "positron",
    "antiparticle",
    "time-reversal",
    "exceptional-divisor",
  ],
  uses: ["prop:antiparticle-crossing-reversal"],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): rebuilt on e^- = sigma_0 sigma_1 sigma_0 and e^+ = its inverse. New finding: the Hopf link is amphichiral as an unoriented link, so the electron/positron distinction lives in the braid (writhe +3 vs -3, Lean QOU.BraidKnot.ElectronPositronWrithe) and the closure's orientation, not in the unoriented link type as it did for the trefoil. Quark letters follow the up-quark ruling (unknot strands). The label is kept so citations stay valid. Issue #8822." },
    { kind: "note", date: "2026-12-27", body: "Lean, braid level only: `QOU.BraidKnot.ElectronPositronWrithe.electron_ne_electronTimeReversed` (`QOU/BraidsAndKnots/ElectronPositronWrithe.lean`) proves σ₀σ₁σ₀ ≠ σ₀⁻¹σ₁⁻¹σ₀⁻¹ in B₃ from the writhes +3 and −3 (`exponentSum_electron`, `exponentSum_electronTimeReversed`); `electronTimeReversed_eq_inv` says the mirror word is the inverse braid. This covers the writhe sentence of 'Where the chirality lives'. The closures, linking numbers, weights and readings are not in it. The Lean file calls the mirror word the time-reversed electron, not the positron (Route A, owner card 2026-12-05)." },
  ],
});
