import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-discrete-sunset",
  title: "The exact discrete sunset on the Bring map graph",
  lean: { ref: "qou:QOU.Brings.DiscreteSunset.discrete_sunset_statement" },
  uses: ["prop:bring-spectral-sunset-selection", "prop:bring-reflection-parity"],
  tags: ["brings-surface", "harmonics", "representation-theory", "two-loop", "selection-rule", "graph-laplacian"],
  proofs: ["prf:bring-discrete-sunset"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Supporting module (owner ruling 2026-12-11, \"Formalise now\"; not the lean.ref): `QOU/BringsSurface/BringDiscreteSunsetBlock.lean`, `discrete_sunset_block`, the conjunction of parts (i)–(vi), sorry-free, by `decide +kernel` on the integer matrices plus a short polynomial argument. The lean.ref bundle `discrete_sunset_statement` proves the statement as it stands, including (iii) through `allowed_nonzero_except`; this module proves (iii) independently (`allowed_triples_nonzero`: $26$ allowed unordered nontrivial triples, $25$ with nonzero partial sunset, the only zero being $\\mathrm{std}^+\\otimes\\mathrm{std}^+\\otimes[3,2]^+$). It proves additionally that the sunset and the bubble are not polynomials in the Laplacian (`sunset_not_polynomial_in_laplacian`, `bubble_not_polynomial_in_laplacian`: any $p(\\Delta)$ is the scalar $p(2)$ on both $[3,2]^+$ and $[3,1,1]^-$, the two kernels are not), with `sunset_equivariant` for their invariance; (v) could state this (2026-12-11 merge review: offered to the owner). Not formalised: the dimension counts $7$ (commutant) and $6$ (span of the powers of $\\Delta$) quoted as explanation in the proof of (v).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain: every item is now in Lean. `QOU/BringsSurface/BringDiscreteSunsetOperators.lean` adds the one missing piece, the non-vanishing of the other allowed triples (`allowed_nonzero_except`; 26 unordered allowed triples, `allowed_unordered_count`), and the bundle `discrete_sunset_statement`, which lean.ref now names; (v) and (vi) come from `BringFosterSunsetOperator.lean`. The commutant-dimension sentence of (v) is an explanation and moved to the proof, which now also explains (iii), (v) and (vi).",
    },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "Parts (v) and (vi): Lean, sorry-free, by `decide +kernel`: `QOU/BringsSurface/BringFosterSunsetOperator.lean` (`sunset_on_types`, `bubble_on_types`, `sunset_splits_two`, `bubble_splits_two`, `foster_edge`, `foster_sum`, `kirchhoff_index`). Exact values from the graph-theory critique of 2026-11-29. Graph facts only: this graph has first Betti number 31, so it is not a reduction graph of Bring's curve, and no Arakelov or mass statement follows.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`, owner card 2026-11-28 (\"Both\"). Lean, sorry-free, by `decide +kernel` on integer matrices: `QOU/BringsSurface/BringDiscreteSunset.lean`. Probe: `computations/probes/bring_discrete_sunset_probe.py`. This is the combinatorial Laplacian of the 1-skeleton of the map, not the hyperbolic Laplacian; it is a finite model of the selection rule, and its numbers are not eigenvalues of the surface.",
    },
  ],
});
