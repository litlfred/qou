import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-holonomy-charge-symmetry",
  lean: {
    ref: "qou:HeckeTemperleyLieb.WeightReversal.charge_symmetry_every_item",
  },
  title: "Braid holonomy of either handedness is charge symmetric",
  uses: [
    "meqou-foundations:prop:suq2-kirchhoff-gyrator-right-hand-rule",
  ],
  cites: ["jimbo1986", "kassel2008"],
  proofs: ["prf:chiral-holonomy-charge-symmetry"],
  tags: ["isospin", "charge-symmetry", "chirality", "braid-holonomy", "mirror"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref now names one theorem that states every item for every number of strands: HeckeTemperleyLieb.WeightReversal.charge_symmetry_every_item (HeckeTemperleyLieb/WeightReversal.lean). Item 3 was proved on three strands and cited for the general case; now J sigma_i J = sigma_{n-i} (flipRev_gen), the Garside conjugation (monoidGarside_intertwine), the isomorphism J Delta of opposite weight spaces (turn_comm, turn_contentProj) and the trace identity are proved for every n, and for d colours. Items 4 and 5 are new. Base ring: any commutative ring, q a unit. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304.",
    },
    {
      kind: "status",
      date: "2026-12-03",
      body: "(Superseded 2026-12-28.) Owner hypothesis 2026-12-03 (missing chiral term in binding). Machine-checked, sorry-free, generic `CommRing`, in `QOU/Nuclear/ChiralHolonomyChargeSymmetry.lean`: the abstract statement `trace_weight_symm` (any size) and the three-strand instance `charge_symmetry_three_strands` (every word in σ₁^{±1}, σ₂^{±1}). The general-n instance needs J σ_i J = σ_{n−i} and the Garside identity Δ σ_i Δ⁻¹ = σ_{n−i}; the second is cited, not formalised. Preregistered probe `computations/probes/chiral_holonomy/` (600 words, n = 3, 4). Audit `docs/audits/2026-12-03-chiral-holonomy-nuclear-cycles.md`.",
    },
  ],
});
