import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic

/-!
# Mirror-pair bond scaling — the isospin split generalizes to `(a/b)^{d(A−1)}`

The general law behind the just-landed A=3 identity
`triton_helium3_split : T/³He = (a/b)²`
([`BondWeightIsospinSplit.lean`](./BondWeightIsospinSplit.lean), PR #3841,
bean `qou-r1sr`). Same Mayer/Ursell pairwise (`b₂`) setting: each nucleon–nucleon
bond `(x,y)` carries the inverse-product ideal-gas weight `w(x,y) = 1/(τx·τy)`,
`a := τ(proton)`, `b := τ(neutron)`; a nucleus' aggregate is the product of its
bond weights.

For a nucleus with `Z` protons and `N` neutrons the pairwise bonds are
`C(Z,2)` `pp`-bonds (weight `a⁻²` each), `C(N,2)` `nn`-bonds (`b⁻²`), and `Z·N`
`pn`-bonds (`(ab)⁻¹`). The total `a`- and `b`-exponents of the *bond-trace
product* `∏ τx·τy` collapse to a single factor `A−1`:

`2·C(Z,2) + Z·N = Z(Z−1) + ZN = Z(A−1)`,  likewise `N(A−1)`,  `A = Z+N`.

So the whole pairwise cluster level is governed by **one** exponent `A−1`.
Two consequences, both proved here (with `m := A−1` kept as a free `ℕ` so the
statements are clean `CommMonoid` / `[CommRing R]` unit-group `Rˣ` identities — no
`ℕ`-subtraction; the physical `m = A−1` is instantiated in the corollaries):

* **scaling law** `bondTraceProduct Z N m = (a^Z · b^N)^m` — the pairwise level
  is a single `m`-th power of the "nucleon content" monomial `a^Z b^N`;
* **mirror-pair split** for the pair `(Z, Z+d) ↔ (Z+d, Z)` (isospin gap `d`,
  shared `A`), the aggregate ratio is exactly `(a/b)^{d·m}` — the degeneracy
  break a type-blind bond model gives as `1`.

Recoveries / predictions (instantiating `m = A−1`):
`(Z,d,A) = (1,1,3)` ⇒ `(a/b)²` — recovers `triton_helium3_split` (T/³He);
`(3,1,7)` ⇒ `(a/b)⁶` — the ⁷Li/⁷Be pairwise prediction (new).

Scope (§7c + the sibling's own note): this is a **generic commutative-ring (`Rˣ`)**
algebraic identity (no `ℝ`, no ordering, no field assumption); the archimedean
`a,b := tr_M` at `q₀` lives in the witness. It isolates the pairwise (`b₂`)
isospin-scaling law; it does **not** close the extensivity gap (the open magnitude
is the connected `b₄` term, orthogonal to this pairwise object). The exponent
`d(A−1)` growing with `A` makes the pairwise model's over-scaling for heavier
mirrors explicit — a feature, not a fit.

Background: the Mayer–Ursell cluster (`b₂`/pairwise) expansion of statistical
mechanics; see `BondWeightIsospinSplit.lean` for the A=3 special case and the
`qou-r1sr` grounding witness.
-/

namespace QOU.MassTheory

/-- Inverse-product (Mayer ideal-gas) bond weight `w(x,y) = (x·y)⁻¹` in `Rˣ`. -/
def bondWeightM {R : Type*} [CommRing R] (x y : Rˣ) : Rˣ := (x * y)⁻¹

/-- The **bond-trace product** of a nucleus `(Z,N)`: the product of `τx·τy` over
all pairwise bonds, whose collapsed exponents are `Z·m` on `a` and `N·m` on `b`
with `m := A−1`. Kept with the multiplicity `m` free (a `ℕ`), so no
`ℕ`-subtraction enters. -/
def bondTraceProduct {M : Type*} [Monoid M] (Z N m : ℕ) (a b : M) : M :=
  a ^ (Z * m) * b ^ (N * m)

/-- The pairwise **aggregate** of `(Z,N)` in `Rˣ`: the product of the inverse-product
bond weights, i.e. the reciprocal of the bond-trace product. -/
def pairAggregate {R : Type*} [CommRing R] (Z N m : ℕ) (a b : Rˣ) : Rˣ :=
  (bondTraceProduct Z N m a b)⁻¹

/-- **Scaling law.** The bond-trace product is a single `m`-th power of the
nucleon-content monomial: `bondTraceProduct Z N m = (a^Z · b^N)^m`. The entire
pairwise cluster level is governed by the one exponent `m = A−1`. -/
theorem bondTraceProduct_eq_pow {M : Type*} [CommMonoid M] (Z N m : ℕ) (a b : M) :
    bondTraceProduct Z N m a b = (a ^ Z * b ^ N) ^ m := by
  unfold bondTraceProduct
  rw [mul_pow, ← pow_mul, ← pow_mul]

/-- **Mirror-pair isospin split (general law).** For the mirror pair
`(Z, Z+d) ↔ (Z+d, Z)` (isospin gap `d`, shared mass number, shared multiplicity
`m = A−1`), the aggregate ratio in `Rˣ` is exactly `(a/b)^{d·m}` — the split a
type-blind bond model gives as `1`. -/
theorem mirror_pair_split {R : Type*} [CommRing R] (Z d m : ℕ) (a b : Rˣ) :
    pairAggregate Z (Z + d) m a b / pairAggregate (Z + d) Z m a b = (a / b) ^ (d * m) := by
  unfold pairAggregate bondTraceProduct
  rw [inv_div_inv, Nat.add_mul, pow_add, pow_add]
  have hnum : a ^ (Z * m) * a ^ (d * m) * b ^ (Z * m)
      = a ^ (d * m) * (a ^ (Z * m) * b ^ (Z * m)) := by
    rw [mul_assoc, mul_comm (a ^ (Z * m)), mul_assoc, mul_comm (b ^ (Z * m))]
  have hden : a ^ (Z * m) * (b ^ (Z * m) * b ^ (d * m))
      = b ^ (d * m) * (a ^ (Z * m) * b ^ (Z * m)) := by
    rw [← mul_assoc, mul_comm _ (b ^ (d * m))]
  rw [hnum, hden, div_eq_mul_inv, mul_inv_rev, ← mul_assoc, mul_assoc (a ^ (d * m)),
    mul_inv_cancel, mul_one, ← div_eq_mul_inv, ← div_pow]

/-- **Recovery of the A=3 identity** `triton_helium3_split`: `(Z,d,A) = (1,1,3)`,
so `m = A−1 = 2`, giving the T/³He split `(a/b)²`. -/
theorem triton_helium3_recovered {R : Type*} [CommRing R] (a b : Rˣ) :
    pairAggregate 1 2 2 a b / pairAggregate 2 1 2 a b = (a / b) ^ 2 := by
  simpa using mirror_pair_split 1 1 2 a b

/-- **New prediction, ⁷Li/⁷Be**: `(Z,d,A) = (3,1,7)`, so `m = 6`, giving the
pairwise mirror ratio `(a/b)⁶`. (Pairwise `b₂` level only — the large exponent is
the model's explicit over-scaling for heavier mirrors, not a closure.) -/
theorem li7_be7_pairwise_prediction {R : Type*} [CommRing R] (a b : Rˣ) :
    pairAggregate 3 4 6 a b / pairAggregate 4 3 6 a b = (a / b) ^ 6 := by
  simpa using mirror_pair_split 3 1 6 a b

end QOU.MassTheory
