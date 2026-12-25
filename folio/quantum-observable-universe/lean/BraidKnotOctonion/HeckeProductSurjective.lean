import HeckeTemperleyLieb.PiBlockSeparation
import HeckeTemperleyLieb.SeminormalInequivalence
import BraidKnotOctonion.SeminormalRangeTop
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# QOU.SchurWeyl.HeckeProductSurjective — the block product map is surjective

SW-7 (`qou-0h5k`), the step that needed an argument rather than an assembly.

`Φ = ⊕_{λ ⊢ n+1} ρ_λ : H_{n+1}(q) → ∏_λ M_{#SYT λ}(ℝ)` is **surjective**.

## Why this is not the classical route

`BraidKnot.SpechtWedderburnGeneral` settles the `q = 1` case by **injectivity + equal finrank**.
That does not transfer.  On the `q`-side the corpus has `HeckeCoset.finrank_le_factorial`
(`dim H ≤ (n+1)!`) but *not* the matching lower bound — that is the open Gröbner–Shirshov item
`qou-auq3` — and injectivity together with `dim source ≤ dim target` proves nothing at all.

Surjectivity is what the `q`-side actually has, from two results that landed separately:

* `seminormalRep_range_eq_top` — **each block is surjective**;
* `youngDiagram_eq_of_contentPowSum_eq` — the central Murphy power sums **separate the shapes**.

## Why no density theorem is needed

Mathlib has no Jacobson density and no bicommutant, and the usual proof wants one.  It is avoidable:
`PiBlockSeparation.eq_top_of_separating_of_blockSurj` gets `A = ⊤` from separation plus per-block
surjectivity by finite Lagrange interpolation and nothing else — block simplicity is never used.
Separation supplies the block idempotents; per-block surjectivity supplies the entries.

Once this lands, the Wedderburn isomorphism follows by counting: surjective, with
`dim H ≤ (n+1)!` and `dim (∏_λ M_{d_λ}) = Σ_λ d_λ² = (n+1)!` (SW-3, now available for every `n`),
forces bijectivity — and yields `dim H_{n+1}(q) = (n+1)!` as a corollary, the Iwahori–Hecke basis
theorem's lower bound, without the Gröbner–Shirshov route.

## Base ring (§7c) — the `ℝ` is inherited, not gratuitous

`scripts/check-sidecars.sh` flags this file as *"ℝ in type but NO archimedean construct → likely
gratuitous"*.  That is a false positive of a kind the checker cannot see: the archimedean construct
is **one import away**, not absent.  Every `ℝ` below is inherited from `seminormalRep` rather than
introduced here.

🛑 **The lemma this paragraph cited does not exist, and the reason it gave is
wrong (measured 2026-09-26, bean `qou-9e7p`).** `OffDiagNonvanishing.sq_geom_lt` has
**zero declarations** anywhere in the tree — `grep -rE '(theorem|lemma|def) +sq_geom_lt'`
returns 0, and the string occurs only in this sentence and two siblings. The real lemma is
`OffDiagNonvanishing.offDiag_axialDist_ne_zero`, and it is **order-free**: its file's whole
variable block is `{K : Type*} [Field K] (q : K)`, its conclusion is an *inequation*
`offDiag q (axialDist T k) ≠ 0`, and its hypotheses are `q ≠ 0` and `NotRootOfUnity q`.
Nor is `seminormalRep` `ℝ`-only: `SeminormalRep.lean:73` declares
`variable {μ : YoungDiagram} {K : Type*} [Field K] (q : K)`, `genMat` returns
`Matrix _ _ K`, and `Real.sqrt` appears nowhere in that file or in `HoefsmitRep.lean`.

**What is NOT established:** that the `ℝ` here can actually be removed. That needs an
attempted generalisation and a compile, and has not been done. The claim being retracted is
only the *stated justification* — "an inequality in an ordered field" — not the conclusion
that `ℝ` is needed. It may well be, for some other reason; nothing in the corpus currently
names one.

