import { proof } from "../../schema/builders";

export default proof({
  label: "prf:centre-cocentre-descent",
  title: "Proof of the centre–cocentre splitting",
  uses: ["thm:centre-cocentre-descent", "meqou-foundations:prop:hecke-semisimple-criterion"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean.** The sibling file proves items 1–5 over a generic commutative ring (`decomp`, `decomp_unique`, `desc_idem`, `desc_mul_central`, `trace_eq_trace_desc`, `desc_map_auto`, `desc_map_anti`, `refl_involutive`), the single-matrix and finite-matrix-product centre–cocentre splittings of item 6 (`centreSub_matrix_eq_span_one`, `commSpan_matrix_eq_ker_trace`, `isCompl_matrix_fin`, `desc_matrix_fin_eq`, `isCompl_pi_matrix`, `desc_pi_matrix_eq`), and for item 7 the retraction step and the matrix relations and non-commutation. The step \"the relations define a map out of $H_3(q)$\" and the Dipper–James / Geck–Pfeiffer $H_n(q)$ Wedderburn identification remain cited. $\\blacksquare$" },
  ],
});
