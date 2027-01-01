import MathlibExt.BorelStableGenerators
import MathlibExt.StableRankStability
import MathlibExt.IntegralEnd
import MathlibExt.LieCohomology.BorelCount
import MathlibExt.StableGLBaseChange

/-!
# Borel's ranks from the homology of the general linear groups

This file joins the parts of the computation of the rational K-groups of a ring `R` from the
rational homology of the groups `GL_m(R)`.

* `KTheory.IsFreeHomology`: the ranks of the rational homology of a group are those of the free
  graded-commutative algebra on its primitive classes.
* `KTheory.HasBorelDimensions`: the dimensions of `H_n(GL_m(R); ℚ)` for `m` large.
* `KTheory.finrank_rationalK`: the two together give the dimension of every `K_i(R)_ℚ`, `i ≥ 1`,
  for a commutative ring `R` with a stable range.
* `KTheory.hasBorelRanks`: hence Borel's formula.
* `KTheory.BorelRanks.of_equiv`: the same for any groups isomorphic to these in degrees `≥ 2`.
-/

open groupHomology PowerSeries LieCohomology Finset

namespace KTheory

/-- A bound on the coefficients is enough to change the series. -/
theorem _root_.PowerSeries.IsFreeSeries.congr {p : ℕ → ℕ} {φ ψ : PowerSeries ℤ} {N : ℕ}
    (h : IsFreeSeries p φ N) (hφ : ∀ n ≤ N, coeff n φ = coeff n ψ) : IsFreeSeries p ψ N :=
  fun n hn => by
    rw [← h n hn, coeff_mul, coeff_mul]
    refine sum_congr rfl fun a ha => ?_
    rw [hφ a.1 (((Nat.le_add_right _ _).trans_eq (mem_antidiagonal.mp ha)).trans hn)]

/-- The ranks of the rational homology of `G` are those of the free graded-commutative algebra on
its primitive classes, up to every degree up to which the homology is finite-dimensional. -/
def IsFreeHomology (G : Type) [Group G] : Prop :=
  ∀ N, (∀ n ≤ N, Module.Finite ℚ (groupHomology (Rep.trivial ℚ G ℚ) n)) →
    IsFreeSeries (fun n => Module.finrank ℚ (primitiveHomology ℚ G n))
      (mk fun n => (Module.finrank ℚ (groupHomology (Rep.trivial ℚ G ℚ) n) : ℤ)) N

/-- For `m` large, `H_n(GL_m(R); ℚ)` has the dimension of the cohomology in degree `n` of the
elements of norm one over `r₁` real and `r₂` complex places. -/
def HasBorelDimensions (R : Type) [CommRing R] (r₁ r₂ : ℕ) : Prop :=
  ∀ n, ∃ M, ∀ m ≥ M,
    Module.Finite ℚ
      (groupHomology (Rep.trivial ℚ (LinearMap.GeneralLinearGroup R (Fin m → R)) ℚ) n) ∧
    Module.finrank ℚ
      (groupHomology (Rep.trivial ℚ (LinearMap.GeneralLinearGroup R (Fin m → R)) ℚ) n) =
        coeff n (normOneSeries r₁ r₂ m)

section Integral

/-- The homology in degree `0` has dimension `1`. -/
theorem finrank_homology_zero (G : Type) [Group G] :
    Module.Finite ℚ (groupHomology (Rep.trivial ℚ G ℚ) 0) ∧
      Module.finrank ℚ (groupHomology (Rep.trivial ℚ G ℚ) 0) = 1 := by
  let e : groupHomology (Rep.trivial ℚ G ℚ) 0 ≃ₗ[ℚ] ℚ :=
    (H0IsoOfIsTrivial (Rep.trivial ℚ G ℚ)).toLinearEquiv
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (Module.finrank_self ℚ)⟩

theorem coeff_zero_normOneSeries (r₁ r₂ m : ℕ) : coeff 0 (normOneSeries r₁ r₂ m) = 1 := by
  simp [normOneSeries, coeff_zero_eq_constantCoeff_apply, map_prod]

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {r₁ r₂ : ℕ}

