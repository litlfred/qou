import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lex-order-is-one-orientation-bit",
  title: "The lex part of a degree-lex order is one parity bit, two anticommuting Clifford letters in order are a complex structure, and Dirac chirality is fixed only relative to the choice of square root of minus one",
  lean: { ref: "qou:QOU.StandardModel.OneOrderingSignBits.gamma_reorder_conj" },
  uses: ["prop:quaternion-conjugation-orientation"],
  tags: ["sign-bits", "clifford-algebra", "chirality", "orientation"],
  proofs: ["prf:lex-order-is-one-orientation-bit"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster M part 3). Covers OneOrderingSignBits. Any commutative ring for part 1, any ring for the rest. Sorry-free, no measured value." },
  ],
});
