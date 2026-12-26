import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-unique-character",
  title: "On the colour-singlet channel every braid word acts by the sign character, and the unrestricted Markov trace is not a character",
  lean: { ref: "qou:QOU.StandardModel.ColourSingletUniqueCharacter.colourFactor_unique" },
  uses: ["def:labelled-mass-trace", "def:flavoured-quantum-observable-universe"],
  cites: ["doplicher-roberts1989"],
  tags: ["colour", "colour-singlet", "hecke", "markov-trace"],
  proofs: ["prf:colour-singlet-unique-character"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourSingletUniqueCharacter (held reduction (a), N30 into N34). Commutative ring R, R-algebra A; NoZeroDivisors and torsion-freeness are named hypotheses where used. That the colour factor is multiplicative remains a premise. Sorry-free, no measured value." },
  ],
});
