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
  foreshadows: ["prop:haar-pairing-time", "ex:su2-characters-and-quantum-dimension"],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Item (v) checks the three axioms time, frame, Haar (owner card tap 2026-12-29 10:16:52Z). The remark of 2026-12-28 on axiom 1 (well-founded order) concerns the former definition." },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Supersedes the 2026-09-15 note (owner card 2026-12-28 05:25:45Z, cmsg_01H9cBvdoT3vcjHkS7QAyTqgFij4krhTkf63Xnby8Q8863, option \"Fix the note, close the bean\"; bean qou-w14g). Axiom 1 asks only for a well-founded order on braid words, which prop:braiding-induced-ordering gives for any braiding, the flip included, so the example at q = 1 meets all four axioms, as item (v) says; prf:quantum-universe-exists and its Lean QOU.QuantumUniverse.exists_with_nontrivial use the flip too. Non-symmetry matters only on states. No Lean witness with a non-symmetric braiding is built; the owner chose not to pursue one here.",
    },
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
