import { example } from "../../schema/builders";

export default example({
  interprets: "def:quantum-universe",
  label: "ex:quantum-universe-su2",
  title: "$\\mathrm{SU}(2)$ as a quantum universe",
  lean: { ref: "qou:QOU.Examples.su2QuantumUniverse", validation: "not_checked" },
  tags: ["su2", "quantum"],
  uses: [
    "def:frobenius-pairing",
    "ex:rigid-monoidal-vect",
  ],
  foreshadows: ["prop:braiding-induced-ordering", "ex:su2-characters-and-quantum-dimension"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Resolved qou-zq1r Lean braiding item in quantum-universe-su2.lean: added `su2RMatrix`, `su2Flip`, `su2RMatrix_hecke_quadratic`, `su2RMatrix_not_symmetric`, `su2Braid_yang_baxter`, and `SU2BraidedUniverseFamily` over `[CommRing R]` (`0 sorry`), formalising the q ≠ 1 non-symmetric R-matrix braiding of item (v) and its symmetric flip limit at q = 1.",
    },
    {
      kind: "status",
      date: "2026-09-15",
      body:
        "Item (v) added by the running-example audit (bean qou-zq1r): the example at q = 1 does not satisfy axiom 1 as written, because the flip is symmetric and prop:braiding-induced-ordering supplies the ordering only for a non-symmetric braiding. The example is presented as the symmetric point of the SU_q(2) family; the Lean sibling's SU2QuantumUniverseData carries no braiding field, and a QuantumUniverse instance for the q ≠ 1 family is the open Lean item.",
    },
  ],
});
