import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-16", body: "Completed Brief D split (owner approval 2026-12-16, Question 2 Option 1): external Freedman–Larsen–Wang summand density extracted to cited prop:flw-jones-wenzl-density; retired co-located 4-opaque quantum-computational-universality.lean shim to fsh-guts in favour of QOU.QuantumComputationalUniversality.QuantumComputationalUniversality; removed residual SU(2^n) prose line and unsupported k ~ c^2 scaling, leaving the open QOU real-q_0 -> root-of-unity descent/lifting bridge." },
    { kind: "status", date: "2026-12-15", body: "Item 2 restated (owner card \"All six as proposed\", 2026-12-15; issue #14952; answers the audit verdict FALSE of 2026-11-28): density is on the irreducible Jones–Wenzl summands, Freedman–Larsen–Wang 2002 Thm 0.1 (r ≥ 5, r ≠ 6, 10, n ≥ 3; or r = 10, n ≥ 5), not on SU(2^n). Items 1, 3 and 4 are unchanged and remain the conjecture. Superseded wording in fsh-guts retired-content/2026-12-15-t2-restatements/." },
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
  tracking: ["qou-91qi"],
  lean: {
    ref: "qou:QOU.QuantumComputationalUniversality.QuantumComputationalUniversality",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
    "meqou-geometry-and-mass:prop:flw-jones-wenzl-density",
    "prop:toffoli-transfer-matrix",
    "rem:toffoli-q-and",
    "meqou-foundations:rem:complex-aether-interpretation",
  ],
  cites: [
    "freedman2003",
    "freedman-larsen-wang2002",
  ],
});
