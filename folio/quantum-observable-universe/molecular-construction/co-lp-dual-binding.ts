import { proposition } from "../../schema/builders";

/**
 * LP dual binding for CO: the covalent active set has size 2.
 */
export default proposition({
  label: "prop:co-lp-dual-binding",
  lean: { ref: "qou:QOU.Molecular.co_lp_dual_binding", validation: "not_checked" },
  title: "LP dual for $CO$: the covalent active set has size $2$",
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/co_bond_order_active_set.py",
    witness: [
      "computations/co-bond-order-active-set.witness.json",
    ],
  },
  uses: [
    "conj:q-integer-mass-formula",
    "def:co-molecular-braid",
    "conj:h2-lp-dual-binding",
  ],
  tags: ["CO", "LP-dual", "triple-bond", "optimal"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer (reading order; the remark links back): \"; [the remark on the dative channel of $CO$](#rem:co-dative-third-channel) discusses the third bond\"" },
  ],
});
