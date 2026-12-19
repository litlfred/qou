import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flw-jones-wenzl-density",
  title:
    "Irreducible Jones--Wenzl summand density of the root-of-unity braid representation",
  provedIn: {
    cite: "freedman-larsen-wang2002",
    locator: "Thm. 0.1 (circuit compilation bound in freedman2003, §2)",
  },
  tracking: ["qou-91qi"],
  uses: ["prop:toffoli-hadamard-universality"],
  cites: ["freedman-larsen-wang2002", "freedman2003"],
  tags: [
    "quantum-universality",
    "root-of-unity",
    "jones-wenzl",
    "temperley-lieb",
    "braid-group",
    "FKLW",
    "classical",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Split out of conj:quantum-computational-universality per owner approval (2026-12-16, Question 2 Option 1; completing 2026-12-15 Brief D restatement, issue #14952). Separates the proved external theorem of Freedman–Larsen–Wang 2002 Thm 0.1 (density on irreducible Temperley–Lieb / Jones–Wenzl summands W_λ, never on SU(2^n)) from the open QOU real-q_0 -> root-of-unity descent conjecture. Lean formalisation tracked in bean qou-91qi.",
    },
  ],
});
