import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-jet-prolongation",
  title: "Proof of Jet object splitting and the failure of Hopf inheritance",
  uses: ["prop:categorical-jet-prolongation", "lem:jet-prolongation-categorical-jet", "prop:jet-prolongation"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-jet-prolongation-proof-0.svg", blockIndex: 0, hash: "605ca76cd908" },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "The group-like case is `groupLike_mem_sq_of_sections` with `laurent_tmul_sub_not_mem_sq`; its integral is `laurentIntegral`, with `laurent_integral_one` and the two invariance lemmas." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.LiftingDescent.jet_polynomial_no_bialgebra` proves this without `sorry`: `eq_zero_of_primitive_sq_eq_zero` is the characteristic-zero step, `primitive_mem_sq_of_sections` produces the primitive square-zero element from the two compatible sections, and `X_tmul_sub_not_mem_sq` is the derivative argument." },
  ],
});
