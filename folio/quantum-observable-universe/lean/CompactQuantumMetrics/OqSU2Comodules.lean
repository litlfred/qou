import CompactQuantumMetrics.OqSU2Hopf
import CompactQuantumMetrics.OqSU2BraidedHaar
import MathlibExt.DualQuasiBialgebra.Balanced

set_option backward.isDefEq.respectTransparency false

/-!
# The balanced braided category of comodules of `O_q(SU(2))`

Let `q = s²` with `s` a unit of a commutative ring `R`. The universal form of `O_q(SU(2))` makes the category of
its right comodules braided (`quasitriangular`), and the inverse of `υ' * χ` makes it balanced (`balancing`),
where `υ'(a) = r(a₁, S(a₂))` and `χ` is the character with `S²(a₁) χ(a₂) = χ(a₁) a₂`.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "Corep" => IsCorep (K := R) (s ^ 2 : Rˣ)

/-- `O_q(SU(2))` with `q = s²`, as a Hopf algebra whose module structure is the one of its ring structure. -/
def SU2 : Type u := OqSU2 R (s ^ 2)

noncomputable instance : Ring (SU2 s) := inferInstanceAs (Ring (OqSU2 R (s ^ 2)))
noncomputable instance : HopfAlgebra R (SU2 s) := inferInstanceAs (HopfAlgebra R (OqSU2 R (s ^ 2)))

local notation "A" => SU2 s

/-- The universal form of `O_q(SU(2))`. -/
noncomputable def rF : A →ₗ[R] A →ₗ[R] R := rForm s
/-- The antipode of `O_q(SU(2))`. -/
noncomputable def aS : A →ₗ[R] A := antipode (s ^ 2)
local notation "r" => rF s
local notation "S" => aS s

/-! ### Functionals on `A ⊗ A` -/

