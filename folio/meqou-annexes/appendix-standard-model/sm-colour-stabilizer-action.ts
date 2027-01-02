import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-colour-stabilizer-action",
  proofs: ["prf:sm-colour-stabilizer-action"],
  renamedFrom: ["conj:sm-colour-stabilizer-action"],
  tracking: ["qou-z4wf"],
  title: "The colour algebra acts on three colour strands and commutes with the crossings at $q = 1$",
  lean: { ref: "qou:QOU.Eightfold.FureyIdeal.colourCrossingGauge_rank_three", validation: "not_checked" },
  uses: ["meqou-foundations:def:gauge-action-groupoid", "rem:sm-gauge-truncation", "meqou-foundations:prop:three-strand-sl3-schur-weyl-commutant", "meqou-standard-model:def:nuclear-isospin", "meqou-standard-model:def:labelled-mass-trace", "meqou-standard-model:def:standard-model"],
  cites: [
    "baez2002",
    "dubois-violette2016",
    "furey2016",
  ],
  tags: [
    "appendix",
    "standard-model",
    "color",
    "octonion",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to proposition (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ): axiom S0 supplies a separate colour strand of degree three, and for it the statement is proved. The excluded rank-2 fibre and both tensor-product readings moved unchanged to rem:sm-colour-strand-module. Bean qou-z4wf.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: (computed, not yet in Lean) | (neither the statement above nor its Lean class asks for one)" },
    { kind: "status", date: "2026-12-18", body: "Owner card 2026-12-18 ('Must the colour-strand crossing satisfy the Hecke quadratic relation?', option 'Keep both, record each'): the tensor-product reading is recorded in two forms and neither is adopted. Hecke: equivalent to N34 (p^2 = q^2 = 1 on the whole 4-dim equivariant commutant). Non-Hecke: S^- = -(R_f (x) P_W) is an instance at every q. Gröbner classification and checks in project files alpha-s-conditional-2026-12-18/a2-groebner.md (thread 'Attack the alpha_s conditional'); not yet in Lean. Bean qou-z4wf." },
    { kind: "status", date: "2026-12-15", body: "Restated as a crossing- and gauge-compatible Lie action. Owner card tap 17:31:10Z 2026-12-15, verbatim option \"Restate as crossing-compatible Lie map\"; the correction card \"Should the colour action also commute with the fibre gauge algebra?\" (2026-12-15, default A when unanswered) adds the gauge condition, without which the statement also holds on the rank-2 fibre (su(3) inside End of the 4-dimensional block). Thread \"Fix false or vacuous braid conjectures\"; docs/coordination/owner-rulings.md. Lean: class `QOU.StandardModel.JimboColour.ColourCrossingGaugeAction` (no instance) over `CrossingGaugeCompatible`; the rank-3 case `QOU.Eightfold.FureyIdeal.colourCrossingGauge_rank_three` (standard axioms only); the rank-2 exclusion `QOU.StandardModel.ColourOnSingleFibre.no_colour_action_commuting_with_braiding_and_su2`. Still a conjecture; bean qou-z4wf." },
    { kind: "status", date: "2026-12-15", body: "Owner card 2026-12-15 (Retire the old class): the primitive-coproduct class `ColourBridge K g q` and its two theorems moved to the recycle bin (fsh-guts retired-lean/colour-bridge-primitive-class-2026-12-15). Its obstruction stays as a lemma about any Lie hom: if every image matrix has a primitive coproduct commuting with the tower crossing, then (q - 1) times every bracket vanishes (`smul_lie_eq_zero_of_primDelta_commute`), so a non-abelian colour algebra forces q = 1 (`q_eq_one_of_primDelta_commute`). `ColourBridgeQ` is the only colour bridge class.", see: "https://github.com/litlfred/qou/pull/14669" },
    { kind: "status", date: "2026-12-14", body: "Owner card 2026-12-14 ('PR: proofs + conditional narrowing'): the braid-compatible form is proved conditional on the direct-sum reading, which is NOT adopted (owner 2026-12-14: 'Keep modeling choices open. See what we can derive') (colour strand = W, rank 3, gl3 braiding), by meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation and the now-proved meqou-foundations:prop:three-strand-sl3-schur-weyl-commutant (SchurWeylCommutantQ.lean, SchurWeylCommutantJimbo.lean). Open: the reading itself, the rank-2 fibre (fails), and the tensor-product reading. Bean qou-z4wf." },
    { kind: "status", date: "2026-12-13", body: "Braid-compatible action proved on V^{⊗3}, V = the colour triplet (meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation): Jimbo's iterated coproducts commute with both strand crossings at every q, and at q = 1 the octonion su3 acts faithfully on V^{⊗3}, commuting with both crossings. The n-strand form in a monoidal preadditive category is meqou-foundations:prop:skew-primitive-coproduct-braid-commutation. Open: whether V^{⊗3} is the framework's three-strand Hecke state space (a reading, owner decision), and the commutant (double-centralizer) half of quantum Schur-Weyl duality. Bean qou-z4wf." },
    { kind: "status", date: "2026-12-13", body: "The octonion colour algebra instantiates `ColourBridgeQ` (`FureyIdeal.colourBridgeQ_octonion`); its span is all of `sl₃(K)` and its `K`-extension is faithful (PRs #14161, #14169). The matching with the tower triplet is unique up to a scalar, with one 3 vs 3̄ bit, named by owner ruling 2026-12-13 as the up-quark triplet (`rem:sm-colour-triplet-identification`, PR #14194). The braid-compatible action on the full Hecke state space stays open.", see: "https://github.com/litlfred/qou/pull/14194" },
    { kind: "status", date: "2026-12-13", body: "Owner card 2026-12-13 (Adopt both): the reference class is now `ColourBridgeQ` (`QOU/StandardModel/ColourBridge.lean`, namespace `JimboColour`). Its coproduct is Jimbo's, which commutes with the tower crossing at every q (`jimbo_coproduct_commutes_rCheck`); `sl₃(K)` is a proved instance (`colourBridgeQ_sl3`). Identifying colour with the octonion stabilizer is an Identification (owner card, Split the labels); the isomorphism su3 e ⊗ ℚ(i) ≅ sl₃ is provable and still open (bean `qou-z4wf`). The old q = 1 class `ColourBridge` is kept as the recorded negative.", see: "https://github.com/litlfred/qou/pull/14115" },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN (self-documented). Class asks only for an injective linear map g → End V; true whenever dim g ≤ (dim V)² (`colourStabilizerAction_of_finrank_le`). Braiding-compatible reading is false on the single-fibre space (Lean). Intended multi-fibre state space is not defined.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-08-01",
      body:
        "**Primary conjecture, no instance (bean qou-ni4b).** The class " +
        "lives in the library at `QOU/StandardModel/ColourStabilizerAction.lean` " +
        "(the sibling stub was removed per the no-shadowing rule). The " +
        "concrete wiring to the octonion stabilizer `su3 e` is " +
        "`ColourStabilizerActionOnSU3` and the bracket closure of `su3 e` " +
        "(a Lie subalgebra of Der(O) = g2) is proved sorry-free, both in " +
        "`QOU.MathlibExt.OctonionSU3BracketClosure` (beans qou-iibg, " +
        "qou-51st). The dimension obstruction and the 3-strand minimality " +
        "corollary are proved sorry-free. Calibration (2026-08-01, bean " +
        "qou-1gix): the abstract class is SATISFIED by the octonion base " +
        "module (DV-Todorov 1+3; tautological inclusion su3 e < End(O)) — " +
        "instance in QOU.MathlibExt.OctonionColourActionBaseModule. Open " +
        "content sharpened: the action on the framework's own three-strand " +
        "Hecke state space, compatible with its braid structure.",
    },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**Calibration: the class as written is a dimension count (bean " +
        "qou-cb3r).** `ColourStabilizerAction g V` asks only for an " +
        "injective linear map g -> End V. The corpus proves that this needs " +
        "finrank g <= (finrank V)^2 (`not_colourStabilizerAction_of_dim_sq_lt`), " +
        "and `ColourBridgeObstructions.colourStabilizerAction_of_finrank_le` " +
        "proves the converse. So the class is equivalent to that inequality, " +
        "and an instance on the tower triplet Q^3 exists for any 8-dimensional " +
        "colour algebra with no octonion or Hecke input. No instance of this " +
        "class is evidence for the bridge. The bridge question needs a " +
        "Lie-hom, complex-structure and crossing-compatible strengthening; " +
        "by the audit (docs/audits/2026-11-15-colour-stabilizer-bridge.md, " +
        "sections 0, 8 and 8.1) that strengthening is satisfiable only after " +
        "complexification, with one 3 vs 3bar bit, and only at q = 1. " +
        "No q-deformed G2 braiding restricts to the tower crossing on the " +
        "colour triplet at generic q.",
    },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**Restated (option A, owner-approved; bean qou-cb3r).** The Lean " +
        "reference is now the strengthened class `ColourBridge K g q` " +
        "(`QOU/StandardModel/ColourBridge.lean`): an injective Lie hom " +
        "g -> gl3(K), K-linear (K intended Q(i), carrying +L_e or -L_e; the " +
        "sign is the 3 vs 3bar bit, left unfixed), whose primitive coproducts " +
        "commute with Jimbo's crossing R(q, 1/q) on K^3 (x) K^3. Intended " +
        "instance: g = su3 e (x) Q(i), at q = 1; not provided. Proved " +
        "sorry-free: `ColourBridge.q_eq_one_of_e01_mem` (E01 in the image " +
        "forces q = 1) and `colourBridge_gl3_one` (the class is satisfiable " +
        "at q = 1, by gl3 itself). The old class `ColourStabilizerAction` " +
        "stays in the library as the dimension-count calibration above.",
    },
  ],
});
