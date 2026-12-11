import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:archimedean-functor-uniqueness",
  renamedFrom: ["conj:archimedean-functor-uniqueness"],
  proofs: ["prf:archimedean-functor-uniqueness"],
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
    "conditional",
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
    ref: "qou:QOU.Archimedean.archimedean_functor_eq_blochD",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Kind changed conjecture -> proposition, conditional on the archimedean-limit hypothesis (L), which the statement now names as a hypothesis (owner card 2026-12-11, \"Apply all\"). The five-term display uses Suslin's orientation, as in the Lean `SuslinFiveTerm`; (C2) is recorded as the Bloch-Suslin rigidity theorem, proved in Lean for the full-plane Bloch-Wigner function (`blochSuslinRigidity_blochD`), not as an assumption. Lean: `archimedean_functor_uniqueness_blochD` (uniqueness up to a real scalar from (C1)) and `archimedean_functor_eq_blochD` (the normalisation at $z = i$, which (L) supplies, fixes the scalar to 1)." },
  ],

});
