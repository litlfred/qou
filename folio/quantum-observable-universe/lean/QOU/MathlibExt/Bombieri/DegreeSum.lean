import QOU.MathlibExt.Bombieri.LSpaces

/-!
# Bombieri, step 7: bounding a degree by its values
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k]

theorem chart_sum_le {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [DecidableEq (HeightOneSpectrum R)]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a : ℤ)
    (hS : ∀ v ∈ S, E v ≤ -a ∧ primeDeg k v = 1) (hrest : ∀ v ∉ S, E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ -a * S.card := by
  rw [Finsupp.sum_of_support_subset E (Finset.subset_union_left (s₂ := S)) _ (by simp),
    ← Finset.sum_sdiff (Finset.subset_union_right (s₁ := E.support))]
  have h1 : ∑ v ∈ (E.support ∪ S) \ S, E v * (primeDeg k v : ℤ) ≤ 0 :=
    Finset.sum_nonpos fun v hv =>
      mul_nonpos_of_nonpos_of_nonneg (hrest v (Finset.mem_sdiff.1 hv).2) (by positivity)
  have h2 : ∑ v ∈ S, E v * (primeDeg k v : ℤ) ≤ ∑ v ∈ S, -a := Finset.sum_le_sum fun v hv => by
    rw [(hS v hv).2]; simpa using (hS v hv).1
  rw [Finset.sum_const, nsmul_eq_mul] at h2
  linarith

theorem chart_sum_le' {R : Type*} [CommRing R] [IsDedekindDomain R] [Algebra k R]
    [DecidableEq (HeightOneSpectrum R)]
    [∀ v : HeightOneSpectrum R, FiniteDimensional k (R ⧸ v.asIdeal)]
    (E : HeightOneSpectrum R →₀ ℤ) (S : Finset (HeightOneSpectrum R)) (a b : ℤ)
    (P : HeightOneSpectrum R) (hP : P ∉ S) (hPdeg : primeDeg k P = 1) (hEP : E P ≤ b)
    (hS : ∀ v ∈ S, E v ≤ -a ∧ primeDeg k v = 1) (hrest : ∀ v ∉ S, v ≠ P → E v ≤ 0) :
    (E.sum fun v n => n * (primeDeg k v : ℤ)) ≤ b - a * S.card := by
  have e : E = (E - Finsupp.single P (E P)) + Finsupp.single P (E P) := by abel
  rw [e, Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _), Finsupp.sum_single_index
    (by simp), hPdeg]
  have := chart_sum_le (k := k) (E - Finsupp.single P (E P)) S a (fun v hv => by
      refine ⟨?_, (hS v hv).2⟩
      have hvP : v ≠ P := fun h => hP (h ▸ hv)
      simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), (hS v hv).1]) (fun v hv => by
      by_cases hvP : v = P
      · subst hvP; simp
      · simp [Finsupp.single_eq_of_ne' (Ne.symm hvP), hrest v hv hvP])
  push_cast
  linarith

end RiemannRoch
