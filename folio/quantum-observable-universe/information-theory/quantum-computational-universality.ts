import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE; VACUOUS-LEAN.** Lean: four `opaque` Props, so it says nothing. Part 2 as written is false: ρ_{q_k}(B_n) cannot be dense in SU(2^n) on V^{⊗n}, since the image commutes with U_q(sl₂); already for n = 2 the image of B₂ ≅ ℤ is abelian, and the closure of an abelian subgroup is abelian, while SU(4) is not. Freedman–Larsen–Wang density is on the irreducible TL/Jones summands. Part 1's \"minimal level k grows like c²\" is unsupported and contradicted by small knots whose Jones polynomial is nonzero at q = e^{2πi/5} (k = 3). Parts 3–4 are not precise. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:quantum-computational-universality",
  title:
    "Quantum computational universality via descent to roots of unity",
  tags: [
    "tier:S",
    "computation",
    "universality",
    "descent",
    "root-of-unity",
    "FKLW",
    "toffoli",
    "hecke-algebra",
    "path-integral",
  ],
  lean: {
    ref: "qou:QOU.InformationTheory.QuantumComputationalUniversality",
    validation: "not_checked",
  },
  uses: [
    "prop:reeb-turing-completeness-classical",
    "rem:toffoli-q-and",
    "rem:jet-planck-steps",
    "rem:complex-aether-interpretation",
  ],
  cites: [
    "freedman2003",
  ],
});
