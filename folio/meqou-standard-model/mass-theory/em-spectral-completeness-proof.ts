import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-spectral-completeness",
  title: "Proof of Two-strand spectral completeness over a commutative ring $R$",
  uses: ["thm:em-spectral-completeness"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"In Lean the hypothesis is the structure `TwoStrand` (basis $\\{1, c\\}$, the Hecke relation, an inverse $d$ of $\\lambda_+ - \\lambda_-$), and `em_spectral_completeness_two_strand` proves items 1–4 over any integral domain; `half_power_bezout` produces $d$ from the unit $q - q^{-1}$, and `qint_three_add_one` and `trace_singlet_iff` give the $q$-integer identity of item 4.\"" },
  ],
});
