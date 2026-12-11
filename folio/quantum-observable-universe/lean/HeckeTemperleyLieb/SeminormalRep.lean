import HeckeTemperleyLieb.TableauCells
import HeckeTemperleyLieb.SeminormalParam
import HeckeTemperleyLieb.SeminormalRepRing
import HeckeTemperleyLieb.GenericParameterReal

/-!
# `QOU.SchurWeyl.SeminormalRep` — the generator matrices on all of `SYT μ` (bean `qou-gjg6`)

Step (ii) of the general-`λ` construction, taking **route (c)** of the three recorded in
bean `qou-7xt3`: rather than building an object for "the `⟨s_k, s_{k+1}⟩`-orbit" and
assembling block-diagonally, define the generator matrix on *all* of `SYT μ` at once, with
the per-generator trichotomy (`axialDist_trichotomy`) supplying the case split, and use the
orbit-local identities (`Orbit3Braid`, `Orbit6Braid`, `seminormalBlock`) only as the
algebraic content of the relations.

Why (c) rather than (a) or (b): the `s_k`-action `swapTableau` is **partial** — defined only
under `SwapAdmissible` — so an "orbit" is a connected component under partial moves, not a
group orbit, and formalising that notion is itself the work.  Routes (a) and (b) both force
one to build the per-orbit basis correspondence that makes `Orbit3Braid`/`Orbit6Braid`'s
explicit index orderings usable.  Indexing the matrix by `SYT μ` directly sidesteps the
correspondence: there is no re-indexing to justify.

## What is delivered here

* `offDiag q d` — the off-diagonal entry of a size-`2` orbit pair, carrying the orientation
  convention: the member with **negative** axial distance is "first" and its column gets
  `1 + a(d)·a(-d)`; the other gets the plain `1`.  This is the asymmetry of the
  square-root-free (seminormal, not orthogonal) form, and it is the convention fixed by the
  verified `(2,1)` instance and used throughout `Orbit3Braid` / `Orbit6Braid`.
* `genMat q k` — the matrix of `σ_k`, indexed by `SYT μ` on both sides:
  - the diagonal is `a(axialDist T k)` **uniformly**, which is what makes the trichotomy a
    case split on *block size* only: at axial distance `±1` (a size-`1` orbit) `a` is the
    scalar `q` resp. `-q⁻¹`, by `seminormalParam_one` / `_neg_one`;
  - the entry at `(s_k·T, T)` is `offDiag`, when the swap is admissible;
  - everything else is `0`.
* `genMat_diag`, `genMat_of_not_admissible`, `genMat_apply_of_ne` — the computation rules.
* `genMat_quadratic` — **the Hecke quadratic relation `σ² = (q - q⁻¹)σ + 1`, on all of
  `SYT μ` at once**, for arbitrary shape.  This is what route (c) was chosen for: the
  relation is proved *globally*, not one orbit at a time and then glued.

## Scope

**All three Hecke relations are proved on all of `SYT μ`, unconditionally** —
`genMat_quadratic`, `genMat_far_comm`, and `genMat_braid`.  No hypothesis on the orbit: the
braid dispatches on three admissibility flags to seven shape theorems (sizes `1`, `2` in two
orientations, `3` in three positions, and the generic `6`), with every further hypothesis
those need *derived* through the classification iffs in `TableauCells`.

**The proofs live in `SeminormalRepRing`**, which states all of this over any commutative
ring with a chosen inverse `qi` of `q` and the hypothesis `SeminormalRing.Generic q qi`.  This
file keeps the field-valued definitions (so `genMat` still has `seminormalParam q d` on the
diagonal), identifies them with the ring ones at `qi = q⁻¹` (`seminormalParam_eq_ring`,
`genMat_eq_ring`, valid for every `q`), and reads the three relations off the ring theorems
with `generic_of_field`.  The orbit-shape lemmas of the braid are stated only in
`SeminormalRepRing`.

