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

## Follow-up 2026-12-13: "try to fix"

The owner asked to reword N34 and to keep trying to derive the selection of
Hecke rank three.

### N34 reworded

`introduction/intro-named-choices.md`, N34 row. The sentence "The volume form
fixes the rank of $W$ at three, since $\binom k3 = 1$ exactly when $k = 3$" was
a classical count. It now says that, over $\mathbf R[q]$, the volume form is
equivalent to Hecke rank three, which gives $\operatorname{rank} W \ge 3$; that
$\operatorname{rank} W = 3$ follows once the fibre of $W$ grows polynomially,
as for $V$ under N46; and that nothing in the axioms selects Hecke rank three
over higher ranks, so three is the datum. No number, Lean declaration or
compute changes.

### New Lean: equal ranks give the classical exterior algebra

`Factored.choose_of_one_eq` in `ColourRankThreeHecke.lean`: if a factored
exterior series has $a_1 = m$ (the dimension of the fibre equals the Hecke
rank $m$), then $a_k = \binom mk$ for every $k$, so the series is $(1+t)^m$.
The proof forces $c = 2$ in every quadratic factor. lean-direct exit 0, no
warnings; axioms `propext`, `Classical.choice`, `Quot.sound`.

Consequence: once the fibre dimension equals the Hecke rank, the classical
counts used elsewhere in the corpus (the $\binom k3$ count of
`ColourVolumeFormStrandCount.lean`, the state counts $2^{n-1}$ of
`ColourRankZ16Chirality.lean`) apply at the Hecke level and not only at
$q = 1$.

### Selection leads, each tested against the corpus

| Lead | What it gives | Selects three? |
|---|---|---|
| Chirality and the $\mathbb Z/16$ anomaly (`ColourRankZ16Chirality.lean`, already proved) | colour rank odd and $\ge 3$; rank four excluded (six strands is even) in the $\oplus$ reading | No. Seven is also admissible; three needs minimality (`isLeast_five`) |
| Bring's $S_5$ surface, $4 = 3 + 1$ | the split is stated for $n = 5$ strands | No. It assumes $n = 5$, so it is downstream of the rank |
| q-ILP period three at $q = 1$ ($\theta = 2\pi/3$) | a period three in the classical limit | No. Classical limit plus a minimality choice |
| Polynomial growth (H4 of the preregistration) | $\dim W$ = Hecke rank | No. It ties the two ranks; it does not fix their value |

Result: negative. With the new lemma, every lead reduces to a minimality
choice ("least admissible odd rank") or to assuming $n = 5$. Hecke rank three
stays the N34 datum. The one honest strengthening is that "least chiral,
anomaly-free" is now a statement about Hecke rank, through
`choose_of_one_eq`, rather than about the classical limit only.

## Status after PR 15582 (2026-12-19)

PR 15582 (merged 2026-12-18) adds clause 4 to
`def:flavoured-quantum-observable-universe`: the colour vacuum ring
$R\langle\tau(W)\rangle/(\partial w)$ is Noetherian and Koszul. From that
clause it derives rank $W = 3$ (`ColourVacuumRingGrowth.lean`) and retires
the rank clause of N34. That makes this audit's N34 rewording redundant, so
the rewording is dropped from this PR in favour of main's row.

This audit's conclusion, "rank three is not derived", held for the axioms as
they stood on 2026-12-13. It no longer holds: the rank follows from clause 4,
which is an axiom the owner adopted.

What this PR still adds is a second route on the Hecke side. It is not used
by 15582:

- volume form ⇔ Hecke rank three, through the factored exterior series
  (Hải, Gurevich–Saponov) (`hecke_rank_eq_three_of_volume`);
- equal ranks give the classical exterior algebra (`Factored.choose_of_one_eq`);
- polynomial growth of the symmetric ranks forces dimension three
  (`polyBounded_iff_eq_three`).

This route meets clause 4 at the growth step: Noetherian implies
subexponential growth, and growth forces three.
