import QOU.MassTheory.FlipSymmetryFirstOrder

/-!
# The Hecke generator and its inverse letter, for general `q`

`FlipSymmetryFirstOrder` defines the generator `genEnd q h i j` on strands `i, j`, an endomorphism
of `St n → R` (the strand swap plus a diagonal operator), and reads the inverse letter as
`genEnd q h i j − h • 1` (`letterEnd`). Here that reading is proved for every `q`: whenever
`q² = h·q + 1` (which holds for `h = q − q⁻¹` because `q·q⁻¹ = 1`), the generator satisfies the
Hecke relation `σ² = h·σ + 1` (for `i = j` it is `q • 1`, where the relation is the hypothesis
itself), so `σ − h·1` is a two-sided inverse of `σ`. Ring-level: any commutative ring, the
inverse `qi` carried as a parameter.

This closes open item 1 of bean `qou-az9l`.
-/

namespace QOU.MassTheory.FlipSymmetryAtOne

open QOU.MassTheory.FlipSymmetryFirstOrder

variable {n : ℕ} {R : Type*} [CommRing R]

lemma comp_swap_swap (i j : Fin n) (t : St n) :
    (t ∘ Equiv.swap i j) ∘ Equiv.swap i j = t := by
  funext k
  simp [Equiv.swap_apply_self]

/-- The Hecke relation `σ² = h·σ + 1` for the generator on strands `i, j`, given
`q² = h·q + 1`. -/
theorem genEnd_sq {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    genEnd q h i j * genEnd q h i j = h • genEnd q h i j + 1 := by
  refine LinearMap.ext fun x => funext fun s => ?_
  have hsi : s (Equiv.swap i j i) = s j := by simp
  have hsj : s (Equiv.swap i j j) = s i := by simp
  simp only [genEnd, swapOp, diagOp, Module.End.mul_apply, LinearMap.add_apply,
    LinearMap.funLeft_apply, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply, LinearMap.smul_apply,
    Pi.smul_apply, Module.End.one_apply, smul_eq_mul, Function.comp_apply, comp_swap_swap, hsi,
    hsj]
  set y := x (s ∘ Equiv.swap i j)
  by_cases hst : s i = s j
  · have e : y = x s := by simp only [y, comp_swap_of_eq hst]
    rw [e, if_pos hst, if_pos hst.symm]
    linear_combination x s * hq
  · rw [if_neg hst, if_neg (Ne.symm hst)]
    cases h1 : s i <;> cases h2 : s j <;> simp_all <;> ring

/-- In any ring that is an `R`-algebra (scalars commute and associate), an element with `x² = h·x + 1` has right inverse `x − h·1`. -/
theorem mul_sub_smul_one_of_sq {A : Type*} [Ring A] [Module R A] [IsScalarTower R A A] [SMulCommClass R A A] {x : A} {h : R}
    (hx : x * x = h • x + 1) : x * (x - h • (1 : A)) = 1 := by
  rw [mul_sub, hx, mul_smul_comm, mul_one, add_sub_cancel_left]

/-- In any ring that is an `R`-algebra (scalars commute and associate), an element with `x² = h·x + 1` has left inverse `x − h·1`. -/
theorem sub_smul_one_mul_of_sq {A : Type*} [Ring A] [Module R A] [IsScalarTower R A A] [SMulCommClass R A A] {x : A} {h : R}
    (hx : x * x = h • x + 1) : (x - h • (1 : A)) * x = 1 := by
  rw [sub_mul, hx, smul_mul_assoc, one_mul, add_sub_cancel_left]

/-- The inverse letter `σ − h·1` is a right inverse of the generator. -/
theorem genEnd_mul_invLetter {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    genEnd q h i j * (genEnd q h i j - h • 1) = 1 :=
  mul_sub_smul_one_of_sq (genEnd_sq hq i j)

/-- The inverse letter `σ − h·1` is a left inverse of the generator. -/
theorem invLetter_mul_genEnd {q h : R} (hq : q * q = h * q + 1) (i j : Fin n) :
    (genEnd q h i j - h • 1) * genEnd q h i j = 1 :=
  sub_smul_one_mul_of_sq (genEnd_sq hq i j)

/-- The hypothesis holds for `h = q − q⁻¹`: `q² = (q − qi)·q + 1` whenever `q·qi = 1`. -/
theorem sq_eq_of_mul_inv {q qi : R} (hqi : q * qi = 1) : q * q = (q - qi) * q + 1 := by
  have : qi * q = 1 := by rw [mul_comm]; exact hqi
  rw [sub_mul, this]; ring

/-- For `h = q − q⁻¹` the letters `σ` and `σ − h·1` are mutually inverse. -/
theorem genEnd_invLetter_of_mul_inv {q qi : R} (hqi : q * qi = 1) (i j : Fin n) :
    genEnd q (q - qi) i j * (genEnd q (q - qi) i j - (q - qi) • 1) = 1 ∧
    (genEnd q (q - qi) i j - (q - qi) • 1) * genEnd q (q - qi) i j = 1 :=
  ⟨genEnd_mul_invLetter (sq_eq_of_mul_inv hqi) i j,
    invLetter_mul_genEnd (sq_eq_of_mul_inv hqi) i j⟩

end QOU.MassTheory.FlipSymmetryAtOne
