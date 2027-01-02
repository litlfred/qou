import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-fibre-rank-two",
  title: "Classical specialization forces fibre rank two and rational emergent unitarity",
  proofs: ["prf:transcription-fibre-rank-two"],
  lean: {
    ref: "qou:MathlibExt.ExteriorSquareRank.transcription_fibre_every_item",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "prop:fibre-polynomial-growth",
    "prop:fibre-functors-from-forms",
    "def:fundamental-object",
    "def:strand-degree",
  ],
  cites: ["bichon2003", "zhang1998"],
  tags: ["fibre-functor", "unitarity", "volume-constraint", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.ExteriorSquareRank.transcription_fibre_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    { kind: "status", date: "2026-12-23", body: "The Noetherian route of item 3 rested on Zhang and Stephenson–Zhang; it is now proved. `MathlibExt/CupAlgebraNoetherian.lean`: `isNoetherianRing_two`, `isNoetherianRing_op_two`, over every commutative Noetherian ring, for every $E$ with unit determinant. `MathlibExt/VacuumAlgebraNoetherianIff.lean`: `isNoetherianAlg_iff`. The converse is `CupAlgebra.not_isNoetherianRing_of_three_le`, already on main. Growth of graded rings is no longer used. Bean qou-vnet." },
    { kind: "status", date: "2026-12-23", body: "Item 2 was over an ordered field; it is now over a commutative ring (owner 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). `MathlibExt/RankTwoPairing.lean`: `sq_sub`, `sq_add`, `isCompl_line`, `exists_std_iff`, `exists_std_of_isLocalRing`, `exists_std_of_pid`, `gram_pos`. The condition that $L$ is free cannot be dropped: it is equivalent to the standard form. The Lean reference now bundles all three items. For $K$ an ordered field, $q > 0$ and $q \\ne 1$ make $q^2 - 1$ a unit, so the former statement is the case $R = K$. Bean qou-std2." },
    { kind: "note", date: "2026-12-08", body: "The Lean reference transcription_fibre_rank_two_statement (QOU/Core/TranscriptionFibreRankTwo.lean, ring- and ℕ-level) bundles item 1 (C(n,2) = 1 ⇔ n = 2, and n = 2 under RankNaturality n s 1) and item 3 (rank_two_of_clebschGordan with eq_succ_of_two, from the Clebsch–Gordan rule and polynomial growth). Item 2 is over an ordered field and is proved by bichon_rank_two_discriminant_identities and rank_two_emergent_unitarity in QOU.Core.FunctorialModels; it is kept out of the bundle so no field-typed theorem is added outside the analytic boundary (strangler base-ring ratchet)." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Item 1 is conditional on the base-change hypothesis of conj:fibre-rank-naturality; the Lean `classical_limit_forces_rank_two` proves the arithmetic step $\\binom n2 = 1 \\iff n = 2$. Item 2 is proved in `rank_two_and_emergent_unitarity` over any ordered field, sorry-free, with no square roots. Item 3 derives rank two from named choice N46 (conj:fibre-polynomial-growth); Lean `QOU.BraidsAndKnots.FibreRankGrowth.polyBounded_iff_eq_two` and `eq_succ_of_two`, sorry-free.",
    },
  ],
});
