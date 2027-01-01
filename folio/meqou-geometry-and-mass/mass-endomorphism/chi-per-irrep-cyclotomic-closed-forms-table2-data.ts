import { table } from "../../schema/builders";
export default table({ label: "tbl:chi-per-irrep-cyclotomic-closed-forms-table2-data", title: "Equivalence of factored cyclotomic and expanded polynomial forms on $V_{(3)}, V_{(2,1)}, V_{(1,1,1)}$", uses: ["rem:chi-per-irrep-cyclotomic-closed-forms"], tags: ["extracted-table"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): | theorem | statement |\n|---|---|\n| `chi_V3_diff_polynomial_form` | $V_{(3)}$ factored $\\leftrightarrow$ polynomial form |\n| `chi_V21_diff_polynomial_form` | $V_{(2,1)}$ factored $\\leftrightarrow$ polynomial form |\n| `chi_V111_diff_polynomial_form` | $V_{(1,1,1)}$ factored $\\leftrightarrow$ polynomial form |\n| `chi_V111_eq_V3_div_q4` | conjugate-partition symmetry: $V_{(1,1,1)} = V_{(3)} / q^4$ |\n| `chi_V3_diff_at_one`, `chi_V21_diff_at_one`, `chi_V111_diff_at_one` | all vanish at $q = 1$ (isospin invariance) |\n| `chi_V3_diff_via_cyclotomic`, `chi_V21_diff_via_cyclotomic`, `chi_V111_diff_via_cyclotomic` | re-expression via $\\Phi_d(q)$ cyclotomic factors |\n" },
  ],
});
