# Mass-tower slot: the horn split of its q-Pochhammer (2026-12-04)

Owner question (Dec 4, 19:16Z): use Gabriel's horn to manage transcendental bound growth and add structure.
The horn survey (`/mnt/project-files/horn-survey-2026-12-04/survey.md`, item 4) routed the slot here.
Stacked on PR 11444 (slot divided powers).

## The split

The slot coefficient is `e_n = p^{n²}/(p²;p²)_n`, `p = q⁻¹`. Exactly as `2 sin x = 2x·sinc x`
splits the 4₁ tower term (`KashaevEndpointSplit`), the q-Pochhammer splits as

    (t;t)_n = (1 − t)ⁿ · [n]_t!          (ring identity, `qPochSelf_eq`)

and at real `q = e^s`:

    (p²;p²)_n = (2s)ⁿ · p^{n(n+1)/2} · n! · ∏_{j≤n} sinhc(sj)        (`qPochSelf_exp_eq`)

Area: the classical divided power `n!` (with `(1 − p²)ⁿ` or `(2s)ⁿ`). Volume (bulk): `∏ sinhc(sj) ≥ 1`,
log = even-zeta series times power sums `Σ j^{2k}` (cited). Checked to 110 digits at the production q₀.

## Lean (sorry-free, axioms propext / Classical.choice / Quot.sound)

`QOU/Core/QPochhammerHornSplit.lean`, any ordered commutative ring, no division, no ℝ:

| Theorem | Statement |
|---|---|
| `qPochSelf_eq` | `(t;t)_n = (1 − t)ⁿ [n]_t!` |
| `nat_mul_pow_le_qint_sq` | `j p^{j−1} ≤ [j]_{p²}` (AM–GM on the palindrome; algebraic `sinh y ≥ y`) |
| `qint_sq_le_nat` | `[j]_{p²} ≤ j` for `0 ≤ p ≤ 1` |
| `qPochSelf_sq_sandwich` | `(1−p²)ⁿ n! p^{Σ i} ≤ (p²;p²)_n ≤ (1−p²)ⁿ n!` |

`QOU/Transcendental/MassTheory/SlotCoeffBounds.lean`, the quotient forms (ordered field; moved out of
Core on Dec 4 to clear the base-ring and divided-power ratchets):

| Theorem | Statement |
|---|---|
| `slotCoeff_sandwich` | `p^{n²}/((1−p²)ⁿ n!) ≤ e_n ≤ p^{n(n+1)/2}/((1−p²)ⁿ n!)` |
| `slotCoeff_succ`, `slotRatio_succ_le` | `e_{n+1} = e_n r_n`, `r_n = p^{2n+1}/(1 − p^{2n+2})` antitone |
| `slot_tail_le` | certified truncation: tail after `N` ≤ `e_{N+1} x^{N+1}/(1 − ρ)`, `ρ = x r_{N+1} < 1` |

`slotE_convergesTo` (SlotRealEvaluation) routes `E(x)` as a located cut (`ConvergesTo`), clearing
the coev-routing limit-existence entry. `prod_sub_inv_pow_eq_area_mul_volume` and
`slotCoeff_eq_area_volume` (they divide) moved from Core/HornAlgebraicRepack to HornRepackReal.

`QOU/Transcendental/MassTheory/SlotSinhHornSplit.lean`: `one_sub_exp_pow_eq`, `qPochSelf_exp_eq`,
`one_le_sinhc`, `area_le_qPochSelf_exp`.

## Compute

`slot_e_minus_one_mpf` now stops on the certified tail bound (`slot_e_tail_bound`, the bound of
`slot_tail_le` with `|x|`) instead of the heuristic "last term small". Re-ran
`computations/mtower_colour_fidelity.py`: witness unchanged (4 assertions pass). Tests: 17 pass,
including the sandwich and tail domination at five `x`.

## Finding

