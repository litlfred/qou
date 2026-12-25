# Collision network at class level: preregistration (2026-12-20)

Written before any code for this probe runs. Owner ruling 2026-12-14 (card tap 16:23:11Z, verbatim
option *"Rebuild at class level first"*): the collision-network probe is rebuilt with weights from a
link invariant, not per crossing of a chosen word, before any bond-sign fix (2026-12-13
representative-dependence ruling).

## Literature first

- **Goldman and Kauffman, "Knots, tangles, and electrical networks"** (Adv. Appl. Math. 14 (1993)
  267–306): on the checkerboard (Tait) graph of a tangle diagram, give each crossing the conductance
  `+1` or `−1` by its sign relative to the shading. Reidemeister II then puts two edges of opposite
  conductance in parallel (or series), which cancel exactly; Reidemeister III is a star–triangle
  move that holds for these weights; so the conductance between the boundary regions is an isotopy
  invariant of the tangle, and for rational tangles it is the tangle's fraction.
- **Goeritz (1933), Gordon and Litherland (1978):** the Laplacian of the signed Tait graph, reduced at
  one node, is a Goeritz matrix; its determinant is the link determinant `|Δ(−1)| = |V(−1)|`, an
  invariant of the closure.
- **Thistlethwaite (1987):** the Jones polynomial is a specialisation of the Tutte polynomial of the
  signed Tait graph; a q-dependent class invariant lives in the full state sum, not in one
  conductance per crossing.

## What the current probe does (read, not run)

`computations/probes/electrical_collision_network_probe.py` gives a positive crossing conductance
`q₀` and a negative one `q₀⁻¹`. Its "Reidemeister II" check (lines 308–315) subdivides one edge of
conductance `c` into two edges `2c` in series. That is not a Reidemeister II move: inserting
`σᵢσᵢ⁻¹` adds two crossings of opposite sign, which in the Tait graph are two edges with
conductances `q₀` and `q₀⁻¹` in parallel (or in series), and these do not cancel for `q₀ ≠ ±i`.
So the word-level network is expected not to be an invariant of the braid.

## Hypotheses and pass/fail (fixed now)

Setting: the probe's two-nucleon words `W(k₀, k₁; m)` on 6 strands, `(k₀, k₁) = (3, 3)`,
`m ∈ {1, 2, 3}`, read as tangles (open braids), terminals the probe's `bot_terminals[1]` and
`bot_terminals[5]`. Representatives of the same braid: the word itself, the word with `σᵢσᵢ⁻¹`
inserted at every position and every `i`, and the word after every applicable braid relation
(`σᵢσᵢ₊₁σᵢ ↔ σᵢ₊₁σᵢσᵢ₊₁`, far commutation). Arithmetic: exact rationals (`fractions.Fraction`);
`q₀` enters only as the exact rational `q = 6/5` and as a symbol in a second sympy pass, never as a
measured value.

- **H1 (word-level weights are not class-level).** With conductances `q, q⁻¹`, `R_eff` differs
  between some pair of representatives of the same braid. *Pass:* a difference is found. *Fail:* all
  representatives agree (then the current probe is already class-level and H2 is moot).
- **H2 (signed weights are class-level).** With Goldman–Kauffman conductances `±1`, `R_eff` (where
  it is defined; a zero determinant is recorded, not a failure) is equal on every representative of
  each `W(3,3;m)`. *Pass:* equal on all. *Fail:* any difference (a bug in the network builder, to be
  found before anything else).
- **H3 (what survives at class level).** Report the signed-conductance `R_eff` for `m = 1, 2, 3` and
  whether the word-level finding "R_eff falls as the bond strengthens" still holds. No pass/fail: the
  answer is recorded whichever way it goes.
- **H4 (where q can enter).** With conductances `±w(q)` the invariance of H2 holds for every `w`
  (an overall scale), and with `c(σ⁺) = a`, `c(σ⁻) = −b` it holds only when `a = b`. *Pass:* both
  verified symbolically on the RII and RIII local moves. *Fail:* another family keeps invariance
  (then record it).

## Out of scope

The bond-sign question, the Thomson localisation percentages and the figure. Each waits for this
probe's result; the figure is redrawn only after the owner sees the H1–H4 outcome.
