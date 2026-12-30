import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-framed-colour-tower",
  title: "The framed colour tower: the ribbon bond lemma at every colour",
  lean: { ref: "qou:QOU.MTower.RibbonBondColour.ribbon_bond_colour_hecke", validation: "validated" },
  uses: ["def:mtower-slot-ratio", "meqou-foundations:rem:colour-tower-ladder"],
  cites: ["reshetikhin-turaev1990"],
  tags: ["mass-tower", "coloured-jones", "framing"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"These letters were superseded as nuclear bond words on 2026-11-21, so binding values computed on them are a bond-count diagnostic (superseded letters, 2026-11-21).\". Single-crossing bond letters superseded as nuclear bond words on 2026-11-21." },
    { kind: "status", date: "2026-12-04", body: "Colour k ≥ 2 proved (thread M3, ledger row U-rb): `QOU/MassTheory/MTower/RibbonBondColour.lean` (`chain_R`, `cable_kink`, `kink_weight`, `ribbon_bond_colour`, `ribbon_bond_colour_mixed`, `ribbon_bond_colour_hecke`), no sorry, no axiom. Closing the upper cable of the cabled crossing R_{k,m} gives w^m (t_{k-1}⋯t_1)^m by braid moves and Markov steps only; the one-row projector turns it into [2]^{-k} θ_k. Remaining hypothesis: the upper piece Y closes over its top cable to μ·P (its own cut). Restating the proposition for all k awaits the owner's card." },
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. The statement is proved in `QOU/MassTheory/MTower/RibbonBond.lean` (`ribbon_bond_colour_one`, `bond_twist_weight`, `bond_weights_distinct`), with the cut-factorisation hypotheses explicit. The colour-1 connected sum is proved in `QOU/MassTheory/MTower/MassTowerExact.lean` (`colour_one_connected_sum`; front F2). The colour-2 case, the conjugation and Markov invariance of $\\hat J_k$, the connected-sum formula, the growth exponents and the convergence are computed exactly or numerically, not proved in Lean: `f6b_framed_mass_probe.out.txt` (colour ≤ 2, agreement to $10^{-69}$), `f6b_colored_trace_probe.out.txt`, `f6b_colour_tower_probe.out.txt`, `f6b_growth_probe.out.txt`, `f6b_tower_variants_probe_K6.out.txt`. Full account: `docs/audits/2026-11-30-f6-markov-invariant-mass.md`. Owner ruling 2026-11-30 (\"Ribbon, raw\"): for this chart the Markov-move principle is read as framed Markov moves; the ribbon variants are research columns (owner, F11 cards). Single-crossing letters superseded 2026-11-21; numbers on them are a bond-count diagnostic (owner, F11 card 4)." },
  ],
});
