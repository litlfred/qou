import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:folded-yukawa-shell-term",
  title: "Shell term of the folded-Yukawa well at the strand-pair bond range",
  lean: { ref: "qou:QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm" },
  tags: ["nuclear-binding", "shell-structure", "spin-orbit"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-5rnm: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