At q₀ the area bound alone is loose for large `n` (ratio 118 at n = 20, 6·10¹³ at n = 40): the bulk
carries a cubic exponent `≈ −s² n³/18` (`s = log q₀ ≈ 0.104`). So for the slot the volume part is not a
small correction; the certified tail uses the exact ratio, and the horn split supplies the structure
(area = divided powers, volume = even-zeta jet), not the tail itself.

## Algebraic repacking (Carl, 19:36Z: "track area/vol around π, what Q̄ fills in for volume, how to pack volume")

`QOU/Core/HornAlgebraicRepack.lean` (any commutative ring, unit `q`, no ℝ):

| Theorem | Statement |
|---|---|
| `S_eval_mul_sub` | `S_n(q + q⁻¹)(q − q⁻¹) = q^{n+1} − q^{−(n+1)}` (Mathlib Vieta–Fibonacci `S`) |
| `prod_sub_inv_pow_eq` | `∏_{j≤k}(q^j − q^{−j}) = (q − q⁻¹)ᵏ ∏ ⟨j⟩`, `⟨j⟩ = S_{j−1}(q + q⁻¹)` |
| `prod_sub_inv_pow_eq_area_mul_volume` | `= ((q − q⁻¹)ᵏ k!) · ∏ ⟨j⟩/j` |
| `volume_at_classical` | `∏ S_{j−1}(2) = k!` |
| `qPochSelf_sq_eq`, `slotCoeff_eq_area_volume` | `e_n = p^{n²−Σj}/(hⁿ ∏⟨j⟩)`, `h = q − q⁻¹` |

`QOU/Transcendental/MassTheory/HornRepackReal.lean`: `prod_two_sin_eq` (`∏ 2 sin(jh) = (2 sin h)ᵏ ∏ S_{j−1}(2 cos h)`),
`prod_two_sinh_eq`, `isIntegral_volume_factor` and `isIntegral_area_base` (at `h = rπ` both horn pieces are
algebraic integers, via Mathlib's Niven integrality of `2 cos(rπ)`).

Reading: at a finite level both pieces are in Q̄ (algebraic integers); `π` enters only when the area is renormalised
from `2 sin h` to `2h`. In the `h`-variable the volume is `Σ cₙ(j^{2n} − 1)h^{2n}` with `cₙ = −ζ(2n)/(nπ^{2n})`
rational (`−1/6, −1/180, −1/2835`); numerically at N = 50, k = 20 the jet error goes 7e−2 (1 order) → 5e−12 (12 orders).
The weight-two period appears only after packing all orders. Same identity at real `q`: area `hᵏ`, volume the quantum factorial.

Lean env note: `Mathlib/NumberTheory/Niven.olean` was missing from the lake cache; built locally.

## Gap closed: real evaluation of the slot series (Carl, 20:01Z "close derivation gaps? go")

PR 11444's audit listed "Real evaluation (convergence at real `0 < p < 1`, `E(x) > 0` for `x > −q`) is not formalised".
`QOU/Transcendental/MassTheory/SlotRealEvaluation.lean` (sorry-free):

| Theorem | Statement |
|---|---|
| `slotRatio_le` | `r_n ≤ p^{2n+1}/(1 − p²)` |
| `exists_ratio_lt_one` | for every `y ≥ 0` some level has `y·r_{N+1} < 1` |
| `summable_slot` | `Σ e_n xⁿ` converges absolutely for every real `x` |
| `one_le_slotE` | `E(x) ≥ 1` for `x ≥ 0` |
| `slotE_sub_partial_le` | `0 ≤ E(x) − Σ_{n≤N} e_n xⁿ ≤ e_{N+1}x^{N+1}/(1 − ρ)` (the production stopping rule, about `E` itself) |

Still open: `E(x) > 0` on `−q < x < 0` (needs Euler's product at real `p`). Production evaluates at `x = 1` and `x = 1/R̂_k > 0`, so the
production domain is covered.
