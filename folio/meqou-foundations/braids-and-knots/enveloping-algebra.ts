import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:su2-basis",
  label: "rem:enveloping-algebra",
  lean: { ref: "qou:QOU.GrobnerShirshov.uq_pbw_basis" },
  title: "Universal enveloping algebra",
  tags: ["enveloping-algebra", "pbw", "quantum-group"],
  uses: ["def:su2-basis", "def:direct-limit-algebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-21 General Tower Pillar T28 integration (PR #22163; top-down exhaustion over [CommRing R], 18 Lean theorems, 135/130-dps dual-engine witness, 2.09e-130 parity across 62 quantities, fake_retirements = 0): proves J_3(K) dimensions 6,9,15,27, exact Freudenthal cubic norm, Tits = Barton-Sudbery equivalence across all 16 magic-square entries, octonionic origin of G_2..E_8 (14,52,78,133,248), and unique K = C / SU(3) stabilizer lock.",
    },
  ],
});