/-- The dimensions may be computed for the automorphisms of `K ^ m` that preserve `R ^ m`, and in
positive degrees. -/
theorem HasBorelDimensions.of_integral (hR : Function.Injective (algebraMap R K))
    (h : ∀ n, 1 ≤ n → ∃ M, ∀ m ≥ M,
      Module.Finite ℚ
        (groupHomology (Rep.trivial ℚ (IntegralEnd.integral R K (Fin m)).units ℚ) n) ∧
      Module.finrank ℚ
        (groupHomology (Rep.trivial ℚ (IntegralEnd.integral R K (Fin m)).units ℚ) n) =
          coeff n (normOneSeries r₁ r₂ m)) : HasBorelDimensions R r₁ r₂ := fun n => by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨0, fun m _ => ?_⟩
    rw [coeff_zero_normOneSeries]
    exact finrank_homology_zero _
  · obtain ⟨M, hM⟩ := h n hn
    refine ⟨M, fun m hm => ?_⟩
    obtain ⟨h₁, h₂⟩ := hM m hm
    let e := LinearEquiv.ofBijective _
      (homologyMap_equiv_bijective ℚ (IntegralEnd.unitsEquiv (κ := Fin m) hR) n)
    exact ⟨Module.Finite.equiv e, e.finrank_eq.symm.trans h₂⟩

end Integral

section StableRange

variable {R : Type} [CommRing R] [DecidableEq R] {r₁ r₂ s : ℕ}

/-- Stability: the homology of `GL(R)` in degree `n` is that of `GL_m(R)` for `m ≥ 2 n + s + 1`,
if `R` has stable range `s`. -/
theorem nonempty_homology_equiv (hs : 1 ≤ s) (hR : StableRange s R) {n m : ℕ}
    (hm : 2 * n + s + 1 ≤ m) :
    Nonempty (groupHomology (Rep.trivial ℚ (LinearMap.GeneralLinearGroup R (Fin m → R)) ℚ) n ≃ₗ[ℚ]
      groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n) := by
  exact ⟨(LinearEquiv.ofBijective _
    (homologyMap_equiv_bijective ℚ (levelGLEquiv R m).symm n)).trans
      (LinearEquiv.ofBijective _ 
        (homologyMap_levelGL_stableGL_bijective_of_stableRange ℚ hs hR hm))⟩

theorem HasBorelDimensions.stable (hs : 1 ≤ s) (hR : StableRange s R)
    (h : HasBorelDimensions R r₁ r₂) (n : ℕ) :
    ∃ M, ∀ m ≥ M, Module.Finite ℚ (groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n) ∧
      Module.finrank ℚ (groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n) =
        coeff n (normOneSeries r₁ r₂ m) := by
  obtain ⟨M, hM⟩ := h n
  refine ⟨max M (2 * n + s + 1), fun m hm => ?_⟩
  obtain ⟨e⟩ := nonempty_homology_equiv hs hR (le_of_max_le_right hm)
  obtain ⟨h₁, h₂⟩ := hM m (le_of_max_le_left hm)
  exact ⟨Module.Finite.equiv e, e.finrank_eq.symm.trans h₂⟩

/-- **The dimensions of the rational K-groups**, from the dimensions of the homology of `GL_m(R)`
for `m` large and the structure of the homology of `GL(R)`. -/
theorem finrank_rationalK (hs : 1 ≤ s) (hR : StableRange s R)
    (hf : IsFreeHomology (stableGL R)) (h : HasBorelDimensions R r₁ r₂) {i : ℕ} (hi : 1 ≤ i) :
    Module.Finite ℚ (RationalK R i) ∧ Module.finrank ℚ (RationalK R i) = stableDim r₁ r₂ i := by
  choose M hM using h.stable hs hR
  let m := i + ∑ n ∈ range (i + 1), M n
  have hm : ∀ n ≤ i, M n ≤ m := fun n hn => le_add_left
    (single_le_sum (f := M) (fun _ _ => Nat.zero_le _) (mem_range.mpr (Nat.lt_succ_of_le hn)))
  have hfin : ∀ n ≤ i, Module.Finite ℚ (groupHomology (Rep.trivial ℚ (stableGL R) ℚ) n) :=
    fun n hn => (hM n m (hm n hn)).1
  have := hfin i le_rfl
  refine ⟨inferInstance, eq_stableDim_of_isFreeSeries (m := m) (Nat.le_add_right _ _)
    ((hf i hfin).congr fun n hn => ?_) hi le_rfl⟩
  rw [coeff_mk, (hM n m (hm n hn)).2, coeff_map]
  rfl

