import { proposition } from "../../schema/builders";

/**
 * The A₂ root system emerges from the Hecke relations of H₃(q).
 *
 * This is the foundational result of the eightfold-way chapter:
 * the braid relation σ₁σ₂σ₁ = σ₂σ₁σ₂ encodes the A₂ Cartan matrix,
 * and the six roots at 120° angles emerge from the Weyl group S₃ acting
 * on the weight space.
 *
 * DERIVATION SOURCE: Purely from QOU's categorical axioms. The A₂
 * structure is a theorem of B₃ representation theory, not an imported
 * physics result.
 */
export default proposition({
  label: "prop:a2-from-three-strands",
  title: "The $A_2$ root system from the Hecke algebra $H_3(q)$",
  uses: [
    "def:braid-group",
    "rem:hecke-algebra-from-braiding",
  ],
  cites: ["humphreys1990"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): added a 'What is machine-checked' paragraph to the scope note naming exactly what `a2_from_three_strands` proves (matrix model of the relations, Cartan entries, roots as Cartan-norm-2 integer vectors, quantum Killing entries) and marking the cosine reading, the root angles and the $(I_3, Y)$ weight paragraph as standard Lie theory inputs (cite humphreys1990). Proof: Lean citations repointed from the WeylInvarianceQDeformation names to `a2_from_three_strands`, `hecke_braid_model`, `roots_A2`, `quantum_killing_A2`; step (3) now also gives the norm-2 characterisation the Lean proves." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs items 1, 3 and 4 in the block sibling: `QOU.Eightfold.A2.a2_from_three_strands` gives a $6 \\times 6$ model of the Hecke relation (in factored form) and the braid relation, with involutions at $q = q^{-1}$; the Cartan entries; the six roots as the integer vectors of Cartan norm $2$; and the quantum Killing entries $[2]_q$, $[-1]_q$, which return $2$, $-1$ at $q = 1$. The cosine reading of item 2 and the root angles are not formalised. The previous ref was the definition `cartanMatrix_A2`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): > ([Proposition](#prop:schur-weyl-eightfold), where the framework\n> supplies $\\dim V = 2$)" },
    { kind: "note", date: "2026-12-14", body: "The proved-by-computation list (matrix model, six roots, quantum Killing entries) is the machine-checked content; the Cartan matrix of item 2 is a definition in the Lean (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "The standard Lie theory inputs (root angles, weight lattice, weight diagrams of 3 and 8) are not formalised (moved from prose)." },
  ],
  // The ref bundles items 1, 3 and 4 and the Cartan entries of item 2 (block
  // sibling a2-from-three-strands.lean). The headline "H₃(q) has Coxeter type
  // A₂" holds by construction (see the .md scope note); the cosine reading and
  // the (I₃, Y) weight paragraph are cited, not formalised.
  lean: { ref: "qou:QOU.Eightfold.A2.a2_from_three_strands" },
});
