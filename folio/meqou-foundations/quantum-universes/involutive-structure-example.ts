import { example } from "../../schema/builders";

export default example({
  label: "ex:involutive-structure-example",
  lean: { ref: "qou:QOU.BraidKnot.AntipodeTwistDagger.dagger_every_item" },
  title: "The antipode as an involutive structure",
  interprets: "def:involutive-structure",
  uses: ["def:involutive-structure"],
  tags: ["category-theory", "involutive"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxh. Lean: BraidKnotOctonion/AntipodeTwistDagger.lean, in every balanced braided category, for every functional in place of the integral." },
  ],
});
