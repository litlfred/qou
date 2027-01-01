import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-pair-cubic",
  title: "The photon-pair cubic and the 27-word expansion",
  lean: { ref: "qou:QOU.Confinement.photon_pair_cubic",
    validation: "not_checked",
  },
  uses: ["def:photon", "def:photon-pair-transfer"],
  tags: ["photon-pair", "cubic-relation", "transfer-matrix", "three-particle", "hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The cubic is now proved in the Hecke algebra itself, over any commutative ring and for any two neighbouring generators (Lean braid_pair_cubic, a conjunct of photon_pair_cubic), so the cited passage from the blocks to $H_3(q)$ is gone and item 1 states it for $H_3(q)$. The product of the blocks stays in the Lean." },
    { kind: "status", date: "2026-12-08", body: "(Superseded 2026-12-23 in its last sentence but one: the passage to $H_3(q)$ is formalised.) Lean: QOU.Confinement.photon_pair_cubic states items 1 to 4: item 1 on the two-dimensional block, on the one-dimensional blocks (scalar_block_cubic) and on the product $K \\times K \\times M_2(K)$ of the three blocks, where the generators satisfy the Hecke relations (bs_quad, bs_braid) and $V = (1, 1, V_{(2,1)})$ satisfies the cubic (bV_eq, bV_cubic); items 2 to 4 as pow_eq_coeff, pow_mul_pow_mul_pow_expand, V_trace_rec and V_trace_chebyshev. Not formalised: the passage from the product of the blocks to $H_3(q)$ itself, a cited remark after the proof. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
