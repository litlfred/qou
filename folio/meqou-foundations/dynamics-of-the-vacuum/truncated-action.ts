import { definition } from "../../schema/builders";

export default definition({
  label: "def:truncated-action",
  defines: ["truncated-action"],
  title: "Truncated action on the jet tower",
  tags: ["action", "trace", "jet", "truncation"],
  uses: ["def:quantum-universe", "def:snake-identity"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Owner card 2026-12-18 16:28Z (\"Sequence S_J = tr(Φ on A≤J)\"): the vacuum form of the action is the jet-indexed sequence of truncated traces; the plan's claim that the action on A≤J is independent of J was false (prop:categorical-action-jet-sequence)." },
  ],
});
