import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: QOU.HadronExists.hadron_exists_stable in hadron-exists.lean. Crossing energy is defined ring-first on braid words (q per positive crossing, -qi per negative crossing, over any commutative ring); crossingEnergy_negHopf gives -2 qi for the negative Hopf link over any commutative ring, and in an ordered commutative ring with 0 < q and q * qi = 1 every word with at least one crossing, all negative, has negative energy (crossingEnergy_neg_of_all_negative). The witness is two left-handed trefoils (leftTrefoil, sigma_1^{-3}, each with energy -3 qi < 0) linked by sigma_1^{-2}. Since 2026-12-24 (issue #18735) the statement also contains that the closure of each constituent word is a prime knot (QOU.MathlibExt.PL.GeomBraid.trefoil_prime, from isPrimeKnot_of_genus_one) and that the closure of the linking word has two components. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  label: "prop:hadron-exists",
  uses: ["def:hadron", "def:crossing-energy", "prop:positive-braid-genus"],
  title: "Existence of hadrons",
  lean: { ref: "qou:QOU.HadronExists.hadron_exists_stable",
    validation: "not_checked",
  },
  proofs: ["prf:hadron-exists"],
  tags: ["existence", "hadron"],
});
