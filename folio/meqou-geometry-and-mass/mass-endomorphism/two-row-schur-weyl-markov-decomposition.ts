import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-schur-weyl-markov-decomposition",
  renamedFrom: ["prop:schur-weyl-mass-decomposition"],
  title: "Two-row Schur--Weyl Markov-trace character expansion on $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.schur_weyl_mass_decomposition",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/tr_m_atom_via_transfer.py",
    witness: "computations/tr-m-atom-via-transfer.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hoefsmit-seminormal-form", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  proofs: ["prf:two-row-schur-weyl-markov-decomposition"],
  cites: ["wenzl1988", "jimbo1986", "macdonald1995"],
  tags: ["schur-weyl", "markov-trace", "two-row-partitions", "hecke-algebra"],
});
