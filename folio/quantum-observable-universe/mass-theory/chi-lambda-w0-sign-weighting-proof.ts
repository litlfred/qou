import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chi-lambda-w0-sign-weighting",
  title: "Proof of Long-element $\\chi_\\lambda(w_0)$ sign-character weighting of the $c_k$ chain at $H_3$",
  uses: ["prop:chi-lambda-w0-sign-weighting"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean: the $(1,1,1)$ character relation is `chi_V111_eq_V3_div_q4` (mass-endomorphism, `rem:chi-per-irrep-cyclotomic-closed-forms`)." },
  ],
});
