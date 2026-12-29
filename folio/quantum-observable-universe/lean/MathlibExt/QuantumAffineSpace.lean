/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.SkewMonomialNoetherian
import MathlibExt.NoetherianRetract


/-!
# Quantum affine spaces are Noetherian, and so are their weight-zero parts

Let `R` be a commutative ring, `σ` a finite index set and `c : σ → σ → Rˣ` a matrix of units.
The *monomial model* `QA c` of a quantum affine space is the `R`-span of the operators
`L m`, `m : σ →₀ ℕ`, on the free module `(σ →₀ ℕ) →₀ R`,

  `L m (e n) = χ(m, n) • e (m + n)`,   `χ(m, n) = ∏ᵢ ∏ⱼ (c i j)^(mᵢ nⱼ)`.

Since `χ` is a bicharacter, `L m * L n = χ(m, n) • L (m + n)` (`L_mul`), so the span is a
subalgebra, and the `L m` are a basis (`basis`, independence by evaluation at `e 0`). The
generators `x i = L (eᵢ)` satisfy `x i * x j = (c i j / c j i) • x j * x i` (`x_mul_x`): for
`i < j`, `c i j = p i j`, `c j i = 1` this is the quantum affine space
`R⟨x⟩ / (xᵢ xⱼ − pᵢⱼ xⱼ xᵢ)` with any unit parameters (Manin; Goodearl–Warfield, *An
Introduction to Noncommutative Noetherian Rings*, 2nd ed. (2004), Ch. 2).

**Results.**

* `isNoetherianRing`, `isNoetherianRing_op` — over a Noetherian `R`, `QA c` is left and right
  Noetherian (skew Hilbert basis theorem `SkewMonomial.isNoetherianRing_of_basis`).
* `weightZero` — for a weight `wt : σ → ℤ`, the span of the basis vectors of weight zero is a
  subring, with a projection `proj` that is linear over it on both sides (`proj_mul_right`,
  `proj_mul_left`). So `weightZero` is left and right Noetherian (`weightZero_isNoetherianRing`,
  `weightZero_isNoetherianRing_op`, via `Subring.isNoetherianRing_of_retraction`).

This is the ring-level form of: *the twisted Segre product `A ∘_ψ B` of two quantum affine
spaces for a diagonal scalar twisting `ψ` is Noetherian*. Take `σ = σ_A ⊕ σ_B`, weight `+1` on
`σ_A`, `−1` on `σ_B`: the smash product `A #_ψ B` (He–Ueyama, *Twisted Segre products*,
J. Algebra 611 (2022) 528–560, arXiv:2111.04245, Remark 3.3(3)) is the quantum affine space on
`σ`, and `A ∘_ψ B = ⊕ₖ Aₖ ⊗ Bₖ` is its weight-zero part. Mathlib-generic: no `QOU` import.
Ring-first; no measured value enters.
-/

set_option autoImplicit false

namespace QuantumAffine

open Finsupp

variable {R : Type*} [CommRing R] {σ : Type*} [Fintype σ]

/-! ## The bicharacter -/

/-- The bicharacter `χ(m, n) = ∏ᵢ ∏ⱼ (c i j)^(mᵢ nⱼ)`. -/
def chi (c : σ → σ → Rˣ) (m n : σ →₀ ℕ) : Rˣ := ∏ i, ∏ j, c i j ^ (m i * n j)

variable (c : σ → σ → Rˣ)

theorem chi_add_left (m m' n : σ →₀ ℕ) : chi c (m + m') n = chi c m n * chi c m' n := by
  simp only [chi, ← Finset.prod_mul_distrib, Finsupp.add_apply, add_mul, pow_add]

theorem chi_add_right (m n n' : σ →₀ ℕ) : chi c m (n + n') = chi c m n * chi c m n' := by
  simp only [chi, ← Finset.prod_mul_distrib, Finsupp.add_apply, mul_add, pow_add]

