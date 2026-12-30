import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-product-zeros-not-cusps",
  title: "The zeros of $(x; q)_n$ are not cusp conditions",
  tags: ["q-pochhammer", "cusp", "ideal-tetrahedron", "dilogarithm"],
  uses: ["def:q-pochhammer-partial-product"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.QProductZerosNotCusps.q_product_zeros_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Transcendental.MassTheory.QProductZerosNotCusps.q_product_zeros_every_item (QOU/Transcendental/MassTheory/QProductZerosEveryItem.lean); before, it named tendsto_zero_and_not_volume only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Replaces the former conj:shared-denominator-cusp-holonomy (zeros of (x;q)_n equivalent to cusp completeness) and items 1-2 of conj:algebraic-geometric-dilog-equivalence. Lean QOU/MassTheory/QProductZerosNotCusps.lean: no_condition_free_of_x (part 1), root_star_eq (part 2, for any involution that fixes q; here complex conjugation). QOU/Transcendental/MassTheory/QProductZerosNotCusps.lean: tendsto_zero_and_not_volume (part 3). The computations q_pochhammer_seed.py and snappy_cusp_seeding.py were made for the former conjecture and still name it. Literature: elementary; that the shape of a nondegenerate positively oriented ideal tetrahedron has positive imaginary part is standard (Thurston 1978, Neumann-Zagier 1985).",
    },
  ],
});
