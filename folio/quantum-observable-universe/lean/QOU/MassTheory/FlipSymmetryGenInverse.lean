import QOU.MassTheory.FlipSymmetryAtOneBridge

/-!
# The Hecke generator and its inverse letter, for general `q`

`FlipSymmetryAtOneBridge` defines the generator `gen q h i j` on strands `i, j` and reads the
inverse letter as `gen q h i j − h • 1`. That reading is checked there only at `q = 1, h = 0`.
Here it is proved for every `q`: whenever `q² = h·q + 1` (which holds for `h = q − q⁻¹` because
`q·q⁻¹ = 1`), the generator satisfies the Hecke relation (for `i = j` it is `q • 1`, where the relation is the
hypothesis itself) `σ² = h·σ + 1`, so `σ − h·1` is a two-sided
inverse of `σ`. Ring-level: any commutative ring, the inverse `qi` carried as a parameter.

This closes open item 1 of bean `qou-az9l`.
-/

namespace QOU.MassTheory.FlipSymmetryAtOne

open Matrix

variable {n : ℕ} {R : Type*} [CommRing R]

lemma comp_swap_swap (i j : Fin n) (t : St n) :
    (t ∘ Equiv.swap i j) ∘ Equiv.swap i j = t := by
  funext k
  simp [Equiv.swap_apply_self]

/-- The Hecke relation `σ² = h·σ + 1` for the generator on strands `i, j`, given
`q² = h·q + 1`. -/
theorem gen_sq {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    gen q h i j * gen q h i j = h • gen q h i j + 1 := by
  ext s t
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul]
  have hsi : (t ∘ Equiv.swap i j) i = t j := by simp
  have hsj : (t ∘ Equiv.swap i j) j = t i := by simp
  by_cases ht : t i = t j
  · have hcol : ∀ u, gen q h i j u t = if u = t then q else 0 := by
      intro u; simp [gen, ht]
    simp_rw [hcol, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [hcol s]
    by_cases hst : s = t
    · subst hst; simp [hq]
    · simp [hst]
  · by_cases hti : t i = false
    · have htj : t j = true := by
        cases h1 : t j <;> simp_all
      have hcol : ∀ u, gen q h i j u t = if u = t ∘ Equiv.swap i j then 1 else 0 := by
        intro u; simp only [gen, if_neg ht, if_pos hti]
      simp_rw [hcol, mul_ite, mul_zero, mul_one, Finset.sum_ite_eq', Finset.mem_univ, if_true]
      have hne : (t ∘ Equiv.swap i j) i ≠ (t ∘ Equiv.swap i j) j := by
        rw [hsi, hsj]; exact fun e => ht e.symm
      have hti' : ¬ (t ∘ Equiv.swap i j) i = false := by rw [hsi, htj]; simp
      simp only [gen, if_neg hne, if_neg hti', comp_swap_swap]
      by_cases h1 : s = t
      · subst h1
        have : ¬ s = s ∘ Equiv.swap i j := fun e => ht (by
          have := congrFun e i; rwa [hsi] at this)
        simp [this]
      · simp [h1]
    · have hti1 : t i = true := by simpa using hti
      have htj : t j = false := by
        cases h1 : t j <;> simp_all
      have hcol : ∀ u, gen q h i j u t =
          (if u = t ∘ Equiv.swap i j then 1 else 0) + (if u = t then h else 0) := by
        intro u; simp only [gen, if_neg ht, if_neg hti]
      simp_rw [hcol, mul_add, Finset.sum_add_distrib, mul_ite, mul_zero, mul_one,
        Finset.sum_ite_eq', Finset.mem_univ, if_true]
      have hne : (t ∘ Equiv.swap i j) i ≠ (t ∘ Equiv.swap i j) j := by
        rw [hsi, hsj]; exact fun e => ht e.symm
      have hti' : (t ∘ Equiv.swap i j) i = false := by rw [hsi, htj]
      have hg : gen q h i j s (t ∘ Equiv.swap i j) = if s = t then 1 else 0 := by
        simp only [gen, if_neg hne, if_pos hti', comp_swap_swap]
      rw [hg, hcol s]
      have hn : ¬ t = t ∘ Equiv.swap i j := fun e => ht (by
        have := congrFun e i; rwa [hsi] at this)
      by_cases h1 : s = t
      · subst h1; simp only [if_neg hn, if_true]; ring
      · simp only [if_neg h1]; split_ifs <;> ring

/-- In any ring that is an `R`-algebra (scalars commute and associate), an element with `x² = h·x + 1` has right inverse `x − h·1`. -/
theorem mul_sub_smul_one_of_sq {A : Type*} [Ring A] [Module R A] [IsScalarTower R A A] [SMulCommClass R A A] {x : A} {h : R}
    (hx : x * x = h • x + 1) : x * (x - h • (1 : A)) = 1 := by
  rw [mul_sub, hx, mul_smul_comm, mul_one, add_sub_cancel_left]

/-- In any ring that is an `R`-algebra (scalars commute and associate), an element with `x² = h·x + 1` has left inverse `x − h·1`. -/
theorem sub_smul_one_mul_of_sq {A : Type*} [Ring A] [Module R A] [IsScalarTower R A A] [SMulCommClass R A A] {x : A} {h : R}
    (hx : x * x = h • x + 1) : (x - h • (1 : A)) * x = 1 := by
  rw [sub_mul, hx, smul_mul_assoc, one_mul, add_sub_cancel_left]

/-- The inverse letter `σ − h·1` is a right inverse of the generator. -/
theorem gen_mul_invLetter {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    gen q h i j * (gen q h i j - h • 1) = 1 :=
  mul_sub_smul_one_of_sq (gen_sq hq i j)

/-- The inverse letter `σ − h·1` is a left inverse of the generator. -/
theorem invLetter_mul_gen {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    (gen q h i j - h • 1) * gen q h i j = 1 :=
  sub_smul_one_mul_of_sq (gen_sq hq i j)

/-- The hypothesis holds for `h = q − q⁻¹`: `q² = (q − qi)·q + 1` whenever `q·qi = 1`. -/
theorem sq_eq_of_mul_inv {q qi : R} (hqi : q * qi = 1) : q * q = (q - qi) * q + 1 := by
  have : qi * q = 1 := by rw [mul_comm]; exact hqi
  rw [sub_mul, this]; ring

/-- For `h = q − q⁻¹` the letters `σ` and `σ − h·1` are mutually inverse. -/
theorem gen_invLetter_of_mul_inv {q qi : R} (hqi : q * qi = 1) (i j : Fin n) :
    gen q (q - qi) i j * (gen q (q - qi) i j - (q - qi) • 1) = 1 ∧
    (gen q (q - qi) i j - (q - qi) • 1) * gen q (q - qi) i j = 1 :=
  ⟨gen_mul_invLetter (sq_eq_of_mul_inv hqi) i j, invLetter_mul_gen (sq_eq_of_mul_inv hqi) i j⟩

end QOU.MassTheory.FlipSymmetryAtOne
