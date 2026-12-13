# Colour rank three from Hecke symmetry: results (2026-12-13)

Gap D. Preregistration: [`2026-12-13-colour-rank-three-hecke-preregistration.md`](2026-12-13-colour-rank-three-hecke-preregistration.md)
(committed before any Lean ran). Lean:
`QOU/BraidsAndKnots/ColourRankThreeHecke.lean`, lean-direct exit 0 with
`-DautoImplicit=false -s 65536`, no `sorry`, every main theorem on axioms
`propext`, `Classical.choice`, `Quot.sound` only. Generic ordered commutative
ring for the series part, `ℤ` for the growth part; no `ℝ`, no `ℂ`, no `½`.

## Answer

**Colour rank three is not derived. It stays the N34 axiom datum.** What the
Hecke route does give is a correction and a sharpening of how N34 states it.

"Rank" means two different things for a Hecke symmetry on `W`:

- the **Hecke rank** `m` (`Y_{m+1} = 0`, `Y_m ≠ 0`, Phùng Hồ Hải §1), and
- the **fibre dimension** `d = dim W`.

They agree for the flip and differ in general: every space of dimension `≥ 2`
carries an even Hecke symmetry of Hecke rank 2 (Gurevich, recorded in Hải §1).
N34's sentence "the volume form fixes the rank of `W` at three, since
`C(k,3) = 1` exactly when `k = 3`" uses the classical count `dim Λ³(kᵏ) = C(k,3)`,
so it silently identifies the two. This is the same classical-only step the
2026-12-06 audit found in the `C(n,2)` argument for `V`.

## Results by preregistered hypothesis

| | Hypothesis | Result | Lean |
|---|---|---|---|
| H1 | `dim Λ³ = 1` ⇔ Hecke rank 3 | **Holds**, for the Hecke rank, given the Gurevich–Saponov factorised form of `P₋`. | `hecke_rank_eq_three_of_volume`, `volume_of_hecke_rank_three`, `Factored.mountain` (weak GS Prop. 3, proved, not cited) |
| H2 | the volume form does not fix `dim W` | **Holds**: Hecke rank 3 gives only `dim W ≥ 3`. In general `dim Λ¹ ≥` Hecke rank. `1 + dt + dt² + t³ = (1 + t)(1 + (d−1)t + t²)`; `d = 3` is the factor `(1 + t)³`. Existence of a Hecke symmetry for each integer `d ≥ 3` is Gurevich–Saponov's claim, not re-proved. | `Factored.degree_le_one`, `three_le_dim_of_hecke_rank_three`, `lambda_series_factor` |
| H3 | polynomial growth selects `d = 3` | **Holds**: with the Koszul identity `P₊(t)P₋(−t) = 1`, `d = 3` gives `2·dim Sym^k W = (k+1)(k+2)`, `d ≥ 4` gives `dim Sym^k W ≥ 2^k`; for `d ≥ 3`, growth holds iff `d = 3`. The `d = 4` sequence meets every Koszul relation and fails only growth. | `sym_three`, `two_pow_le_sym_of_four_le`, `eq_three_of_polyBounded`, `polyBounded_iff_eq_three`, `symRanks_four_not_polyBounded` |
| H4 | Hecke rank three itself is selected by something | **Fails (negative, literature)**: the Hecke-symmetry axioms admit every rank (Hải §1; Drinfeld–Jimbo `GL_q(r)` for each `r`). Nothing here prefers 3 over 2 or 4. Scope (a): this route alone does not select it; no invariant excludes other routes. | none |

So the chain for `W` is: **N34 (Hecke rank 3, an axiom datum)** + GS
factorisation (cited) + Koszul (cited) + **growth for `W`** ⇒ `dim W = 3`.
It is the colour twin of N46 for `V`, except that for `V` the rank side (rank
two) came from the Temperley–Lieb recurrence, whereas here the Hecke rank three
is put in by hand.

## The review's claims, checked

- Phùng Hồ Hải §1: correct that rank is `Y_{r+1} = 0`, `Y_r ≠ 0`, `Y_r` of
  rank 1. It does **not** select `r = 3`, and its own examples separate rank
  from dimension.
- "Gurevich–Pyatov–Saponov 1211.5506": the paper is Gurevich–Saponov. §2 has
  bi-rank, Koszul and the mountain property; it does not state
  `V* ≅ Λ²V` (true given `Λ³ ≅ 𝟙`, standard, not this paper's).
- Banica–Vergnioux, Kyed: polynomial growth ⇒ amenable (BV Prop. 2.1);
  coamenable ⇔ fusion ring amenable (Kyed Thm 3.3). "Forces fibre dimension =
  Hecke rank" needs the Hiai–Izumi/Kesten step as well and a C*-form (Haar
  state, unitarity), so it is outside the ring-first setting. The ring-first
  replacement is the growth theorem above, which needs only `ℤ`.
- The pasted overview's four planar/braided threads (Abramsky, Negron,
  Morrison–Peters–Snyder, Alqady) are about the two roots `q, q⁻¹`, not about
  rank, and are not used here.

## What is not done, and not claimed

- Growth for `W` is a **hypothesis** (N46 widened from `V` to `W`); widening
  N46 is an owner decision.
- That a fibre functor gives ranks satisfying the Koszul recurrence, and that
  its `P₋` has the GS factorised form, enter as hypotheses (`ColourSymRanks`,
  `Factored`), not as axioms or classes.
- Non-skew-invertible or non-even Hecke symmetries (bi-rank `(m|n)`, `n > 0`)
  are outside scope.
- No register row is edited, nothing is wired, no content block is added.

## Suggested register wording (owner decision, not applied)

N34: replace "The volume form fixes the rank of `W` at three, since
`C(k,3) = 1` exactly when `k = 3`" with: "The volume form is equivalent to Hecke
rank three (`Λ⁴W = 0`, `Λ³W` of rank one); it gives `dim W ≥ 3`, and
`dim W = 3` under polynomial growth of the fibre (N46)."
