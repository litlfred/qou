import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:p-from-braid-mirror",
  renamedFrom: ["conj:p-from-braid-mirror"],
  proofs: ["prf:p-from-braid-mirror"],
  title:
    "The braid-diagram mirror (writhe sign flip) and its mirror law",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.p_from_braid_mirror_package",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:braid-crossing-mirror-markov-shift",
    "prop:cpt-d6-d7-d8-closure",
    "meqou-foundations:def:bar-involution",
    "meqou-geometry-and-mass:prop:chirality-writhe-ribbon-derivation",
    "rem:breit-wheeler-vertex",
  ],
  cites: [
    "kassel1995",
    "jones1987",
    "kauffman1991",
  ],
  tags: [
    "tier:S",
    "parity",
    "duality-d7",
    "braid-mirror",
    "writhe",
    "cpt-decomposition",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Restated as the proved mirror law and promoted to a proposition. Owner card tap 17:31:11Z 2026-12-15, verbatim option \"Restate CPT and parity as proved laws\" (thread \"Fix false or vacuous braid conjectures\"; docs/coordination/owner-rulings.md). The former claim, that the mirror at fixed q is a trace symmetry, is false and is item 2 of the statement. That the mirror is parity is kept as a reading. Lean: `QOU.BraidsAndKnots.p_from_braid_mirror_package`, which bundles `corpus_mirror_involutive`, `writhe_mirror`, `pFromBraidMirrorStatement_refuted` and `normalised_mirror_law`; standard axioms only." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Table header \"Reading under the 2026-12-07 rulings\" (the adopted reading follows the owner rulings of 2026-12-07)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (Lean `QOU.BraidsAndKnots.TwoTimeReversals`: `four_distinct`, `toFree_cpt`, `markov_cpt_eq_mirror`, `electron_cpt`) | forward-link [positron](#def:positron-knot)" },
    { kind: "refined-framing", date: "2026-12-07", body: "Reworded to the CP image (owner rulings 2026-12-07, approved on cards): the antiparticle is the mirror word (P) with the dual weights (C), so the mirror is read as parity again and the Route A time-reversal reading of 2026-12-05 is withdrawn. The q ↦ q⁻¹ caveat (the mirror carries the Markov trace at q to the trace at q⁻¹) is kept. The letter-level eigenline profiles, which assign the profile of P to σ ↦ −σ with q ↦ q⁻¹, are left as stated and flagged for the owner. Label, kind and every Lean statement unchanged; no number changed. Record: docs/audits/2026-12-07-antiparticle-cp-image.md, Q2 row 18." },
    { kind: "refined-framing", date: "2026-12-05", body: "Reworded to Route A (owner tap \"Reword the block only\", 2026-12-05, relayed by the coordinator; issue #11821). Crossing reversal σ_i ↦ σ_i⁻¹ with q fixed is read as time reversal, not parity; the former parity reading and the bar = P·C·T factorisation are marked withdrawn. The tension with prop:t-from-trace-cyclicity (word reversal also named T) is recorded as open. Label, kind and every Lean statement unchanged; no number changed. Quark rows keyed to crossing sign are left flagged (audit docs/audits/2026-12-05-route-a-positron-mirror-sweep.md item 5).", see: "https://github.com/litlfred/qou/issues/11821" },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE on H_n(q) (true on B_n). σ_i ↦ σ_i⁻¹ with q fixed is an automorphism of B_n but does not descend to H_n(q): with σ² = (q−1)σ + q and q a unit, any algebra endomorphism sending σ to σ⁻¹ forces (q−1)(q+1)² = 0 (apply the trivial character σ ↦ q). The parameter-fixing automorphism is the sign twist σ ↦ −q·σ⁻¹ (KT) / σ ↦ −σ⁻¹ (symmetric). Lean: `QOU.BraidsAndKnots.MirrorNotHecke.kt_mirror_forces` (any algebra endomorphism of `IwahoriHecke K q n` sending one σ_i to a left inverse of σ_i forces (q−1)(q+1)²=0) and `no_mirror_endomorphism` (none exists over a domain for q ∉ {1,−1}). This strengthens `no_linear_flip` (2026-11-15) from letter-linear maps to all algebra endomorphisms.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): - Composite CPT: [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): - [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density)\n  becomes a corollary of $\\mathrm{CPT} = C \\cdot P \\cdot T$ once all\n  three factors are established." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean axiomatisation (sketch)\n\n```lean\nclass PFromBraidMirror (M : Type*) [BrCategory M] [Hecke M] where\n  /-- The braid-mirror involution on braid-group elements. -/\n  p_action : Braid n → Braid n\n  /-- P^2 = id. -/\n  p_involution : ∀ β, p_action (p_action β) = β\n  /-- P flips the sign of every Hecke generator. -/\n  p_on_generator : ∀ i, p_action (Hecke.sigma i) = Hecke.sigma_inv i\n  /-- P fixes q (no bar-action). -/\n  p_preserves_q : ∀ q, p_q_action q = q\n  /-- Bar-involution factorisation: bar = P · C · T. -/\n  bar_eq_p_c_t : bar_involution = p_action ∘ c_action ∘ t_action\n```\n\n\n\n2. Closing the conjecture needs an instance of the class above, and a\n   derivation of bar $= P \\cdot C \\cdot T$ as an identity rather than an axiom." },
    { kind: "note", date: "2026-11-15", body: "Scope at the Hecke-letter level (owner instruction 2026-11-15, \"Scope prop:p-from-braid-mirror\", relayed by the coordinator; bean qou-hlx7). Kind and every number unchanged. Lean (`QOU/QuarkState/HelicityCommonSource.lean`): `QOU.QuarkState.Helicity.no_linear_flip` (no scalar-linear algebra map sends a letter to its inverse unless 2(q - 1/q) = 0); `QOU.QuarkState.Helicity.flip_hecke` (the inverse letter satisfies the Hecke relation at 1/q); Klein four-group `flip_flip`, `swap_swap`, `flip_neg`, `flip_swap`, `neg_hecke`; profiles `flip_Pp`, `swap_Pp`, `neg_Pp`, `electronTimeReversed_ne_electron` (named `positron_ne_electron` until 2026-12-05), `swap_electron`, `neg_electron`; `swap_hecke`, `swap_braid`; `no_linear_neg`. That q -> 1/q has no field automorphism of the reals behind it is a standard fact, not formalised. The §What-remains-open item 1 claim that P preserves the quadratic at q is contradicted by `flip_hecke` and is scoped in the new section, not deleted." },
  ],
});
