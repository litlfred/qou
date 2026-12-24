# The colour antisymmetriser: the N30 word factor, the cut, and the item-9 check

Follows `2026-12-07-colour-k-cable-symmetriser.md` (#12732), `…-trace.md` (#12742/#12745) and
`2026-12-07-colour-weight-from-trace.md` (PR #12785, which proves the antisymmetriser trace, the
column cap `tr_alt_rowCap` and the colour singlet `tr_singlet`; none of that is redone here).
Pure algebra over a commutative ring; no measured value; no division.

## Literature first

* The `q`-antisymmetriser of `H_n(q)` is the image of the `q`-symmetriser under the involution
  `T_i ↦ −q T_i⁻¹` (equivalently the parameter swap `q ↦ −q⁻¹` on the coset weights);
  Gyoja, *Osaka J. Math.* 23 (1986); Dipper–James, *Proc. LMS* 52 (1986) §3; Mathas,
  *Iwahori–Hecke algebras and Schur algebras of the symmetric group* (AMS ULECT 15, 1999) ch. 3.
* At the `sl_N` Markov parameter, the antisymmetriser on `N + 1` strands has zero trace:
  Wenzl, *Invent. Math.* 92 (1988) §3 (the `(1^{N+1})` weight vanishes on the `sl_N` quotient);
  the Lean statement is PR #12785's `tr_alt_rowCap`.
* The sign by which an antisymmetriser absorbs a crossing (`−q⁻¹` for `T_i`, `−q` for `T_i⁻¹`)
  is the standard one: e.g. Kassel–Turaev, *Braid Groups* (GTM 247) §4.

## Preregistration (written before any Lean)

**Setting.** A `MarkovTrace` with `BraidedTower`, `g_m² = h g_m + 1` and `q h + 1 = q²`.
Put `q̄ := h − q`. (In `H_n(q)`, `h = q − q⁻¹`, so `q̄ = −q⁻¹`.)

**Claim A (no extra hypothesis).** `q̄ h + 1 = q̄²`. Hence `Alt b k := Sym T q̄ b k` satisfies every
hypothesis of `CableSymmetriser`, and
(i) `Alt · g_i = q̄ · Alt` and `Alt · g_i⁻¹ = (q̄ − h) · Alt = (−q) · Alt`, for every cable
generator `b ≤ i < b + k` (`sym_mul_ginv` gives the scalar `q̄ − h`, and `q̄ − h = −q`).

Check by hand: `q̄² − q̄ h = q̄ (q̄ − h) = (h − q)(−q) = q² − q h = 1`.

**Claim B (the N30 word factor).** For a word `w = g_{i₁}^{ε₁} ⋯ g_{i_r}^{ε_r}` in the cable
generators, with `n₊` positive and `n₋` negative letters,
`Alt · w = q̄^{n₊} (−q)^{n₋} · Alt`. In `H_n(q)`: `(−q⁻¹)^{n₊}(−q)^{n₋}`, the factor named in N30.

**Claim C (cut and chain).** `colour_cable_cut` and `colour_cable_chain` hold with `P = Alt`.

**Claim D (trace at any `z`).** `tr(Alt b k) = Π_{m<k} (1 + z q̄ Σ_{j≤m} q̄^{2j})`.

**Claim E (item 9 consistency).** Division-free:
`(q² + 1) z₂ = q³` and `(q⁴ + q² + 1) z₃ = q⁵` give
`(q² + 1)(q⁴ + q² + 1)(z₂ − z₃) = q³`. The item-9 weight statements are the column cap
(`w_(1³)(z₂) = 0`: `tr_alt_rowCap`, `N = 2`) and the singlet (`w_(1³)(z₃) = [3]⁻³`:
`tr_singlet` divided by `symScalar(−q⁻¹, 2) = q̄³ [2][3]`). #12772 T1 (the `z₃` pivotal on
`W = V ⊕ det⁻¹` restricts to convention D on `V^{⊗n}`) is a statement about the submodule
`V^{⊗n} ⊂ W^{⊗n}`, whose Markov ratio is `z₂`; the Wenzl `z₃` trace is the trace on `W^{⊗n}`.
Preregistered expectation: no contradiction; the ledger should name the module each trace lives on.

**What would refute it.** A failing absorption on some letter (B), or an exact check in (E) that
gives a nonzero difference where the ledger says zero, or the reverse.

