/-
# The translate-matrix bound, in the house

`RothAuxiliaryPolynomial.seminorm_translateMatrix_le` is stated for an arbitrary
submultiplicative seminorm.  `house` is one, and this file is the instantiation — the last of
the four inputs `Siegel over a number field` needs.

⚠⚠ **A measurement I published and got wrong by an order of magnitude.**

The previous commit recorded that `Mathlib.NumberTheory.NumberField.House` was `470` of `3322`
transitive imports away from this project's built closure, and framed the next step as *a fork*:
a 470-module Mathlib build against re-deriving the integral-basis bookkeeping by hand.

**Both numbers were wrong.**  Building it took **40 modules and about four minutes** (`3390 →
3430` oleans; `SiegelsLemma` before it was `3`, which the estimate did get right).  There was no
fork.  `House` was cheap and was plainly the right route.

The cause: the import-cone script matched `^import` with `re.MULTILINE` over the **whole file**,
so it collected `import` lines appearing inside docstrings and comments — and once the root
module `Mathlib` was picked up that way, the cone inflated toward all of Mathlib.  The first run
happened to read only the first 20 kB of each file, which hid most of the damage but not all of
it, and I reported the result as a measurement without validating the script against a case whose
answer I already knew.

⚠ The general shape, which this arc has now hit in three forms: a *weaker true theorem*
(correction 24), a *hypothesis nobody discharges* (correction 25), and now an **unvalidated
measurement** — all three read exactly like the sound version and none of them is caught by
anything mechanical.  The check that would have caught this one costs nothing: `SiegelsLemma`'s
estimate was `3`, and it was verifiable in thirty seconds.  I verified the cheap one and
extrapolated the expensive one.

⚠ Not Mathlib-only, and **not in the default closure**: this file imports
`Mathlib.NumberTheory.NumberField.House`, which a fresh container must build first
(`lake build Mathlib.NumberTheory.NumberField.House`, ~4 min).  It is a separate module from
`RothAuxiliaryPolynomial` for exactly that reason — the core development stays light and the
number-field dependency is opt-in.
-/
import MathlibExt.RothAuxiliaryPolynomial
import MathlibExt.RothAuxiliaryConstruction
import Mathlib.NumberTheory.NumberField.House

variable {K : Type*} [Field K] [NumberField K]

/-! ### Public names for the constants of Mathlib's `NumberField.House`

Mathlib's `Mathlib/NumberTheory/NumberField/House.lean` states Siegel's lemma and the
basis-coordinate bound with `private` constants `c` and `c₁`. Before Lean v4.35 downstream files
reached them with `open private c from Mathlib.NumberTheory.NumberField.House`; v4.35 removed that
command. This section gives the same constants public names. Each is *definitionally equal* to
Mathlib's private constant (same body), so the bounds below are Mathlib's statements unchanged,
only spelled with a nameable constant.

* `houseReprConst K` is Mathlib's `c K = finrank ℚ K * ‖(basisMatrix K)ᵀ⁻¹‖ (sup norm of the entries)`.
* `houseSiegelConst K` is Mathlib's `c₁ K = finrank ℚ K * (max 1 (c K) * supOfBasis K)`.
-/

namespace NumberField

noncomputable section

open Module Finset

variable (K) [DecidableEq (K →+* ℂ)]

/-- Mathlib's private `NumberField.house.c`: `finrank ℚ K` times the sup norm of the inverse
transpose of `basisMatrix K`, written as the sup norm of the family of entries. -/
def houseReprConst : ℝ := (finrank ℚ K) * ‖fun i j => ((basisMatrix K).transpose)⁻¹ i j‖

theorem houseReprConst_nonneg : 0 ≤ houseReprConst K := by
  rw [houseReprConst]
  positivity

/-- Mathlib's private `supOfBasis K`: the largest house of the reindexed integral basis. -/
def houseSupOfBasis : ℝ := univ.sup' univ_nonempty
  fun r ↦ house (algebraMap (𝓞 K) K (((RingOfIntegers.basis K).reindex (equivReindex K).symm) r))

