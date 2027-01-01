import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-time",
  title: "Time in a balanced category",
  tags: ["category-theory", "braid", "twist", "time", "pre-transcription"],
  defines: ["categorical-clock", "meeting-time"],
  lean: {
    ref: "qou:MathlibExt.CategoricalTime.clock",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe"],
  cites: ["joyal1993", "turaev1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 06:03Z, option verbatim \"Add both, leave observation page\". Owner 05:56Z: \"so we need a DEFINTION formal of time in paper I think.\" and \"in a categorival way, pull back as far as posisible\". Placement directly after def:quantum-universe confirmed by the owner 06:05Z. The meeting time is `MathlibExt.CategoricalTime.meeting`. The weight loop q^H is not this clock (rem:frame-vs-framing)." },
  ],
});
