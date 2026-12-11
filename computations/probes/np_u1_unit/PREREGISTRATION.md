# Preregistration: should the U-1 rewrite fraction define the mass unit? (2026-12-07)

Owner card 19:47:02Z, *"Draft PR, then test the U-1 unit"*; owner 19:47Z, *"keep working"*. Follows
`docs/audits/2026-12-07-np-framing-free-unit.md` (PR #13117). Nothing is wired. CODATA values are comparison targets only.

## Setting

The R2 cell is `m_n − m_p = Λ·ε̂`. Here `ε̂ = (q − q⁻¹)·t/3` is the per-state sector difference: per-state traces of
`K^{⊗3}V³`, which are class masses of `def:mass-identity` (`[2]³ tr_M`, writhe 0) divided by `dim W = 3`.
U-1 (T12d, a Reading) sets `Λ = m_e/f` with `f = m_rw/m_e^{cl}`, `m_e^{cl} = [4]/q³`, `m_rw = [2]·q⁻²(q − q⁻¹)`.
So `(m_n − m_p)/m_e = ε̂ · m_e^{cl} / m_rw`.

## Tests and predictions (fixed before the probe is written)

| id | test | prediction |
|---|---|---|
| V1 | Rescale every class mass by one factor `λ` (the normalisation of the trace, e.g. unknot = `[2]` against unknot = 1; `def:mass-identity` fixes it, but a physical ratio must not depend on it) | the U-1 cell is homogeneous of degree 1 and scales by `λ`; a ratio `ε̂/X` of class masses is invariant |
| V2 | Degree-0 (covariant) units `m_e/X`, with `X` each electron channel `m_e^{cl}`, `m_rw`, `m_free = [2]²/q⁴` | value at `q = 1`: 0, 1/2, 0. Only `X = m_rw` is nonzero, because only the rewrite channel has the zero that cancels the K-jump's |
| V3 | Handedness of the `X = m_rw` cell | `k = +2` (the needed first-order sign) |
| V4 | Needed bar-invariant multiplier `F` on the covariant cell (with tower) | `F ∈ [3.9, 4.2]`, and `ln(F/4)/(q₀ − 1)` is below 0.5 in absolute value, so the gap is a classical count `4` plus second order |

## Disclosure

The covariant cell is part 2's U3 row (0.315574 MeV with the tower), so `F = 4.098` was known before this file.
No candidate for the classical 4 (`[2]²`, `[4]`, `2²`, …) is selected here. Picking one by its residual would be a fit.
