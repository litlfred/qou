import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Lean gap closed after the 2026-12-26 re-review (r2): lean.ref now names stable_atom_decidable, which decides the LP form directly. LPDatum carries the normal-form coordinates x and the Markov Gram matrix G on the same finite basis; decideLPStable computes the coordinates of G x and tests their signs; decideLPStable_iff proves it returns true exactly when G x >= 0, over any linearly ordered commutative ring (no floor). lpOfWord/lpOfWord_congr wire in the computable Hecke normal form and show the verdict depends only on the Hecke element. Compiled; axioms propext, Classical.choice, Quot.sound. The older StabilityDatum.decideStable_iff stays in the file as library material for the earlier predicate." },
    { kind: "status", date: "2026-12-25", body: "Restated 2026-12-25 on Carl's tap (card cmsg_01CLiYvjTLE97k3bqmy2GDQMULqVNBNU8t6GtXtVCSD1vN, 'Yes, restate both') to match the LP form of def:stable-atom (PR 19411): the data are the normal-form coordinates and the Markov Gram matrix; the primitive operators, energies, confinement level, integrality and floor function are gone. Lean gap: StabilityDatum.decideStable_iff still decides the older data-driven predicate (change of basis to primitive operators, integrality at the confinement level); the new statement is the finite sign check on G x, which needs a fresh declaration." },
    { kind: "caveat", date: "2026-12-26", body: "The Lean declaration stable_atom_decidable proves that the computable procedure decideLPStable returns true exactly when G x >= 0, over a linearly ordered commutative ring (it runs under #eval over Z). The data (normal-form coordinates and Markov Gram matrix) enter as given elements of R: their computation from H_n(q), including the Diamond Lemma termination of the normal-form reduction (bergman1978, bokut2001), is not formalised (bean qou-ja3t). The stability predicate LPStable is def:stable-atom (LP form) expressed in these data; the def:stable-atom Lean carrier QOU.BraidKnot.StableAtom is still a Bool record and does not state it." },
  ],
  label: "prop:stable-atom-decidable",
  title: "Stability is decidable from the normal-form data at fixed q",
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.stable_atom_decidable",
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
