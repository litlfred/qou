import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Restated 2026-12-25 on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMULqVNBNU8t6GtXtVCSD1vN, 'Yes, restate both') to match the LP form of def:stable-atom (PR 19411): the data are the normal-form coordinates and the Markov Gram matrix; the primitive operators, energies, confinement level, integrality and floor function are gone. Lean gap: StabilityDatum.decideStable_iff still decides the older data-driven predicate (change of basis to primitive operators, integrality at the confinement level); the new statement is the finite sign check on G x, which needs a fresh declaration." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration StabilityDatum.decideStable_iff proves that the computable procedure decideStable returns true exactly on the stable data, over a linearly ordered commutative ring with a floor (it runs under #eval over Q). The data (normal-form coefficients, change of basis to the primitive operators, energies, Gram matrix) enter as given elements of R: their computation from H_n(q), including the Diamond Lemma termination of the normal-form reduction (bergman1978, bokut2001), is not formalised (bean qou-ja3t). The stability predicate is the statement's reading of def:stable-atom at the confinement level, expressed in these data; it is not the def:stable-atom Lean carrier." },
  ],
  label: "prop:stable-atom-decidable",
  title: "Stability is decidable from the normal-form data at fixed q",
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.StabilityDatum.decideStable_iff",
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
