/-
# Route A: the auxiliary polynomial over `ℤ`, so that step 1 can reach step 3

`RothAuxiliary` builds the auxiliary polynomial with `𝓞 K` coefficients, because that is what
Mathlib's number-field Siegel lemma produces.  Roth's Lemma (`index_le_rothBound`) requires
`MvPolynomial σ ℤ`, through `InRothPolySet`.  The two do not compose, and no work downstream of
either fixes it — the join has to be made at the coefficient ring.  This file makes it on the `ℤ`
side, which is the cheaper of the two: Siegel over `ℤ` is already in Mathlib, and everything from
step 2 onward already works over `ℤ`.

## Where `deg α` enters, and it does

`sum_smul_eq_zero_iff_repr` is the whole difference.  One `𝓞 K`-linear vanishing condition is
`finrank ℚ K` integer-linear conditions — expand in an integral basis, and the element vanishes
exactly when all its coordinates do.  So the counting condition becomes the classical
`deg α · #conditions < #unknowns`, which is `nsmul_fintypeCard_idxWeight_lt`, and "take `m` large"
becomes `m > deg α/(4ε²)`.

`RothAuxiliaryPolynomial`'s header used to say the degree cancels out of the counting.  That is
true of the `house` engine and false of this route; the note there now says so.

## What is a hypothesis here and why

`hcount` — that the system is underdetermined — rather than derived inline.  It is exactly what
`nsmul_fintypeCard_idxWeight_lt` supplies once `Fintype.card (Free.ChooseBasisIndex ℤ (𝓞 K))` is
identified with `finrank ℚ K`, and `card_chooseBasisIndex_eq_finrank` below does that
identification.  Keeping them separate means the counting lemma is stated in the form the variance
argument proves and the Siegel call is stated in the form Mathlib consumes, with one named bridge
between — rather than one theorem that silently does both and can be wrong in either half.
-/
import MathlibExt.RothAuxiliaryConstruction
import MathlibExt.RothHouseBound
import Mathlib.NumberTheory.SiegelsLemma
import Mathlib.NumberTheory.NumberField.Basic

/-! Archimedean step: T3 exists_auxiliary_polynomial_int -/

open NumberField Finset

/- Siegel's lemma states its bound against the sup norm on matrices, the same local instance
`Mathlib/NumberTheory/SiegelsLemma.lean` sets. -/
scoped[RothSiegelNorm] attribute [instance] Matrix.seminormedAddCommGroup
open scoped RothSiegelNorm

namespace MvPolynomial

/- `sum_smul_eq_zero_iff_repr`, `card_chooseBasisIndex_eq_finrank`, and
`card_prod_lt_card_idxBoxF` are proved in `MathlibExt.RothHouseBound` (same namespace). -/

section Siegel

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

