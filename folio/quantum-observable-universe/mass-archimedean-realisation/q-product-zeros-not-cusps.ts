import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-product-zeros-not-cusps",
  title: "The zeros of $(x; q)_n$ are not cusp conditions",
  tags: ["q-pochhammer", "cusp", "ideal-tetrahedron", "dilogarithm"],
  uses: ["def:q-pochhammer-partial-product"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.QProductZerosNotCusps.not_tendsto_volume" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:shared-denominator-cusp-holonomy (zeros of (x;q)_n equivalent to cusp completeness) and items 1-2 of conj:algebraic-geometric-dilog-equivalence. Lean QOU/Transcendental/MassTheory/QProductZerosNotCusps.lean: no_condition_free_of_x (part 1), root_im_eq_zero (part 2), tendsto_inv_qDenom and not_tendsto_volume (part 3). The computations q_pochhammer_seed.py and snappy_cusp_seeding.py were made for the former conjecture and still name it. Literature: elementary; that the shape of a nondegenerate positively oriented ideal tetrahedron has positive imaginary part is standard (Thurston 1978, Neumann-Zagier 1985).",
    },
  ],
});
