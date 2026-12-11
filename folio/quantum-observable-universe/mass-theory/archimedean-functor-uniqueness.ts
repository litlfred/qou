import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:archimedean-functor-uniqueness",
  renamedFrom: ["prop:archimedean-functor-uniqueness"],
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
  foreshadows: ["conj:dilogarithm-archimedean-limit"],
  uses: [
    "def:quantum-dilogarithm-volume",
    "conj:dilogarithm-archimedean-limit",
    "conj:mass-endomorphism",
    "prop:cosimplicial-crossed-groupoid",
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
    ref: "qou:QOU.Archimedean.archimedean_functor_uniqueness_blochD",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "lean.ref repointed from the real-slice `archimedean_functor_uniqueness` (degenerate: `blochSuslinUniqueness_iff` shows its hypothesis forces $D = 0$) to `archimedean_functor_uniqueness_blochD`, the statement on $\\mathbb{C} \\setminus \\{0,1\\}$ with Suslin's five-term relation and the Bloch-Wigner symmetries. (C2) is discharged there by the proved instance `blochSuslinRigidity_blochD`; `archimedean_functor_eq_blochD` adds the normalisation step $c = 1$. The archimedean-limit conjecture remains the open input, so the block stays a conjecture. The 2026-11-29 caveat below describes the old ref." },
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
