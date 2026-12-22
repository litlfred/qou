# The spectral-measure unit and the mass identity (2026-12-22)

Owner card tap 2026-12-22T15:08Z, *"Link mass identity to X2Y"* (thread "Fix the unit behind the
linear spectral measure"). Follows `2026-12-15-spectral-measure-unit.md` (PR #14938). Preregistration,
pushed before the Lean: `computations/probes/spectral_unit_i0/PREREGISTRATION-mass-identity-link.md`.
Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/SpectralUnitMassIdentityLink.lean`
(lean-direct exit 0, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound` at most).
No measured value enters; `q₀` is not used.

## Verdict: half linked, the unit is still a premise

The `k²` weights of the pole `ℳ₁` now have a source in `def:mass-identity`: they are the
regular-trace masses of the Peter–Weyl blocks under the fibre-functor state. Which block carries
`m_e` is still not derived. The length coincidence between `X²Y` and the electron word is closed
as a route: no weight-preserving reading matches them for generic `q`.

## Literature and corpus

* Peter–Weyl for `𝒪(SL₂)` and `𝒪_q(SL₂)`: `A ≅ ⊕ₙ End(V(n))`; the Haar state weights block `n` by
  `[n+1]_q` (Woronowicz, CMP 111 (1987) 613; Klimyk–Schmüdgen (1997) ch. 4, 11).
* `def:mass-identity`: the categorical trace `tr(L_ϱ∘Ψ) = ∫_A(u·ϱ·c)` is the regular trace of `A`
  under a fibre functor.
* `prop:mass-states-classification`: the fibre-functor state is the classical dimension
  `[V_k] ↦ k+1`; the pivotal state is `[k+1]_q`.
* `rem:euler-characteristic-of-the-regular-representation`: `Σ [m]_q²` diverges for `q > 1`.
* `2026-12-07-np-framing-free-unit.md` F1: the electron class mass is `[4]/q³` on `σ₁σ₂σ₁`.

## Results

| id | prediction | result | Lean |
|---|---|---|---|
| M1 | block masses are the pole weights | **Proved.** Over any commutative ring, left multiplication by `a` on the block `End(R^k)` has regular trace `k·tr(a)`, so `tr_reg(1_{End(R^k)}) = k²`, so `S₂(x, N) = Σ x^{k−1}·tr_reg(1_{End(R^k)})`; with a Chebyshev state the weight is `[k]_δ²`, and `δ = 2` gives back `S₂` | `regTrace_eq`, `regTrace_unitBlock`, `casimirGeneratingTrunc_eq_blockMasses`, `stateSpectralSum_classical` |
| M2 | the pole needs the classical state | **Held** (already proved in the block prose): under the pivotal state the block mass is `[k]_q²`, and the Dirac-weighted sum diverges at `x = q⁻¹` for `q > 1` | block text of `conj:linear-spectral-measure` |
| M3 | the length coincidence gives no map | **Refuted as a route.** `w(X²Y) = ħ_q q⁻²` equals the mirror electron's identity-channel weight `q⁻³` iff `q = 2`, and never equals the electron's `q³` for `q > 1` in an ordered ring (equality would force `q − 1 = q⁶`) | `modeTwo_eq_mirror_electron_iff`, `modeTwo_ne_electron` |
| M4 | the unit as `q³·c_q` | **Identity, not a derivation.** With `c_q(q−1) = 1`, the premise `c(q−1) = q³` holds iff `c = q³c_q`, so `I₀² = m_e·q³·c_q`: the causal-cone speed times the inverse of the electron's chiral monomial `q⁻³`. Nothing in the corpus produces that product | `unit_eq_q_cube_mul_speed` |

## What this changes

1. The block prose of `conj:linear-spectral-measure` calls the pole "a classical count" (the
   squared gap of a linear ladder). M1 gives a second, categorical source for the same `k²`: the
   mass identity's categorical trace on the Peter–Weyl block units, under the fibre-functor state.
   This does not touch the 2026-12-07 ruling that quantities carry quantum dimensions. It says the
   pole is the classical-state shadow of a sum whose quantum-state version diverges (M2). That is a
   constraint on the conjecture, and it is stated as one.
2. The open premise now has one exact form in the mass-identity language: the Dirac observation
   weight of the fundamental block `End(V(1))`, times `I₀²`, is `m_e`. The fundamental block is
   the spin-½ block, which is the electron's representation. That is a reading, and it is not
   adopted.
3. The routes recorded as closed are the length coincidence (M3) and every corpus unit or
   two-factor product (2026-12-15, U1 and U2). Still open: a structural map from the electron braid
   class to the block `End(V(1))` that carries the Dirac weight.

## Not claimed

No number moves and nothing is wired. The conjecture keeps its status. Any change to its prose
(item 1) is a content change for the owner to approve.
