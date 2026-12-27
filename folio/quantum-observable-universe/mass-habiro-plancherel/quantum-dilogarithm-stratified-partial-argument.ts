import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-dilogarithm-stratified-partial-argument",
  interprets: "conj:quantum-dilogarithm-stratified",
  title: "Partial argument for the stratified quantum dilogarithm",
  authorNotes: [
    {
      kind: "refined-framing",
      body: "Open point in Step 4: it pairs a central φ_q^{(k)} against a general T_w ∈ A, so \"T_w has zero projection on Z^{(k)}\" must be read on the Wedderburn blocks of T_w (for e_λ central, τ(e_λ a) = τ(e_λ a e_λ)); the block does not state this reading. The diagonal orthogonality of Step 1 is checked exactly in Q(q) at n = 3 by `centre_frobenius_pairing_is_diagonal_probe.py`.",
      date: "2026-12-07",
    },
  ],
  uses: ["prop:curvature-rank-no-gb-stratification", 
    "conj:quantum-dilogarithm-stratified",
    "prop:transient-trace-not-dilogarithm",
    "prop:categorical-mass-markov",
  ],
  tags: [
    "quantum-dilogarithm",
    "brane-tower",
    "centre-stratification",
  ],
});
