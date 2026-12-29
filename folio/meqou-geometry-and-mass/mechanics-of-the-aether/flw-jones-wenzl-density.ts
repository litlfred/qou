import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flw-jones-wenzl-density",
  title:
    "Irreducible Jones--Wenzl summand density of the root-of-unity braid representation",
  lean: {
    ref: "qou:QOU.PathTower.flw_jones_wenzl_density",
    validation: "leanok",
  },
  tracking: ["qou-flwd"],
  uses: ["prop:toffoli-hadamard-universality"],
  cites: ["freedman-larsen-wang2002", "freedman2003", "freedman-larsen-wang2002-universal"],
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
      date: "2026-12-23",
      body: "Lean (bean qou-flwd): QOU.PathTower.flw_jones_wenzl_density (QOU/Transcendental/InformationTheory/BraidDensity/Density.lean) proves all four items with no premise, so `provedIn` is removed; the result is due to Freedman, Larsen and Wang 2002, Thm. 0.1, and the simulation of circuits to Freedman, Kitaev, Larsen and Wang 2003, §2. The summands W_λ are defined by their path bases, since V^{⊗n} is not semisimple at a root of unity. Density holds for the image itself, not only up to scalars. The old item 3 gave the length O(N polylog(1/ε)) without saying what the constant depends on. It is now item 3 (one fixed summand, no dependence on the number of gates) and item 4 (constants that hold for every number of qubits, length C N (1 + log(N/ε))^d with N = mT).",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Split out of conj:quantum-computational-universality per owner approval (2026-12-16, Question 2 Option 1; completing 2026-12-15 Brief D restatement, issue #14952). Separates the proved external theorem of Freedman–Larsen–Wang 2002 Thm 0.1 (density on irreducible Temperley–Lieb / Jones–Wenzl summands W_λ, never on SU(2^n)) from the open QOU real-q_0 -> root-of-unity descent conjecture.",
    },
  ],
});
