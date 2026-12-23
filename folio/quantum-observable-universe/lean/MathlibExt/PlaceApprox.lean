import MathlibExt.PlaceSiegelFinite

/-!
# Rounding and simultaneous approximation for a lattice ring

Let `σ : R → E` be a lattice ring for places on `E` (`MathlibExt/PlaceSiegelFinite.lean`), with
`E` a real vector space on which `|r x|_w = |r| |x|_w`, and let a `ℤ`-basis `b` of `R` map to a
real basis `B` of `E`. There is a constant `c > 0` such that every `μ ∈ E` lies within `c` of
some `σ α` at every place, and for every positive integer `M` some `γ ≠ 0` and `α` in `R` have
`|σ γ|_w ≤ M c` and `|σ γ μ - σ α|_w ≤ c / M` at every place: `PlaceNorm.exists_approx`. This is
Dirichlet's approximation theorem for `R`.

The proof is the pigeonhole principle in the coordinates of `B`. The `(M+1)^d` elements
`β = ∑ nᵢ bᵢ` with `0 ≤ nᵢ ≤ M` have products `σ β μ` whose fractional coordinates fall into
`M^d` boxes of side `1/M`, so two of them, `β ≠ β'`, share a box. Then `γ = β - β'` has
coordinates at most `M`, and `σ γ μ` differs from some `σ α` by a point whose coordinates are
less than `1/M`. With `M = 1` and no `γ`, the same coordinates give rounding.
-/

open Finset

namespace PlaceNorm

variable {E : Type*} [CommRing E] [StarRing E] {ι : Type*} [Fintype ι] {P : PlaceNorm E ι}
  {R : Type*} [CommRing R] [Module ℝ E]

