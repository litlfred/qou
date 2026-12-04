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

`QOU/Core/QPochhammerHornSplit.lean`, any ordered field, no ℝ:

| Theorem | Statement |
|---|---|
| `qPochSelf_eq` | `(t;t)_n = (1 − t)ⁿ [n]_t!` |
| `nat_mul_pow_le_qint_sq` | `j p^{j−1} ≤ [j]_{p²}` (AM–GM on the palindrome; algebraic `sinh y ≥ y`) |
| `qint_sq_le_nat` | `[j]_{p²} ≤ j` for `0 ≤ p ≤ 1` |
| `slotCoeff_sandwich` | `p^{n²}/((1−p²)ⁿ n!) ≤ e_n ≤ p^{n(n+1)/2}/((1−p²)ⁿ n!)` |
| `slotCoeff_succ`, `slotRatio_succ_le` | `e_{n+1} = e_n r_n`, `r_n = p^{2n+1}/(1 − p^{2n+2})` antitone |
| `slot_tail_le` | certified truncation: tail after `N` ≤ `e_{N+1} x^{N+1}/(1 − ρ)`, `ρ = x r_{N+1} < 1` |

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
