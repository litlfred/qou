import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-massive-regime",
  proofs: ["prf:aether-massive-regime"],
  renamedFrom: ["prop:substrate-massive-regime"],
  lean: { ref: "qou:QOU.OneDim.one_lt_anisotropy" },
  title:
    "The Temperley--Lieb anisotropy $\\Delta = \\tfrac{1}{2}(q + q^{-1})$ exceeds unity for every positive $q \\neq 1$",
  uses: ["def:two-row-stratum", "prop:convention-d-kills-antisymmetriser"],
  cites: ["jones1985", "jimbo1986"],
  tags: [
    "temperley-lieb",
    "anisotropy",
    "two-row-markov-trace",
    "one-dimensional",
    "spectral-regime",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated from the real numbers to any linearly ordered commutative ring (owner, 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). In QOU/Confinement/TLIsXXZChain.lean the anisotropy is an element Δ with 2Δ = q + qi and the former definition xxzAnisotropy q = (q + q⁻¹)/2 over a field is gone; one_lt_anisotropy, eq_one_of_anisotropy_le, twoMul_eq, twoInv_eq and tlLoop_add_heckeH keep their names." },
  ],
});