**Exact test (preregistered).** In exact rationals at `q = 3/2`, on the 2-dimensional (`gl₂`) and
3-dimensional (`gl₃`) Jimbo representations of `H₃(q)` (Jimbo `R`-matrix, quantum trace with
`K^{2ρ}`): (a) the normalised quantum trace of `Alt₂` vanishes on `V^{⊗3}` and equals
`[3]⁻³ · symScalar` on `W^{⊗3}`; (b) the Markov ratio on `V^{⊗n}` computed inside `W^{⊗n}`
(restricted pivotal) is `z₂` for `n ≤ 4`, and on `W^{⊗n}` it is `z₃`.

## Result

Every preregistered claim holds. Lean: `QOU/MassTheory/MTower/ColourAntisymmetriser.lean`
(`scripts/lean-verify.sh` clean, sorry-free; `#print axioms`: `propext`, `Classical.choice`,
`Quot.sound`, and only `propext`, `Quot.sound` for `z2_sub_z3`).

| Lean | Statement |
|---|---|
| `qbar_hqh` | `q̄ h + 1 = q̄²` for `q̄ = h − q`, from `q h + 1 = q²` alone (Claim A). |
| `alt_mul_g`, `alt_mul_ginv` | `Alt · g_i = q̄ · Alt`, `Alt · g_i⁻¹ = (−q) · Alt` on every cable generator. |
| **`alt_mul_word`** | `Alt · w = q̄^{n₊} (−q)^{n₋} · Alt` for a signed cable word (Claim B, the N30 factor). |
| `tr_alt` | `tr(Alt b k) = Π_{m<k} (1 + z q̄ Σ_{j≤m} q̄^{2j})`, any `z` (Claim D). |
| `alt_cable_cut`, `alt_cable_chain` | the cut and the chain with antisymmetriser interfaces (Claim C). |
| `z2_sub_z3` | `(q²+1)(q⁴+q²+1)(z₂ − z₃) = q³` (Claim E, first half). |

Stating the antisymmetriser at `q̄ = h − q` needs no hypothesis `q q̄ = 1`: the relation
`q h + 1 = q²` already makes `q` invertible with inverse `q − h`. PR #12785 states the same element
as `Sym T (−q̄)` with `h = q − q̄`; the two agree on the Hecke tower. The route through the dual
tower `g' = −g⁻¹` (inventory item 1) is not needed: the substitution of the weight alone gives
every theorem.

**Exact test** (`probes/colour_antisymmetriser_item9_probe.py`, run with `python3 -I`; output below; exact rationals,
`q = 3/2`, Jimbo `gl₃` `Ř` with `Ř² = (q − q⁻¹) Ř + 1`, quantum trace with `K^{2ρ}`):

* `z₂ − z₃ = 216/1729`, equal to `q³/((q²+1)(q⁴+q²+1))`.
* (a) on `V^{⊗3} ⊂ W^{⊗3}` the normalised trace of `Alt₂` is `0`; on `W^{⊗3}`,
  `tr(Alt₂)/symScalar = 46656/2352637 = [3]⁻³`.
* (b) for `n = 2, 3, 4`, the Markov ratio is `z₂` on `V^{⊗n}` (with the restricted `gl₃`
  pivotal) and `z₃` on `W^{⊗n}`; both checks pass and they distinguish the two values.

**Item-9 reading.** No contradiction. #12772 T1 and the `z₂` column of item 9 are the same
trace: the trace on the submodule `V^{⊗n}`. The `z₃` column is the trace on `W^{⊗n}`, which needs
the `gl₃` braiding on `W` (the datum `LeviColourGl3Braiding`, no instance). The two weight vectors
are non-proportional because they live on different modules: `Λ³V = 0` (column cap) and
`Λ³W ≅ 𝟏` (singlet). Proposed ledger wording, to go into item 9 after #12785 merges (the mass-tower
thread owns that file until then and agreed to this):

> The two parameters are the Markov ratios of one braiding on two modules: on `V^{⊗n}` the ratio is
> `z₂`, also when `V^{⊗n}` is read inside `W^{⊗n}` for the Levi object `W = V ⊕ det⁻¹` (#12772 T1),
> and on `W^{⊗n}`, with the `gl₃` braiding datum `LeviColourGl3Braiding`, it is `z₃`. The weight
> `w_(1³)` is the column cap at `z₂` (`tr_alt_rowCap`, `N = 2`) and the colour singlet at `z₃`
> (`tr_singlet`). *Open:* an instance of `LeviColourGl3Braiding` inside the aether, which is what
> constructing `W₃` at level `r = 3` now means.