/-- **Rounding and Dirichlet approximation for a lattice ring.** -/
theorem exists_approx (A : PlaceLattice P R)
    (hsmul : ∀ (w : ι) (r : ℝ) (x : E), P.nap w (r • x) = |r| * P.nap w x)
    {κ : Type*} [Fintype κ] [DecidableEq κ] [Nonempty κ] (b : Module.Basis κ ℤ R) (B : Module.Basis κ ℝ E)
    (hB : ∀ i, A.σ (b i) = B i) : ∃ c : ℝ, 0 < c ∧
    (∀ μ : E, ∃ α : R, ∀ w : ι, P.nap w (μ - A.σ α) ≤ c) ∧ ∀ M : ℕ, 0 < M → ∀ μ : E,
    ∃ γ α : R, γ ≠ 0 ∧ ∀ w : ι,
      P.nap w (A.σ γ) ≤ M * c ∧ P.nap w (A.σ γ * μ - A.σ α) ≤ c / M := by
  set emb : R → E := fun x => A.σ x
  have hemb (n : κ → ℤ) : emb (∑ i, n i • b i) = ∑ i, (n i : ℝ) • B i := by
    simp only [emb, map_sum, map_zsmul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Int.cast_smul_eq_zsmul ℝ, hB]
  have htri (w : ι) (c : κ → ℝ) : P.nap w (∑ i, c i • B i) ≤ ∑ i, |c i| * P.nap w (B i) := by
    refine (P.nap_sum_le w _ _).trans (le_of_eq (Finset.sum_congr rfl fun i _ => ?_))
    rw [hsmul]
  set c := ∑ w, ∑ i, P.nap w (B i) + 1
  have hS (w : ι) : ∑ i, P.nap w (B i) ≤ c := by
    have : ∑ i, P.nap w (B i) ≤ ∑ v, ∑ i, P.nap v (B i) :=
      Finset.single_le_sum (f := fun v => ∑ i, P.nap v (B i))
        (fun v _ => Finset.sum_nonneg fun i _ => P.nap_nonneg v _) (mem_univ w)
    linarith
  have hc : 0 < c := by
    have : 0 ≤ ∑ w, ∑ i, P.nap w (B i) :=
      Finset.sum_nonneg fun w _ => Finset.sum_nonneg fun i _ => P.nap_nonneg w _
    linarith
  refine ⟨c, hc, fun μ => ?_, fun M hM μ => ?_⟩
  · -- rounding: subtract the integer parts of the coordinates
    refine ⟨∑ i, ⌊B.repr μ i⌋ • b i, fun w => ?_⟩
    have he : μ - A.σ ((∑ i, ⌊B.repr μ i⌋ • b i : R)) =
        ∑ i, Int.fract (B.repr μ i) • B i := by
      change μ - emb _ = _
      rw [hemb, ← B.sum_repr μ, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← sub_smul, B.sum_repr μ]
      rfl
    rw [he]
    refine (htri w _).trans ((Finset.sum_le_sum fun i _ => ?_).trans (hS w))
    rw [abs_of_nonneg (Int.fract_nonneg _)]
    exact mul_le_of_le_one_left (P.nap_nonneg w _) (Int.fract_lt_one _).le
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  -- the fractional coordinates of `β μ`
  set r : (κ → ℤ) → κ → ℝ := fun n i => B.repr (emb (∑ j, n j • b j) * μ) i
  set f : (κ → ℤ) → κ → ℤ := fun n i => ⌊(M : ℝ) * Int.fract (r n i)⌋
  set s : Finset (κ → ℤ) := Fintype.piFinset fun _ => Finset.Ico (0 : ℤ) (M + 1)
  set t : Finset (κ → ℤ) := Fintype.piFinset fun _ => Finset.Ico (0 : ℤ) M
  have hcard : t.card < s.card := by
    simp only [s, t, Fintype.card_piFinset, Int.card_Ico, sub_zero, prod_const, card_univ]
    have hι : 0 < Fintype.card κ := Fintype.card_pos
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
    change P.nap w (emb _) ≤ _
    rw [hemb]
    refine (htri w _).trans ?_
    calc ∑ i, |((n i - n' i : ℤ) : ℝ)| * P.nap w (B i)
        ≤ ∑ i, (M : ℝ) * P.nap w (B i) := Finset.sum_le_sum fun i _ => by
          refine mul_le_mul_of_nonneg_right ?_ (P.nap_nonneg w _)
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
      _ = M * ∑ i, P.nap w (B i) := by rw [Finset.mul_sum]
      _ ≤ M * c := mul_le_mul_of_nonneg_left (hS w) hM'.le
  · -- the bound on `γ μ - α`
    have hsplit : ∑ i, (n i - n' i) • b i = ∑ i, n i • b i - ∑ i, n' i • b i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => sub_smul _ _ _
    have he : A.σ ((∑ i, (n i - n' i) • b i : R)) * μ -
        A.σ ((∑ i, (⌊r n i⌋ - ⌊r n' i⌋) • b i : R)) =
        ∑ i, (Int.fract (r n i) - Int.fract (r n' i)) • B i := by
      have hz (m : κ → ℤ) : emb (∑ i, m i • b i) * μ = ∑ i, r m i • B i :=
        (B.sum_repr _).symm
      have hγ : emb (∑ i, (n i - n' i) • b i) =
          emb (∑ i, n i • b i) - emb (∑ i, n' i • b i) := by
        rw [hsplit]
        simp only [emb, map_sub]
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
    calc ∑ i, |Int.fract (r n i) - Int.fract (r n' i)| * P.nap w (B i)
        ≤ ∑ i, (M : ℝ)⁻¹ * P.nap w (B i) := Finset.sum_le_sum fun i _ => by
          refine mul_le_mul_of_nonneg_right ?_ (P.nap_nonneg w _)
          have hfi : f n i = f n' i := congrFun hf i
          have := Int.abs_sub_lt_one_of_floor_eq_floor hfi
          rw [← mul_sub, abs_mul, abs_of_pos hM'] at this
          refine le_of_mul_le_mul_left ?_ hM'
          rw [mul_inv_cancel₀ hM'.ne']
          exact this.le
      _ = (M : ℝ)⁻¹ * ∑ i, P.nap w (B i) := by rw [Finset.mul_sum]
      _ ≤ (M : ℝ)⁻¹ * c := mul_le_mul_of_nonneg_left (hS w) (inv_nonneg.mpr hM'.le)
      _ = c / M := by rw [div_eq_inv_mul]

end PlaceNorm
