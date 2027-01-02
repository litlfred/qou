import { definition } from "../../schema/builders";

export default definition({
  label: "def:observation",
  title: "Intention and observation",
  tags: ["category-theory", "ribbon", "trace", "observation", "intention", "pre-transcription"],
  defines: ["observation", "intention"],
  lean: {
    ref: "qou:MathlibExt.CategoricalObservation.observe",
    validation: "not_checked",
  },
  uses: ["def:categorical-interaction", "def:categorical-time", "def:categorical-trace"],
  cites: ["turaev1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 17:00Z, option verbatim \"Yes, open the draft\". Owner 16:47Z: \"see previous discussion we had on observation/intent w/ cup/cap... need to update paper to match\"; 16:58Z: \"intention diagram need three horizonal rows... Obsectaion, \\Phi wrapping, then intention. single main operator in each\". The pair (w_p, δq_p) that carried this label is now def:probe-increment. Lean: observe_eq_three_rows is the three-row form. Not derived here: that the flow of a pair comes from the twisted Dirac operator." },
  ],
});
