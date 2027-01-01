import { remark } from "../../schema/builders";

/**
 * Conjectural bridge: evaluate a tetraplectic matrix element combinatorially.
 *
 * In Seiberg–Witten theory the masses of BPS states come from periods over
 * 1-cycles of the Seiberg–Witten curve, and instanton path integrals on R⁴
 * localize (Nekrasov) at fixed points classified by tuples of Young tableaux.
 * The Bring cone is a 4-manifold whose invariant measure already resolves
 * L²(M, Ω) into S₅ isotypic pieces indexed by partitions of 5.
 *
 * The suggestion is that the two indexings are the same indexing, so an
 * integral ∫_M ψ_λ* H ψ_μ Ω can be replaced by Clebsch–Gordan data of S₅ via
 * Schur's lemma and Wigner–Eckart. That would be the continuous-to-discrete
 * bridge the rest of the framework assumes; it is not established here.
 */
export default remark({
  label: "rem:tetraplectic-sw-localisation-bridge",
  renamedFrom: ["conj:tetraplectic-sw-localisation-bridge"],
  interprets: "def:bring-cone-tetraplectic-structure",
  lean: { ref: "qou:QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.schur_isotypic_selection_and_multiplicity_obstruction" },
  title:
    "Isotypic reduction of $S_5$-equivariant operators on the tetraplectic space",
  // The Askey conjecture is a SIBLING claim over the same measure, not a
  // premise of this one; edging to it as well as to the definition made the
  // definition edge transitively redundant (`uses-editorial-hygiene`). A
  // reader needs the measure and the isotypic decomposition, nothing else.
  uses: ["def:bring-cone-tetraplectic-structure"],
  tags: [
    "tetraplectic",
    "seiberg-witten",
    "localization",
    "wigner-eckart",
    "clebsch-gordan",
    "bring-cone",
    "open-problem",
    "conjectural-framing",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split into two remarks by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\". Was conj:tetraplectic-sw-localisation-bridge. This block keeps the true part, Schur's lemma for an S5-equivariant H with the multiplicity space stated (Lean: schur_isotypic_selection_and_multiplicity_obstruction); the Nekrasov/Seiberg–Witten reading moved to rem:tetraplectic-sw-localisation-reading. The carrier TetraplecticSWLocalisationBridgeClass (mBPS = c·|Z| with free variables) and bps_central_charge_mass_pos were removed; a copy of the file is in the Recycle Bin." },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Algebraic Schur/Burnside core and multiplicity-`≥ 2` obstruction proved unconditionally in Lean v4.35.0 (`QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.s5_burnside_irrep_dimensions` and `schur_isotypic_selection_and_multiplicity_obstruction`, axioms `[propext, Quot.sound]`, `fake_retirements = 0`): proves `1^2 + 4^2 + 5^2 + 6^2 + 5^2 + 4^2 + 1^2 = 120 = 5!`, off-diagonal Wigner–Eckart vanishing `P_λ H P_μ = 0` (`λ ≠ μ`), multiplicity-1 scalar reduction, AND an explicit multiplicity-2 commuting operator `diag(c_1, c_2)` (`c_1 ≠ c_2`) proving non-scalarity whenever `m_λ ≥ 2`. Nekrasov-to-`S_5` index identification remains open.",
    },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.TetraplecticSWLocalisationBridgeClass`, `0` global instances, `fake_retirements = 0`) with proved positivity theorem `bps_central_charge_mass_pos`." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE step. \"By Schur's lemma H is constant on each isotypic component\": Schur gives H = id ⊗ M_λ on V_λ ⊗ ℂ^{m_λ}, scalar only when the multiplicity m_λ = 1. The isotypic components of L²(M, Ω) under a finite group are infinite-dimensional (m_λ = ∞), so M_λ is an operator, not a number, and no finite table results.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-08-24",
      body:
        "**A bridge that is asserted, not built.** Promoted from " +
        "`bring_tetraplectic.md` §3, which stated it as a suggestion. The " +
        "gap is precise: Nekrasov localization indexes fixed points by tuples " +
        "of Young tableaux for the *gauge group's* instanton moduli, while " +
        "the $S_5$ decomposition here indexes partitions of $5$ coming from " +
        "the curve's automorphisms. Nothing yet identifies the two indexings, " +
        "and until something does, the Wigner–Eckart step has no carrier.",
    },
  ],
});
