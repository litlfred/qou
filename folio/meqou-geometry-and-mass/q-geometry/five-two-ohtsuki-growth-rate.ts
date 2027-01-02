import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:five-two-ohtsuki-growth-rate",
  title:
    "Growth rate of a sequence with an Ohtsuki-type asymptotic expansion, given a three-tetrahedron triangulation",
  tags: ["kashaev-invariant", "volume-conjecture", "five-two", "conditional", "ohtsuki"],
  lean: {
    ref: "qou:QOU.Archimedean.FiveTwoOhtsukiBridge.volume_conjecture_five_two_cLiTwoExt",
    validation: "leanok",
  },
  uses: ["prop:five-two-volume-constant", "thm:five-two-complement"],
  cites: ["ohtsuki2016", "kashaev1997", "murakami-murakami2001", "thurston1978"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"cited \\cite{ohtsuki2016} and carried in Lean as the class `OhtsukiAsymptotic`, whose instance is pending;\"" },
  ],
});
