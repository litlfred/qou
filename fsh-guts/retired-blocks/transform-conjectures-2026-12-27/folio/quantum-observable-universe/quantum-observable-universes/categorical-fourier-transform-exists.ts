import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-fourier-exists",
  title: "Existence of the categorical Fourier transform",
  uses: [
    "def:categorical-fourier",
    "prop:categorical-laplace-exists",
    "prop:categorical-coordinate-ring",
    "prop:categorical-laplace-dual",
    "prop:categorical-laplace-obstruction",
  ],
  tracking: ["qou-kdos"],
  tags: ["existence", "fourier", "peter-weyl", "conditional"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"[categorical-coordinate ring](#prop:categorical-coordinate-ring)\" replaced by \"coordinate ring\" (forward link to a later section; the ring is written out.)" },
  ],
});
