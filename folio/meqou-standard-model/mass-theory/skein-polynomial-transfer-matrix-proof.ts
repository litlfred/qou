import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-polynomial-transfer-matrix",
  title: "Proof of the nuclear Skein polynomial as a transfer matrix product in $q$",
  uses: ["prop:skein-polynomial-transfer-matrix"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"**Lean.** The sibling `SkeinTransfer` proves these steps over any commutative ring: `chain_mul_crossing` and `chain_readout` (the chain is $a\\sigma + b$ with $(a,b)$ the row-vector readout, in any algebra with $\\sigma^2 = h\\sigma + 1$), `readout_scale` (scaling the matrices by $q$ scales the readout by $q^{k}$), `crossingEntries_deg2` (the scaled entries of the three crossing types have degree at most $2$), and `skein_transfer_matrix_product` (the product of the numerators has degree at most $(A-1)(A+3)$, and $\\sum_i k_i = \\binom{A}{2}$). The trace factorization itself is the [factorization theorem](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation). $\\square$\"" },
  ],
});
