import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\": a physical reading or an undefined statement becomes a remark marked as a reading. Conjecture to remark: the statement is about a weight tensor W that is not defined (bean qou-abke, open). What is proved is cited in the text: Lean `QOU.BraidsAndKnots.ColourSwapOnGenerator` (`colourWeighted_eq_iff`, `signedSum_invariant_not_swapStatement`). The reference to the class with no instance is dropped. Bean qou-ga9g." },
    { kind: "status", date: "2026-12-15", body: "Item 3 restated on Markov traces (issue #14953, PR #14954). Owner card tap 17:42:45Z 2026-12-15, verbatim option \"Restate on traces\" on \"Fix 'bar = C∘P∘T' in charge conjugation as colour-flavour swap?\". As algebra maps of H_n the factorisation is false (P is already bar; T is a non-trivial anti-involution); on traces it holds because C fixes H_n and T preserves the Markov trace. Items 1–2 stay conjectural until the colour-tube weight W is defined. Old wording in fsh-guts at retired-blocks/nuclear-interactions/c-from-color-flavor-swap.md." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN. Sole field (weights conj-invariant) is satisfied by the uniform weights 1/9; W is never tied to the S₅/SO(3) action. Content depends on an undefined canonical W.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean axiomatisation (sketch)\n\n```lean\n-- Conditional on the color-tube channel-assignment class:\nclass CFromColorFlavorSwap\n    (M : Type*) [BrCategory M] [ColorTube M]\n    [InterNucleonChannelColorTube M] where\n  /-- The Z/2 flavor-conjugation involution on color-sheet flavors. -/\n  c_action : ColorSheetFlavor → ColorSheetFlavor\n  /-- C^2 = id. -/\n  c_involution : ∀ f, c_action (c_action f) = f\n  /-- C commutes with the color-tube weight tensor (flavors are\n      conjugation invariant). -/\n  c_commutes_W :\n    ∀ (F₁ F₂ : NucleonFlavorContent) (c₁ c₂ : ColorSheet),\n      color_tube_weight (c_action F₁) (c_action F₂) c₁ c₂\n        = color_tube_weight F₁ F₂ c₁ c₂\n  /-- CPT factorisation: C · P · T = bar-involution. -/\n  cpt_factorisation :\n    bar_involution = c_action ∘ p_braid_mirror ∘ t_trace_reverse\n```\n\nThe class becomes inhabited by the color-tube data once [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube) is instantiated.\n\nType-B folding for chirality and CPT (`conj:type-b-folding-cpt`)\n\n([`verify_c_color_swap.py`](../../../computations/verify_c_color_swap.py), [`verify-c-color-swap.witness.json`](../../../computations/verify-c-color-swap.witness.json))\n\nThe statement is conjectural only for as long as [...] and the $S_5 \\leftrightarrow \\mathrm{SO}(3)$ fiber-action class `conj:s5-so3-fiber-action` remain uninhabited; supplying both makes it unconditional.\n\n—the CPT composite, already formalised" },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "Tracker/working-channel pointers pulled out of the published prose " +
        "when this block was rewritten from a branch work plan into a paper " +
        "section: this is D6 of the duality tracker (`docs/duality-tracker.md` " +
        "§1, and §2 Cluster A for the D5 -> D6 + D7 + D8 CPT decomposition); " +
        "D7 = `prop:p-from-braid-mirror`, D8 = `prop:t-from-trace-cyclicity` " +
        "-- both now authored. Type-B folding for chirality/CPT is D22 " +
        "(AGENTS.md §7b, `conj:type-b-folding-cpt`). Upstream " +
        "`conj:inter-nucleon-channel-color-tube` landed in PR #1111; its own " +
        "supplier class `conj:s5-so3-fiber-action` is PR #1081. The former " +
        "`## Diagnostics` stanza was written against " +
        "`.claude/skills/local/canonical-watcher.md` §Slot J; its content " +
        "(GB filtration level, jet order, bar-symmetry status) is retained in " +
        "the block as the `## Structural position` section.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density) describes the **composite** CPT action." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): of [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): - [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density) becomes a corollary of $\\mathrm{CPT} = C \\cdot P \\cdot T$ once the charge-conjugation, parity and time-reversal components close jointly—the content of [CPT closure: charge conjugation, parity and time reversal jointly preserve the Markov trace](#meqou-foundations:prop:hecke-braid-inversion-markov-trace-law)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): - Type-B folding for chirality and CPT was a conjecture here; it was replaced on 2026-12-29 by [the proof that the fold is not parity](#prop:type-b-fold-not-parity)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): - [CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure](#conj:cpt-orbit-closure-density)—the CPT composite" },
  ],
  label: "rem:c-from-color-flavor-swap",
  renamedFrom: ["conj:c-from-color-flavor-swap"],
  title:
    "Reading: charge conjugation $C$ as the color-sheet flavor-swap $u \\leftrightarrow \\bar u$, $d \\leftrightarrow \\bar d$",
  uses: [
    "meqou-foundations:prop:hecke-braid-inversion-markov-trace-law",
    "conj:inter-nucleon-channel-color-tube",
    "meqou-foundations:def:bar-involution",
  ],
  cites: [
    "kashiwara1991",
    "khovanovlauda2009",
    "wigner1937",
  ],
  tags: [
    "charge-conjugation",
    "color-tube",
    "duality-d6",
    "cpt-decomposition",
    "axiom-class",
    "reading",
  ],
});