The quadratic is the *easy* one of the three, and it is worth saying why: it is
**column-local**.  Each column of `genMat` has support in `{T, s_k·T}`
(`sum_mul_genMat_column`), so `(M²)_{·,T}` never sees a third tableau and the identity
reduces to a `2 × 2` Cayley–Hamilton — trace `q - q⁻¹` by `seminormalParam_add_neg`,
determinant `-1` by `offDiag_mul_neg`.  The braid relation is not column-local: it mixes
`σ_k` and `σ_{k+1}`, whose supports differ, and that is exactly the content of
`Orbit3Braid` / `Orbit6Braid`.

Refs:
- [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974) — the seminormal form.
- [ram1997] Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*,
  https://doi.org/10.1112/S0024611597000373 — the axial-distance formulas.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal

namespace SeminormalRep

variable {μ : YoungDiagram} {K : Type*} [Field K] (q : K)

/-- `Matrix`'s ring structure needs decidable equality on the index type as well as
finiteness.  Over a field this file takes the classical one; `SeminormalRepRing` takes it as
a hypothesis.

The **`Fintype` is deliberately not redeclared here**: `YoungTableaux.lean` already provides
`instFintypeStandardYoungTableau`, which is in scope transitively, and a second
`Fintype.ofFinite` instance on the same type would be a genuine diamond — `dLambda` is
*defined* as `Fintype.card (SYT lam)`, so two instances would give two cardinals and break
any reindexing along `Fintype.equivFin`. -/
noncomputable instance instDecEqSYT : DecidableEq (StandardYoungTableau μ) :=
  Classical.decEq _
/-- The off-diagonal entry of a size-`2` orbit pair, at axial distance `d` **as measured in
the source tableau**.  The negative-distance member is the "first" of the pair and its
column carries `1 + a(d)·a(-d)`; the other carries the plain `1`.

The asymmetry is not a choice of presentation: `seminormalBlock` is the square-root-free
form, which is not symmetric under exchanging the pair, and mixing the two orientations
breaks the braid relation (recorded in `Orbit6Braid`). -/
noncomputable def offDiag (d : ℤ) : K :=
  if d < 0 then 1 + seminormalParam q d * seminormalParam q (-d) else 1

/-- **The matrix of `σ_k` on all of `SYT μ`.**  Rows and columns are indexed by standard
tableaux directly, so no basis correspondence is needed.

