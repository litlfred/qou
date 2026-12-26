# Preregistration: the averaging, read in the ribbon category (2026-12-14)

Owner 19:56Z, *"pulling back to braided/ribbons on category, what does it say about the averaging? what are
combinatorial possibilities and weightings?"*. Committed before any number. Nothing wired. The `m_p/m_e` pin is CAL-1;
other CODATA values are comparison only.

## The ribbon picture (standard; Turaev 1994, Kassel GTM 155; Schur–Weyl–Jimbo duality)

In `Rep U_q(sl₂)`, `V^{⊗3} = V_{3/2} ⊗ M_{(3)} ⊕ V_{1/2} ⊗ M_{(2,1)}`, with the braid acting on the multiplicity
spaces (`dim M_{(3)} = 1`, `dim M_{(2,1)} = 2`). The categorical (pivotal) trace is `Tr(K β)`, and the quantum
dimensions are `[4]` for `V_{3/2}` and `[2]` for `V_{1/2}`, with `[2]³ = [4] + 2[2]`. On `V³`: `χ_{(3)} = 1`,
`χ_{(2,1)} = t − 1`. A weight sector with one or two `d` (uud or udd) holds one state of `V_{3/2}` (a Δ state) and one
state of each `V_{1/2}` copy (nucleon states).

## Averaging options (fixed list), as weights on the two blocks

| id | averaging | Δ block `(3)` | nucleon block `(2,1)` | value on `V³` |
|---|---|---|---|---|
| A1 | whole object, quantum dimensions (current `tr_M`) | `[4]/[2]³` | `[2]/[2]³` per unit of `χ_{(2,1)}` | `([4] + [2](t − 1))/[2]³` |
| A2 | whole object, classical dimensions | `4/8` | `2/8` | `(4 + 2(t − 1))/8` |
| A3 | weight sector per state (C3's `t/3`, before the K-weight) | `1/3` | `1/3` | `t/3` |
| A4 | nucleon pair mean (`[2]t/6`, the undressed-jump reading) | `[2]/6` | `[2]/6` | `[2]t/6` |
| A5 | nucleon isotypic block per state (the doublet alone) | `0` | `1/2` | `(t − 1)/2` |
| A6 | nucleon isotypic block, categorical: `Tr_{V_{1/2}⊗M}(Kβ)/(2·dim_q V_{1/2})` | `0` | `1/2` | `(t − 1)/2` (equal to A5: K is a scalar per weight and the `[2]` cancels) |

## Predictions

* A1 is exactly the identity `[2]³ tr_M = [4]χ_{(3)} + [2]χ_{(2,1)}`: the current production average is the
  quantum-dimension average over **both** blocks, so the nucleon's dressed mass contains the Δ quartet with weight
  `[4]/[2]³ ≈ 1/2`.
* All six agree at `q = 1` (value 1) and differ from A1 at second order or higher; A5 = A6 differs from A3 at fourth
  order (the hook result).
* For each, the dressed-mass re-solve of `q₀` and the muon carrier (as in the pair-mean diagnostic): A1 reproduces
  the current `q₀`; every other option moves the muon carrier by at least `0.01 %`.
* For the n–p split, the K-jump on each option is `h ×` (its nucleon-sector value); only options that keep the
  `(3)` block (A1–A4) give the wired `h t/3`; A5/A6 give `h(t − 1)/2`.
