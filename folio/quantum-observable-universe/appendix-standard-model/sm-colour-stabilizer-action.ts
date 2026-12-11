import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:sm-colour-stabilizer-action",
  title: "Colour stabilizer action on the state space",
  lean: {
    ref: "qou:QOU.StandardModel.ColourBridge",
    validation: "not_checked",
  },
  uses: ["def:gauge-action-groupoid", "conj:sm-gauge-truncation"],
  cites: [
    "baez2002",
    "dubois-violette2016",
    "furey2016",
    "dubois-violette-todorov2018",
  ],
  tags: [
    "appendix",
    "standard-model",
    "color",
    "octonion",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (\"Fix errors + stale (Recommended)\"), after the tie-break review (agent:tiebreak-2026-12-11). The .md is restated to match its ref `QOU.StandardModel.ColourBridge` (`QOU/StandardModel/ColourBridge.lean`): an injective K-Lie hom g → gl₃(K) whose primitive coproducts commute with Jimbo's crossing `rCheckN q q⁻¹` on K³ ⊗ K³. Bracket compatibility is part of the statement (the old .md said it was deliberately omitted; that described the superseded `ColourStabilizerAction`). What the Lean proves, exactly: `ColourBridge.q_eq_one_of_e01_mem` (for any Lie hom Φ satisfying the crossing condition, an element with Φ x = E₀₁ forces q = 1) and `colourBridge_gl3_one` (the class holds for g = gl₃(K), Φ = id, at q = 1). No instance for the octonion colour algebra; the dimension-count and single-fibre facts in the last paragraph are about the weaker linear class `ColourStabilizerAction` (`not_colourStabilizerAction_of_dim_sq_lt`, `ColourBridgeObstructions.colourStabilizerAction_of_finrank_le`); the single-fibre failure is in `QOU/StandardModel/ColourOnSingleFibreThreeStrands.lean`." },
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
