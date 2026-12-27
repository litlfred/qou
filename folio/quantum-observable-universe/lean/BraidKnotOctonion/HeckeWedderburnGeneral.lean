import BraidKnotOctonion.HeckeProductSurjective
import HeckeTemperleyLieb.HeckeCoset
import BraidKnotOctonion.SchenstedRSKBurnside

/-!
# QOU.SchurWeyl.HeckeWedderburnGeneral — the Wedderburn split of `H_{n+1}(q)`, for every `n`

SW-7 (`qou-0h5k`).  Counting turns the surjection of `HeckeProductSurjective` into an isomorphism:

    H_{n+1}(q)  ≃ₐ[ℝ]  ∏_{λ ⊢ n+1} M_{#SYT λ}(ℝ)

for every real `q` that is not a root of unity.

## The direction of the count is what makes this work

The `q = 1` file `BraidKnot.SpechtWedderburnGeneral` goes **injective + equal finrank**.  That route
is unavailable here: the corpus has `HeckeCoset.finrank_le_factorial` (`dim H ≤ (n+1)!`) but not the
matching lower bound, which is the open Gröbner–Shirshov item `qou-auq3` — and injectivity together
with `dim source ≤ dim target` gives nothing.

Running it through surjectivity inverts the dependency.  A surjection forces
`dim target ≤ dim source`; the corpus supplies `dim source ≤ (n+1)!`; and SW-3 — now available at
**every** `n` (`QOU.Mathlib.rskBurnsideHolds`) — makes `dim target = Σ_λ d_λ² = (n+1)!`.  The two
inequalities close, so the map is bijective **and**

    `finrank ℝ (H_{n+1}(q)) = (n+1)!`

falls out (`finrank_hecke_eq_factorial`) — the Iwahori–Hecke basis theorem's lower bound, obtained
without the Gröbner–Shirshov route rather than waiting on it.

LaTeX label: `thm:hecke-wedderburn-general`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

/-- The Hecke algebra is a finite module over any commutative ring: the coset family is a finite
spanning set. -/
theorem module_finite_hecke {R : Type*} [CommRing R] (q qi : R) (n : ℕ) :
    Module.Finite R (Hecke R q qi n) := by
  rw [Module.finite_def, ← HeckeCoset.span_cosetFam_eq_top (K := R) (q := q) (qi := qi) n]
  exact Submodule.fg_span (Set.finite_range _)

/-- The block product has rank `Σ_λ d_λ²`, over any nontrivial commutative ring. -/
theorem finrank_blocks {K : Type*} [CommRing K] [Nontrivial K] (n : ℕ) :
    Module.finrank K (∀ lam : Partition (n + 1),
        Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
          (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) K)
      = ∑ lam : Partition (n + 1), (dLambda lam) ^ 2 := by
  rw [Module.finrank_pi_fintype]
  refine Finset.sum_congr rfl (fun lam _ => ?_)
  rw [Module.finrank_matrix]
  simp [dLambda, sq]

/-- `Σ_λ d_λ² = (n+1)!` — SW-3, now unconditional at every `n`. -/
theorem sum_dLambda_sq (n : ℕ) :
    ∑ lam : Partition (n + 1), (dLambda lam) ^ 2 = (n + 1).factorial :=
  (sum_dLambda_sq_eq_iff (n + 1)).mpr (QOU.Mathlib.rskBurnsideHolds (n + 1))

/-- The block product has rank `(n+1)!`, over any nontrivial commutative ring. -/
theorem finrank_blocks_eq_factorial {K : Type*} [CommRing K] [Nontrivial K] (n : ℕ) :
    Module.finrank K (∀ lam : Partition (n + 1),
        Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
          (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) K)
      = (n + 1).factorial := by
  rw [finrank_blocks (K := K), sum_dLambda_sq]

/-! ### The Wedderburn split over a commutative ring

Over a field the split is "surjective + equal dimension".  Over a commutative ring dimension is
replaced by the **Orzech property** (a surjective endomorphism of a finitely generated module is
injective): the coset family gives a surjection `R^{(n+1)!} → H`, the product map a surjection
`H → ⊕_λ M_{d_λ}(R) ≅ R^{(n+1)!}`, and their composite is a surjective endomorphism of
`R^{(n+1)!}`, hence injective, hence so is the product map. -/

section RingForm

variable {R : Type*} [CommRing R]

/-- **A surjective product map is bijective**, over any commutative ring. -/
theorem heckeProductOf_bijective_of_surjective (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsurj : Function.Surjective (heckeProductOf q qi hqi hq2 n)) :
    Function.Bijective (heckeProductOf q qi hqi hq2 n) := by
  refine ⟨?_, hsurj⟩
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI := Module.subsingleton R (Hecke R q qi n)
    intro x y _
    exact Subsingleton.elim x y
  set Φ := (heckeProductOf q qi hqi hq2 n).toLinearMap with hΦ
  set φ := Fintype.linearCombination R (HeckeCoset.cosetFam (K := R) (q := q) (qi := qi) n)
    with hφ
  have hφs : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top, hφ, Fintype.range_linearCombination,
      HeckeCoset.span_cosetFam_eq_top]
  have hrank : Module.finrank R (∀ lam : Partition (n + 1),
        Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
          (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) R)
      = Module.finrank R (HeckeCoset.cosetIndex n → R) := by
    rw [finrank_blocks_eq_factorial (K := R) n, Module.finrank_fintype_fun_eq_card,
      HeckeCoset.card_cosetIndex]
  set e := LinearEquiv.ofFinrankEq _ _ hrank
  set g := e.toLinearMap ∘ₗ Φ ∘ₗ φ with hg
  have hgs : Function.Surjective g := by
    rw [hg, LinearMap.coe_comp, LinearMap.coe_comp]
    exact e.surjective.comp ((show Function.Surjective Φ from hsurj).comp hφs)
  have hgi := OrzechProperty.injective_of_surjective_endomorphism g hgs
  intro x y hxy
  obtain ⟨a, rfl⟩ := hφs x
  obtain ⟨b, rfl⟩ := hφs y
  have : g a = g b := by
    simp only [hg, LinearMap.coe_comp, Function.comp_apply, hΦ, AlgHom.toLinearMap_apply, hxy]
  rw [hgi this]

