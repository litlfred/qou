# SM-36 rows 24-27: masses and CKM, state on 2026-12-19

Addendum to [`2026-12-19-sm-ledger-refresh.md`](2026-12-19-sm-ledger-refresh.md) (PR #15714), row group 24-27. This is an audit only, read from merged and open PRs; it re-runs nothing.

## Row status

| Part | Lean on main | Status | Open PR |
|---|---|---|---|
| Yukawa rows 24-27 as a vertex word | #14109 `Sm36YukawaVertex` | Conditional sandwich word. The operator exists; its coupling values are not derived. | — |
| Quark masses | #15446 (premises stated as conjectures; Γ_p Conditional) | **Premise / conjecture, not derived.** | #15476 (54Y fix, no closest-arm selection); #15486 and #15472 (charm/strange label gap: routes 2 and 3; m_K/m_π six-step attack) |
| Charged-lepton masses | ring masses of knot words, #15643 | The τ word is σ₀⁶σ₁⁻¹, closure T(2,6) (#15513, owner card 2026-12-18). The mass value is not derived. | #15513 (word sweep); #15838 (Lean: C0 names); #15653 (muon g−2: cup-line coefficients are word artefacts) |
| Neutrino masses and PMNS | #15643 (unknot = [2]); #15465 (A4 TM2 seesaw, Conditional) | Conditional. | — |
| CKM texture | #15461 (nearest-neighbour texture from a Z/5 rule, Conditional); #15636 (premise over the vacuum algebra) | Conditional on `conj:ckm-hodge-dual-coupling`. | #15733 (the mirror is the deck q ↦ q⁻¹) |
| CKM CP phase | #15589, #15627: κ = sign(J_CKM)·sign(Y) is C-invariant; its value is open | The sign of J is the premise's orientation field, not a Bring datum. **On Bring's unique A₅ Clebsch, J_CKM = 0 for every r and φ** (`plaquette_zero_on_bring_clebsches`). | #15808 |

## What #15808 changes for the CKM row

The A₅ Clebsch W → End W is unique up to scale. It is Bring's cubic Σx³. With it, every allowed hop in the C₅ Fourier basis has the same size, so c^u ∝ y^d. The Jarlskog plaquette then carries the factor y₁₂² − y₂₃² and vanishes.

The following do not break the equal hops: hypercharge, the weak-doublet weight q^{±1} and the conjugate Higgs. Each multiplies a sector's hops by one scalar.

A difference in the 5-content between the up and down sectors does break them (`kappa_A_of_five_content`). Modular A₅ forms on Bring permit such content but do not fix it (scope a).

So the row reads: **the CKM texture is Conditional, and CP violation is absent on Bring's own Clebsch.** A nonzero J needs an extra datum that differs between sectors. Whether to add that datum is an owner question on #15808 (amending the "Zariski-open" sentence of `conj:ckm-hodge-dual-coupling`).

## Not claimed

- No mass value in rows 24-27 is derived. All are premises, conjectures or Conditional rows.
- No row is promoted to Derived.
- The J = 0 result is a scope-(a) negative for the premises together with Bring's Clebsch. It does not exclude CP violation from a sector-dependent 5-content.