/-- The integer matrix of the vanishing conditions.  Rows are pairs (low-weight multi-index,
integral-basis coordinate); columns are the box of admissible monomials. -/
noncomputable def auxMatrixInt (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) :
    Matrix ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
              × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
           {n // n ∈ idxBoxF r} ℤ :=
  fun il n =>
    (RingOfIntegers.basis K).repr
      (translateMatrix α (il.1 : Fin m →₀ ℕ) (n : Fin m →₀ ℕ)) il.2

/-- **Siegel's height bound for the auxiliary system**, named.

Consumers need to state `Γ_m`'s clauses and the size comparison at the `a` the construction
actually produces — `⌈siegelHeight⌉` — and not universally over all of `R(a; r)`.  Quantifying
over every `(P, a)` instead would be a strictly stronger hypothesis and therefore a weaker
theorem, and it would ask a caller to check `Γ_m` for polynomials the construction never makes. -/
noncomputable def siegelHeight (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) : ℝ :=
  ((Fintype.card {n // n ∈ idxBoxF r} : ℝ) * max 1 ‖auxMatrixInt r α μ‖)
    ^ ((Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
          × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)
      / ((Fintype.card {n // n ∈ idxBoxF r} : ℝ)
        - (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)))

/-- **Route A's step 1.**  A non-zero `ℤ`-coefficient polynomial of bounded degree whose index at
`(α₁,…,α_m)` is at least `μ`, with Siegel's height bound on its coefficients.

`hcount` is the classical counting condition `deg α · #conditions < #unknowns`; supply it from
`nsmul_fintypeCard_idxWeight_lt` and `card_chooseBasisIndex_eq_finrank`. -/
theorem exists_auxiliary_polynomial_int (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ)
    (hpos : 0 < Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
              × Module.Free.ChooseBasisIndex ℤ (𝓞 K)))
    (hcount : Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
                × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
              < Fintype.card {n // n ∈ idxBoxF r}) :
    ∃ P : MvPolynomial (Fin m) ℤ, P ≠ 0 ∧ (∀ h, degreeOf h P ≤ r h) ∧
      ((μ : ℚ) : WithTop ℚ)
        ≤ index r (fun h => (algebraMap (𝓞 K) K) (α h)) (map (algebraMap ℤ K) P) ∧
      ∀ n, |((P.coeff n : ℤ) : ℝ)| ≤ siegelHeight r α μ := by
  classical
  obtain ⟨t, ht0, hteq, htnorm⟩ :=
    Int.Matrix.exists_ne_zero_int_vec_norm_le (auxMatrixInt r α μ) hcount hpos
  set c : (Fin m →₀ ℕ) → ℤ := fun n => if h : n ∈ idxBoxF r then t ⟨n, h⟩ else 0 with hc
  -- the solution is a non-zero coefficient vector on the box
  obtain ⟨n₀, hn₀⟩ : ∃ n₀ : {n // n ∈ idxBoxF r}, t n₀ ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    exact ht0 (funext hcon)
  have hcne : c (n₀ : Fin m →₀ ℕ) ≠ 0 := by
    rw [hc]
    simp only [n₀.2, dif_pos]
    exact hn₀
  -- the vanishing conditions, back in `𝓞 K`
  have hvanish : ∀ i ∈ idxBoxF r, idxWeight r i < μ →
      ∑ n ∈ idxBoxF r, (c n : 𝓞 K) * translateMatrix α i n = 0 := by
    intro i hi hlt
    have hifilt : i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ) :=
      Finset.mem_filter.mpr ⟨hi, hlt.le⟩
    rw [sum_smul_eq_zero_iff_repr]
    intro l
    have hrow := congrFun hteq (⟨i, hifilt⟩, l)
    rw [Matrix.mulVec, dotProduct] at hrow
    simp only [Pi.zero_apply] at hrow
    rw [Finset.sum_subtype (s := idxBoxF r) (p := fun n => n ∈ idxBoxF r)
      (fun _ => Iff.rfl) (fun n => c n * (RingOfIntegers.basis K).repr (translateMatrix α i n) l)]
    simp only [hc]
    rw [← hrow]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [dif_pos n.2, auxMatrixInt]
    ring
  refine ⟨ofBox r c, ?_, degreeOf_ofBox_le r c, ?_, ?_⟩
  · intro hzero
    apply hcne
    have := congrArg (fun P => AddMonoidAlgebra.coeff P (n₀ : Fin m →₀ ℕ)) hzero
    rwa [coeff_ofBox, if_pos n₀.2, MvPolynomial.coeff_zero, Finsupp.coe_zero, Pi.zero_apply] at this
  · rw [map_ofBox]
    refine le_index_ofBox r _ _ μ (fun i hi hlt => ?_)
    have h := hvanish i hi hlt
    have hmap := congrArg (algebraMap (𝓞 K) K) h
    rw [map_sum, map_zero] at hmap
    rw [← hmap]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [map_mul, ← translateMatrix_map (algebraMap (𝓞 K) K) α i n]
    norm_cast
  · intro n
    rw [coeff_ofBox, siegelHeight]
    split_ifs with hmem
    · rw [hc]
      simp only [hmem, dif_pos]
      have h2 := le_trans (norm_le_pi_norm t ⟨n, hmem⟩) htnorm
      simpa [Int.norm_eq_abs] using h2
    · have hb : (0 : ℝ) ≤ ((Fintype.card {n // n ∈ idxBoxF r} : ℝ)
          * max 1 ‖auxMatrixInt r α μ‖) ^ ((Fintype.card
            ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
              × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)
          / ((Fintype.card {n // n ∈ idxBoxF r} : ℝ)
            - (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
                × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ))) :=
        Real.rpow_nonneg (by positivity) _
      simpa using hb

end Siegel

end MvPolynomial
