import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-counts-miss-supermultiplet-term",
  title: "An energy that counts like and unlike pairs cannot give the linear term of the Wigner supermultiplet energy",
  lean: { ref: "qou:QOU.Nuclear.PairClassEnergyRing.pairClass_not_su4_even" },
  proofs: ["prf:pair-counts-miss-supermultiplet-term"],
  uses: ["prop:jucys-murphy-four-row-wigner-cusp", "prop:isospin-zero-pairs-exchange-count"],
  tags: ["wigner-su4", "nucleon-pairs", "symmetry-energy", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Restated over a commutative ring in which 2 is not a zero divisor (bean qou-aq30), in `PairClassEnergyRing`: `pairClass_even_in_t` (a), `pairClass_not_su4_even`, `pairClass_not_su4_odd`, `pairClass_not_su4_four` (b), and `pairClass_su4_two` for the case 2 = 0. The note below describes the integer version." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `NucleonSU4.pairClass_even_in_t` (a), `pairClass_not_su4_even` and `pairClass_not_su4_odd` (b). The case of t divisible by 4 in the text is a hand computation." },
  ],
});
