import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-rigidity",
  title: "Derivations and automorphisms respect the blocks",
  lean: { ref: "qou:QOU.GoldmanIwahori.block_rigidity_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.GoldmanIwahori.block_rigidity_every_item. That the central primitive idempotents span the centre is a hypothesis there; central_eq_sum_of_split (every commutative ring, split algebra) and central_eq_sum_centralIdem (H_n(K, q), generic q) in BraidKnotOctonion/ExplicitCentralIdempotentCentreBasis.lean prove it. Axioms propext, Classical.choice, Quot.sound at most. Issue #21302." },
    { kind: "note", date: "2026-12-07", body: "(Superseded 2026-12-28.) Lean ref moved from derivation_centralIdempotent_eq_zero (item 1 only) to QOU.Information.block_rigidity, which proves items 1–3 for a central idempotent of any algebra over a commutative ring. The Hecke-algebra paragraph after the items (the Goldman–Iwahori involution exchanging the two one-dimensional characters) is not formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Lean: `QOU/InformationTheory/BlockRigidity.lean` — `derivation_centralIdempotent_eq_zero`, `derivation_mul_centralIdempotent`, `algEquiv_centralIdempotent`, `conj_central`, `not_inner_of_moves_central`. Generic `CommRing R`, any `Ring A` with `Algebra R A`; no field or characteristic hypothesis. The Goldman–Iwahori facts in the last paragraph are `QOU.GoldmanIwahori.theta`, `theta_not_inner`, `trivialChar_theta_gen` (`QOU/Core/HeckeGoldmanIwahori.lean`).",
    },
  ],
  tags: ["inner-automorphism", "outer-automorphism", "derivation", "Wedderburn"],
  uses: ["prop:explicit-central-idempotent"],
});