theorem comul_sum₂ {H : Type*} [Ring H] [Bialgebra R H] {ι κ : Type*} [Fintype ι] [Fintype κ] {x y : H}
    {a a' : ι → H} {b b' : κ → H} (hx : Coalgebra.comul (R := R) x = ∑ p, a p ⊗ₜ[R] a' p)
    (hy : Coalgebra.comul (R := R) y = ∑ m, b m ⊗ₜ[R] b' m) :
    Coalgebra.comul (R := R) (x ⊗ₜ[R] y) = ∑ p, ∑ m, (a p ⊗ₜ[R] b m) ⊗ₜ[R] (a' p ⊗ₜ[R] b' m) := by
  rw [TensorProduct.comul_tmul, hx, hy, TensorProduct.sum_tmul]
  simp only [TensorProduct.tmul_sum, map_sum]
  rfl

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem comul_corep (hC : Corep C) (i j : ι) :
    Coalgebra.comul (R := R) (C i j) = ∑ p, C i p ⊗ₜ[R] C p j := hC.coprod_eq i j

theorem counit_corep (hC : Corep C) (i j : ι) :
    Coalgebra.counit (R := R) (C i j) = if i = j then 1 else 0 := hC.counit_eq i j

/-- The convolution of two functionals on `A ⊗ A`, on matrix coefficients. -/
theorem conv_corep (hC : Corep C) (hD : Corep D)
    (u v : Functional R (A ⊗[R] A)) (i j : ι) (k l : κ) :
    (u * v) (C i j ⊗ₜ D k l) = ∑ p, ∑ m, u (C i p ⊗ₜ D k m) * v (C p j ⊗ₜ D m l) := by
  rw [functional_mul_apply, comul_sum₂ (comul_corep hC i j) (comul_corep hD k l)]
  simp only [map_sum]
  rfl

/-- The convolution of two functionals on `A`, on matrix coefficients. -/
theorem conv_corep₁ (hC : Corep C) (u v : Functional R A) (i j : ι) :
    (u * v) (C i j) = ∑ p, u (C i p) * v (C p j) := by
  rw [functional_mul_apply, comul_corep hC]
  simp only [map_sum]
  rfl

theorem functional_ext {u v : Functional R A}
    (h : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → SU2 s), Corep C → ∀ i j,
      u (C i j) = v (C i j)) : u = v := Convolution.ext (LinearMap.congr_fun (ext_corep (f := u.lin) (g := v.lin) h))

theorem linear_ext₂ {N : Type*} [AddCommMonoid N] [Module R N] {u v : A ⊗[R] A →ₗ[R] N}
    (h : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → SU2 s), Corep C →
      ∀ (n' : ℕ) (D : (Fin n' → Fin 2) → (Fin n' → Fin 2) → SU2 s), Corep D → ∀ i j k l,
      u (C i j ⊗ₜ D k l) = v (C i j ⊗ₜ D k l)) : u = v := by
  refine TensorProduct.ext' fun a b => ?_
  exact LinearMap.congr_fun (ext_corep (f := u ∘ₗ (TensorProduct.mk R A A).flip b)
    (g := v ∘ₗ (TensorProduct.mk R A A).flip b) fun n C hC i j =>
      LinearMap.congr_fun (ext_corep (f := u ∘ₗ TensorProduct.mk R A A (C i j))
        (g := v ∘ₗ TensorProduct.mk R A A (C i j)) fun n' D hD k l => h n C hC n' D hD i j k l) b) a

theorem functional_ext₂ {u v : Functional R (A ⊗[R] A)}
    (h : ∀ (n : ℕ) (C : (Fin n → Fin 2) → (Fin n → Fin 2) → SU2 s), Corep C →
      ∀ (n' : ℕ) (D : (Fin n' → Fin 2) → (Fin n' → Fin 2) → SU2 s), Corep D → ∀ i j k l,
      u (C i j ⊗ₜ D k l) = v (C i j ⊗ₜ D k l)) : u = v :=
  Convolution.ext (LinearMap.congr_fun (linear_ext₂ (u := u.lin) (v := v.lin) h))

theorem one_corep (hC : Corep C) (hD : Corep D) (i j : ι) (k l : κ) :
    (1 : Functional R (A ⊗[R] A)) (C i j ⊗ₜ D k l) = if i = j ∧ k = l then 1 else 0 := by
  change Coalgebra.counit (R := R) (C i j ⊗ₜ[R] D k l) = _
  rw [TensorProduct.counit_tmul, counit_corep hC, counit_corep hD]
  by_cases h1 : i = j <;> by_cases h2 : k = l <;> simp [h1, h2]

theorem one_corep₁ (hC : Corep C) (i j : ι) : (1 : Functional R A) (C i j) = if i = j then 1 else 0 :=
  counit_corep hC i j

end Coefficients

/-- The universal form, as a unit of the convolution algebra. -/
noncomputable def rUnit : (Functional R (A ⊗[R] A))ˣ where
  val := Convolution.of (TensorProduct.lift r)
  inv := Convolution.of (TensorProduct.lift (r ∘ₗ S))
  val_inv := functional_ext₂ fun n C hC n' D hD i j k l => by
    rw [conv_corep hC hD, one_corep hC hD]; exact r_antipode_left₂ hC hD i j k l
  inv_val := functional_ext₂ fun n C hC n' D hD i j k l => by
    rw [conv_corep hC hD, one_corep hC hD]; exact r_antipode_left₁ hC hD i j k l

/-- **The dual quasitriangular structure of `O_q(SU(2))`.** -/
noncomputable def quasitriangular : Quasitriangular (ofBialgebra R (SU2 s)) :=
  Quasitriangular.ofBialgebra (rUnit s)
    (fun a b c => rForm_mul_left s a b c)
    (fun a b c => rForm_mul_right s a b c)
    (LinearMap.congr_fun (linear_ext₂ (s := s) (u := (mulHom R A).toLinearMap ∘ₗ (swap R A A).toLinearMap ∘ₗ actR (rUnit s).1)
      (v := (mulHom R A).toLinearMap ∘ₗ actL (rUnit s).1) fun n C hC n' D hD i j k l => by
      change mulHom R A (swap R A A (actR (rUnit s).1 (C i j ⊗ₜ D k l))) = mulHom R A (actL (rUnit s).1 (C i j ⊗ₜ D k l))
      rw [actR_apply, actL_apply, comul_sum₂ (comul_corep hC i j) (comul_corep hD k l)]
      simp only [map_sum]
      refine Eq.trans (Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_)
        ((r_comm hC hD i j k l).symm.trans
          (Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_))
      · exact map_smul ((mulHom R A).toLinearMap ∘ₗ (swap R A A).toLinearMap) (r (C p j) (D m l)) (C i p ⊗ₜ[R] D k m)
      · exact (map_smul (mulHom R A).toLinearMap (r (C i p) (D k m)) (C p j ⊗ₜ[R] D m l)).symm))

/-! ### The twist -/

/-- The square of the antipode, an algebra map. -/
noncomputable def sqHom : A →ₐ[R] A :=
  AlgHom.ofLinearMap (S ∘ₗ S) (by
    change antipode (s ^ 2) (antipode (s ^ 2) 1) = 1
    rw [antipode_one, antipode_one]) fun x y => by
    change antipode (s ^ 2) (antipode (s ^ 2) ((x : OqSU2 R (s ^ 2)) * (y : OqSU2 R (s ^ 2)))) = _
    rw [antipode_mul, antipode_mul]; rfl

/-- The character of `O_q(SU(2))` with matrix `diag(q⁻¹, q)`. -/
noncomputable def chi : A →ₐ[R] R := diagCharAlgHom (s ^ 2) (s ^ 2)⁻¹

/-- The inverse of `χ`. -/
noncomputable def chiInv : A →ₐ[R] R := diagCharAlgHom (s ^ 2) (s ^ 2)

theorem diagChar_fund (q u : Rˣ) (i j : Fin 2) : diagCharAlgHom (R := R) q u (fund q i j) =
    ![![(u : R), 0], ![0, ((u⁻¹ : Rˣ) : R)]] i j := by
  fin_cases i <;> fin_cases j <;> simp [fund, diagCharAlgHom]

variable {s} in
theorem algHom_ext' {B : Type*} [Ring B] [Algebra R B] {f g : A →ₐ[R] B}
    (h : ∀ i j, f (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) = g (fund (s ^ 2) i j : OqSU2 R (s ^ 2))) : f = g :=
  algHom_ext (q := s ^ 2) (h 0 0) (h 0 1) (h 1 0) (h 1 1)

theorem chi_conv (x : A) : Algebra.TensorProduct.rid R R A (Algebra.TensorProduct.map (sqHom s) (chi s)
      (Bialgebra.comulAlgHom R A x)) = Algebra.TensorProduct.lid R A (Algebra.TensorProduct.map (chi s) (.id R A)
      (Bialgebra.comulAlgHom R A x)) := by
  refine DFunLike.congr_fun (algHom_ext' (s := s)
    (f := ((Algebra.TensorProduct.rid R R A).toAlgHom.comp (Algebra.TensorProduct.map (sqHom s) (chi s))).comp
      (Bialgebra.comulAlgHom R A))
    (g := ((Algebra.TensorProduct.lid R A).toAlgHom.comp (Algebra.TensorProduct.map (chi s) (.id R A))).comp
      (Bialgebra.comulAlgHom R A)) fun i j => ?_) x
  have h : ∀ i j, sqHom s (fund (s ^ 2) i j : OqSU2 R (s ^ 2)) = S (S (fund (s ^ 2) i j : OqSU2 R (s ^ 2))) :=
    fun _ _ => rfl
  change Algebra.TensorProduct.rid R R A (Algebra.TensorProduct.map (sqHom s) (chi s)
    (Coalgebra.comul (R := R) (fund (s ^ 2) i j : SU2 s))) = Algebra.TensorProduct.lid R A
      (Algebra.TensorProduct.map (chi s) (.id R A) (Coalgebra.comul (R := R) (fund (s ^ 2) i j : SU2 s)))
  rw [comul_corep isCorep_fund]
  simp only [map_sum, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.rid_tmul, Algebra.TensorProduct.lid_tmul]
  change ∑ x, diagCharAlgHom (s ^ 2) (s ^ 2)⁻¹ (fund (s ^ 2) x j) • antipode (s ^ 2) (antipode (s ^ 2) (fund (s ^ 2) i x)) =
    ∑ x, diagCharAlgHom (s ^ 2) (s ^ 2)⁻¹ (fund (s ^ 2) i x) • fund (s ^ 2) x j
  have e : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  fin_cases i <;> fin_cases j <;> simp [fund, diagCharAlgHom, smul_smul]
  · congr 1
    linear_combination (((s⁻¹ : Rˣ) : R)) ^ 2 * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) * e
  · congr 1
    linear_combination (s : R) ^ 2 * ((s : R) * ((s⁻¹ : Rˣ) : R) + 1) * e

variable {s} in
/-- `S²(a₁) χ(a₂) = χ(a₁) a₂`. -/
theorem chi_corep {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → SU2 s} (hC : Corep C) (i j : ι) :
    ∑ x, chi s (C x j) • S (S (C i x)) = ∑ x, chi s (C i x) • C x j := by
  have h := chi_conv s (C i j)
  rw [show Bialgebra.comulAlgHom R A (C i j) = ∑ p, C i p ⊗ₜ[R] C p j from comul_corep hC i j] at h
  simp only [map_sum, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.rid_tmul, Algebra.TensorProduct.lid_tmul] at h
  exact h

/-- `υ'(a) = r(a₁, S(a₂))`. -/
noncomputable def upsF' : Functional R A :=
  Convolution.of (TensorProduct.lift r ∘ₗ TensorProduct.map .id S ∘ₗ Coalgebra.comul)
/-- `υ(a) = r(S²(a₁), a₂)`. -/
noncomputable def upsF : Functional R A :=
  Convolution.of (TensorProduct.lift r ∘ₗ TensorProduct.map (S ∘ₗ S) .id ∘ₗ Coalgebra.comul)
/-- The functional of a character. -/
noncomputable def charF (f : A →ₐ[R] R) : Functional R A := Convolution.of f.toLinearMap

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem upsF'_corep (hC : Corep C) (i j : ι) : upsF' s (C i j) = ups' (s := s) C i j := by
  change TensorProduct.lift r (TensorProduct.map .id S (Coalgebra.comul (R := R) (C i j))) = _
  rw [comul_corep hC, map_sum, map_sum]; rfl

theorem upsF_corep (hC : Corep C) (i j : ι) : upsF s (C i j) = ups (s := s) C i j := by
  change TensorProduct.lift r (TensorProduct.map (S ∘ₗ S) .id (Coalgebra.comul (R := R) (C i j))) = _
  rw [comul_corep hC, map_sum, map_sum]; rfl

theorem actL_corep (hC : Corep C) (u : Functional R A) (i j : ι) : actL u (C i j) = ∑ x, u (C i x) • C x j := by
  rw [actL_apply, comul_corep hC, map_sum, map_sum]; rfl

theorem actR_corep (hC : Corep C) (u : Functional R A) (i j : ι) : actR u (C i j) = ∑ x, u (C x j) • C i x := by
  rw [actR_apply, comul_corep hC, map_sum, map_sum]; rfl

end Coefficients

/-- `υ' * χ` is central. -/
theorem central (a : A) : actL (upsF' s * charF s (chi s)) a = actR (upsF' s * charF s (chi s)) a := by
  refine LinearMap.congr_fun (f := actL _) (g := actR _) (ext_corep fun n C hC i j => ?_) a
  refine (actL_corep hC _ i j).trans (Eq.trans ?_ (actR_corep hC _ i j).symm)
  simp only [conv_corep₁ hC, upsF'_corep hC]
  change ∑ x, (∑ p, ups' (s := s) C i p * chi s (C p x)) • (C x j : SU2 s) =
    ∑ x, (∑ p, ups' (s := s) C x p * chi s (C p j)) • (C i x : SU2 s)
  calc _ = ∑ p, ups' (s := s) C i p • ∑ x, chi s (C p x) • (C x j : SU2 s) := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]; exact Finset.sum_comm
    _ = ∑ p, ups' (s := s) C i p • ∑ x, chi s (C x j) • S (S (C p x)) := by simp only [chi_corep hC]
    _ = ∑ x, chi s (C x j) • ∑ p, ups' (s := s) C i p • S (S (C p x)) := by
        simp only [Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]; simp only [mul_comm]
    _ = ∑ x, chi s (C x j) • ∑ p, ups' (s := s) C p x • (C i p : SU2 s) :=
        Finset.sum_congr rfl fun x _ => congrArg _ (ups'_comm hC i x).symm
    _ = _ := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]; simp only [mul_comm]

theorem charF_mul_eq_one (f g : A →ₐ[R] R)
    (h : ∀ i j, ∑ p, f (fund (s ^ 2) i p : OqSU2 R (s ^ 2)) * g (fund (s ^ 2) p j : OqSU2 R (s ^ 2)) =
      if i = j then 1 else 0) : charF s f * charF s g = 1 := by
  refine Convolution.ext (DFunLike.congr_fun (f := ((Algebra.TensorProduct.lid R R).toAlgHom.comp
    (Algebra.TensorProduct.map f g)).comp (Bialgebra.comulAlgHom R A)) (g := Bialgebra.counitAlgHom R A)
    (algHom_ext' fun i j => ?_))
  refine ((conv_corep₁ isCorep_fund (charF s f) (charF s g) i j).trans (h i j)).trans ?_
  exact (one_corep₁ isCorep_fund i j).symm

/-- The character `χ`, as a unit. -/
noncomputable def chiUnit : (Functional R A)ˣ where
  val := charF s (chi s)
  inv := charF s (chiInv s)
  val_inv := charF_mul_eq_one s _ _ fun i j => by
    change ∑ p, diagCharAlgHom (s ^ 2) (s ^ 2)⁻¹ (fund (s ^ 2) i p) * diagCharAlgHom (s ^ 2) (s ^ 2) (fund (s ^ 2) p j) = _
    simp only [diagChar_fund, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [← mul_pow]
  inv_val := charF_mul_eq_one s _ _ fun i j => by
    change ∑ p, diagCharAlgHom (s ^ 2) (s ^ 2) (fund (s ^ 2) i p) * diagCharAlgHom (s ^ 2) (s ^ 2)⁻¹ (fund (s ^ 2) p j) = _
    simp only [diagChar_fund, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [← mul_pow]

theorem upsF'_mul_upsF : upsF' s * upsF s = 1 := functional_ext fun n C hC i j => by
  rw [conv_corep₁ hC, one_corep₁ hC]
  simp only [upsF'_corep hC, upsF_corep hC]
  exact ups'_mul_ups hC i j

theorem tUnit_aux : upsF' s * charF s (chi s) * ((chiUnit s).inv * upsF s) = 1 := by
  have h : charF s (chi s) * (chiUnit s).inv = 1 := (chiUnit s).val_inv
  calc _ = upsF' s * (charF s (chi s) * (chiUnit s).inv) * upsF s := by simp only [mul_assoc]
    _ = 1 := by rw [h, _root_.mul_one, upsF'_mul_upsF]

/-- `υ' * χ`, as a unit. -/
noncomputable def tUnit : (Functional R A)ˣ where
  val := upsF' s * charF s (chi s)
  inv := (chiUnit s).inv * upsF s
  val_inv := by
    exact tUnit_aux s
  inv_val := by
    have h : ∀ v : Functional R A, v * (upsF' s * charF s (chi s)) = (upsF' s * charF s (chi s)) * v :=
      fun v => Convolution.ext fun x => by
        rw [mul_eq_actR, ← central, ← mul_eq_actL]
    exact (h _).trans (tUnit_aux s)

/-- `υ'`, as a unit. -/
noncomputable def upsUnit : (Functional R A)ˣ := tUnit s * (chiUnit s)⁻¹

theorem upsUnit_val : (upsUnit s).1 = upsF' s := by
  have h : charF s (chi s) * (chiUnit s).inv = 1 := (chiUnit s).val_inv
  change upsF' s * charF s (chi s) * (chiUnit s).inv = _
  rw [mul_assoc, h, _root_.mul_one]

section Coefficients

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  {C : ι → ι → SU2 s} {D : κ → κ → SU2 s}

theorem drop_corep (hC : Corep C) (hD : Corep D) (u v : Functional R A) (i j : ι) (k l : κ) :
    (pull (dropR R A A) u * pull (dropL R A A) v) (C i j ⊗ₜ D k l) = u (C i j) * v (D k l) := by
  rw [conv_corep hC hD]
  simp only [dropR_apply_tmul, dropL_apply_tmul, one_corep₁ hC, one_corep₁ hD, mul_ite, ite_mul, _root_.mul_one, _root_.one_mul,
    mul_zero, zero_mul]
  rw [Finset.sum_eq_single j (fun x _ h => by simp [h]) (by simp)]
  simp

end Coefficients

theorem pull_mul_ups : pull (mulHom R A) (upsF' s) = pull (dropR R A A) (upsF' s) * pull (dropL R A A) (upsF' s) *
    ((rUnit s).inv * pull (swap R A A) (rUnit s).inv) := functional_ext₂ fun n C hC n' D hD i j k l => by
  rw [conv_corep hC hD]
  simp only [drop_corep hC hD, conv_corep hC hD, upsF'_corep hC, upsF'_corep hD]
  exact (upsF'_corep (isCorep_mul hC hD) (i, k) (j, l)).trans (ups'_mul hC hD i j k l)

theorem pull_mul_chi : pull (mulHom R A) (charF s (chi s)) =
    pull (dropR R A A) (charF s (chi s)) * pull (dropL R A A) (charF s (chi s)) :=
  functional_ext₂ fun n C hC n' D hD i j k l => by
    rw [drop_corep hC hD]; exact map_mul (chi s) _ _

theorem r_chi : (rUnit s).1 * pull (mulHom R A) (charF s (chi s)) = pull (mulHom R A) (charF s (chi s)) * (rUnit s).1 :=
  functional_ext₂ fun n C hC n' D hD i j k l => by
    have h := congrArg (chi s) (r_comm hC hD i j k l)
    rw [conv_corep hC hD, conv_corep hC hD]
    simp only [map_sum, map_smul, smul_eq_mul] at h
    refine h.trans (Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_)
    refine (mul_comm _ _).trans (congrArg (· * r (C p j) (D m l)) ?_)
    exact (map_mul (chi s) (D k m) (C i p)).trans ((mul_comm _ _).trans (map_mul (chi s) (C i p) (D k m)).symm)

theorem swap_chi : pull (swap R A A) (pull (mulHom R A) (charF s (chi s))) = pull (mulHom R A) (charF s (chi s)) :=
  Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun a b =>
    (map_mul (chi s) b a).trans ((mul_comm _ _).trans (map_mul (chi s) a b).symm)))

theorem pullUnits_mul_tUnit : pullUnits (mulHom R A) (tUnit s) = pullUnits (dropR R A A) (tUnit s) *
    pullUnits (dropL R A A) (tUnit s) * (pullUnits (swap R A A) (rUnit s) * rUnit s)⁻¹ := by
  have ht : tUnit s = upsUnit s * chiUnit s := (inv_mul_cancel_right _ _).symm
  have h1 : pullUnits (mulHom R A) (upsUnit s) = pullUnits (dropR R A A) (upsUnit s) *
      pullUnits (dropL R A A) (upsUnit s) * ((rUnit s)⁻¹ * (pullUnits (swap R A A) (rUnit s))⁻¹) := Units.ext <| by
    have h := pull_mul_ups s
    rw [← upsUnit_val] at h
    exact h
  have h2 : pullUnits (mulHom R A) (chiUnit s) = pullUnits (dropR R A A) (chiUnit s) *
      pullUnits (dropL R A A) (chiUnit s) := Units.ext (pull_mul_chi s)
  have h3 : rUnit s * pullUnits (mulHom R A) (chiUnit s) = pullUnits (mulHom R A) (chiUnit s) * rUnit s :=
    Units.ext (r_chi s)
  have h4 : pullUnits (swap R A A) (pullUnits (mulHom R A) (chiUnit s)) = pullUnits (mulHom R A) (chiUnit s) :=
    Units.ext (swap_chi s)
  have h5 := congrArg (pullUnits (swap R A A)) h3
  rw [map_mul, map_mul, h4] at h5
  have h6 := pullUnits_drop_commute (chiUnit s) (upsUnit s)
  rw [ht, map_mul, map_mul, map_mul, h1]
  generalize pullUnits (mulHom R A) (chiUnit s) = X at *
  generalize pullUnits (swap R A A) (rUnit s) = r' at *
  generalize rUnit s = r₀ at *
  generalize pullUnits (dropR R A A) (upsUnit s) = a at *
  generalize pullUnits (dropL R A A) (upsUnit s) = b at *
  subst h2
  generalize pullUnits (dropR R A A) (chiUnit s) = c at *
  generalize pullUnits (dropL R A A) (chiUnit s) = d at *
  have h7 : r₀⁻¹ * r'⁻¹ * (c * d) = c * d * (r₀⁻¹ * r'⁻¹) := by
    rw [mul_assoc, (Commute.inv_left h5 : r'⁻¹ * (c * d) = _), ← mul_assoc,
      (Commute.inv_left h3 : r₀⁻¹ * (c * d) = _), mul_assoc]
  calc _ = a * b * (r₀⁻¹ * r'⁻¹ * (c * d)) := by rw [mul_assoc]
    _ = a * (b * c) * d * (r₀⁻¹ * r'⁻¹) := by rw [h7]; simp only [mul_assoc]
    _ = _ := by rw [← h6, mul_inv_rev]; simp only [mul_assoc]

/-- **The balancing of `O_q(SU(2))`.** -/
noncomputable def balancing : Balancing (quasitriangular s) :=
  Balancing.ofInv _ (tUnit s) (central s) (by
    have hC : Corep (fun _ _ : Unit => (1 : OqSU2 R (s ^ 2))) :=
      ⟨fun _ _ => by simp [Algebra.TensorProduct.one_def], fun _ _ => by simp⟩
    refine (conv_corep₁ hC (upsF' s) (charF s (chi s)) () ()).trans ?_
    refine (Fintype.sum_unique _).trans ((congrArg (· * chi s 1) (upsF'_corep hC () ())).trans ?_)
    change (∑ _a : Unit, rForm s 1 (antipode (s ^ 2) 1)) * chi s 1 = 1
    simp [antipode_one, rForm_one_left]) (pullUnits_mul_tUnit s)

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
