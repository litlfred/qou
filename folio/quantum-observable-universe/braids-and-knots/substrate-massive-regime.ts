import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-massive-regime",
  proofs: ["prf:aether-massive-regime"],
  renamedFrom: ["prop:substrate-massive-regime"],
  lean: { ref: "qou:QOU.OneDim.one_lt_anisotropy" },
  title:
    "The Temperley--Lieb anisotropy $\\Delta = \\tfrac{1}{2}(q + q^{-1})$ exceeds unity for every real $q \\neq 1$",
  uses: ["def:two-row-stratum", "prop:convention-d-kills-antisymmetriser"],
  cites: ["jones1985", "jimbo1986"],
  tags: [
    "temperley-lieb",
    "anisotropy",
    "two-row-markov-trace",
    "one-dimensional",
    "spectral-regime",
  ],
});
