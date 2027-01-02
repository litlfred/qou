import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:e-infinity-page-identifications",
  label: "rem:gram-matrix-spectral-connection",
  title:
    "Gram matrix of Markov pairing $\\leftrightarrow$ Frobenius co-Casimir / $E_\\infty$ pairing",
  tags: [
    "gram-matrix",
    "frobenius",
    "co-casimir",
    "markov-pairing",
    "spectral-sequence",
  ],
  uses: [
    "conj:e-infinity-page-identifications",
    "meqou-foundations:prop:q-laplacian-spectral-tower",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-03", body: "Moved from the prose by the old-language sweep (#11104): the value $\\tau(\\sigma_0\\sigma_1\\sigma_0) = hz^2 + z$ was formerly stated as $z^3$; since corrected." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): > ([`TemperleyLiebTower.traceRadical_two_sided`](../../quantum-observable-universe/lean/QOU/QBeta/TemperleyLiebTower.lean)),\n\n> Proved in\n> [`MarkovGramDegenerate.lean`](../../quantum-observable-universe/lean/QOU/QBeta/MarkovGramDegenerate.lean):\n> `block_mem_radical` `$\\to$` `gram_det_eq_zero_of_radical_combination` for the\n> vanishing, `pairing_descends` and `mem_radical_of_pairing_zero` for the\n> descent." },
  ],
});
