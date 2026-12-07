# C_q replaced by a proof; a non-trivial Δ⁽ⁿ⁾ (bean qou-alds, red-team gap 8)

Date: 2026-12-04. Front D of the physics-gap closure (`gg-derivation-chain-red-team.md` §3 gap 8).
Lean (sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound` only), split per §7c and
the per-theorem strangler:
- `lean/QOU/MassTheory/OcneanuCoherentTower.lean`: generic (any field / commutative ring);
- `lean/QOU/MassTheory/OcneanuCoherentTowerBounds.lean`: the `ℝ`-carrier instances, no analysis;
- `lean/QOU/Transcendental/MassTheory/OcneanuCoherentTowerReal.lean`: the one archimedean step
  (T3, the infinite geometric sum `tower_sum_closed`).

## Literature first

- Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126
  (1987), §5: the Ocneanu trace exists at every `z` and is a single functional on `H_∞`.
- Kerov (1993); Féray–Méliot, *Asymptotics of q-Plancherel measures*, Def–Prop 2.1: central
  (coherent) measures on the Young graph give level-independent path statistics.
- Vershik–Kerov (1977): the classical limit-shape argument the old `C_q/(k−3)` rate imitated.

The coherent-weight mechanism is classical. What is new here is that it is now formal for the
weights the mass actually uses, at every level, by reusing `sum_addable_ocneanuWeight` (on main,
proved by interpolation in `z`).

## Result 1: C_q = 0 for the trace weights

`ocneanu_coherent`: the Ocneanu weights `w_ν(q, z)` are coherent on the whole Young graph, every
level, every `z`, generic `q`. With `CoherentBranching.fraction_exact` this gives
`ocneanuFraction_exact`: the branching fraction `f_μ^{(j)}` is the same at every level `j`, and equals
`w_μ / Σ_ν w_ν` (`ocneanuFraction_eq`). Over `ℝ` with `1 < q`, `ocneanuConvergenceBound` discharges
the `SkewSYT.ConvergenceBound` shape for the real fraction with any positive constant. The sharp
constant is `0`. The fitted `C_q ≈ 0.088` is not replaced by another number. The deviation it
was sized to absorb is zero.

Scope. The weight `d_q(λ)²/[k]_q!` written in the old `SkewSYT` §11 docstring is not a trace weight
and is not coherent; no rate is claimed for it. Convention D is the case `z = z_D`.

## Result 2: Δ⁽ⁿ⁾ is constant along the Hecke tower

`tr_heckeInclLE`: a Markov trace family does not see the inclusion level. So the level-`n`
binding `Δ⁽ⁿ⁾ = tr_{m+n}(ι x) − tr_{m'+n}(ι y)` is the constant `tr_m x − tr_{m'} y`
(`levelBinding_eq`). `markovBindingDeltaMax` is an instance of `JetTowerUniformDeltaMax` with
`Δ_max = |tr_m x − tr_{m'} y|`, and it is not the retired `δ ≡ 0`: for `x = 1`, `y = σ₀`,
`Δ⁽ⁿ⁾ = 1 − z` at every level (`levelBinding_one_sigma`), realised over `ℝ` by the Ocneanu trace
at every `q > 1` (`ocneanuOneSigmaPair`). The tower sums in closed form:
`Σ_{n≥1} r^n Δ⁽ⁿ⁾ = Δ · r/(1 − r)` for `0 ≤ r < 1` (`tower_sum_closed`).

**Reading, not theorem.** Result 2 is the brane-tower `Δ⁽ⁿ⁾` of `prop:jet-tower-convergence` only
under the identification "the level-`n` mass of a word is its Markov trace after `n` Hecke
inclusions". The recursive tower `A_{n+1} = A_n ⊗ Ω¹(A_n)` is not proved here to act that way. The
def is not a global instance, so no `[JetTowerUniformDeltaMax ρ]` hypothesis is discharged silently.
Under that reading the corpus observation "Δ⁽ⁿ⁾ roughly constant; each level smaller by exactly
ℏ_q²" (`rem:jet-tower-convergence-context`) is exact. The tower factor then reduces to the ruled
`ℏ_q^{2n}` weight alone (`qou-y3bm` unchanged).

## Not changed

No paper prose, no compute, no master parameter. Changing `rem:jet-tower-convergence-context` or
retiring the `ConvergenceBound` class needs the owner's card.
