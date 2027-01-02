import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:partition-shadow-prices",
  title:
    "Shadow prices of the partition-indexed program: all optimal prices, their bound by $1$, and four mass-formula coefficients that exceed it",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.PartitionShadowPrice.partition_shadow_prices",
  },
  uses: [
    "rem:q-integer-mass-formula",
    "meqou-geometry-and-mass:prop:operator-selection-lp",
    "prop:wedderburn-weight-canonical",
  ],
  cites: ["schrijver1986theory"],
  tags: ["mass-formula", "shadow-price", "lp-duality", "frobenius-positivity", "wedderburn"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Replaces the shadow-price conjecture for the mass-formula coefficients (owner card 2026-12-22, bean qou-3f2n; old text in fsh-guts). The Lean is over an ordered commutative ring and takes the solution p of g p = g - m as a hypothesis for the free form; over an ordered field p exists, which is the setting of the statement." },
  ],
});
