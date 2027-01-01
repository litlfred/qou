import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torsions-of-figure-eight-exterior",
  title: "Six exact torsions of the figure-eight knot",
  lean: { ref: "qou:QOU.MassTheory.MuonConditional.Fig8ExactTorsion.torsion_plus_two" },
  proofs: ["prf:torsions-of-figure-eight-exterior"],
  uses: ["thm:figure-eight-complement", "cor:figure-eight-bloch-class"],
  cites: ["porti2015"],
  tags: ["reidemeister-torsion", "figure-eight", "hyperbolic-volume"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 2). Lean has the six equations one by one: torsion_plus_two, torsion_minus_two, torsion_plus_four, torsion_minus_four, torsion_plus_six, torsion_minus_six, and rho(r) = 1 as relator_plus_two and so on. The determinants over the Eisenstein integers are evaluated by the Lean kernel. That the quotient is the torsion of the exterior, and that X and Z give the hyperbolic structure, is quoted and not proved in Lean. The six values were also recomputed on 2027-01-01 by a separate program, exactly over the Eisenstein integers and modulo four primes. For N = 6 the formula in the held copy of porti2015 (T^5, an octic in theta) gives 44 and -564 at theta = 2, -2, not 98 and -726. Its octic is the square of theta^4 + theta^3 - 7 theta^2 - 3 theta + 3 except for the constant term, printed -18 instead of 9; with 9 it gives 98 and -726, our values up to sign. So we read this as a misprint there." },
  ],
});
