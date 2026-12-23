import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flw-jones-wenzl-density",
  title:
    "Irreducible Jones--Wenzl summand density of the root-of-unity braid representation",
  provedIn: {
    cite: "freedman-larsen-wang2002",
    locator: "Thm. 0.1 (circuit compilation bound in freedman2003, §2)",
  },
  lean: {
    ref: "qou:QOU.FLWJonesWenzlDensity.not_braidDense_two_strands",
    validation: "not_checked",
  },
  tracking: ["qou-pddf"],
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
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean: QOU/InformationTheory/FLWJonesWenzlDensity.lean proves the commutant obstruction behind item 1 for two strands (B_2 is commutative, so its image is never dense in a subgroup with two non-commuting elements, such as SU(4)) and states item 2 as the named premise BraidDense. Item 2 (Freedman-Larsen-Wang Thm 0.1) stays cited: the unitary Jones representation at roots of unity and its Jones-Wenzl summands are not built in Lean. Tracking moved from qou-91qi (a completed citation task) to qou-pddf (formalising citation-justified results).",
    },
  ],
});
