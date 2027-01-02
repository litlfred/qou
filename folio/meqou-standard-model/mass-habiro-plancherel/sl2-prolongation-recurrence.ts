import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl2-prolongation-recurrence",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.Sl2ProlongationRecurrence.sl2_prolongation_recurrence",
    validation: "validated",
  },
  title: "Symplectic prolongation (det B = 1) gives a one-parameter recurrence",
  uses: [
    "prop:prolonged-periods-fixed-depth",
    "meqou-geometry-and-mass:prop:sw-period-residue-sum",
    // prop:sl2-period-conserved-quantity uses this block, so it is not
    // listed here: that would make a uses[] cycle.
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Hypothesis (P), that a_D^(n) = phi(B^n v_0) for one 2x2 operator B on the W-Hodge plane, is supplied by prop:prolonged-periods-fixed-depth for n <= 4 only; (P) is not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `sl2_prolongation_recurrence` proves that $B^2 = \\tau B - 1$ implies $B^{n+2} = \\tau B^{n+1} - B^n$; that $\\det B = 1$ follows from preservation of the principal polarisation, and the Cayley–Hamilton reduction on the Hodge multiplicity plane, are taken as hypotheses and not formalised." },
    { kind: "refined-framing", date: "2026-08-29", body: "No number of the depth correspondence is open here: $a_D^{(n)} = S(n)/n$ is a closed form for every $n$. The identity $\\tau = (a_D^{(2)} + a_D^{(4)})/a_D^{(3)}$ is the $n = 2$ instance of the recurrence rearranged, so its $n = 4$ agreement holds by construction and is not a test.", see: "docs/audits/2026-06-25-sw-jet-prolongation-explicit-and-fork.md" },
  ],
  proofs: ["prf:sl2-prolongation-recurrence"],
});