/-- Mathlib's private `c₁ K = finrank ℚ K * c₂ K`, with `c₂ K = max 1 (c K) * supOfBasis K`:
the constant in Siegel's lemma `NumberField.house.exists_ne_zero_int_vec_house_le`. -/
def houseSiegelConst : ℝ := finrank ℚ K * (max 1 (houseReprConst K) * houseSupOfBasis K)

/-- Mathlib's `NumberField.house.basis_repr_norm_le_const_mul_house`, with its private constant
named `houseReprConst K` (definitionally the same constant). -/
theorem basis_repr_norm_le_houseReprConst_mul_house (α : 𝓞 K) (i : K →+* ℂ) :
    ‖(((integralBasis K).reindex (equivReindex K).symm).repr α i : ℂ)‖ ≤
      houseReprConst K * house (algebraMap (𝓞 K) K α) :=
  house.basis_repr_norm_le_const_mul_house K α i

end

end NumberField

namespace MvPolynomial

open NumberField Finset

/-- **One `𝓞 K`-linear condition is `deg α` integer ones.** The element of `𝓞 K` vanishes exactly
when every coordinate in an integral basis does, and the coordinates of a `ℤ`-combination are the
`ℤ`-combinations of the coordinates. -/
theorem sum_smul_eq_zero_iff_repr {ι : Type*} (s : Finset ι) (c : ι → ℤ) (v : ι → 𝓞 K) :
    (∑ n ∈ s, (c n : 𝓞 K) * v n = 0)
      ↔ ∀ l, ∑ n ∈ s, c n * (RingOfIntegers.basis K).repr (v n) l = 0 := by
  have hrepr : ∀ l, (RingOfIntegers.basis K).repr (∑ n ∈ s, (c n : 𝓞 K) * v n) l
      = ∑ n ∈ s, c n * (RingOfIntegers.basis K).repr (v n) l := by
    intro l
    rw [map_sum, Finsupp.finset_sum_apply]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [← zsmul_eq_mul, map_zsmul, Finsupp.smul_apply, smul_eq_mul]
  constructor
  · intro h l
    rw [← hrepr l, h, map_zero, Finsupp.coe_zero, Pi.zero_apply]
  · intro h
    have hz : (RingOfIntegers.basis K).repr (∑ n ∈ s, (c n : 𝓞 K) * v n) = 0 := by
      ext l
      rw [hrepr l, h l, Finsupp.coe_zero, Pi.zero_apply]
    exact (map_eq_zero_iff _ (RingOfIntegers.basis K).repr.injective).mp hz

/-- The number of integral-basis coordinates is `deg α`. -/
theorem card_chooseBasisIndex_eq_finrank :
    Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 K)) = Module.finrank ℚ K := by
  rw [← RingOfIntegers.rank K, Module.finrank_eq_card_chooseBasisIndex]

