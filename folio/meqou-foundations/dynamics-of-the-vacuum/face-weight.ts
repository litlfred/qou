import { definition } from "../../schema/builders";

export default definition({
  label: "def:face-weight",
  title: "Face weight on the clock",
  defines: ["face-weight", "on-the-clock"],
  tags: ["twist", "time", "face", "pre-transcription"],
  lean: { ref: "qou:QOU.Foundations.OneClock.OnClock", validation: "leanok" },
  uses: ["def:categorical-time", "prop:categorical-time-calculus", "def:rigid-monoidal-category"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card, 2027-01-02, relayed by the swarm manager, on \"The one-clock theorem and the light definition are ready for the book. Where should the clock condition go?\": \"Further assumption (Recommended)\". Audit docs/audits/2027-01-02-clock-condition-and-light-drafts.md. The last sentence on pairs is OnClock.pair in QOU/Foundations/OneClock.lean." },
  ],
});
