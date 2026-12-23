import QOU.MathlibExt.Bombieri.StepBound

/-!
# Bombieri, step 4: functions with prescribed pole orders

At a place `P` of degree one on the first chart, `L(m P)` contains, for each `j` in a set `J` of
at least `l(m P)` integers in `[0, m]`, a function with a pole of order exactly `j` at `P`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

variable (R₂) in
/-- The divisor `j P`. -/
noncomputable abbrev pt (P : HeightOneSpectrum R₁) (j : ℤ) : Divisor R₁ R₂ := (Finsupp.single P j, 0)

theorem pt_sub_one_add (P : HeightOneSpectrum R₁) (j : ℤ) :
    pt R₂ P (j - 1) + (Finsupp.single P 1, 0) = pt R₂ P j := by
  simp only [pt, Prod.mk_add_mk, add_zero, ← Finsupp.single_add, sub_add_cancel]

theorem mem_U₁_pt_iff (P : HeightOneSpectrum R₁) (j : ℤ) {x : F} (hx : x ≠ 0) :
    x ∈ U₁ k F (pt R₂ P j) ↔ (∀ v, v ≠ P → 0 ≤ ord F v x) ∧ -j ≤ ord F P x := by
  change x ∈ chartIdeal (K := F) (Finsupp.single P j) ↔ _
  rw [mem_chartIdeal_iff_ord hx]
  constructor
  · intro h
    refine ⟨fun v hv => ?_, ?_⟩
    · have := h v; rwa [Finsupp.single_eq_of_ne' (Ne.symm hv), neg_zero] at this
    · have := h P; rwa [Finsupp.single_eq_same] at this
  · rintro ⟨h1, h2⟩ v
    by_cases hv : v = P
    · subst hv; rwa [Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne' (Ne.symm hv), neg_zero]; exact h1 v hv

theorem ord_of_jump (P : HeightOneSpectrum R₁) (j : ℤ) {x : F} (h1 : x ∈ L k F (pt R₂ P j))
    (h2 : x ∉ L k F (pt R₂ P (j - 1))) : x ≠ 0 ∧ ord F P x = -j := by
  have hx : x ≠ 0 := by
    rintro rfl; exact h2 (Submodule.zero_mem _)
  refine ⟨hx, ?_⟩
  obtain ⟨a, b⟩ := (mem_U₁_pt_iff P j hx).1 h1.1
  have : ¬ (-(j - 1) ≤ ord F P x) := by
    intro h
    exact h2 ⟨(mem_U₁_pt_iff P (j - 1) hx).2 ⟨a, h⟩, h1.2⟩
  omega

theorem finrank_pt_le_jump (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁) (hP : primeDeg k P = 1) (j : ℤ) :
    Module.finrank k (L k F (pt R₂ P j)) ≤ Module.finrank k (L k F (pt R₂ P (j - 1))) + 1 := by
  obtain ⟨_, _, _⟩ := hχ (pt R₂ P (j - 1))
  have := finrank_L_add_le c hχ (pt R₂ P (j - 1)) P
  rwa [pt_sub_one_add, hP] at this

theorem finrank_pt_le_noJump (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (P : HeightOneSpectrum R₁) (j : ℤ)
    (h : ¬ ∃ x ∈ L k F (pt R₂ P j), x ∉ L k F (pt R₂ P (j - 1))) :
    Module.finrank k (L k F (pt R₂ P j)) ≤ Module.finrank k (L k F (pt R₂ P (j - 1))) := by
  obtain ⟨_, _, _⟩ := hχ (pt R₂ P (j - 1))
  push_neg at h
  exact Submodule.finrank_mono h

/-- At a place of degree one, `L(m P)` has functions with at least `l(m P)` distinct pole
orders `j ∈ [0, m]`: the indices where `L(j P) ≠ L((j - 1) P)`. -/
theorem exists_jumps (c : ℤ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F c D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1})
    (P : HeightOneSpectrum R₁) (hP : primeDeg k P = 1) (m : ℕ) :
    ∃ J : Finset ℕ, (∀ j ∈ J, j ≤ m ∧
      ∃ x ∈ L k F (pt R₂ P j), x ∉ L k F (pt R₂ P ((j : ℤ) - 1))) ∧
      Module.finrank k (L k F (pt R₂ P m)) ≤ J.card := by
  induction m with
  | zero =>
    have h0 : L k F (pt R₂ P ((0 : ℤ) - 1)) = ⊥ := by
      rw [show (0 : ℤ) - 1 = -((1 : ℕ) : ℤ) by norm_num]
      exact L_neg_eq_bot (R₂ := R₂) hL0 P le_rfl
    by_cases h' : ∃ x ∈ L k F (pt R₂ P ((0 : ℕ) : ℤ)), x ∉ L k F (pt R₂ P (((0 : ℕ) : ℤ) - 1))
    · refine ⟨{0}, fun j hj => ?_, ?_⟩
      · rw [Finset.mem_singleton] at hj; subst hj; exact ⟨le_rfl, h'⟩
      · have h := finrank_pt_le_jump c hχ P hP 0
        rw [h0, finrank_bot] at h
        simpa using h
    · refine ⟨∅, by simp, ?_⟩
      have h := finrank_pt_le_noJump c hχ P 0 (by simpa using h')
      rw [h0, finrank_bot] at h
      simpa using h
  | succ m ih =>
    obtain ⟨J, hJ, hcard⟩ := ih
    have hstep : ((m + 1 : ℕ) : ℤ) - 1 = m := by push_cast; ring
    by_cases h' : ∃ x ∈ L k F (pt R₂ P ((m + 1 : ℕ) : ℤ)),
        x ∉ L k F (pt R₂ P (((m + 1 : ℕ) : ℤ) - 1))
    · have hnot : m + 1 ∉ J := fun h => by have := (hJ _ h).1; omega
      refine ⟨insert (m + 1) J, fun j hj => ?_, ?_⟩
      · rcases Finset.mem_insert.1 hj with rfl | hj
        · exact ⟨le_rfl, h'⟩
        · exact ⟨(hJ j hj).1.trans (Nat.le_succ m), (hJ j hj).2⟩
      · have h := finrank_pt_le_jump c hχ P hP ((m + 1 : ℕ) : ℤ)
        rw [hstep] at h
        rw [Finset.card_insert_of_notMem hnot]; omega
    · refine ⟨J, fun j hj => ⟨(hJ j hj).1.trans (Nat.le_succ m), (hJ j hj).2⟩, ?_⟩
      have h := finrank_pt_le_noJump c hχ P ((m + 1 : ℕ) : ℤ) h'
      rw [hstep] at h
      omega

end RiemannRoch
