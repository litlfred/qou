import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-spin-on-the-mixed-block",
  title: "The spin of one strand on the mixed-symmetry block, and the number 5/3",
  lean: { ref: "qou:QOU.QBeta.AxialBlockEigenweight.sum_trace_Msq" },
  proofs: ["prf:strand-spin-on-the-mixed-block"],
  uses: ["meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  cites: ["brodsky-schlumpf1994"],
  tags: ["hecke-algebra", "axial-charge", "spin-flavour", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, photon-vertex words cluster). Lean, sorry-free, in `AxialBlockEigenweight`, over any commutative ring and without division, for [3] P in place of P: `Pp_sq`, `Pp_w` (a), `Mquad1`, `Mquad2`, `Mquad3`, `a_sum` (b), `sum_trace_Msq` (c), `eigenweights_one` and `axial_eigenweight_one` (q = 1). On paper only: that the generators act on w by q and that the other summand has the character (2,1), the trace of P s_k P (so that both eigenvalues occur), and the argument for the axial charge in the reading. In the Lean names `sig1`, `sig2`, `sig3` the number is that of the basis vector, so `sig1` is the spin of strand 3; `eq_spinFlavour_value` compares the number with a direct count in the symmetric cube." },
  ],
});
