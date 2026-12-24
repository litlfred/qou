# Can 8G be derived? Preregistration (2026-12-03)

User question (relayed): *"can we derive 8G?"*, the scale in `Λ = 8G·m_e` that gave Q_β −0.12 %
before the owner moved the scored row to the ruled electron unit (card answer B, same day).
Written and pushed before any computation in this round. Everything below is a reading; nothing
is wired.

## 1. Literature first

- **What G and 8 are.** `G = β(2) = Σ (−1)^k/(2k+1)²` is Catalan's constant. The complement of the
  Borromean rings is two regular ideal octahedra (Thurston, *Geometry and Topology of 3-Manifolds*,
  §3.4, held at `library/thurston/`); one regular ideal octahedron has volume `8Л(π/4) = 4G =
  3.66386` (Thurston §7, the Whitehead-link example), so `Vol(S³∖B) = 2·4G = 8G = 7.32772`.
  Garoufalidis–Lê (`library/arxiv-math-0508100v6`, Appendix A, Thm A.1) prove the volume
  conjecture for the Borromean rings: `lim log|J_{B,n}(e^{2πi/n})|/n = Vol/2π`.
- **So `8G` itself is derived**: it is a theorem of hyperbolic geometry. In the corpus it is a
  cited result: Lean carries a 50-digit carrier `catalan_G` and a certified Leibniz enclosure
  (`WedderburnCatalanBridge.lean`); the volume identity is not proved in Lean (Mathlib has no
  hyperbolic volume).
- **The open step is not `8G` but `Λ = m_e·Vol(B₃)`**, the claim that the KMS energy scale of the
  core equals the electron unit times that volume. The corpus volume-to-mass dictionary is
  `m(K) = m_e·Vol(K)·ρ(K)/ℏ_q²` (muon: `m_μ = m_e Vol(4₁)/ℏ_q²`); `alpha_bind = m_e·8G` is
  that dictionary with the dressing `ρ/ℏ_q²` dropped (`WedderburnMassFormula.lean:57`). The volume
  conjecture gives a growth rate `Vol/2π`, not `Vol`.
- **Usual answer in the literature**: a hyperbolic volume enters quantum invariants through the
  exponential growth `exp(n Vol/2π)`, and through the Chern–Simons action `i(Vol + i CS)/2π`.
  I know of no source in which a volume is itself a temperature or an energy unit.

## 2. Candidates (fixed now)

- **P1** `8G` geometrically derived: cite only.
- **P2** dictionary scales: `Λ = m_e Vol(B₃)/ℏ_q²`, and `Λ = m_e Vol(B₃)` (dressing dropped).
- **P3** volume-conjecture scale: `Λ = m_e Vol(B₃)/2π`.
- **P4** anchor state: does any natural state have weight `Z_* = exp(−1/8G) = exp(−m_e/Λ)`?
  The family is fixed now: convention-D Markov traces `tr_D` of all braid words in `B₂, B₃` of
  length ≤ 6 (letters `σ_i^{±1}`), ratios `[a]_q/[b]_q` for `1 ≤ a, b ≤ 8`, and `q^{-k/2}` for
  `1 ≤ k ≤ 8`, all at the proton `q₀`. A hit is a value within the same relative window that the
  `8G` agreement sits in, measured on `ln Λ` (i.e. on `1/ln Z`).
- **P5** coincidence probability: the chance that a scale menu of `N` corpus scales, log-uniform
  over the observed spread, puts at least one within ±0.12 % of the needed `Λ/m_e = 7.33649`.
  Report it for the round-1 menu and for a volume menu (`m_e × Vol(K) × {1, 2, 1/2}` over the
  corpus's hyperbolic knots and links).

## 3. Predictions

P1 holds (cited). P2: the dressed form misses by about ×100; the undressed form is the selected
one. P3 misses by about −84 % (round 2 R3a). P4: hits only at the rate the family's density
predicts, so no hit is evidence. P5: a probability of order 1 % or more, so −0.12 % alone is not
evidence. And `8G` is not exact: its pull is −2459σ.