@[simp] theorem chi_zero_left (n : σ →₀ ℕ) : chi c 0 n = 1 := by simp [chi]

@[simp] theorem chi_zero_right (m : σ →₀ ℕ) : chi c m 0 = 1 := by simp [chi]

theorem chi_single_single [DecidableEq σ] (i j : σ) : chi c (single i 1) (single j 1) = c i j := by
  simp only [chi, Finsupp.single_apply]
  rw [Finset.prod_eq_single i, Finset.prod_eq_single j]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp

/-! ## The shift operators -/

/-- The free module on exponent vectors. -/
abbrev M (R σ : Type*) [CommRing R] := (σ →₀ ℕ) →₀ R

/-- The shift operator `L m (e n) = χ(m, n) • e (m + n)`. -/
noncomputable def L (m : σ →₀ ℕ) : Module.End R (M R σ) :=
  Finsupp.linearCombination R (fun n => single (m + n) (chi c m n : R))

theorem L_single (m n : σ →₀ ℕ) (r : R) :
    L c m (single n r) = single (m + n) (r * (chi c m n : R)) := by
  simp [L, Finsupp.smul_single]

theorem L_mul (m n : σ →₀ ℕ) : L c m * L c n = (chi c m n : R) • L c (m + n) := by
  apply Finsupp.lhom_ext
  intro k r
  simp only [Module.End.mul_apply, L_single, LinearMap.smul_apply, Finsupp.smul_single,
    smul_eq_mul, add_assoc]
  congr 1
  rw [chi_add_right, chi_add_left]
  push_cast
  ring

theorem L_zero : L c (0 : σ →₀ ℕ) = 1 := by
  apply Finsupp.lhom_ext
  intro k r
  simp [L_single]

/-! ## The monomial model -/

/-- The `R`-span of the shift operators. -/
noncomputable def span : Submodule R (Module.End R (M R σ)) :=
  Submodule.span R (Set.range (L c))

theorem L_mem_span (m : σ →₀ ℕ) : L c m ∈ span c := Submodule.subset_span ⟨m, rfl⟩

theorem mul_mem_span {a b : Module.End R (M R σ)} (ha : a ∈ span c) (hb : b ∈ span c) :
    a * b ∈ span c := by
  have h : span c * span c ≤ span c := by
    rw [span, Submodule.span_mul_span, Submodule.span_le]
    rintro _ ⟨_, ⟨m, rfl⟩, _, ⟨n, rfl⟩, rfl⟩
    simp only [L_mul]
    exact Submodule.smul_mem _ _ (L_mem_span c _)
  exact h (Submodule.mul_mem_mul ha hb)

/-- **The quantum affine space** (monomial model): the subalgebra spanned by the shifts. -/
noncomputable def QA : Subalgebra R (Module.End R (M R σ)) :=
  (span c).toSubalgebra (by rw [← L_zero c]; exact L_mem_span c 0)
    (fun _ _ ha hb => mul_mem_span c ha hb)

