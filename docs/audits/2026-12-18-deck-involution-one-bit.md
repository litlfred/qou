# One root choice for N5, N32 and N66 (2026-12-18)

Owner taps: 20:57Z "Check it in Lean first"; 21:07Z "PR and reword the three rows"
(decision cmsg_01CLiYvjTLE97k3bqmy2GDQMSmVSMMww6Mgga3JGTNMXCN).

## Claim

Over the vacuum ring the aether relation x² − δx + 1 = 0 has the roots q and q⁻¹.
The deck map q ↦ q⁻¹ fixes δ and the quantum-pressure gap |Q| = δ − 2. It sends
h = q − q⁻¹ to −h, and h² = |Q|(|Q| + 4). Three register bits are images of this
one map:

| Row | Bit | Lean (MathlibExt/DeckInvolution.lean) |
|---|---|---|
| N5 | positive vs mirror ladder | `IsHecke.mir`, `IsHecke.deck`: T⁻¹ = T − h is Hecke at q⁻¹; `mir_mir`; `jones_param_deck`: sl₂ Markov parameter q²/[2] ↦ q⁻²/[2] (with `markov_mir`) |
| N32 | antiparticle read at q⁻¹ | `QuantumPlaneOpposite.opEquiv` (PR 15617): Vac(q)ᵒᵖ ≅ Vac(q⁻¹) |
| N66 | root sign of the hopping | `sym_deck`: S(q⁻¹, z) = −S(q, z⁻¹), the particle–hole map |

Quantum pressure: `hq_sq` (h² = |Q|(|Q|+4)); `sym_mul_sym`:
S(q,z)S(q,z⁻¹) = |Q|(|Q|+4) − (z − z⁻¹)²; `sym_mul_sym_deck`: deck-invariant.

All ring-first (CommRing R, q : Rˣ; Hecke generators in any R-algebra), no sorry,
axioms propext, Classical.choice, Quot.sound only.

## What stays chosen

One bit: which root is read (q with q > 1 in Vol III). Each row keeps its own
dictionary. The named-choice count is unchanged (14).

## Not covered

- The colour sl₃ Markov trace: checked 2026-12-19 for every sl_N (`slN_param_deck`: q^N/[N] ↦ q^{−N}/[N]) and for the two-channel product trace (`product_param_deck`).
- N28's Heckenberger–Schmüdgen ζ is the centre twist u ↦ −1, not the deck
  (pull-back thread, n28-n44-followup.md); the classical limit forces ζ = 1.
