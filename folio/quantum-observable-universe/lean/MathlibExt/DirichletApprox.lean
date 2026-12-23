import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic

/-!
# Simultaneous approximation in the mixed space

Let `K` be a number field with ring of integers `𝓞 K`. For every point `μ` of the mixed space
`K ⊗ ℝ` and every positive integer `M` there are integers `γ ≠ 0` and `α` of `K` such that, at every
infinite place `w`, `|γ|_w ≤ M c` and `|γ μ - α|_w ≤ c / M`, with a constant `c` depending only on
`K`: `exists_approx`. This is Dirichlet's approximation theorem over `K`.

The proof is the pigeonhole principle in the coordinates of an integral basis `b`. The `(M+1)^d`
integers `β = ∑ nᵢ bᵢ` with `0 ≤ nᵢ ≤ M` have products `β μ` whose fractional coordinates fall
into `M^d` boxes of side `1/M`, so two of them, `β ≠ β'`, share a box. Then `γ = β - β'` has
coordinates at most `M`, and `γ μ` differs from an integer `α` by a point whose coordinates are
less than `1/M`. The bounds at the places follow from the triangle inequality, with `c` one more
than the sum over all places and all basis vectors of `|bᵢ|_w`.

With `M = 1` and no `γ`, the same coordinates give rounding: every `μ` lies within `c` of an
integer at all places at once.

In reduction theory over `K` rounding size-reduces a frame modulo `𝓞 K`, and the approximation
bounds the denominators of the coefficients of a lattice vector along a reduced frame and the
ratio of successive diagonal entries of a Siegel set.
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace Module Finset

variable (K : Type*) [Field K] [NumberField K]

/-- The index type of an integral basis of `K`. -/
local notation "ι" => Free.ChooseBasisIndex ℤ (𝓞 K)

