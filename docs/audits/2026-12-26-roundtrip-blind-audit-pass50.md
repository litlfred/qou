# RT-3 blind round-trip audit, pass 50 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–49: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked; "set aside" = checked and not an error. Findings only;
restatements and kind changes are owner decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on a tree with the
pass-48 and pass-49 records; first 20 of 22. Third batch of the blocks added
after pass 47 (population 1,099).

## 2. Lean proof classes

G 19, A 0, T 0, W 1. No `sorry`, `axiom` or `native_decide`.
Screens: no photon element in either form; no Markov parameter; no measured value.

Set aside after checking:
- P09 `lem:hyperbolic-volume-not-linear`: leg A read "every 2-braid closes to a
  torus link, so the only-if fails at m = 2". `Braid m` here has m + 1 strands
  (the module header: "exactly when there are at most two strands"), so m = 2 is
  three strands and the proof's Borromean witness applies. Not an error.
- P13 `thm:balanced-dualizing-rigid`: leg B asked whether `hX.exists_perfect` is a
  field. `IsBalancedDualizing` is a `def … : Prop` (`MathlibExt/DGBimodule/Balanced.lean:122`)
  and `IsBalancedDualizing.exists_perfect` is a theorem
  (`BalancedPerfect.lean:47`), so the proof is G.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:chen-signature-group-like | G | Part 4 divides by factorials (needs a ℚ-algebra); shuffles must be counted with multiplicity; path signature undefined in statement | agent |
| P02 | prop:uq-sl2-normal-form | G | Core module check left to `GWA.equiv` | agent |
| P03 | prop:quantum-six-j-q-racah | G | δ defined as q + q⁻¹ then "any element of R" in item 3; contiguous-relation step asserted | agent |
| P04 | prop:uqsl3-colour-casimir | G | Narrative proof is only Lean names; m = q^{-2/3} written over a general ring despite "no cube root assumed"; m is cosmetic in the Lean (both sides linear in m); eigenvalue q² + q⁻² + q⁻⁴ not bar-symmetric — check convention | verified (m linear), agent (rest) |
| P05 | prop:distribution-algebra | G | F must have zero constant term (unstated) | agent |
| P06 | thm:kauffman-crossing | G | Polynomial certificate deferred to the formal proof; a⁴ + δa² + 1 = 0 redundant given as = 1 | agent |
| P07 | prop:integer-spin-rank-three-levels | G | Selection-shaped iff on k; invertibility via L_j ⊗ L_j relies on self-duality and multiplicity-free fusion, unstated; contains its own proof | agent |
| P08 | prop:modular-branching-rule | G | Hecke relation for T_l not stated (implied (T − q)(T + 1) = 0, not the repository's σ convention); e used twice; long sketch | agent |
| P09 | lem:hyperbolic-volume-not-linear | G | Lean volume is simplicial volume normalised to tetrahedron = 1; narrative uses 8G (hyperbolic normalisation) — naming/normalisation mismatch, conclusion unaffected | agent |
| P10 | prop:noncommutative-jet | G | Needs g² = 1, unstated | agent |
| P11 | prop:basic-module-crystal-base | G | K_i and weight grading undefined; B_k commuting with E_i, Serre relations asserted | agent |
| P12 | thm:rees-rigid-dual | G | ~15 conjuncts in one statement; F₀ projective needed; non-finite case asserted in tail | agent |
| P13 | thm:balanced-dualizing-rigid | G | L only left noetherian; balanced dualizing complexes usually need two-sided noetherian | agent |
| P14 | prop:cone-sum-figure-eight-volume | G | F undefined; argument that D vanishes on ℝ misses z ≤ −1; (1 − p)² divisor decorative; Vol(4₁) = 2·Cl₂(π/3) correct | agent |
| P15 | prop:s5-genus-four-signature | G | Σψ² = 120 independent of every hypothesis; genus 4 and orders [2, 4, 5] hard-coded (derivable by Riemann–Hurwitz); finite checks (iii)–(iv) not shown | agent |
| P16 | prop:matrix-coefficient-coproducts | G | Tail claims the U_q(su(2)) coproduct "has the same form" without proof | agent |
| P17 | prop:dq-square-varying-parameter | G | Conjunct 3 restates `hLqi`; "vertical splitting" undefined; "new" term unexemplified | agent |
| P18 | prop:oq-su2-coend | G | Cup and cap called "the two duality maps" but do not satisfy the snake identity; q unit unstated; really O_q(SL₂) | agent |
| P19 | prop:infinite-ladder-screen | G | Needs r·|u| < 1 | agent |
| P20 | prop:gm-formal-group-law | W | `⟨multiplicativePtEquiv R τ, fun _ => rfl⟩`: existential re-exposes a definition, property by `rfl` | verified |

## 4. Owner decisions (none taken here)

1. P18: if the cup/cap pair fails the snake identity, the "duality maps" wording is wrong.
2. P09/P16: one normalisation of "volume" (simplicial, tetrahedron = 1, vs hyperbolic 8G).
3. P04: state the cube-root hypothesis or drop m = q^{-2/3}.
4. P08: state the Hecke relation convention.