-- Lean v4.35 port: `Ring ↥(QA c)` is no longer found under the tightened isDefEq transparency
-- (the subalgebra's `Semiring (End R M)` is unfolded from `Module.End.ring`); state it once.
set_option backward.isDefEq.respectTransparency false in
noncomputable instance instRingQA : Ring (QA c) := Subalgebra.toRing (R := R) (A := Module.End R (M R σ)) (QA c)

theorem L_linearIndependent : LinearIndependent R (L c) := by
  have h : (LinearMap.applyₗ (single (0 : σ →₀ ℕ) (1 : R)) : Module.End R (M R σ) →ₗ[R] M R σ)
      ∘ L c = fun m => single m 1 := by
    funext m
    simp [L_single]
  apply LinearIndependent.of_comp (LinearMap.applyₗ (single (0 : σ →₀ ℕ) (1 : R)))
  rw [h]
  exact (Finsupp.basisSingleOne).linearIndependent

/-- The span as a submodule equals the subalgebra as a module. -/
noncomputable def spanEquiv : span c ≃ₗ[R] QA c where
  toFun x := ⟨x.1, x.2⟩
  invFun x := ⟨x.1, x.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- **PBW basis**: the shifts `L m` are an `R`-basis of `QA c`. -/
noncomputable def basis : Module.Basis (σ →₀ ℕ) R (QA c) :=
  (Module.Basis.span (L_linearIndependent c)).map (spanEquiv c)

set_option backward.isDefEq.respectTransparency false in
@[simp] theorem basis_coe (m : σ →₀ ℕ) : ((basis c m : QA c) : Module.End R (M R σ)) = L c m := by
  rw [basis, Module.Basis.map_apply]
  exact congrArg Subtype.val (Module.Basis.span_apply (L_linearIndependent c) m)

theorem basis_mul (m n : σ →₀ ℕ) : basis c m * basis c n = (chi c m n : R) • basis c (m + n) := by
  apply Subtype.ext
  simp [L_mul]

theorem basis_zero : basis c 0 = 1 := by
  apply Subtype.ext
  simp [L_zero]

section Generators

variable [DecidableEq σ]

/-- The generators `xᵢ = L (eᵢ)`. -/
noncomputable def x (i : σ) : QA c := basis c (single i 1)

/-- **q-commutation**: `xᵢ xⱼ = (c i j / c j i) • xⱼ xᵢ`. -/
theorem x_mul_x (i j : σ) : x c i * x c j = ((c i j * (c j i)⁻¹ : Rˣ) : R) • (x c j * x c i) := by
  simp only [x, basis_mul, smul_smul, add_comm (single j 1), chi_single_single]
  congr 1
  push_cast
  rw [mul_assoc, Units.inv_mul, mul_one]

variable [IsNoetherianRing R]

/-- **The quantum affine space is left Noetherian** over a commutative Noetherian ring, for any
unit parameters. -/
theorem isNoetherianRing : IsNoetherianRing (QA c) := by
  letI : LinearOrder σ := LinearOrder.lift' (Fintype.equivFin σ) (Fintype.equivFin σ).injective
  exact SkewMonomial.isNoetherianRing_of_basis MonomialOrder.lex (basis c) (x c)
    (fun i m => chi c (single i 1) m) fun i m => by
      rw [x, basis_mul, add_comm]

/-- **The quantum affine space is right Noetherian.** -/
theorem isNoetherianRing_op : IsNoetherianRing (QA c)ᵐᵒᵖ := by
  letI : LinearOrder σ := LinearOrder.lift' (Fintype.equivFin σ) (Fintype.equivFin σ).injective
  exact SkewMonomial.isNoetherianRing_op_of_basis MonomialOrder.lex (basis c) (x c)
    (fun i m => chi c m (single i 1)) fun i m => by
      rw [x, basis_mul]

end Generators

/-! ## The weight-zero part -/

section WeightZero

variable (wt : σ → ℤ)

/-- The weight of an exponent vector, `Σᵢ wt i · mᵢ`. -/
def weight (m : σ →₀ ℕ) : ℤ := ∑ i, wt i * (m i : ℤ)

theorem weight_add (m n : σ →₀ ℕ) : weight wt (m + n) = weight wt m + weight wt n := by
  simp only [weight, Finsupp.add_apply, Nat.cast_add, mul_add, Finset.sum_add_distrib]

@[simp] theorem weight_zero : weight wt (0 : σ →₀ ℕ) = 0 := by simp [weight]

/-- The weight-zero projection: keep the basis vectors of weight zero. -/
noncomputable def proj : QA c →ₗ[R] QA c :=
  (basis c).constr R fun m => if weight wt m = 0 then basis c m else 0

theorem proj_basis (m : σ →₀ ℕ) :
    proj c wt (basis c m) = if weight wt m = 0 then basis c m else 0 := by
  simp [proj, Module.Basis.constr_basis]

theorem proj_proj (a : QA c) : proj c wt (proj c wt a) = proj c wt a := by
  have : proj c wt ∘ₗ proj c wt = proj c wt := by
    apply (basis c).ext
    intro m
    simp only [LinearMap.coe_comp, Function.comp_apply, proj_basis]
    split_ifs with h <;> simp [proj_basis, h]
  exact LinearMap.congr_fun this a

/-- `π(a · π b) = π a · π b`. -/
theorem proj_mul_proj_right (a b : QA c) :
    proj c wt (a * proj c wt b) = proj c wt a * proj c wt b := by
  have key : ∀ m n : σ →₀ ℕ, proj c wt (basis c m * proj c wt (basis c n)) =
      proj c wt (basis c m) * proj c wt (basis c n) := by
    intro m n
    rw [proj_basis c wt n]
    split_ifs with hn
    · rw [basis_mul, map_smul, proj_basis, proj_basis, weight_add, hn, add_zero]
      split_ifs <;> simp [basis_mul]
    · simp
  have hb : ∀ m : σ →₀ ℕ, ∀ b : QA c,
      proj c wt (basis c m * proj c wt b) = proj c wt (basis c m) * proj c wt b := by
    intro m b
    have : proj c wt ∘ₗ LinearMap.mulLeft R (basis c m) ∘ₗ proj c wt =
        LinearMap.mulLeft R (proj c wt (basis c m)) ∘ₗ proj c wt := by
      apply (basis c).ext
      intro n
      simpa using key m n
    exact LinearMap.congr_fun this b
  have : proj c wt ∘ₗ LinearMap.mulRight R (proj c wt b) =
      LinearMap.mulRight R (proj c wt b) ∘ₗ proj c wt := by
    apply (basis c).ext
    intro m
    simpa using hb m b
  exact LinearMap.congr_fun this a

/-- `π(π a · b) = π a · π b`. -/
theorem proj_mul_proj_left (a b : QA c) :
    proj c wt (proj c wt a * b) = proj c wt a * proj c wt b := by
  have key : ∀ m n : σ →₀ ℕ, proj c wt (proj c wt (basis c m) * basis c n) =
      proj c wt (basis c m) * proj c wt (basis c n) := by
    intro m n
    rw [proj_basis c wt m]
    split_ifs with hm
    · rw [basis_mul, map_smul, proj_basis, proj_basis, weight_add, hm, zero_add]
      split_ifs <;> simp [basis_mul]
    · simp
  have hb : ∀ n : σ →₀ ℕ, ∀ a : QA c,
      proj c wt (proj c wt a * basis c n) = proj c wt a * proj c wt (basis c n) := by
    intro n a
    have : proj c wt ∘ₗ LinearMap.mulRight R (basis c n) ∘ₗ proj c wt =
        LinearMap.mulRight R (proj c wt (basis c n)) ∘ₗ proj c wt := by
      apply (basis c).ext
      intro m
      simpa using key m n
    exact LinearMap.congr_fun this a
  have : proj c wt ∘ₗ LinearMap.mulLeft R (proj c wt a) =
      LinearMap.mulLeft R (proj c wt a) ∘ₗ proj c wt := by
    apply (basis c).ext
    intro n
    simpa using hb n a
  exact LinearMap.congr_fun this b

theorem proj_one : proj c wt 1 = 1 := by
  rw [← basis_zero, proj_basis]; simp

/-- **The weight-zero subring**: the fixed points of the weight-zero projection. -/
noncomputable def weightZero : Subring (QA c) where
  carrier := {a | proj c wt a = a}
  zero_mem' := by simp
  one_mem' := proj_one c wt
  add_mem' {a b} ha hb := by simp_all
  neg_mem' {a} ha := by simp_all
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq] at *
    conv_lhs => rw [← ha, ← hb]
    rw [proj_mul_proj_right, proj_proj, ha, hb]

