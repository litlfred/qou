import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:habiro-expansion-atomic",
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restated as the cleared polynomial (owner card, group B statement fixes): the expansion is claimed for p(u) = u^e D(u) tr_M(beta) in Z[u], with depth bound M(M+1)/2 <= deg p; the earlier claims about Vol_alg of a confined atom, about N tracking the valence nucleons, and the magic-shell paragraph were removed. The Lean habiro_expansion_atomic now matches the restated statement (unique terminating expansion of any p in Z[X], support bound M with M(M-1) <= 2 deg p, M counting terms); it does not formalise Step 1 (that the cleared trace lies in Z[u])." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration habiro_expansion_atomic proves that every p ∈ ℤ[X] has a unique terminating Habiro expansion with M(M − 1) ≤ 2 deg p; that Vol_alg(𝔥) of a confined atom is such a polynomial, and the relation between N and the number of valence nucleons, are not formalised." },
  ],
  title: "Atomic-braid Habiro expansion: integrality and termination",
  uses: ["prop:full-pole-structure-mass-trace"],
  tags: [
    "habiro-ring",
    "cyclotomic-expansion",
    "markov-trace",
    "atomic-braid",
    "integrality",
    "termination",
  ],
  cites: ["habiro2002", "kassel1995", "jones1987", "garoufalidis-kashaev-descendants2023"],
  lean: {
    ref: "qou:QOU.BraidKnot.habiro_expansion_atomic",
    validation: "not_checked",
  },
  computation: {
    engine: "sympy",
    script: "computations/probes/habiro_expansion_atomic_probe.py",
    witness: "computations/probes/habiro-expansion-atomic-probe.witness.json",
    status: "verified",
  },
});
