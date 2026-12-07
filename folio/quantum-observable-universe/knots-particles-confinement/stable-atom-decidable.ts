import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Steps 2-4 backed by real Lean (owner ruling 2026-12-07: keep the statement, fund decidability with content). Lean ref repointed to StabilityDatum.decideStable_iff in stable-atom-decidable.lean, which supersedes the two caveats below: decideStable is a computable Bool-valued procedure (it runs under #eval over Q), built from the normal-form coefficient vector and the computed confinement level, with decideStable_iff: decideStable D = true iff Stable D, and the constructive instance decidablePredStable. The confinement level is computed and proved least (isLeast_levelValue) and at most the number of distinct positive energies (levelValue_le_card), so the finiteness that prop:confinement-level-exists leaves as a hypothesis is proved here in these coordinates. Explicit hypothesis: R is a linearly ordered commutative ring with a floor. Still pending, bean qou-ja3t narrowed to it: step 1 (computing the normal-form coefficients in Lean; cited bergman1978, bokut2001) and the computation of the primitive-basis change, energies and Gram matrix from H_n(q), which enter the procedure as data. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "caveat", date: "2026-12-07", body: "Lean backing gap, bean qou-ja3t: the decidability (computability) of stability is not formalised; in classical Lean a Decidable instance alone would not carry the content. Open: an owner decision to formalise, cite or re-kind." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `StableAtom.decidable` proves only that the structure `StableAtom R` is inhabited, by a witness with feasibility set to false; the decidability of stability at fixed generic $q$ is not formalised." },
  ],
  label: "prop:stable-atom-decidable",
  title: "Stability is decidable for any (Z, N) at fixed q",
  lean: { ref: "qou:QOU.BraidKnot.StableAtomDecidable.StabilityDatum.decideStable_iff",
    validation: "not_checked",
  },
  uses: [
    // The predicate whose decidability is claimed; without it the statement
    // has no subject.
    "def:stable-atom",
  ],
  tags: ["decidability", "stability", "ilp", "atom"],
});
