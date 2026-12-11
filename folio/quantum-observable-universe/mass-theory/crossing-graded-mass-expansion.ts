import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:crossing-graded-mass-expansion",
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding stored the expansion as a class field over free data (the GS masses are undefined), so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-31mb." },
  ],
  tracking: ["qou-31mb"],
  title:
    "Crossing-graded expansion of the categorical mass endomorphism",
  tags: [
    "tier:S",
    "crossing-expansion",
    "skein",
    "quantum-dilogarithm",
    "perturbative",
    "groebner-shirshov",
    "mass-endomorphism",
  ],
  uses: [
    "def:crossing-energy",
    "prop:descartes-elliptic-curve",
  ],
  cites: ["thurston1978"],
});
