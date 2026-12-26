import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Restated 2026-12-25 on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMULqVNBNU8t6GtXtVCSD1vN, 'Yes, restate both') to match the LP form of def:stable-atom (PR 19411): the data are the normal-form coordinates and the Markov Gram matrix; the primitive operators, energies, confinement level, integrality and floor function are gone. Lean: decideStableLPWord_iff decides the restated condition: for a braid word, the computable Hecke normal form gives x, and the check returns true exactly when G x >= 0 coordinatewise (decideStableLP_iff); words equal in H_{n+1}(q) get the same verdict (decideStableLPWord_congr). G is an input, as in the statement. StabilityDatum.decideStable_iff, which decides the older predicate, stays in the file." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration StabilityDatum.decideStable_iff proves that the computable procedure decideStable returns true exactly on the stable data, over a linearly ordered commutative ring with a floor (it runs under #eval over Q). The data (normal-form coefficients, change of basis to the primitive operators, energies, Gram matrix) enter as given elements of R: the computation of the normal-form coefficients from H_n(q) is now formalised (updated 2026-12-26): QOU.Core.HeckeNormalForm computes the normal form, and QOU.Core.HeckeNormalFormBasis.bijective and nf_eq_iff prove the T_u a basis of H_{n+1}(q), so two braid words are equal there iff their normal forms agree (a module-action proof, not the Diamond Lemma route of bergman1978, bokut2001). The change of basis to the primitive operators and the energies of the older predicate are still given inputs (bean qou-ja3t). The stability predicate is the statement's reading of def:stable-atom at the confinement level, expressed in these data; it is not the def:stable-atom Lean carrier." },
  ],
  label: "prop:stable-atom-decidable",
  title: "Stability is decidable from the normal-form data at fixed q",
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.decideStableLPWord_iff",
    validation: "not_checked",
  },
  uses: [
    // The predicate whose decidability is claimed; without it the statement
    // has no subject.
    "def:stable-atom",
    "def:hecke-normal-form",
  ],
  cites: ["bergman1978", "bokut2001"],
  tags: ["decidability", "stability", "ilp", "atom"],
});
