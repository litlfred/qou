import { remark } from "../../schema/builders";

export default remark({
  label: "rem:f-bor-borromean-observable-normaliser",
  title: "Borromean observable: the normaliser as a Schur element, and why it is asserted",
  interprets: "def:f-bor-borromean-observable",
  uses: ["def:f-bor-borromean-observable"],
  lean: { ref: "qou:QOU.BraidKnot.BorromeanNormaliser.normaliser_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxe. Lean: BraidKnotOctonion/BorromeanNormaliser.lean, over every commutative ring in which q and [2]_q are invertible (the expansion: over every ring in which 2 is invertible, and over the rationals). The Schur elements are the only constants in the decomposition of the trace. The absolute value in F_Bor is the identity in the expansion because the Markov trace has constant term 1; over an ordered ring it is positive when the square of q - 1/q is at most 1." },
    { kind: "status", date: "2026-12-25", body: "Split from def:f-bor-borromean-observable (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
