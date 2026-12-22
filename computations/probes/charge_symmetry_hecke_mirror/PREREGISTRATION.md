# Preregistration: strong charge symmetry of Hecke weight-space traces, without Schur's lemma

Date: 2026-12-15, thread "Prove the 3D binding network conjectures". Written and committed before any
code in this directory exists or runs. No measured value enters. Nothing is wired.

## Target

`conj:strong-charge-symmetric` (Lean class `QOU.Nuclear.MirrorPlacementSymmetry.StrongChargeSymmetric`).
The 2026-12-13 audit (`docs/audits/2026-12-13-charge-symmetry-bridge-and-port-cap-p3.md` §1) proved
that every *equivariant readout* is charge symmetric, but the step "an equivariant operator has the block
form `1 ⊗ M` on each isotypic part" (Schur's lemma for the Jimbo representation) is numerical only.

## Claim to test (a proof sketch, stated now)

Let `V = R²` (`R = ℤ[q, q⁻¹]`), basis `0 = ↑`, `1 = ↓`, and `ρ : H_A(q) → End(V^{⊗A})` the Jimbo
representation, `ρ(g_i) = 1 ⊗ Ř ⊗ 1` on factors `i, i+1` with
`Ř = [[q,0,0,0],[0,0,1,0],[0,1,q−q⁻¹,0],[0,0,0,q]]` in the basis `(00, 01, 10, 11)`.
`π_m` is the projector onto the span of basis words with `#↓ − #↑ = m` (weight `m = 2T_z` up to sign).
`χ_m(h) = Tr(π_m ρ(h))`.

- **L0** `χ_m` is a trace on `H_A`: `π_m` commutes with every `ρ(g_i)`.
- **L1** `Φ` = flip every spin, `W` = reverse the order of the factors. Then
  `(ΦW) ρ(g_i) (ΦW)⁻¹ = ρ(g_{A−i})` (`i = 1..A−1`), and `ΦW π_m (ΦW)⁻¹ = π_{−m}`.
- **L2** (Garside) with `Δ = ρ(half twist)`, `Δ = Δ_{A−1}·(g_{A−1} ⋯ g_1)` recursively:
  `Δ ρ(g_i) = ρ(g_{A−i}) Δ`, and `Δ` is invertible and commutes with every `π_m`.
- **C** (consequence of L0–L2) `χ_{−m}(h) = χ_m(h)` for every `h ∈ H_A`, exactly in `R`.
  Proof: `χ_m(h) = Tr(ΦW π_m ρ(h) (ΦW)⁻¹) = Tr(π_{−m} Δ ρ(h) Δ⁻¹) = χ_{−m}(h)`.

No semisimplicity, no field, no value of `q`.

**Negative control N.** The pivotal (quantum) weight-space trace `Tr(π_m K ρ(h))` with `K = q^{m}` on
weight `m` is predicted *not* symmetric: it equals `q^{m}χ_m(h)` and so differs from its mirror by
`q^{2m}` whenever `χ_m(h) ≠ 0`. This is the "pivotal chart" failure the conjecture block already states.

## Test

`A = 2..6`. L0, L1, L2 checked as exact matrix identities over `ℤ[q, q⁻¹]` for `A ≤ 4` (sympy) and as
identities of Laurent polynomials by evaluation mod the prime `p = 2³¹ − 1` at `2L + 3` points, `L` the
degree bound, for `A = 5, 6`. C checked on: every generator `g_i`, `g_i⁻¹`, cup-cap `e_i = q − g_i`,
plus 40 random words per `A` of length ≤ 12 in `g_i^{±1}, e_i`, and random `ℤ`-combinations of them.

## Expectations (stated now)

L0, L1, L2, C hold for every case; N fails exactly as predicted. If L1 fails with `g_{A−i}` but holds with
another index map, or C fails, the proof sketch is wrong and is recorded as such.

## Wiring rule (fixed now)

Nothing is wired. If C holds, the next step is a ring-first Lean proof of L0–L2 and C, offered to the
owner on a decision card before any math PR.