theorem mem_weightZero {a : QA c} : a ∈ weightZero c wt ↔ proj c wt a = a := Iff.rfl

theorem basis_mem_weightZero {m : σ →₀ ℕ} (hm : weight wt m = 0) :
    basis c m ∈ weightZero c wt := by
  simp [mem_weightZero, proj_basis, hm]

/-- `π (r s) = π r · s` for `s` of weight zero. -/
theorem proj_mul_right (r : QA c) {s : QA c} (hs : s ∈ weightZero c wt) :
    proj c wt (r * s) = proj c wt r * s := by
  rw [mem_weightZero] at hs
  conv_lhs => rw [← hs]
  rw [proj_mul_proj_right, hs]

/-- `π (s r) = s · π r` for `s` of weight zero. -/
theorem proj_mul_left (r : QA c) {s : QA c} (hs : s ∈ weightZero c wt) :
    proj c wt (s * r) = s * proj c wt r := by
  rw [mem_weightZero] at hs
  conv_lhs => rw [← hs]
  rw [proj_mul_proj_left, hs]

/-- The weight-zero subring of the opposite ring. -/
noncomputable def weightZeroOp : Subring (QA c)ᵐᵒᵖ where
  carrier := {a | proj c wt a.unop = a.unop}
  zero_mem' := by simp
  one_mem' := proj_one c wt
  add_mem' {a b} ha hb := by simp_all
  neg_mem' {a} ha := by simp_all
  mul_mem' {a b} ha hb := (weightZero c wt).mul_mem hb ha