end StableRange

/-- **Borel's formula for a family of rational vector spaces** `V i`, `i ≥ 2`: `V (2 n) = 0`, and
`V (2 n - 1)` has dimension `r₂` for `n` even and `r₁ + r₂` for `n` odd, `n ≥ 2`. For
`V = RationalK R` this is `HasBorelRanks R r₁ r₂`. -/
def BorelRanks (V : ℕ → Type) [∀ i, AddCommGroup (V i)] [∀ i, Module ℚ (V i)] (r₁ r₂ : ℕ) : Prop :=
  (∀ n : ℕ, 1 ≤ n → Subsingleton (V (2 * n))) ∧
    ∀ n : ℕ, 2 ≤ n → Module.Finite ℚ (V (2 * n - 1)) ∧
      Module.finrank ℚ (V (2 * n - 1)) = BorelRank.borelRankPredicted n r₁ r₂

/-- Borel's formula passes to a family that is isomorphic in degrees `≥ 2`. -/
theorem BorelRanks.of_equiv {V W : ℕ → Type} [∀ i, AddCommGroup (V i)] [∀ i, Module ℚ (V i)]
    [∀ i, AddCommGroup (W i)] [∀ i, Module ℚ (W i)] {r₁ r₂ : ℕ} (h : BorelRanks V r₁ r₂)
    (e : ∀ i, 2 ≤ i → Nonempty (W i ≃ₗ[ℚ] V i)) : BorelRanks W r₁ r₂ := by
  refine ⟨fun n hn => ?_, fun n hn => ?_⟩
  · obtain ⟨e⟩ := e (2 * n) (by omega)
    have := h.1 n hn
    exact e.toEquiv.subsingleton
  · obtain ⟨e⟩ := e (2 * n - 1) (by omega)
    obtain ⟨h₁, h₂⟩ := h.2 n hn
    exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans h₂⟩

/-- Borel's formula from the dimensions, for any family of spaces. -/
theorem borelRanks_of_stableDim {V : ℕ → Type} [∀ i, AddCommGroup (V i)] [∀ i, Module ℚ (V i)]
    {r₁ r₂ : ℕ} (h : ∀ i, 2 ≤ i → Module.Finite ℚ (V i) ∧
      Module.finrank ℚ (V i) = stableDim r₁ r₂ i) :
    BorelRanks V r₁ r₂ := by
  refine ⟨fun n hn => ?_, fun n hn => ?_⟩
  · obtain ⟨h₁, h₂⟩ := h (2 * n) (by omega)
    exact Module.finrank_zero_iff.mp (h₂.trans (stableDim_even _ _ _))
  · obtain ⟨h₁, h₂⟩ := h (2 * n - 1) (by omega)
    exact ⟨h₁, h₂.trans (stableDim_odd _ _ hn)⟩

/-- **Borel's formula for a commutative ring `R` with a stable range.** -/
theorem hasBorelRanks {R : Type} [CommRing R] [DecidableEq R] {r₁ r₂ s : ℕ}
    (hs : 1 ≤ s) (hR : StableRange s R) (hf : IsFreeHomology (stableGL R))
    (h : HasBorelDimensions R r₁ r₂) : HasBorelRanks R r₁ r₂ :=
  borelRanks_of_stableDim fun _ hi => finrank_rationalK hs hR hf h (by omega)

end KTheory
