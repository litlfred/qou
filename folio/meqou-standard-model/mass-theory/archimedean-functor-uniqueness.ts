import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:archimedean-functor-uniqueness",
  proofs: ["prf:archimedean-functor-uniqueness"],
  renamedFrom: ["prop:archimedean-functor-uniqueness", "conj:archimedean-functor-uniqueness"],
  title:
    "Uniqueness of the archimedean realization functor (Bloch-Suslin pentagon, conditional)",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: [
    "archimedean",
    "realization-functor",
    "uniqueness",
    "bloch-wigner",
    "pentagon-identity",
    "dilogarithm",
    "motivic",
    "kashaev",
    "alpha-em",
    "fine-structure-constant",
    "pre-archimedean",
    "conditional-class",
  ],
  uses: [
    "def:quantum-dilogarithm-volume",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:conj:cosimplicial-crossed-groupoid",
  ],
  cites: [
    "suslin1991",
    "bloch2000",
    "zagier1986",
    "kashaev1997",
    "murakami-murakami2001",
    "faddeev1994",
    "thurston1978",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.archimedean_functor_uniqueness_complex",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Owner's card (2026-12-25 18:05Z): the five-term relation is corrected to Suslin's orientation (the printed form failed for D), and the block is a proposition conditional on (C1). (C2) is the proved Lean instance `QOU.Archimedean.blochSuslinRigidity_blochD`. The Lean ref is now the complex theorem `archimedean_functor_uniqueness_complex`, which takes the three parts of (C1) as hypotheses; the real-only `archimedean_functor_uniqueness` is no longer referenced." },
    { kind: "status", date: "2026-12-22", body: "conj:dilogarithm-archimedean-limit is proved (thm:dilogarithm-archimedean-limit), so the reason given on 2026-12-01 for the demotion is gone. The block stays a conjecture: it still uses `conj:mass-endomorphism` and `conj:cosimplicial-crossed-groupoid` (C1), and the Lean uniqueness is over the reals only." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:dilogarithm-archimedean-limit` (owner: propagation runs both ways). The statement is conditional on it, and the Lean declaration takes `BlochSuslinUniqueness` but not the `ArchimedeanLimit` class, so it is not a §3b-cond conditional. Flip back when `conj:dilogarithm-archimedean-limit` is proved." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration archimedean_functor_uniqueness takes the Bloch--Suslin uniqueness as a class field and applies it to real functions on $\\mathbb{R}$; uniqueness on $\\mathbb{C} \\setminus \\{0, 1\\}$, and its derivation from (C1) and (C2), are not formalised.",
    },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): Hypothesis (C1) ended \"together with the archimedean limit\n   ([$(1{-}q)\\,\\log\\Phi_n(x; q) \\to \\mathrm{Li}_2(x)$ under $\\tau_{\\mathrm{arch}}$](#conj:dilogarithm-archimedean-limit)).\"; the same conjecture is already the block's opening conditional banner.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): > The upstream conjecture is axiomatised in Lean as the typeclass\n> [`QPochhammer.ArchimedeanLimit`](dilogarithm-archimedean-limit.lean);\n> the Bloch-Suslin pentagon-uniqueness theorem [`suslin1991`,\n> `bloch2000`] is similarly axiomatised as\n> [`QOU.Archimedean.BlochSuslinUniqueness`](archimedean-functor-uniqueness.lean).\n> The Lean theorem\n> [`QOU.Archimedean.archimedean_functor_uniqueness`](archimedean-functor-uniqueness.lean)\n> takes both classes as `[Instance]` hypotheses and is proved\n> **without `sorry`**; the uniqueness statement therefore qualifies as a\n> *rigorous conditional result* rather than an unproved\n> conjecture." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): together with the archimedean-limit class `QPochhammer.ArchimedeanLimit`" },
  ],
});