/-- The weight-zero projection on the opposite ring. -/
noncomputable def projOp : (QA c)ᵐᵒᵖ →+ (QA c)ᵐᵒᵖ :=
  (MulOpposite.opAddEquiv.toAddMonoidHom.comp (proj c wt).toAddMonoidHom).comp
    MulOpposite.opAddEquiv.symm.toAddMonoidHom

theorem projOp_apply (a : (QA c)ᵐᵒᵖ) : projOp c wt a = MulOpposite.op (proj c wt a.unop) := rfl

/-- `weightZeroOp ≃ (weightZero)ᵐᵒᵖ`. -/
noncomputable def weightZeroOpEquiv : weightZeroOp c wt ≃+* (weightZero c wt)ᵐᵒᵖ where
  toFun a := MulOpposite.op ⟨a.1.unop, a.2⟩
  invFun a := ⟨MulOpposite.op a.unop.1, a.unop.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

variable [DecidableEq σ] [IsNoetherianRing R]

/-- **The weight-zero part of a quantum affine space is left Noetherian.** -/
theorem weightZero_isNoetherianRing : IsNoetherianRing (weightZero c wt) := by
  haveI := isNoetherianRing c
  exact Subring.isNoetherianRing_of_retraction (weightZero c wt) (proj c wt).toAddMonoidHom
    (fun r => proj_proj c wt r) (fun s hs => hs) (fun r s hs => proj_mul_right c wt r hs)

/-- **The weight-zero part of a quantum affine space is right Noetherian.** -/
theorem weightZero_isNoetherianRing_op : IsNoetherianRing (weightZero c wt)ᵐᵒᵖ := by
  haveI := isNoetherianRing_op c
  haveI : IsNoetherianRing (weightZeroOp c wt) :=
    Subring.isNoetherianRing_of_retraction (weightZeroOp c wt) (projOp c wt)
      (fun r => proj_proj c wt r.unop)
      (fun s hs => by rw [projOp_apply]; exact congrArg MulOpposite.op hs)
      (fun r s hs => by
        rw [projOp_apply, projOp_apply]
        exact congrArg MulOpposite.op (proj_mul_left c wt r.unop hs))
  exact isNoetherianRing_of_ringEquiv (weightZeroOp c wt) (weightZeroOpEquiv c wt)

end WeightZero

end QuantumAffine