/-- **The Wedderburn split of `H_{n+1}(q)` over a commutative ring.**  Needs only the unit
hypotheses of `heckeProductOf_surjective`: `q * qi = 1`, `GenericUnits q`, and block separation
by unit differences of the content power sums. -/
theorem heckeProductOf_bijective (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    Function.Bijective (heckeProductOf q qi hqi hq2 n) :=
  heckeProductOf_bijective_of_surjective q qi hqi hq2 n
    (heckeProductOf_surjective q qi hqi hq2 n hsep)

/-- The ring Wedderburn isomorphism. -/
noncomputable def heckeWedderburnOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    Hecke R q qi n ≃ₐ[R] (∀ lam : Partition (n + 1),
      Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
        (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) R) :=
  AlgEquiv.ofBijective (heckeProductOf q qi hqi hq2 n) (heckeProductOf_bijective q qi hqi hq2 n hsep)

/-- **`rank H_{n+1}(q) = (n+1)!` over a nontrivial commutative ring**, under the unit hypotheses
of `heckeWedderburnOf`: the Wedderburn isomorphism carries the rank of the block product,
`Σ_λ d_λ² = (n+1)!`. -/
theorem finrank_heckeOf_eq_factorial [Nontrivial R] (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    Module.finrank R (Hecke R q qi n) = (n + 1).factorial := by
  rw [(heckeWedderburnOf q qi hqi hq2 n hsep).toLinearEquiv.finrank_eq,
    finrank_blocks_eq_factorial n]

end RingForm

section FieldForm

variable {K : Type*} [Field K]

/-- The Hecke algebra is finite-dimensional: the field form of `module_finite_hecke`. -/
theorem finiteDimensional_hecke (q qi : K) (n : ℕ) :
    FiniteDimensional K (Hecke K q qi n) :=
  module_finite_hecke q qi n

/-- **`dim H_{n+1}(q) = (n+1)!`** — the Iwahori–Hecke basis theorem, both bounds.

The upper bound is `HeckeCoset.finrank_le_factorial`.  The lower bound is *not* proved by hand here:
it is forced by the Wedderburn isomorphism onto a space of dimension `(n+1)!`.  So the
Gröbner–Shirshov route (`qou-auq3`) is not on the critical path for this statement.  Field form of
`finrank_heckeOf_eq_factorial`. -/
theorem finrank_hecke_eq_factorial [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Module.finrank K (Hecke K q q⁻¹ n) = (n + 1).factorial :=
  finrank_heckeOf_eq_factorial q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n
    (contentPowSumR_separates q hq0 hq2 n)

/-- **The Wedderburn split of `H_{n+1}(q)`, for every `n`.**  Field form of
`heckeProductOf_bijective`. -/
theorem heckeProduct_bijective [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Function.Bijective (heckeProduct q hq0 hq2 n) :=
  heckeProductOf_bijective q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n
    (contentPowSumR_separates q hq0 hq2 n)

/-- The isomorphism itself. -/
noncomputable def heckeWedderburn [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Hecke K q q⁻¹ n ≃ₐ[K] (∀ lam : Partition (n + 1),
      Matrix (StandardYoungTableau (QOU.Mathlib.partitionShape lam))
        (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) K) :=
  AlgEquiv.ofBijective (heckeProduct q hq0 hq2 n) (heckeProduct_bijective q hq0 hq2 n)

end FieldForm

end QOU.SchurWeyl
