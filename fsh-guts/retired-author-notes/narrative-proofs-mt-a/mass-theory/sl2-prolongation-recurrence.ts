import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl2-prolongation-recurrence",
  lean: {
    ref: "qou:QOU.Mass.sl2_prolongation_recurrence",
    validation: "validated",
  },
  title: "Symplectic prolongation (det B = 1) gives a one-parameter recurrence",
  uses: [
    "prop:prolonged-periods-fixed-depth",
    "prop:sw-period-residue-sum",
    // prop:sl2-period-conserved-quantity removed 2026-11-20 (owner choice,
    // bean qou-tm3c). That block uses this one; the text here cites it as
    // "recorded downstream ... which uses this block". Listing it here made
    // a uses[] cycle that carried conj:binding-manybody-eq-jet-filtration
    // (via prop:binding-genfun-qdifference) upstream into this recurrence
    // and into everything that cites it, CAL-1/2/3 included.
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restated as an implication (owner card, group B statement fixes): hypothesis (P), that a_D^(n) = phi(B^n v_0) for one 2x2 operator B on the W-Hodge plane, is named; prop:prolonged-periods-fixed-depth supplies it for n <= 4 only. The Lean sl2_prolongation_recurrence already proves only the implication B^2 = tau B - 1 => B^{n+2} = tau B^{n+1} - B^n, so it matches the restated form; det B = 1 and (P) are not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `sl2_prolongation_recurrence` proves that $B^2 = \\tau B - 1$ implies $B^{n+2} = \\tau B^{n+1} - B^n$; that $\\det B = 1$ follows from preservation of the principal polarisation, and the Cayley–Hamilton reduction on the Hodge multiplicity plane, are taken as hypotheses and not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This is\nthe reading already recorded downstream in\n[The depth-2 prolongation recurrence has a conserved first integral](#prop:sl2-period-conserved-quantity), which\nuses this block: a" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): is proved for every $n$ in the Lean sibling." },
    {
      kind: "refined-framing",
      date: "2026-08-29",
      body:
        "Scoped to $n \\le 4$. An earlier version of this block ended \"pinning " +
        "$\\theta$ is the last open number of the depth correspondence, and is " +
        "solvable from three residue weights via " +
        "$\\tau = (a_D^{(2)} + a_D^{(4)})/a_D^{(3)}$\". Both halves are withdrawn. " +
        "The premise is false: $a_D^{(n)} = S(n)/n$ is a closed form for every $n$, " +
        "so no number was open there. And the identity offered is the $n = 2$ " +
        "instance of the block's own recurrence rearranged, so the $n = 4$ " +
        "agreement it produces is true by construction rather than a test. The " +
        "$\\det B = 1$ symplectic argument and the Lean implication are untouched.",
      see: "docs/audits/2026-06-25-sw-jet-prolongation-explicit-and-fork.md",
    },
  ],
  proofs: ["prf:sl2-prolongation-recurrence"],
});
