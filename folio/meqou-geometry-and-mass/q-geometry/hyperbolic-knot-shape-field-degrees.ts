import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hyperbolic-knot-shape-field-degrees",
  lean: { ref: "qou:QOU.BraidKnot.ShapeFieldDegrees.shape_field_degrees_every_item" },
  title: "Shape fields of $4_1$, $5_2$, $6_1$, $7_2$: minimal polynomials, discriminants and degrees",
  interprets: "prop:hyperbolic-knot-shape-fields",
  uses: ["prop:hyperbolic-knot-shape-fields"],
  tags: ["shape-field", "invariant-trace-field", "hyperbolic-knots"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Second reading: the last item states both cusp equations of 7_2 as well as the edge equations." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Lean: BraidKnotOctonion/ShapeFieldDegrees.lean and MathlibExt/IrreducibleDiscriminant.lean. The discriminants are computed as norms of P'(theta); each is squarefree, so it is also the discriminant of the number field." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"Nothing forces the degree below the number of simplices, and a formalisation sized to the tetrahedron count will be wrong for it.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:hyperbolic-knot-shape-fields by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4). The Lean Backing.HyperbolicKnotShapeFields.hyperbolic_knot_shape_fields proves the edge equations at every root of each tabulated polynomial and the 4_1 cusp equations; (Superseded 2026-12-28: the irreducibility, the discriminants and the degree remark are now proved.) Irreducibility over Q (the minimal-polynomial reading, argued here modulo small primes), the discriminants and the degree remark are not formalised.",
    },
  ],
});
