import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:axiom-independence",
  title: "Independence of the QU axioms",
  uses: ["def:quantum-universe", "prop:categorical-time-calculus", "rem:haar-integral-hypotheses"],
  foreshadows: ["prop:strands-determine-aether", "prop:quantum-universe-exists", "prop:oq-su2-universal-frame"],
  cites: ["woronowicz1988"],
  tags: ["axiom-independence", "pedagogy"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Rewritten for the three axioms time, frame, Haar. The former text discussed temporal braiding (with Deligne's theorems on symmetric categories \\cite{deligne1990}, \\cite{deligne2002-categories-tensorielles}), the Frobenius-Hopf action (\\cite{woronowicz1989}) and symmetric Frobenius truncations, and is in the git history of this file." },
  ],
});
