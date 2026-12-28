import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-interaction",
  title: "Interaction of a particle with a probe",
  tags: ["category-theory", "ribbon", "trace", "interaction", "pre-transcription"],
  defines: ["categorical-interaction"],
  lean: {
    ref: "qou:MathlibExt.CategoricalTime.interaction",
    validation: "not_checked",
  },
  uses: ["def:categorical-time", "def:categorical-trace"],
  cites: ["turaev1994", "joyal1993"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 06:03Z, option verbatim \"Add both, leave observation page\". Owner 05:58Z: \"can we know use time operator in formal cap/cup DEFINTION of particle/elecrtioncal network interaction. do it pre-transcription\". The probe strand is closed on itself; joining the probe to its dual is item 5 of prop:categorical-interaction-calculus. def:observation now cuts this interaction between its cup and its cap (owner card 2026-12-28 17:00Z). Placement confirmed by the owner 06:05Z." },
  ],
});
