import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-hydrogen-bond-factor",
  title: "The two-hydrogen-bond factor: what the count and the symmetry fix",
  lean: { ref: "qou:QOU.Molecular.HydrogenBondFactorFree.two_hydrogen_bond_factor" },
  uses: [
    "def:h2o-molecular-braid",
    "def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis",
    "thm:core-valence-koszul-hybridization-and-bond-angles",
  ],
  proofs: ["prf:two-hydrogen-bond-factor"],
  tags: ["hydrogen-bond", "water", "latent-heat", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free. Integer Laurent polynomials, evaluated in an ordered commutative ring. Selected: the multiple 1 and the power 2 of the factor, and the cooperativity factor." },
  ],
});
