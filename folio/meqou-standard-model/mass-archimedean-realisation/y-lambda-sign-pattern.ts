import { remark } from "../../schema/builders";

export default remark({
  label: "rem:y-lambda-sign-pattern",
  title:
    "Non-negativity and radical vanishing of Jones--Markov block weights $y_\\lambda$",
  interprets: "meqou-geometry-and-mass:prop:hecke-stratum-ideal-markov-values",
  uses: [
    "meqou-geometry-and-mass:prop:hecke-stratum-ideal-markov-values",
    "meqou-geometry-and-mass:prop:hecke-h3-explicit-stratum-prefactors",
  ],
  tags: [
    "jones-markov",
    "y-lambda",
    "positivity",
    "sign-pattern",
    "lp-feasibility",
    "structural-observation",
    "alternating-block",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3):  identically for $\\ell(\\lambda) \\geq 3$ ([`TemperleyLiebTower.lean`](../../quantum-observable-universe/lean/QOU/QBeta/TemperleyLiebTower.lean))." },
  ],
});
