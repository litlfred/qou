import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Proved in Lean (bean qou-3dh8, fill-lean wave): full_pole_structure_mass_trace in QOU/MassTheory/MarkovTracePoleStructure.lean, for every Markov trace on the Hecke tower over a commutative ring (the trace is unique given z, markovTrace_unique). Item 1 is markovTrace_mem_zSpan and markovTrace_cleared_laurent; item 2 uses the Habiro ring defined there as compatible families in the product of Z[q]/((q;q)_k) (habiroRing, isUnit_toHabiro_X, toHabiro_injective, habiro_cyclotomic_expansion); item 3 is not_exists_markov_param_habiro via the ring map evalI to Z[i]. Axioms: propext, Classical.choice, Quot.sound. It had been restated as a conjecture by the result-completeness drain of 2026-12-11 because its lean.ref was the class HabiroCompletion, which assumed the expansion.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-3dh8. The lean.ref is the class HabiroCompletion, which assumes the cyclotomic expansion; items 1-3 are not formalised (item 3 is elementary, item 1 may be citable to jones1987). The prf: block is kept as a sketch. Dependent cor:habiro-expansion-atomic takes the integrality of the cleared trace as its premise.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "Resolved 2026-12-11 (bean qou-3dh8): this caveat described the class HabiroCompletion, whose truncation property every integer polynomial satisfies. It is no longer the lean.ref; the integrality of the cleared numerator $(q^2+1)^{n-1}\\mathrm{tr}_M(T_w)$, its cyclotomic expansion and the exclusion of the trace from the Habiro ring are now formalised (see the first status note). The class's sibling file full-pole-structure-mass-trace.lean is retired to fsh-guts (retired-blocks/mass-theory).",
    },
    { kind: "caveat", date: "2026-11-15", body: "The statement used to put tr_M(T_w) itself in the Habiro ring. That is false: tr_M(σ₁) = z = q³/(q²+1) and 1+q² vanishes at q = i. The Habiro expansion is of the cleared numerator (q²+1)^{n−1}·tr_M(T_w), which lies in ℤ[q^{±1}]. No number moves." },
    { kind: "note", date: "2026-12-11", body: "Lean: the formalisation (QOU/MassTheory/MarkovTracePoleStructure.lean) is over a commutative ring with the same $q$-data, with no archimedean specialisation; the earlier sibling file with a specialisation over $\\mathbb{R}$ is retired to fsh-guts." },
    { kind: "note", date: "2026-11-24", body: "Bean qou-f13w: re-pointed the Habiro-ring definition citation to `habiro2004cyclotomic` (Publ. RIMS 40(4), 1127-1146, 2004) alongside `habiro2008` (Invent. Math. 171, 1-81, 2008) and anchored `jones1987` in prose; the former alias key `habiro2004` was retired on 2026-12-29 (citation audit Q67); ring citations use `habiro2004cyclotomic`." },
  ],
  label: "prop:full-pole-structure-mass-trace",
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-geometry-and-mass:def:habiro-ring"],
  proofs: ["prf:full-pole-structure-mass-trace"],
  title:
    "Cyclotomic expansion of the cleared mass trace",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.full_pole_structure_mass_trace",
    validation: "not_checked",
  },
  cites: ["habiro2004cyclotomic", "habiro2008", "jones1987"],
  tags: [
    "habiro-ring",
    "cyclotomic-completion",
    "markov-trace",
    "root-of-unity",
    "mass",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/markov/markov_substrate_realizer.py",
    witness: [
      "computations/habiro/habiro-interpolate-cross-validation.witness.json",
      "computations/markov/markov-substrate-realization.witness.json",
      "computations/d-from-scratch.witness.json",
      "computations/proton-mass-codata-50dps.witness.json",
    ],
    status: "experimental",
  },
});