The diagonal is `a(axialDist T k)` for *every* `T`, which is exactly why the trichotomy is a
case split on block size and not on the parameter: at distance `+1` this is `q` and at `-1`
it is `-q⁻¹` (`seminormalParam_one` / `_neg_one`), the two size-`1` orbit scalars, while at
`|d| ≥ 2` it is the diagonal of a `seminormalBlock`. -/
noncomputable def genMat (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K := by
  classical
  exact Matrix.of fun T' T =>
    if T' = T then seminormalParam q (axialDist T k)
    else if h : SwapAdmissible T k then
      (if T' = swapTableau T k hk hkn h then offDiag q (axialDist T k) else 0)
    else 0

/-- The diagonal entry is the seminormal parameter at the tableau's own axial distance. -/
@[simp] theorem genMat_diag (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T : StandardYoungTableau μ) :
    genMat q k hk hkn T T = seminormalParam q (axialDist T k) := by
  classical
  simp [genMat]

/-- Off the diagonal, an inadmissible generator contributes nothing — the size-`1` orbits
are exactly the scalar rows. -/
theorem genMat_of_not_admissible (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T' T : StandardYoungTableau μ} (hne : T' ≠ T) (h : ¬ SwapAdmissible T k) :
    genMat q k hk hkn T' T = 0 := by
  classical
  simp [genMat, hne, h]

/-- Off the diagonal and away from the swap partner, the entry is `0`: each column has at
most two nonzero entries. -/
theorem genMat_apply_of_ne (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T' T : StandardYoungTableau μ} (hne : T' ≠ T) (h : SwapAdmissible T k)
    (hswap : T' ≠ swapTableau T k hk hkn h) :
    genMat q k hk hkn T' T = 0 := by
  classical
  simp [genMat, hne, h, hswap]

/-- The swap-partner entry, when the swap is admissible. -/
theorem genMat_swap (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h : SwapAdmissible T k)
    (hne : swapTableau T k hk hkn h ≠ T) :
    genMat q k hk hkn (swapTableau T k hk hkn h) T = offDiag q (axialDist T k) := by
  classical
  simp [genMat, hne, h]

/-! ## The Hecke quadratic relation, globally

The first relation provable on all of `SYT μ` at once.  `genMat` has no block structure to
induct over — the block decomposition is a *consequence* of the entry rules, not an input —
so the proof reads each column's support directly: `{T}` when `σ_k` fixes `T`, `{T, s_k·T}`
when it does not.
-/

/-! ## The field form is the ring form at `qi = q⁻¹`

`SeminormalRepRing` builds the same matrices over any commutative ring from a chosen inverse
`qi` of `q`, with the parameter `seminormalParamR q qi d = (q - qi)·Ring.inverse (1 - q^(-2d))`.
Over a field, at `qi = q⁻¹`, the parameters agree for **every** `q` (including `q = 0`, where
both sides use `0⁻¹ = 0`), hence so do `offDiag` and `genMat`.  The three Hecke relations below
are the ring theorems read through these identities, with `Generic q q⁻¹` derived from
`q ≠ 0` and `NotRootOfUnity q`.
-/

section RingBridge

/-- `qpow q q⁻¹ m = q ^ m` in a field, for every `q` and every integer `m`. -/
theorem qpow_inv_eq_zpow (m : ℤ) : SeminormalRing.qpow q q⁻¹ m = q ^ m := by
  unfold SeminormalRing.qpow
  split_ifs with h
  · rw [← zpow_natCast, Int.toNat_of_nonneg h]
  · rw [inv_pow, ← zpow_natCast, Int.toNat_of_nonneg (by omega), ← zpow_neg, neg_neg]

/-- **The field seminormal parameter is the ring one at `qi = q⁻¹`.** -/
theorem seminormalParam_eq_ring (d : ℤ) :
    seminormalParam q d = SeminormalRing.seminormalParamR q q⁻¹ d := by
  rw [seminormalParam, SeminormalRing.seminormalParamR, qpow_inv_eq_zpow, Ring.inverse_eq_inv',
    div_eq_mul_inv]

/-- **The genericity hypothesis over a field**: `q ≠ 0` and `q` not a root of unity give
`Generic q q⁻¹`. -/
theorem generic_of_field (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    SeminormalRing.Generic q q⁻¹ where
  mul_inv := mul_inv_cancel₀ hq0
  unit_sub m hm := by
    rw [qpow_inv_eq_zpow, isUnit_iff_ne_zero, sub_ne_zero]
    exact (GenericParameter.zpow_ne_one hq2 hm).symm

theorem offDiag_eq_ring (d : ℤ) : offDiag q d = SeminormalRepRing.offDiag q q⁻¹ d := by
  simp only [offDiag, SeminormalRepRing.offDiag, seminormalParam_eq_ring]

/-- **The field generator matrix is the ring one at `qi = q⁻¹`.** -/
theorem genMat_eq_ring (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    genMat q k hk hkn = SeminormalRepRing.genMat q q⁻¹ k hk hkn := by
  ext T' T
  simp only [genMat, SeminormalRepRing.genMat, Matrix.of_apply, seminormalParam_eq_ring,
    offDiag_eq_ring]

end RingBridge

section Quadratic

open scoped Classical


/-- **The two off-diagonal entries of a size-`2` pair multiply to `1 + a(d)·a(-d)`.**  One
of them is the plain `1` and the other carries the whole factor — which one depends on the
orientation, and the product does not.  This is the determinant condition in disguise: the
block has trace `a(d) + a(-d) = q - q⁻¹` and determinant
`a(d)a(-d) - (1 + a(d)a(-d)) = -1`. -/
theorem offDiag_mul_neg {d : ℤ} (hd : d ≠ 0) :
    offDiag q d * offDiag q (-d) = 1 + seminormalParam q d * seminormalParam q (-d) := by
  unfold offDiag
  rcases lt_or_gt_of_ne hd with h | h
  · rw [if_pos h, if_neg (by omega : ¬((-d : ℤ) < 0)), mul_one]
  · rw [if_neg (by omega : ¬((d : ℤ) < 0)), if_pos (by omega : (-d : ℤ) < 0), one_mul,
      neg_neg]
    ring

/-- **The off-diagonal entry vanishes at the scalar distances.**  `offDiag q (-1) = 0` and
`offDiag q 1 = 1`, so a generator that *fixes* a tableau contributes a genuinely diagonal
row — even though the entry rule offers it an off-diagonal slot.

This is the coherence condition for the smaller orbits: the uniform rule in `genMat` would
give a size-`1` orbit an off-diagonal partner entry, and the construction only works because
`seminormalParam_mul_neg_one` forces that entry to `0`. -/
@[simp] theorem offDiag_neg_one (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) : offDiag q (-1) = 0 := by
  unfold offDiag
  rw [if_pos (by omega : (-1 : ℤ) < 0), neg_neg, mul_comm,
    seminormalParam_mul_neg_one q hq0 (GenericParameter.sq_ne_one hq2)]
  ring

/-- Off the negative branch, `offDiag` is the plain `1`. -/
theorem offDiag_of_not_neg {d : ℤ} (h : ¬ d < 0) : offDiag q d = 1 := by
  unfold offDiag
  rw [if_neg h]

/-- The positive scalar distance takes the plain branch. -/
@[simp] theorem offDiag_one : offDiag q 1 = 1 := by
  unfold offDiag
  rw [if_neg (by omega : ¬((1 : ℤ) < 0))]

/-- **The determinant factor vanishes at either scalar distance.**  The form the smaller
orbits consume: whenever a generator fixes a tableau, `1 + a(d)a(-d) = 0`. -/
theorem one_add_seminormalParam_mul_neg_of_scalar (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {d : ℤ}
    (hd : d = 1 ∨ d = -1) :
    1 + seminormalParam q d * seminormalParam q (-d) = 0 := by
  rcases hd with rfl | rfl
  · rw [seminormalParam_mul_neg_one q hq0 (GenericParameter.sq_ne_one hq2)]; ring
  · rw [show -(-1 : ℤ) = 1 from rfl, mul_comm, seminormalParam_mul_neg_one q hq0 (GenericParameter.sq_ne_one hq2)]; ring

/-- **`q ≠ 0` and `q² ≠ 1` is exactly the condition for a real `q` not to be a root of
unity**, hence for `q ^ (-2d) ≠ 1` at every nonzero axial distance — which is what keeps
`seminormalParam` off its pole.

This is *sharp over `ℝ`*, and that matters for the hypotheses of the whole file.  `q^m = 1`
with `m ≠ 0` forces `|q| = 1`, hence `q = ±1`, hence `q² = 1`; so no further condition is
available to assume and none is needed.  In particular the natural-looking `0 < q ∧ q ≠ 1`
is **stronger than required** — negative `q` is fine as long as `q ≠ -1` — while a bare
`q ≠ 0` is **too weak**, since `q = -1` genuinely degenerates the seminormal form (see the
`S1` discussion in `SeminormalParam.lean`).

**The two halves now live apart.**  This used to be proved here by `Real.log`, which fused
"`q ≠ 0 ∧ q² ≠ 1` implies `q` is not a root of unity" (an `ℝ` fact, and the *only* place the
`ℝ` in the Wedderburn cone is doing real work) with "not a root of unity implies no nonzero
power is `1`" (true over any field).  They are now
`GenericParameter.ofSqNeOne` and `GenericParameter.zpow_ne_one` respectively, so the
statement below is unchanged and all ~40 call sites are untouched, while the `ℝ`-specific
step is isolated and named.  Bean `qou-j377`. -/
theorem zpow_ne_one {q : K} (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    {m : ℤ} (hm : m ≠ 0) : q ^ m ≠ 1 :=
  QOU.SchurWeyl.GenericParameter.zpow_ne_one hq2 hm

/-- **The swap moves every tableau it is defined on.**  `s_k·T` differs from `T` already at
the cell holding `k`, which carries `k+1` afterwards. -/
theorem swapTableau_ne (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    swapTableau T k hk hkn hadm ≠ T := by
  intro h
  have hkI : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have he : T.entry (cellOf T k).1 (cellOf T k).2 = k := entry_cellOf T hkI
  have hs : (swapTableau T k hk hkn hadm).entry (cellOf T k).1 (cellOf T k).2
      = swapVal k (T.entry (cellOf T k).1 (cellOf T k).2) := swapTableau_entry T hk hkn hadm _ _
  rw [h, he] at hs
  unfold swapVal at hs
  rw [if_pos rfl] at hs
  omega

/-- **The column support of `genMat`.**  Column `T` has its nonzero entries at `T` itself
and — when `σ_k` moves `T` — at `s_k·T`; nowhere else.  Summing any weight against that
column therefore collapses to two terms. -/
theorem sum_mul_genMat_column (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (hadm : SwapAdmissible T k)
    (f : StandardYoungTableau μ → K) :
    ∑ S, f S * genMat q k hk hkn S T
      = f T * seminormalParam q (axialDist T k)
        + f (swapTableau T k hk hkn hadm) * offDiag q (axialDist T k) := by
  classical
  set S₀ := swapTableau T k hk hkn hadm with hS₀
  have hne : S₀ ≠ T := swapTableau_ne T hk hkn hadm
  rw [← Finset.sum_subset (Finset.subset_univ ({T, S₀} : Finset (StandardYoungTableau μ)))
      (by
        intro x _ hx
        have hxT : x ≠ T := by intro h; exact hx (by simp [h])
        have hxS : x ≠ S₀ := by intro h; exact hx (by simp [h])
        rw [genMat_apply_of_ne q k hk hkn hxT hadm hxS, mul_zero])]
  rw [Finset.sum_pair (Ne.symm hne), genMat_diag, genMat_swap q k hk hkn hadm hne]

/-- **The Hecke quadratic relation, on all of `SYT μ` at once.**

`ρ(σ_k)² = (q - q⁻¹)·ρ(σ_k) + 1` — the relation `Hecke.σ_quadratic` imposes, in the
normalisation `σ² = (q - q⁻¹)σ + (q·q⁻¹)·1`.

The proof is a two-case split on `SwapAdmissible`, which is the trichotomy of
`TableauCells`:

* **`σ_k` fixes `T`** (axial distance `±1`).  The column is the single entry `a(±1)`, which
  `seminormalParam_one` / `_neg_one` evaluate to `q` resp. `-q⁻¹` — the two roots of
  `X² - (q - q⁻¹)X - 1`.
* **`σ_k` moves `T`.**  The column is `{T, s_k·T}`, and the `2 × 2` block it spans has
  trace `a(d) + a(-d) = q - q⁻¹` (`seminormalParam_add_neg`, using
  `axialDist_swapTableau`) and determinant `-1` (`offDiag_mul_neg`).  Cayley–Hamilton
  does the rest.

No block-diagonal decomposition is constructed or needed: the block structure is read off
the entry rules column by column. -/
theorem genMat_quadratic (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (k : ℕ) (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) :
    genMat q k hk hkn * genMat q k hk hkn
      = (q - q⁻¹) • genMat q k hk hkn
        + (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [genMat_eq_ring]
  exact SeminormalRepRing.genMat_quadratic q q⁻¹ (generic_of_field q hq0 hq2) k hk hkn

end Quadratic

/-! ## Far commutation and the braid

Both are the `SeminormalRepRing` theorems at `qi = q⁻¹`; the proofs (column-locality for far
commutation, the seven orbit shapes for the braid) live there.
-/

/-- **Far commutation, on all of `SYT μ` at once.**

`ρ(σ_k) ρ(σ_l) = ρ(σ_l) ρ(σ_k)` for `|k - l| ≥ 2`, arbitrary shape `μ`.

Both products are supported on the same four tableaux `{T, s_k·T, s_l·T, s_k s_l·T}`, and
each pairs them the same way — because a far swap at `l` changes nothing `σ_k` reads
(`axialDist_swapTableau_of_far`, `swapAdmissible_far_iff`) and the two actions commute
(`swapTableau_comm`).  The four rows then match term by term, with the factors merely
transposed.

**No hypothesis on `q`.**  The quadratic needed `a(d) + a(-d) = q - q⁻¹` and hence
`q > 0`, `q ≠ 1`; far commutation never combines two parameters, so it holds for every
real `q`. -/
theorem genMat_far_comm {k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l)
    (hkn : k + 1 ≤ μ.cells.card) (hln : l + 1 ≤ μ.cells.card)
    (hfar : k + 1 < l ∨ l + 1 < k) :
    genMat q k hk hkn * genMat q l hl hln = genMat q l hl hln * genMat q k hk hkn := by
  simp only [genMat_eq_ring]
  exact SeminormalRepRing.genMat_far_comm q q⁻¹ hk hl hkn hln hfar

/-- **The braid relation, unconditionally.**

`ρ(σ_k)ρ(σ_{k+1})ρ(σ_k) = ρ(σ_{k+1})ρ(σ_k)ρ(σ_{k+1})` on all of `SYT μ`, arbitrary shape, no
hypothesis on the orbit.

The proof dispatches on three flags — does `σ_k` move `T`, does `σ_{k+1}`, does `σ_{k+1}`
move `s_k·T` — to the seven shape theorems.  Every remaining hypothesis those theorems ask
for is *derived* rather than assumed, via the classification iffs: `hBk` from `hAl`
(`swapAdmissible_cross_iff` — they are the same condition on the cells of `k` and `k+2`), and
the two length-`2` admissibilities from `T`'s own (`swapAdmissible_word_left_iff` /
`_right_iff`).

With `genMat_quadratic` and `genMat_far_comm`, this completes the three Hecke relations
unconditionally. -/
theorem genMat_braid (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (k : ℕ) (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hl : 1 ≤ k + 1) (hln : k + 1 + 1 ≤ μ.cells.card) :
    genMat q k hk hkn * genMat q (k + 1) hl hln * genMat q k hk hkn
      = genMat q (k + 1) hl hln * genMat q k hk hkn * genMat q (k + 1) hl hln := by
  simp only [genMat_eq_ring]
  exact SeminormalRepRing.genMat_braid q q⁻¹ (generic_of_field q hq0 hq2) k hk hkn hl hln

/-! ## Packaging: the representation as an algebra map

The three relations are exactly `Hecke.lift`'s three obligations, so the seminormal
representation of `H_{n+1}(q)` on `SYT μ` follows once the indexing is translated: generators
here are `k : ℕ` with `1 ≤ k` and `k + 1 ≤ |μ|`, generators there are `i : Fin n`, and the
correspondence is `k = i + 1` with `|μ| = n + 1`.
-/

section Package

/-- The generator matrices re-indexed for `Hecke.lift`: `σ_i ↦ ρ(σ_{i+1})`. -/
noncomputable def seminormalGen (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n) :
    Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  genMat q ((i : ℕ) + 1) (by omega) (by have := i.isLt; omega)

/-- **The general-`λ` Hoefsmit seminormal representation.**

`H_{n+1}(q) →ₐ[ℝ] M_{SYT μ}(ℝ)` for any shape `μ` with `|μ| = n + 1`, built from the three
relations proved above through the universal property `Hecke.lift`.  Its dimension is
`#SYT μ`, the Specht dimension of `μ`. -/
noncomputable def seminormalRep (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    Hecke K q q⁻¹ n →ₐ[K] Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K :=
  Hecke.lift K q q⁻¹ n (seminormalGen q n hN)
    (fun i => by
      rw [mul_inv_cancel₀ hq0, one_smul]
      exact genMat_quadratic q hq0 hq2 _ _ _)
    (fun i hi => by
      have h : (seminormalGen q n hN ⟨(i : ℕ) + 1, hi⟩)
          = genMat q ((i : ℕ) + 1 + 1) (by omega) (by omega) := rfl
      rw [h]
      exact genMat_braid q hq0 hq2 _ _ _ _ _)
    (fun i j hij => by
      refine genMat_far_comm q _ _ _ _ ?_
      have := i.isLt; have := j.isLt
      omega)

/-- `seminormalRep` sends the generator `σ_i` to the matrix `ρ(σ_{i+1})`. -/
@[simp] theorem seminormalRep_σ (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (i : Fin n) :
    seminormalRep q hq0 hq2 n hN (Hecke.σ K q q⁻¹ n i) = seminormalGen q n hN i :=
  Hecke.lift_σ K q q⁻¹ n _ _ _ _ i

/-- The field generators are the ring ones at `qi = q⁻¹`. -/
theorem seminormalGen_eq_ring (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n) :
    seminormalGen q n hN i = SeminormalRepRing.seminormalGen q q⁻¹ n hN i :=
  genMat_eq_ring q _ _ _

/-- **The field seminormal representation is the ring one at `qi = q⁻¹`.** -/
theorem seminormalRep_eq_ring (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    seminormalRep q hq0 hq2 n hN
      = SeminormalRepRing.seminormalRep q q⁻¹ (generic_of_field q hq0 hq2) n hN := by
  apply Hecke.hom_ext
  intro i
  rw [seminormalRep_σ, SeminormalRepRing.seminormalRep_σ, seminormalGen_eq_ring]

/-- **A generator that moves any tableau is not a scalar matrix.**

Needs no hypothesis on `q` whatever.  The reason is that `offDiag` takes the plain value `1`
on the non-negative branch, so of the two off-diagonal entries `(s_k·T, T)` and `(T, s_k·T)`
— which sit at distances `d` and `-d` — **at least one is exactly `1`**, whichever sign `d`
has.  A scalar matrix has both equal to `0`.

Note this does *not* go through `offDiag ≠ 0` at the moved entry: that can genuinely vanish,
since `offDiag q (-1) = 0`.  It is the *pair* that cannot both vanish. -/
theorem genMat_ne_scalar (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (hadm : SwapAdmissible T k) (s : K) :
    genMat q k hk hkn ≠ s • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  classical
  intro hcon
  have hne : swapTableau T k hk hkn hadm ≠ T := swapTableau_ne T hk hkn hadm
  have hadm' : SwapAdmissible (swapTableau T k hk hkn hadm) k :=
    swapAdmissible_swapTableau T hk hkn hadm
  have hback : swapTableau (swapTableau T k hk hkn hadm) k hk hkn hadm' = T :=
    swapTableau_involutive T hk hkn hadm
  have hd : axialDist (swapTableau T k hk hkn hadm) k = -axialDist T k :=
    axialDist_swapTableau T hk hkn hadm
  -- both off-diagonal entries of a scalar matrix vanish
  have hz : ∀ {U V : StandardYoungTableau μ}, U ≠ V → genMat q k hk hkn U V = 0 := by
    intro U V huv
    rw [hcon]
    simp [Matrix.one_apply, huv]
  by_cases hsign : axialDist T k < 0
  · -- read the partner column instead: its distance is `-d > 0`
    have h1 : genMat q k hk hkn T (swapTableau T k hk hkn hadm)
        = offDiag q (axialDist (swapTableau T k hk hkn hadm) k) := by
      have h := genMat_swap q k hk hkn hadm' (by rw [hback]; exact hne.symm)
      rwa [hback] at h
    rw [hz hne.symm, hd, offDiag_of_not_neg q (by omega)] at h1
    exact one_ne_zero h1.symm
  · have h1 : genMat q k hk hkn (swapTableau T k hk hkn hadm) T
        = offDiag q (axialDist T k) := genMat_swap q k hk hkn hadm hne
    rw [hz hne, offDiag_of_not_neg q hsign] at h1
    exact one_ne_zero h1.symm

/-! ### Reindexing onto `Fin (dLambda lam)`

`dLambda lam` is *defined* as `Fintype.card (SYT lam)`, so `Fintype.equivFin` is already the
required equivalence — no cardinality theorem is needed, only that the `Fintype` instance
used here is the same one `dLambda` counts with (which is why this file does not declare its
own; see `instDecEqSYT`).
-/

/-- **The seminormal representation on `Fin (dLambda lam)`.**  `seminormalRep` transported
along `Fintype.equivFin`, giving the matrix algebra in the indexing
`hoefsmit_seminormal_rep` states it in. -/
noncomputable def seminormalRepFin (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {N : ℕ}
    (lam : Partition N) (m : ℕ) (hN : (shape lam).cells.card = m + 1) :
    Hecke K q q⁻¹ m →ₐ[K] Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K :=
  (Matrix.reindexAlgEquiv K K (Fintype.equivFin (SYT lam))).toAlgHom.comp
    (seminormalRep q hq0 hq2 m hN)

end Package

end SeminormalRep

end QOU.SchurWeyl
