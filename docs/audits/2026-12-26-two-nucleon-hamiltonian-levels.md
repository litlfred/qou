# The paper's Hamiltonian on two nucleons: scale, sign and spin (2026-12-26)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. No measured value is used or compared. Continues `2026-12-24-two-nucleon-bond-operator.md`.
Write `d = [2] = q + q⁻¹`, `ħ = 1 − q⁻¹`, `x = ln q`, and `n/2` for the total isospin of the strands `X`.

## Literature first

The spinor construction of `N` is the first-principles thread's (its chain, section 5a); its traceless part has the form of the Dirac operator of Bibikov and
Kulish on `SU_q(2)` (q-alg/9608012), by that thread's reading. The Legendre transforms are those of `def:categorical-hamiltonian`
(`QOU/Core/CategoricalHamiltonianLegendre.lean`). I did not search the literature for the levels computed here.

## What is assumed

1. `N` = the spinor strand `V` passed once around `X`, minus 1, and `P` = its closure over `V`, divided by `d`. This is a construction, not adopted by the owner.
2. The eigenvalues of the double braiding (standard, cited). On `V ⊗ X`, `N` has the value `ν₊ = qⁿ − 1` or `ν₋ = q^(−n−2) − 1`, by how the spinor
   strand couples, and `P = f(n)/d`, `f(n) = q^(n+1) + q^(−n−1) − d`. For `n = 0` only `ν₊ = 0` occurs.
3. The state sits on one such level. No rule gives the level of a nucleus.

## 1. The scale is not free under this construction

Assumption 1 gives `c = 1/[2]`, positive. The size and sign of `c` are then settled. The sign of the *energy* is not, as follows.

## 2. Two forms of the Hamiltonian disagree in sign

`def:categorical-hamiltonian` has two forms: `L₂ − L₀`, and the canonical one, which it evaluates at unit clock momentum. Without the matter term, in
`QOU/Nuclear/TwoNucleonHamiltonianLevels.lean` over a commutative ring (signs over an ordered one):

| Level | `L₂ − L₀` | Unit momentum |
|---|---|---|
| isospin 0 | 0 | 0 (`isospin_zero`) |
| `ν₊`, `n ≥ 1` | `≤ 0` when `((q−1) q c ν₋)² ≤ 1`; lowest order `−n² x²` | lowest order `−n² (n+2) x⁴` |
| `ν₋`, `n ≥ 1` | `≤ 0` when `((q−1) q c ν₊)² ≤ 1`; lowest order `−(n+2)² x²` | `≥ 0` for `q ≥ 1`; lowest order `+n (n+2)² x⁴` |

Theorems: `velocityForm_up_nonpos`, `velocityForm_down_nonpos`, `momentumForm_down_nonneg`. The lowest orders are symbolic expansions, not Lean. The zero at isospin 0
in the second column is that of the formula after `4 L₂` is cancelled (`momentumForm_legendre`); the Legendre transform itself needs `L₂ ≠ 0`.

Both are values of one canonical Hamiltonian, at different clock momentum: `Π = 2 L₂ + L₁` (clock rate one) gives `L₂ − L₀`, and `Π = 2 L₂` gives the second
column. The definition says that every energy in the paper is a projection of the canonical one; it does not say which momentum a nucleus has.

So with `L₂ − L₀` an isospin 1 pair lies below an isospin 0 pair on both levels, and with the unit momentum form it lies above on the `ν₋` level. The
isospin dependence, and with it the sign of a symmetry term, is **not** settled by the definition as it stands.

### Is the energy bounded below on all levels?

Without the matter term, with `c = 1/[2]`, for all `n ≥ 0`. By hand from the factorised forms; `velocityForm_up_le` is the Lean step for the first row.

| Form | `q > 1` | `0 < q < 1` |
|---|---|---|
| `L₂ − L₀` | not bounded below for `q ≤ r`, where `r ≈ 2.206` is the real root of `q³ = 2q² + 1`; bounded for `q > r` | not bounded below |
| Unit momentum | not bounded below for `q ≤ s`, where `s ≈ 3.196` is the real root of `q³ = 3q² + 2`; bounded for `q > s` | bounded below |

For `q > 1` the falling level is `ν₊`; for `q < 1` with `L₂ − L₀` it is `ν₋`. So for `q` slightly above 1 neither form has a lowest state among all levels,
unless the state or the matter term limits which levels occur.

## 3. The matter term

`L₀` also has `q⁻¹ ψ* ⊗ ∇ψ`. On one level with `|ψ|² = w` it adds `−q⁻¹ w ν` to `L₂ − L₀`. For small `x` this is `−w n x` on `ν₊` and `+w (n+2) x` on
`ν₋`. It is of first order in `x`, so for fixed `w > 0` and small `x` it outweighs section 2, and its sign depends on the level. By hand.

## 4. Ordinary spin

The spinor strand is a strand of `V`, braided with `X` by the one quantum group of the aether. So the two levels say how it couples to *isospin*. The paper's
nucleon block has `V_spin` and `V_iso` with independent actions (`nucleon-q-tensor-element`). If the spin strand belongs to `X`, the operator sees only the total
of spin and isospin. If it does not, the operator does not see it. In neither case does it give a value for a spin 1 pair of isospin 0 that differs from its
own rule for the total. A second, independent action is needed for ordinary spin, and nothing in the operator supplies it. By argument, not Lean.

## 5. What is missing, as statements

* the clock momentum at which the canonical Hamiltonian is the energy of a nucleus;
* which level a nucleus occupies, and the norm of its state;
* an action of spin independent of isospin;
* distance: the first-principles thread shows that the Reeb part of this connection is flat, so none comes from it.

No symmetry energy and no pairing strength follows.
