import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-spectral-sunset-selection",
  title: "Selection rule for the typed spectral sunset on Bring's surface",
  lean: { ref: "qou:QOU.Brings.SchurSelection.spectral_sunset_selection_full" },
  uses: ["prop:bring-harmonic-types", "prop:bring-reflection-parity"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "two-loop", "selection-rule"],
  proofs: ["prf:bring-spectral-sunset-selection"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Hypothesis (S) weakened (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md): (S) no longer assumes the selection rule; it asks that $S_5 \\times \\langle c\\rangle$ act on functions by algebra automorphisms preserving the integral, with the typed pieces of the cut stable and carrying characters $m\\,\\chi_{\\rho^\\pm}$. The selection rule is now a conclusion, for weights and triple products in an integral domain of characteristic $0$; the regrouping given the rule still holds over any commutative ring. lean.ref moves to the new sibling bundle `QOU.Brings.SchurSelection.spectral_sunset_selection_full`: `spectral_sunset_statement` (any commutative ring, rule as hypothesis, counts) ∧, for every `SchurTypedCut`, `SchurTypedCut.selection` (the rule, by averaging: an idempotent of trace zero over a characteristic-zero domain is zero) and `schur_sunset_by_type`. Exactly what the Lean takes as input: the field `forbidden` of `SchurTypedCut`, that on every forbidden typed triple the character average of the three typed representations vanishes or one group element acts on them by signs with product $-1$. The one-line character computation from \"$m\\,\\chi_{\\rho^\\pm}$\" to that vanishing (summing over $\\epsilon \\in \\{1, c\\}$ gives $N$ or $0$) is in the proof, not in Lean. Cited, not formalised: that the isometries act on $L^2(\\mathcal{B})$ this way (Mathlib has no Riemannian surface). rem:bring-sunset-selection-schur updated: it no longer says neither step is formalised." },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Supporting module (owner ruling 2026-12-11, \"Formalise now\"; not the lean.ref): `QOU/BringsSurface/BringSchurSelection.lean`, sorry-free, standard axioms. The lean.ref `spectral_sunset_statement` proves the statement as it stands, with (S) a hypothesis. This module proves additionally the abstract form of the Schur argument of `rem:bring-sunset-selection-schur`: `trilinear_eq_zero_of_invariants_bot` (an invariant trilinear form vanishes when the triple tensor product has no invariants, by averaging over the group), `finrank_invariants_tprod` (that dimension is the character average $|G|^{-1}\\sum_g \\chi_a\\chi_b\\chi_c$, i.e. $N$), `trilinear_eq_zero_of_parity` (odd total parity) and `integral_selection` for $\\int u v w$ on any commutative algebra of functions with a group of algebra automorphisms preserving $\\int$. `SchurTypedCut` takes the triple products to be the integrals $\\int\\varphi_a\\varphi_b\\varphi_c$ and derives (S) (`SchurTypedCut.selection`); `schur_sunset_by_type` is the sunset regrouping on that structure. Its remaining input, the field `forbidden`, records that $S_5\\times C_2$ acts on $L^2(\\mathcal{B})$ preserving the measure with the typed eigenspaces carrying the characters $m\\,\\chi_\\rho$ (cited; Mathlib has no Riemannian surface $\\mathcal{B}$). So (S) could be replaced by that weaker, representation-theoretic hypothesis, and the remark's sentence that neither step is formalised is out of date (2026-12-11 merge review: offered to the owner). Bean `qou-u81q` context; gap bean `qou-vyjx`. The older `TypedCut` and `sunset_by_type` are kept.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3): the selection rule, which the Lean takes as the field `TypedCut.selection`, is now the stated hypothesis (S); its justification (isometry invariance and Schur's lemma) moves to `rem:bring-sunset-selection-schur`. lean.ref names the bundle `spectral_sunset_statement` (`QOU/Core/BringSpectralSunsetStatement.lean`): under (S), the allowed-only sum, the vanishing forbidden partials and the counts. Formalising (S) is tracked by bean `qou-kmno`.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`. This is the hyperbolic counterpart of the flat-torus sunset in `docs/audits/2026-11-28-alpha-em-two-loop-measure-bring.md` (PR #9860), taken here at the coordinator's request after that thread closed. Lean, sorry-free, standard axioms only: `QOU/BringsSurface/BringTripleSelection.lean` (the table $N$) and `QOU/Transcendental/BringsSurface/BringSpectralSunset.lean` (the cut sunset over opaque labels, with ring-valued weights). The vanishing of $C_{abc}$ on forbidden triples (invariance of the integral and Schur's lemma) is cited and is a structure field, not proved. No closed form is claimed, and no eigenvalue is used.",
    },
  ],
});
