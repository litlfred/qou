# Pre-registration: c₂ of the trace difference on the ruled γγ bond (bean qou-qqm4)

Written 2026-12-03 before the H₆ probe in this directory was run.

## Why the target moved

Bean `qou-qqm4` derived c₂ on the single-crossing interface letters of
`atom_braid_word_3A` (PRs #6521, #6920; product form proved in #7281). Those letters
are superseded for binding (owner rows 2026-11-21 and 2026-11-25 in
`docs/coordination/owner-rulings.md`; audit `2026-11-15-gg-rule-rescopes-old-letter-binding.md`).
The bond in use is the cheapest passing γγ word, `B = V(s)³ = (σ_s σ_{s+1}⁻¹)³`, `s = 2`
for two nucleons on strands 0–2 and 3–5 (card 1 of 2026-11-25). This probe asks the
bean's question on that bond.

## Object

Markov trace `tr` on H₆(q), convention D (`z = q³/(q²+1)`, weights `y_λ` from
`wedderburn_jones_markov.y_lambda_at`, two-row blocks only), normalised `tr(1) = 1`.
For a two-nucleon split word `Y`:

    Δ(Y) = tr(Y) − tr(Y·B),   expanded in ε with q = 1 + ε (the bean's convention),
    c_k = [ε^k] Δ(Y).

Cells:
- **G**: `Y = V(0)³ · V(3)³` (γγ nucleons, p = n).
- **P**: production p and n words of `atom_canonical_crossings(1,1, include_inter=False)`
  (cell P of F2c), for comparison only.

## Seen before writing this (disclosed)

A small sympy check on the irreducible 2-dim block of H₃, not on H₆:
- `V³ − 1 = O(ε²)` entrywise, and its ε² part is off-diagonal;
- `tr_{(2,1)}(V) = −1 − h²`, so by Cayley–Hamilton (det V = 1)
  `tr_{(2,1)}(V³) = 2 − 3h⁴ − h⁶`, `h = q − q⁻¹`.
- On the trivial and sign blocks `V = 1` exactly.

## Predictions (derived from the facts above, not from H₆ output)

1. **c₀ = c₁ = 0 for every Y**, because `B − 1 = O(ε²)`.
2. **Cell G: c₂ = c₃ = 0.** Y = 1 + O(ε²) (V³ at q = 1 is the identity permutation),
   so through ε³ only `tr(B − 1)` contributes; `B` lies in a shifted H₃, the Markov
   trace restricts to the H₃ Markov trace there, and every H₃ block character of
   `B − 1` is O(h⁴) = O(ε⁴).
3. **Cell G: c₄ ≠ 0.** It has two parts: `tr(B − 1)` at ε⁴ (the 2-dim block gives
   −3·16 = −48 times its H₃ weight at q = 1, sign: Δ gets +48·y) and the cross term
   `tr((Y − 1)(B − 1))` at ε⁴. No value is predicted for the cross term.
4. **Cell P: c₂ is generically nonzero** (Y at q = 1 is a nontrivial permutation, so
   `tr(Y₀ · [ε²](B − 1))` need not vanish). No value predicted.

If 2 fails, the restriction argument is wrong and is reported as such.

## Rules

Exact rational arithmetic only (sympy rational functions, then Taylor
coefficients as Rationals). No q₀, no AME, no fitted constant. Nothing is wired to
a dashboard, a content block or a witness consumed elsewhere. The result is reported
whether positive or negative.

## Addendum A (2026-12-03, written after the first run, before the test below)

First run (`gg_bond_c2_probe.py`, output `run1.out.txt`): P1, P2, P3 pass. **P4 fails**:
on the production nucleons c₂ = 0 too, and Δ starts at ε⁵. So something stronger than
the H₃ block argument kills c₂.

Proposed mechanism (Drinfeld–Kohno reading, not yet checked): V³ is a pure braid with
all pairwise linking numbers 0, so its O(h) term vanishes and its O(h²) term is, at
q = 1, a commutator of transpositions on strands {s, s+1, s+2}, i.e. a multiple of
c − c⁻¹ for the 3-cycle c on those strands. The q = 1 Markov trace is a class function
with tr(x) = tr(x⁻¹). Then c₂(Y) = κ·[tr(Y₀c) − tr(Y₀c⁻¹)], which flips sign under
Y₀ ↦ Y₀⁻¹ and vanishes whenever Y₀ is conjugate to Y₀⁻¹ by something commuting with c
(for example Y₀ an involution).

**Test, pre-registered:** Y = σ₀σ₁ ⊔ 1 (a 3-cycle at q = 1 on nucleon a, not an
involution) and its reverse σ₁σ₀ ⊔ 1. Predictions:
- A1: c₀ = c₁ = 0 for both (unchanged argument);
- A2: c₂(σ₀σ₁) = −c₂(σ₁σ₀);
- A3: at least one of them is nonzero (if both are 0 the commutator reading is wrong
  or c ± c⁻¹ pairs trivially here, and that is reported).

## Addendum B (written after run 2, before run 3)

Run 2 (`run2.out.txt`): A1 and A2 pass, **A3 fails**: c₂ = 0 for every split word tested,
3-cycles included. So the commutator reading does not explain the zero (A2 passed only as
0 = −0). Every word tried so far lies in H₃(0,1,2) ⊗ H₃(3,4,5), the nucleon-split
subalgebra. Hypothesis B: the zero is a property of that subalgebra, not of H₆.

**Test:** words containing σ₂ (the letter that crosses between the two nucleons):
σ₂, σ₂σ₃, σ₃σ₂, σ₁σ₂σ₃. Prediction B1: c₀ = c₁ = 0 (unchanged). Prediction B2: c₂ ≠ 0 for
at least one of them. If B2 fails, c₂ = 0 on all of H₆ tested and the mechanism is open.
