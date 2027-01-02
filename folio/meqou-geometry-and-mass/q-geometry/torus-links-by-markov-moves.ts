import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-links-by-markov-moves",
  title: "The torus links T(r, s) and T(s, r) by Markov moves",
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.torusBraid_markov" },
  proofs: ["prf:torus-links-by-markov-moves"],
  uses: ["prop:torus-link-jones-polynomial", "meqou-foundations:prop:markov-theorem"],
  cites: ["birman-kofman2009"],
  tags: ["torus-link", "braid-group", "markov-moves", "full-twist", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 19). Lean: torusBraid_markov (BraidKnotOctonion/TorusKnotColouredJones/TorusSwap.lean). Lean counts generators: r = (its r) + 1 and s = n + 1. Fact (a) is sg_cox and equation (1) is cox_pow_split, both in BraidFullTwist.lean. The equation before the words This is (2) is cox_pow_mul_desc, the step (2) is step, the induction is steps, fact (b) is cox_pow_central, fact (c) is cox_hf, and the equality of the two full powers is rcox_pow_full. The Lean theorem gives the equivalence. Not in Lean: the count of the stabilisations and their sign, the formula with the constant kappa, and the example. A script (not in the repository) compares the normalised traces of both braids for r, s up to 6 with two states, and up to 5 with three states, modulo a prime." },
  ],
});