/-- **The counting condition, discharged.** `deg α · #conditions < #unknowns` from the variance
argument, in the shape Siegel over `ℤ` consumes. -/
theorem card_prod_lt_card_idxBoxF {m : ℕ} (r : Fin m → ℕ) (hr : ∀ h, r h ≠ 0) {ε : ℚ} (hε : 0 < ε)
    (hm : ((Module.finrank ℚ K : ℕ) : ℚ) < 4 * ε ^ 2 * (m : ℚ)) :
    Fintype.card ({i // i ∈ (idxBoxF r).filter
          (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
      < Fintype.card {n // n ∈ idxBoxF r} := by
  rw [Fintype.card_prod, card_chooseBasisIndex_eq_finrank, mul_comm]
  exact nsmul_fintypeCard_idxWeight_lt r hr (Module.finrank ℚ K) hε hm

/-- **The threshold with room to spare.** `2·deg α < 4ε²m` makes the vanishing conditions at most
half the unknowns, which is what bounds Siegel's exponent. -/
theorem two_card_prod_le_card_idxBoxF {m : ℕ} (r : Fin m → ℕ) (hr : ∀ h, r h ≠ 0) {ε : ℚ}
    (hε : 0 < ε) (hm : 2 * ((Module.finrank ℚ K : ℕ) : ℚ) < 4 * ε ^ 2 * (m : ℚ)) :
    2 * Fintype.card ({i // i ∈ (idxBoxF r).filter
          (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
      ≤ Fintype.card {n // n ∈ idxBoxF r} := by
  have h := nsmul_fintypeCard_idxWeight_lt r hr (2 * Module.finrank ℚ K) hε
    (by push_cast; exact_mod_cast hm)
  rw [Fintype.card_prod, card_chooseBasisIndex_eq_finrank]
  calc 2 * (Fintype.card {i // i ∈ (idxBoxF r).filter
          (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))} * Module.finrank ℚ K)
      = 2 * Module.finrank ℚ K * Fintype.card {i // i ∈ (idxBoxF r).filter
          (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))} := by ring
    _ ≤ Fintype.card {n // n ∈ idxBoxF r} := le_of_lt h

/-- **The condition count is positive.** `i = 0` sits in the box with weight `0`, which is `≤ μ`
when `ε ≤ 1/2`, and `[K : ℚ] ≥ 1`. -/
theorem card_prod_pos {m : ℕ} (r : Fin m → ℕ) {ε : ℚ} (hε2 : ε ≤ 1 / 2) (hm : 0 < m) :
    0 < Fintype.card ({i // i ∈ (idxBoxF r).filter
        (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))}
      × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) := by
  have hmQ : (0 : ℚ) < (m : ℚ) := by exact_mod_cast hm
  have hμ0 : (0 : ℚ) ≤ (m : ℚ) / 2 - ε * (m : ℚ) := by nlinarith
  have hzero : (0 : Fin m →₀ ℕ) ∈ (idxBoxF r).filter
      (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ)) := by
    rw [Finset.mem_filter]
    exact ⟨(mem_idxBoxF r 0).mpr (fun _ => Nat.zero_le _), by simpa [idxWeight] using hμ0⟩
  rw [Fintype.card_prod]
  refine Nat.mul_pos (Fintype.card_pos_iff.mpr ⟨⟨0, hzero⟩⟩) ?_
  rw [card_chooseBasisIndex_eq_finrank]
  exact Module.finrank_pos

/-- **The coordinate comparison, discharged from Mathlib.** An integral-basis coordinate of `x`
is at most a constant of `K` times the `house` of `x`. -/
theorem abs_basis_repr_le [DecidableEq (K →+* ℂ)]
    (x : 𝓞 K) (l : Module.Free.ChooseBasisIndex ℤ (𝓞 K)) :
    |(((RingOfIntegers.basis K).repr x l : ℤ) : ℝ)|
      ≤ houseReprConst K * house ((algebraMap (𝓞 K) K) x) := by
  have h := basis_repr_norm_le_houseReprConst_mul_house K x ((equivReindex K).symm l)
  have hrepr : ((integralBasis K).reindex (equivReindex K).symm).repr
      ((algebraMap (𝓞 K) K) x) ((equivReindex K).symm l)
      = (((RingOfIntegers.basis K).repr x l : ℤ) : ℚ) := by
    rw [Module.Basis.repr_reindex_apply, Equiv.symm_symm, Equiv.apply_symm_apply,
      integralBasis_repr_apply]
    simp
  rw [hrepr] at h
  simpa using h


theorem submultSeminorm_house : SubmultSeminorm (house : K → ℝ) :=
  ⟨house_nonneg, by simp [house], by simp [house],
    fun a b => by simpa using house_sum_le_sum_house (Finset.univ : Finset (Fin 2)) ![a, b],
    house_mul_le⟩

/-- **Roth's matrix entries, bounded in the house.** -/
theorem house_translateMatrix_le {σ : Type*} [DecidableEq σ] (α : σ → K) {B : ℝ}
    (hB1 : 1 ≤ B) (hα : ∀ h, house (α h) ≤ B) (n i : σ →₀ ℕ) :
    house (translateMatrix α i n) ≤ (2 * B) ^ (n.sum fun _ e => e) :=
  seminorm_translateMatrix_le submultSeminorm_house α hB1 hα _ n rfl i

end MvPolynomial