/-- **Rounding and Dirichlet approximation in the mixed space.** There is a constant `c > 0`
such that every `μ` lies within `c` of an integer at every infinite place, and for every `μ` and
every positive integer `M` some nonzero integer `γ` and some integer `α` have `|γ|_w ≤ M c` and
`|γ μ - α|_w ≤ c / M` at every infinite place `w`. -/
theorem exists_approx : ∃ c : ℝ, 0 < c ∧
    (∀ μ : mixedSpace K, ∃ α : 𝓞 K, ∀ w : InfinitePlace K,
      normAtPlace w (μ - mixedEmbedding K (α : K)) ≤ c) ∧ ∀ M : ℕ, 0 < M → ∀ μ : mixedSpace K,
    ∃ γ α : 𝓞 K, γ ≠ 0 ∧ ∀ w : InfinitePlace K,
      normAtPlace w (mixedEmbedding K (γ : K)) ≤ M * c ∧
      normAtPlace w (mixedEmbedding K (γ : K) * μ - mixedEmbedding K (α : K)) ≤ c / M := by
  set b := RingOfIntegers.basis K with hb_def
  set B := latticeBasis K with hB_def
  set emb : 𝓞 K → mixedSpace K := fun x => mixedEmbedding K (x : K)
  have hB (i : ι) : emb (b i) = B i := by
    rw [hB_def, hb_def, latticeBasis_apply, integralBasis_apply]
  -- integers from integer coordinates
  have hemb (n : ι → ℤ) :
      emb (∑ i, n i • b i) = ∑ i, (n i : ℝ) • B i := by
    simp only [emb, map_sum, map_zsmul, RingOfIntegers.coe_eq_algebraMap]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Int.cast_smul_eq_zsmul ℝ, ← hB]
  -- the triangle inequality at a place
  have htri (w : InfinitePlace K) (c : ι → ℝ) :
      normAtPlace w (∑ i, c i • B i) ≤ ∑ i, |c i| * normAtPlace w (B i) := by
    refine (Finset.le_sum_of_subadditive (normAtPlace w) (map_zero _)
      (normAtPlace_add_le w) _ _).trans (le_of_eq (Finset.sum_congr rfl fun i _ => ?_))
    rw [normAtPlace_smul]
  set c := ∑ w, ∑ i, normAtPlace w (B i) + 1
  have hS (w : InfinitePlace K) : ∑ i, normAtPlace w (B i) ≤ c := by
    have : ∑ i, normAtPlace w (B i) ≤ ∑ v, ∑ i, normAtPlace v (B i) :=
      Finset.single_le_sum (f := fun v => ∑ i, normAtPlace v (B i))
        (fun v _ => Finset.sum_nonneg fun i _ => normAtPlace_nonneg v _) (mem_univ w)
    linarith
  have hc : 0 < c := by
    have : 0 ≤ ∑ w, ∑ i, normAtPlace w (B i) :=
      Finset.sum_nonneg fun w _ => Finset.sum_nonneg fun i _ => normAtPlace_nonneg w _
    linarith
  refine ⟨c, hc, fun μ => ?_, fun M hM μ => ?_⟩
  · -- rounding: subtract the integer parts of the coordinates
    refine ⟨∑ i, ⌊B.repr μ i⌋ • b i, fun w => ?_⟩
    have he : μ - mixedEmbedding K ((∑ i, ⌊B.repr μ i⌋ • b i : 𝓞 K) : K) =
        ∑ i, Int.fract (B.repr μ i) • B i := by
      change μ - emb _ = _
      rw [hemb, ← B.sum_repr μ, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← sub_smul, B.sum_repr μ]
      rfl
    rw [he]
    refine (htri w _).trans ((Finset.sum_le_sum fun i _ => ?_).trans (hS w))
    rw [abs_of_nonneg (Int.fract_nonneg _)]
    exact mul_le_of_le_one_left (normAtPlace_nonneg w _) (Int.fract_lt_one _).le
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  -- the fractional coordinates of `β μ`
  set r : (ι → ℤ) → ι → ℝ := fun n i => B.repr (emb (∑ j, n j • b j) * μ) i
  set f : (ι → ℤ) → ι → ℤ := fun n i => ⌊(M : ℝ) * Int.fract (r n i)⌋
  set s : Finset (ι → ℤ) := Fintype.piFinset fun _ => Finset.Ico (0 : ℤ) (M + 1)
  set t : Finset (ι → ℤ) := Fintype.piFinset fun _ => Finset.Ico (0 : ℤ) M
  have hcard : t.card < s.card := by
    simp only [s, t, Fintype.card_piFinset, Int.card_Ico, sub_zero, prod_const, card_univ]
    have hι : 0 < Fintype.card (ι) := by
      rw [← Module.finrank_eq_card_chooseBasisIndex, RingOfIntegers.rank]
      exact Module.finrank_pos
    exact Nat.pow_lt_pow_left (by omega) hι.ne'
  have hmaps : ∀ n ∈ s, f n ∈ t := by
    intro n _
    simp only [t, Fintype.mem_piFinset, Finset.mem_Ico, f]
    intro i
    have h0 := Int.fract_nonneg (r n i)
    have h1 := Int.fract_lt_one (r n i)
    refine ⟨Int.floor_nonneg.mpr (mul_nonneg hM'.le h0), ?_⟩
    rw [Int.floor_lt]
    push_cast
    nlinarith
  obtain ⟨n, hn, n', hn', hne, hf⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to hcard hmaps
  refine ⟨∑ i, (n i - n' i) • b i, ∑ i, (⌊r n i⌋ - ⌊r n' i⌋) • b i, ?_, fun w => ⟨?_, ?_⟩⟩
  · -- `γ ≠ 0` by linear independence of the integral basis
    intro h0
    apply hne
    funext i
    have := (Fintype.linearIndependent_iff.mp b.linearIndependent) (fun i => n i - n' i) h0 i
    linarith
  · -- the bound on `γ`
    change normAtPlace w (emb _) ≤ _
    rw [hemb]
    refine (htri w _).trans ?_
    calc ∑ i, |((n i - n' i : ℤ) : ℝ)| * normAtPlace w (B i)
        ≤ ∑ i, (M : ℝ) * normAtPlace w (B i) := Finset.sum_le_sum fun i _ => by
          refine mul_le_mul_of_nonneg_right ?_ (normAtPlace_nonneg w _)
          have h1 := Fintype.mem_piFinset.mp hn i
          have h2 := Fintype.mem_piFinset.mp hn' i
          simp only [Finset.mem_Ico] at h1 h2
          rw [abs_le]
          constructor
          · push_cast
            have : (n' i : ℝ) ≤ M := by exact_mod_cast (by omega : n' i ≤ M)
            have : (0 : ℝ) ≤ n i := by exact_mod_cast h1.1
            linarith
          · push_cast
            have : (n i : ℝ) ≤ M := by exact_mod_cast (by omega : n i ≤ M)
            have : (0 : ℝ) ≤ n' i := by exact_mod_cast h2.1
            linarith
      _ = M * ∑ i, normAtPlace w (B i) := by rw [Finset.mul_sum]
      _ ≤ M * c := mul_le_mul_of_nonneg_left (hS w) hM'.le
  · -- the bound on `γ μ - α`
    have hsplit : ∑ i, (n i - n' i) • b i = ∑ i, n i • b i - ∑ i, n' i • b i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => sub_smul _ _ _
    have he : mixedEmbedding K ((∑ i, (n i - n' i) • b i : 𝓞 K) : K) * μ -
        mixedEmbedding K ((∑ i, (⌊r n i⌋ - ⌊r n' i⌋) • b i : 𝓞 K) : K) =
        ∑ i, (Int.fract (r n i) - Int.fract (r n' i)) • B i := by
      have hz (m : ι → ℤ) : emb (∑ i, m i • b i) * μ = ∑ i, r m i • B i :=
        (B.sum_repr _).symm
      have hγ : emb (∑ i, (n i - n' i) • b i) =
          emb (∑ i, n i • b i) - emb (∑ i, n' i • b i) := by
        rw [hsplit]
        simp [emb]
      change emb _ * μ - emb _ = _
      rw [hγ, sub_mul, hz n, hz n', show emb (∑ i, (⌊r n i⌋ - ⌊r n' i⌋) • b i) = _ from
        hemb fun i => ⌊r n i⌋ - ⌊r n' i⌋, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← sub_smul, ← sub_smul]
      congr 1
      simp only [Int.fract]
      push_cast
      ring
    rw [he]
    refine (htri w _).trans ?_
    calc ∑ i, |Int.fract (r n i) - Int.fract (r n' i)| * normAtPlace w (B i)
        ≤ ∑ i, (M : ℝ)⁻¹ * normAtPlace w (B i) := Finset.sum_le_sum fun i _ => by
          refine mul_le_mul_of_nonneg_right ?_ (normAtPlace_nonneg w _)
          have hfi : f n i = f n' i := congrFun hf i
          have := Int.abs_sub_lt_one_of_floor_eq_floor hfi
          rw [← mul_sub, abs_mul, abs_of_pos hM'] at this
          refine le_of_mul_le_mul_left ?_ hM'
          rw [mul_inv_cancel₀ hM'.ne']
          exact this.le
      _ = (M : ℝ)⁻¹ * ∑ i, normAtPlace w (B i) := by rw [Finset.mul_sum]
      _ ≤ (M : ℝ)⁻¹ * c := mul_le_mul_of_nonneg_left (hS w) (inv_nonneg.mpr hM'.le)
      _ = c / M := by rw [div_eq_inv_mul]

end NumberField.mixedEmbedding