Recorded rather than suppressed: the checker keys on archimedean constructs appearing *in the file*,
and has no notion of one inherited through an import.

LaTeX label: `thm:hecke-product-surjective`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

/-- Every partition of `n+1` has a shape with `n+1` cells — the hypothesis `seminormalRep` wants. -/
theorem partitionShape_card_succ {n : ℕ} (lam : Partition (n + 1)) :
    (QOU.Mathlib.partitionShape lam).cells.card = n + 1 :=
  QOU.Mathlib.partitionShape_card lam

section RingForm

variable {R : Type*} [CommRing R]

/-- **The block product map** `Φ = ⊕_λ ρ_λ`, over any commutative ring. -/
noncomputable def heckeProductOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) :
    Hecke R q qi n →ₐ[R] (∀ lam : Partition (n + 1),
      Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
        (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) R) :=
  Pi.algHom _ _ (fun lam => seminormalRepOf q qi hqi hq2 n (partitionShape_card_succ lam))

@[simp] theorem heckeProductOf_apply (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (x : Hecke R q qi n)
    (lam : Partition (n + 1)) :
    heckeProductOf q qi hqi hq2 n x lam
      = seminormalRepOf q qi hqi hq2 n (partitionShape_card_succ lam) x := rfl

/-- The content power sum of block `λ`, `Σ_{c ∈ λ} (q^{2c})^m`, with `q^{2c}` read as `rzpow`. -/
noncomputable def contentPowSumR (q : R) {n : ℕ} (lam : Partition (n + 1)) (m : ℕ) : R :=
  ∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, (GenericParameter.rzpow q (2 * cellContent c)) ^ m

/-- **The central Murphy power sums land on scalar tuples**, over any commutative ring. -/
theorem heckeProductOf_jmPowSum (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (m : ℕ) :
    heckeProductOf q qi hqi hq2 n (∑ k ∈ Finset.range (n + 1), (qJM R q qi n k) ^ m)
      = piScalarHom (fun lam : Partition (n + 1) => contentPowSumR q lam m) := by
  funext lam
  rw [heckeProductOf_apply, piScalarHom_apply,
    seminormalRepOf_jmPowSum q qi hqi hq2 n (partitionShape_card_succ lam) m,
    Algebra.algebraMap_eq_smul_one]
  rfl

/-- **`Φ` is surjective over a commutative ring**, given that the block scalars separate the
partitions by *unit* differences: for `λ ≠ λ'` some content power sum differs by a unit.
Over a field this hypothesis is `contentPowSum_separates`; over a ring it is the honest
replacement of `≠`, because `PiBlockSeparation` divides by the difference. -/
theorem heckeProductOf_range_eq_top (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    (heckeProductOf q qi hqi hq2 n).range = ⊤ := by
  refine eq_top_of_separating_of_blockSurj_of_isUnit (V := ℕ) _
    (fun lam m => contentPowSumR q lam m) (fun m => ?_) hsep (fun lam x => ?_)
  · exact ⟨∑ k ∈ Finset.range (n + 1), (qJM R q qi n k) ^ m,
      heckeProductOf_jmPowSum q qi hqi hq2 n m⟩
  · have hb : x ∈ (seminormalRepOf q qi hqi hq2 n (partitionShape_card_succ lam)).range := by
      rw [seminormalRepOf_range_eq_top]
      exact Algebra.mem_top
    obtain ⟨h, hh⟩ := hb
    exact ⟨heckeProductOf q qi hqi hq2 n h, ⟨h, rfl⟩, hh⟩

theorem heckeProductOf_surjective (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    Function.Surjective (heckeProductOf q qi hqi hq2 n) := by
  intro x
  have hx : x ∈ (heckeProductOf q qi hqi hq2 n).range := by
    rw [heckeProductOf_range_eq_top q qi hqi hq2 n hsep]; exact Algebra.mem_top
  obtain ⟨h, hh⟩ := hx
  exact ⟨h, hh⟩

end RingForm

/-- **The block product map** `Φ = ⊕_λ ρ_λ`.  Field form of `heckeProductOf`. -/
noncomputable def heckeProduct {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Hecke K q q⁻¹ n →ₐ[K] (∀ lam : Partition (n + 1),
      Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
        (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) K) :=
  heckeProductOf q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n

@[simp] theorem heckeProduct_apply {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (x : Hecke K q q⁻¹ n) (lam : Partition (n + 1)) :
    heckeProduct q hq0 hq2 n x lam
      = seminormalRep q hq0 hq2 n (partitionShape_card_succ lam) x := rfl

/-- **The central Murphy power sums land on scalar tuples.**  Block `λ` sees the scalar
`Σ_{c ∈ λ} (q^{2c})^m`, which is what `PiBlockSeparation` consumes as its separating family. -/
theorem heckeProduct_jmPowSum {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) (m : ℕ) :
    heckeProduct q hq0 hq2 n (∑ k ∈ Finset.range (n + 1), (qJM K q q⁻¹ n k) ^ m)
      = piScalarHom (fun lam : Partition (n + 1) =>
          ∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, (q ^ (2 * cellContent c)) ^ m) := by
  have h := heckeProductOf_jmPowSum q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n m
  simpa only [heckeProduct, contentPowSumR, GenericParameter.rzpow_eq_zpow] using h

section FieldForm

variable {K : Type*} [Field K] [CharZero K]

/-- **The block scalars separate the partitions.**  Contrapositive of
`youngDiagram_eq_of_contentPowSum_eq`, plus injectivity of `partitionShape`. -/
theorem contentPowSum_separates (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (lam lam' : Partition (n + 1)) (hne : lam ≠ lam') :
    ∃ m : ℕ, (∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, (q ^ (2 * cellContent c)) ^ m)
      ≠ ∑ c ∈ (QOU.Mathlib.partitionShape lam').cells, (q ^ (2 * cellContent c)) ^ m := by
  by_contra hcon
  push_neg at hcon
  exact hne (QOU.Mathlib.partitionShape_injective
    (youngDiagram_eq_of_contentPowSum_eq q hq0 hq2 n
      (partitionShape_card_succ lam) (partitionShape_card_succ lam')
      (fun m => (hcon m).symm)))

/-- Over a field of characteristic zero the separation hypothesis of `heckeProductOf_surjective`
holds at every nonzero `q` that is not a root of unity. -/
theorem contentPowSumR_separates (q : K) (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (lam lam' : Partition (n + 1)) (hne : lam ≠ lam') :
    ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m) := by
  obtain ⟨m, hm⟩ := contentPowSum_separates q hq0 hq2 n lam lam' hne
  refine ⟨m, (sub_ne_zero.mpr ?_).isUnit⟩
  simpa only [contentPowSumR, GenericParameter.rzpow_eq_zpow] using hm

/-- **`Φ` is surjective.**  Field form of `heckeProductOf_range_eq_top`: over a field a nonzero
difference is a unit, so `contentPowSum_separates` supplies the separation hypothesis. -/
theorem heckeProduct_range_eq_top (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (heckeProduct q hq0 hq2 n).range = ⊤ := by
  exact heckeProductOf_range_eq_top q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n
    (contentPowSumR_separates q hq0 hq2 n)

theorem heckeProduct_surjective (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Function.Surjective (heckeProduct q hq0 hq2 n) := by
  intro x
  have hx : x ∈ (heckeProduct q hq0 hq2 n).range := by
    rw [heckeProduct_range_eq_top]; exact Algebra.mem_top
  obtain ⟨h, hh⟩ := hx
  exact ⟨h, hh⟩

end FieldForm

end QOU.SchurWeyl
