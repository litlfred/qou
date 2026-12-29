import { remark } from "../../schema/builders";

export default remark({
  label: "rem:calculus-dictionary",
  title: "Ordinary calculus as a transcription",
  interprets: "def:quantum-universe",
  uses: ["def:quantum-universe", "def:quantum-universe-model", "prop:haar-integral-facts", "def:time-difference", "prop:time-difference-by-parts"],
  tags: ["calculus", "haar-integral", "time-operator", "pedagogy"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Requested by the owner 2026-12-29 10:20:14Z: \"I want to keep ∫ab, notation.... I want to show how current calculus teaching is really just the categoical stuff after transcription...\". Lean for the difference rules: MathlibExt.TimeDifference (pairing_invariant, timeDiff_adjoint, step_by_parts)." },
  ],
});
