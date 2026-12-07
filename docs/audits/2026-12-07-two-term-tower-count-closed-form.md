# The two-term mass tower in slot counts: binding is quadratic in (Z, N)

Issue #12590. Owner card 2026-12-07, choice "C. Both, A first". Lean:
[`QOU/MassTheory/TwoTermTowerCounts.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TwoTermTowerCounts.lean).
Pure algebra; no measured value enters any statement or proof.

## Statement

`conj:mass-endomorphism-tower` is, on slot volumes `V₀, …, V_{n−2}`,
`𝔪 = |∏ Vᵢ| + Σᵢ g(Vᵢ) + w Σ_{i<j} g(Vᵢ Vⱼ)` with `g(x) = −Li₂^q(−|x|)`, `w = z²`.
The Lean file keeps `g` and `w` abstract.

1. **Induction step** (`pairSumL_append`). Appending slots `l₂` to `l₁` adds the pair sum of
   `l₂` and the cross sum `Σ_{v∈l₁, u∈l₂} g(vu)`. Adding a nucleon to a chain atom word appends
   its two slots and one interface slot, so the tower at `A + 1` is the tower at `A` plus terms
   that couple the new slots to every old slot.
2. **Order and counts** (`core_perm`, `core_expand`). The two sums do not depend on slot order,
   and on `c` copies of each value they are functions of the counts (`countCore`).
3. **Closed form** (`binding_closed_form`). For the chain atom slot list
   `p₁, p₂` (each `Z` times), `n₁, n₂` (each `N` times), `bpp` (`Z − 1`), `bpn` (1), `bnn` (`N − 1`)
   against the free list (unit in all `A − 1` interface slots), with `Z = a + 1`, `N = b + 1`,

   `2B(a, b) = c00 + c10 a + c01 b + c20 a² + c11 ab + c02 b²`,

   where `B = core(free) − core(atom)` and the coefficients are explicit linear combinations of
   values of `g` (Lean defs `c00` … `c02`, doubled so that the file is division-free over any
   commutative ring; merge gate `base-ring`).
4. **Recursion** (`binding_step_Z`, `binding_step_N`) and **constant second differences**
   (`binding_second_diff_Z = 2 c20`, `binding_second_diff_N = 2 c02`, `binding_mixed_diff = c11`).
5. **No saturation** (`binding_diag`, `kappa_eq_zero_of_linear`). On `Z = N = n + 1`,
   `2B = κ n² + (c10 + c01) n + c00` with `κ = c20 + c11 + c02`. If `B` is affine in `n`, then `2κ = 0`.
   Each of `c20, c11, c02` is `w` times the change in pair interaction when a unit interface slot
   is replaced by a bond slot, for example
   `c20 = w ((g(1·1) − g(bpp·bpp)) + 2(g(p₁·1) − g(p₁·bpp)) + 2(g(p₂·1) − g(p₂·bpp)))`.
   So the `A²` growth comes only from the all-pairs term.
6. **Product term** (`prod_atom`): atom product = free product · `bppᵃ · bpn · bnnᵇ`.

## What is not in Lean

- That the production word carries exactly these seven slot values (with `bpp = z`) is a fact
  about `atom_braid_word_3A`, checked numerically by `exact_atom_trace.py` (#10481), not proved.
- The sign and size of `κ` at a given `q` are not stated. Illustration only, not a proof input:
  evaluated with the 2026-11-29 probe values, B/A runs 0.75 (²H), 4.65 (¹²C), 9.41 (²⁴Mg), 22.6 (⁵⁶Fe),
  i.e. linear growth in A, consistent with `κ ≠ 0`.

## Literature

The regrouping of a pair sum over a multiset into counts, and the A² growth of an all-pairs
energy without a saturating mechanism, are standard (cluster/Ursell expansions; the saturation
of nuclear binding is the classical reason a pure pair sum with all pairs fails, Bethe–Weizsäcker).
The corpus already proves the Ursell regrouping for this tower
(`QCalculus/BraidKnot/TowerUrsellConnected.lean`, `pairSum_regroup`) and that the `z²` weight is
the disconnected moment (`prop:mtower-markov-moves`). This file adds the closed form for the
production chain word.

## Verification

`lean -DautoImplicit=false -s 65536` on the restored v4.24.0 cache: exit 0, no warnings.
`#print axioms` on the main theorems: `propext`, `Classical.choice`, `Quot.sound` only.
