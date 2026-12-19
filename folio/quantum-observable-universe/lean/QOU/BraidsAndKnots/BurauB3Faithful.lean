import QOU.MassTheory.BraidThreeSL2ZKernel
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import QOU.StandardModel.HeckeH3Model
import QOU.StandardModel.GaugeHeckeCanonicalFaithfulness

/-!
# Faithfulness of the Burau representation of `B₃` and of `ρ₃` on `V^{⊗3}`

`cor:descartes-braid-structure` item 1: for generic `q`, the braiding of
`Rep(SU_q(2))` gives a faithful representation `ρ₃ : B₃ → GL(V^{⊗3})`.

* `burau t` is the reduced Burau representation `σ₁ ↦ [[-t, 1], [0, 1]]`,
  `σ₂ ↦ [[1, 0], [t, -t]]` over any commutative ring with a unit `t`, and
  `burau_delta_sq : Δ² ↦ t³ · I`.
* `burau_injective`: if `t` has infinite order and a ring map `R → ℤ` sends `t` to `-1`,
  then `burau t` is faithful. The `t = -1` specialisation is `burauNeg : B₃ → SL(2, ℤ)`,
  whose kernel is `⟨Δ⁴⟩` (`kernelIsDeltaFour`, `QOU.MassTheory.BraidThreeSL2ZKernel`);
  `Δ⁴ ↦ t⁶ · I` then forces the kernel to be trivial.
  `burau_laurent_injective` is the case `R = ℤ[t, t⁻¹]`, and
  `burau_injective_of_base` carries faithfulness along any injective base change.
* `rho3`: `σ₁ ↦ Ř ⊗ 1`, `σ₂ ↦ 1 ⊗ Ř` on `V^{⊗3}`, with `Ř` the `U_q(𝔰𝔲₂)` braiding in the
  coordinates of `QOU.Archimedean.rCheckOp` (eigenvalues `q`, `-q⁻¹`).
  On the plane spanned by `u₁ = e₀₁₀ - q⁻¹e₁₀₀`, `u₂ = qe₀₀₁ - e₀₁₀` it acts by
  `q^{writhe} · burau(q⁻²)` (`rho3_iota`), and on `e₀₀₀` by `q^{writhe}` (`rho3_e000`).
* `burauQE`: the twisted Burau action `q^{writhe} · burau(t)` as units of
  `Module.End R (R²)`, so braids act by application; `eq_one_of_burauQE` is the kernel
  step shared by `rho3_injective` and `heckeB3_injective`.
* `rho3_injective`: `ρ₃` is faithful whenever `q⁻²` generates a Laurent polynomial ring in
  `R`; `rho3_generic_injective` is the generic case `R = ℤ[q, q⁻¹]`.

References: Burau (1936); Birman, *Braids, Links, and Mapping Class Groups* (1974), §3;
Kassel–Turaev, *Braid Groups* (2008), Ch. 3 (Burau representation, faithful for `n = 3`).
-/

namespace QOU.BurauB3

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing

/-- `B₃`, as the Artin presentation on two generators. -/
abbrev B3 := BraidGroup 2

/-- `σ₁`. -/
abbrev s1 : B3 := σ 0

/-- `σ₂`. -/
abbrev s2 : B3 := σ 1

/-- A homomorphism out of `B₃` from two elements satisfying the braid relation. -/
def b3Lift {G : Type*} [Group G] (x y : G) (h : x * y * x = y * x * y) : B3 →* G :=
  PresentedGroup.toGroup (f := ![x, y]) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · exfalso; have := i.isLt; have := j.isLt; omega
    · have hi0 : i = 0 := by ext; have := i.isLt; simp at hi ⊢; omega
      subst hi0
      simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have e : (⟨(0 : Fin 2).val + 1, hi⟩ : Fin 2) = 1 := rfl
      rw [e]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [h, mul_inv_cancel])

theorem b3Lift_s1 {G : Type*} [Group G] (x y : G) (h : x * y * x = y * x * y) :
    b3Lift x y h s1 = x := by
  show PresentedGroup.toGroup _ (PresentedGroup.of 0) = x
  rw [PresentedGroup.toGroup.of]; rfl

theorem b3Lift_s2 {G : Type*} [Group G] (x y : G) (h : x * y * x = y * x * y) :
    b3Lift x y h s2 = y := by
  show PresentedGroup.toGroup _ (PresentedGroup.of 1) = y
  rw [PresentedGroup.toGroup.of]; rfl

theorem b3_closure : Subgroup.closure (Set.range (fun i : Fin 2 => (σ i : B3))) = ⊤ :=
  PresentedGroup.closure_range_of _

/-! ### The reduced Burau representation over a commutative ring with unit `t` -/

section Burau

variable {R : Type*} [CommRing R] (t : Rˣ)

/-- `σ₁ ↦ [[-t, 1], [0, 1]]`. -/
def bu1 : (Matrix (Fin 2) (Fin 2) R)ˣ where
  val := !![-(t : R), 1; 0, 1]
  inv := !![-((t⁻¹ : Rˣ) : R), ((t⁻¹ : Rˣ) : R); 0, 1]
  val_inv := by
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp
  inv_val := by
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp

/-- `σ₂ ↦ [[1, 0], [t, -t]]`. -/
def bu2 : (Matrix (Fin 2) (Fin 2) R)ˣ where
  val := !![1, 0; (t : R), -(t : R)]
  inv := !![1, 0; 1, -((t⁻¹ : Rˣ) : R)]
  val_inv := by
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp
  inv_val := by
    rw [Matrix.mul_fin_two, Matrix.one_fin_two]
    simp

theorem bu_braid : bu1 t * bu2 t * bu1 t = bu2 t * bu1 t * bu2 t := by
  apply Units.ext
  simp only [Units.val_mul, bu1, bu2, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

/-- **The reduced Burau representation of `B₃`.** -/
def burau : B3 →* (Matrix (Fin 2) (Fin 2) R)ˣ := b3Lift (bu1 t) (bu2 t) (bu_braid t)

theorem burau_s1 : burau t s1 = bu1 t := b3Lift_s1 _ _ _

theorem burau_s2 : burau t s2 = bu2 t := b3Lift_s2 _ _ _

/-- Scalars as units of the matrix ring. -/
def scalU : Rˣ →* (Matrix (Fin 2) (Fin 2) R)ˣ :=
  Units.map (Matrix.scalar (Fin 2) : R →+* Matrix (Fin 2) (Fin 2) R).toMonoidHom

/-- **`Δ² ↦ t³ · I`** (`Δ = σ₁σ₂σ₁`). -/
theorem scalU_val (u : Rˣ) : (scalU u : Matrix (Fin 2) (Fin 2) R) = !![(u : R), 0; 0, (u : R)] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [scalU, Matrix.scalar_apply]

theorem burau_delta_sq : burau t (delta ^ 2) = scalU (t ^ 3) := by
  apply Units.ext
  rw [scalU_val, Units.val_pow_eq_pow_val]
  simp only [delta, map_pow, map_mul, burau_s1, burau_s2, Units.val_pow_eq_pow_val,
    Units.val_mul, bu1, bu2]
  rw [sq, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> ring

theorem scalU_eq_one {u : Rˣ} (h : scalU u = 1) : u = 1 := by
  apply Units.ext
  have := congrArg (fun U : (Matrix (Fin 2) (Fin 2) R)ˣ => (U : Matrix (Fin 2) (Fin 2) R) 0 0) h
  simpa [scalU_val] using this

end Burau

/-! ### Faithfulness, through the `t = -1` specialisation `burauNeg` -/

/-- `SL(2, ℤ)` inside the units of the matrix ring. -/
def slToUnits : Matrix.SpecialLinearGroup (Fin 2) ℤ →* (Matrix (Fin 2) (Fin 2) ℤ)ˣ where
  toFun A := ⟨A, (A⁻¹ : Matrix.SpecialLinearGroup (Fin 2) ℤ),
    by rw [← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel, Matrix.SpecialLinearGroup.coe_one],
    by rw [← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel, Matrix.SpecialLinearGroup.coe_one]⟩
  map_one' := Units.ext Matrix.SpecialLinearGroup.coe_one
  map_mul' A B := Units.ext (Matrix.SpecialLinearGroup.coe_mul A B)

section Faithful

variable {R : Type*} [CommRing R] {t : Rˣ}

/-- **At `t = -1` the Burau representation is `burauNeg`.** -/
theorem burau_specialise (ev : R →+* ℤ) (hev : ev t = -1) (g : B3) :
    Units.map (ev.mapMatrix : Matrix (Fin 2) (Fin 2) R →+* Matrix (Fin 2) (Fin 2) ℤ).toMonoidHom
      (burau t g) = slToUnits (burauNeg g) := by
  have : (Units.map (ev.mapMatrix : Matrix (Fin 2) (Fin 2) R →+* Matrix (Fin 2) (Fin 2) ℤ).toMonoidHom).comp
      (burau t) = slToUnits.comp burauNeg := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    fin_cases i
    · show (burau t s1).val.map ev = ((burauNeg (σ 0) : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
        Matrix (Fin 2) (Fin 2) ℤ)
      rw [burau_s1, burauNeg_σ]
      ext a b; fin_cases a <;> fin_cases b <;> simp [bu1, burauGen, hev]
    · show (burau t s2).val.map ev = ((burauNeg (σ 1) : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
        Matrix (Fin 2) (Fin 2) ℤ)
      rw [burau_s2, burauNeg_σ]
      ext a b; fin_cases a <;> fin_cases b <;> simp [bu2, burauGen, hev]
  exact congrArg (fun f => f g) this

/-- **The reduced Burau representation of `B₃` is faithful** whenever `t` has infinite
order and some ring map to `ℤ` sends `t` to `-1`. -/
theorem burau_injective (ev : R →+* ℤ) (hev : ev t = -1)
    (ht : ∀ n : ℤ, t ^ n = 1 → n = 0) : Function.Injective (burau t) := by
  rw [injective_iff_map_eq_one]
  intro g hg
  have h1 : slToUnits (burauNeg g) = 1 := by
    rw [← burau_specialise ev hev g, hg, map_one]
  have h2 : burauNeg g = 1 := by
    apply Subtype.ext
    have := congrArg Units.val h1
    simpa [slToUnits] using this
  obtain ⟨k, rfl⟩ := kernelIsDeltaFour g h2
  have h4 : burau t (delta ^ 4) = scalU (t ^ 6) := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, map_pow, burau_delta_sq, ← map_pow, ← pow_mul]
  rw [map_zpow, h4, ← map_zpow] at hg
  have h5 := scalU_eq_one hg
  rw [← zpow_natCast, ← zpow_mul] at h5
  have := ht _ h5
  have hk : k = 0 := by omega
  simp [hk]

end Faithful


/-! ### Base change of the Burau representation -/

section BaseChange

variable {R S : Type*} [CommRing R] [CommRing S]

/-- Base change along `φ : R → S` carries `burau t` to `burau (φ t)`. -/
theorem burau_map (φ : R →+* S) (t : Rˣ) (g : B3) :
    Units.map (φ.mapMatrix : Matrix (Fin 2) (Fin 2) R →+* Matrix (Fin 2) (Fin 2) S).toMonoidHom
      (burau t g) = burau (Units.map φ.toMonoidHom t) g := by
  have : (Units.map (φ.mapMatrix : Matrix (Fin 2) (Fin 2) R →+* Matrix (Fin 2) (Fin 2) S).toMonoidHom).comp
      (burau t) = burau (Units.map φ.toMonoidHom t) := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    fin_cases i
    · show (burau t s1).val.map φ = (burau (Units.map φ.toMonoidHom t) s1).val
      rw [burau_s1, burau_s1]
      ext a b; fin_cases a <;> fin_cases b <;> simp [bu1]
    · show (burau t s2).val.map φ = (burau (Units.map φ.toMonoidHom t) s2).val
      rw [burau_s2, burau_s2]
      ext a b; fin_cases a <;> fin_cases b <;> simp [bu2]
  rw [← this]; rfl

/-- **Faithfulness survives an injective base change.** -/
theorem burau_injective_of_base {t : Rˣ} (ht : Function.Injective (burau t)) (φ : R →+* S)
    (hφ : Function.Injective φ) : Function.Injective (burau (Units.map φ.toMonoidHom t)) := by
  rw [injective_iff_map_eq_one]
  intro g hg
  rw [← burau_map] at hg
  apply (injective_iff_map_eq_one _).mp ht
  apply Units.ext
  have := congrArg (fun U : (Matrix (Fin 2) (Fin 2) S)ˣ => (U : Matrix (Fin 2) (Fin 2) S)) hg
  ext a b
  have hab := congrFun (congrFun this a) b
  have hab' : φ ((burau t g).val a b) = (1 : Matrix (Fin 2) (Fin 2) S) a b := hab
  apply hφ
  rw [hab']
  fin_cases a <;> fin_cases b <;> simp

end BaseChange

/-- The substitution `t ↦ t⁻²` of `ℤ[t, t⁻¹]`. -/
noncomputable def sqInvSub : LaurentPolynomial ℤ →+* LaurentPolynomial ℤ :=
  AddMonoidAlgebra.mapDomainRingHom ℤ (AddMonoidHom.mulLeft (-2 : ℤ))

theorem sqInvSub_injective : Function.Injective sqInvSub := by
  intro f g h
  exact AddMonoidAlgebra.mapDomain_injective
    (fun a b hab => by simpa using hab) h

theorem sqInvSub_T (n : ℤ) : sqInvSub (LaurentPolynomial.T n) = LaurentPolynomial.T (-2 * n) := by
  rw [sqInvSub, AddMonoidAlgebra.mapDomainRingHom_apply]
  exact Finsupp.mapDomain_single


/-! ### The generic Burau representation over `ℤ[t, t⁻¹]` is faithful on `B₃` -/

section Laurent

open LaurentPolynomial

/-- `t` as a unit of `ℤ[t, t⁻¹]`. -/
noncomputable def tL : (LaurentPolynomial ℤ)ˣ where
  val := T 1
  inv := T (-1)
  val_inv := by rw [← T_add]; simp
  inv_val := by rw [← T_add]; simp

/-- The specialisation `t ↦ -1`. -/
noncomputable def evNeg : LaurentPolynomial ℤ →+* ℤ := eval₂ (RingHom.id ℤ) (-1 : ℤˣ)

theorem evNeg_tL : evNeg (tL : LaurentPolynomial ℤ) = -1 := by
  simp [evNeg, tL]

/-- `2` as a unit of `ℚ`. -/
def twoU : ℚˣ := Units.mk0 2 two_ne_zero

theorem tL_zpow_eq_one {n : ℤ} (h : tL ^ n = 1) : n = 0 := by
  have h2 : Units.map (eval₂ (Int.castRingHom ℚ) twoU).toMonoidHom tL = twoU := by
    apply Units.ext; simp [tL, twoU]
  have := congrArg (Units.map (eval₂ (Int.castRingHom ℚ) twoU).toMonoidHom) h
  rw [map_zpow, h2, map_one] at this
  have h3 : (2 : ℚ) ^ n = (2 : ℚ) ^ (0 : ℤ) := by
    have := congrArg Units.val this
    simpa [twoU] using this
  exact zpow_right_injective₀ (by norm_num : (0 : ℚ) < 2) (by norm_num) h3

/-- **Faithfulness of the reduced Burau representation of `B₃` over `ℤ[t, t⁻¹]`.** -/
theorem burau_laurent_injective : Function.Injective (burau tL) :=
  burau_injective evNeg evNeg_tL (fun _ h => tL_zpow_eq_one h)

end Laurent


/-! ### `ρ₃`: the braiding on `V^{⊗3}` -/

section Rho3

variable {R : Type*} [CommRing R] (qU : Rˣ)

/-- `V ⊗ V ⊗ V` for `V = R²`. -/
abbrev V3 (R : Type*) := Fin 2 → Fin 2 → Fin 2 → R

/-- The `U_q(𝔰𝔲₂)` braiding `Ř` on `V ⊗ V`, with the coordinates of
`QOU.Archimedean.rCheckOp`: `Ř e₀₀ = q e₀₀`, `Ř e₀₁ = e₁₀`,
`Ř e₁₀ = e₀₁ + (q - q⁻¹) e₁₀`, `Ř e₁₁ = q e₁₁`. -/
def rck (q qi : R) (f : Fin 2 → Fin 2 → R) (i j : Fin 2) : R :=
  if i = 0 then (if j = 0 then q * f 0 0 else f 1 0)
  else (if j = 0 then f 0 1 + (q - qi) * f 1 0 else q * f 1 1)

/-- `Ř ⊗ 1` on `V^{⊗3}`. -/
def rOne : V3 R →ₗ[R] V3 R where
  toFun v a b c := rck (qU : R) ((qU⁻¹ : Rˣ) : R) (fun x y => v x y c) a b
  map_add' v w := by
    funext a b c; fin_cases a <;> fin_cases b <;> simp [rck] <;> ring
  map_smul' r v := by
    funext a b c; fin_cases a <;> fin_cases b <;> simp [rck] <;> ring

/-- `1 ⊗ Ř` on `V^{⊗3}`. -/
def rTwo : V3 R →ₗ[R] V3 R where
  toFun v a b c := rck (qU : R) ((qU⁻¹ : Rˣ) : R) (fun x y => v a x y) b c
  map_add' v w := by
    funext a b c; fin_cases b <;> fin_cases c <;> simp [rck] <;> ring
  map_smul' r v := by
    funext a b c; fin_cases b <;> fin_cases c <;> simp [rck] <;> ring

theorem rOne_rTwo_braid :
    rOne qU * rTwo qU * rOne qU = rTwo qU * rOne qU * rTwo qU := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  apply LinearMap.ext; intro v
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [rOne, rTwo, rck] <;>
    first
    | ring1
    | linear_combination (v 1 0 0 * ((qU⁻¹ : Rˣ) : R) - v 1 0 0 * qU) * hq
    | linear_combination (v 1 1 0 * qU - v 1 1 0 * ((qU⁻¹ : Rˣ) : R)) * hq


theorem rOne_hecke :
    rOne qU * (rOne qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) = 1 := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  apply LinearMap.ext; intro v
  funext a b c
  fin_cases a <;> fin_cases b <;> simp [rOne, rck] <;>
    first | ring1 | linear_combination v 0 0 c * hq | linear_combination v 1 1 c * hq

theorem rTwo_hecke :
    rTwo qU * (rTwo qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) = 1 := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  apply LinearMap.ext; intro v
  funext a b c
  fin_cases b <;> fin_cases c <;> simp [rTwo, rck] <;>
    first | ring1 | linear_combination v a 0 0 * hq | linear_combination v a 1 1 * hq

theorem rOne_hecke' :
    (rOne qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) * rOne qU = 1 := by
  have e : (rOne qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) * rOne qU =
      rOne qU * (rOne qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) := by
    rw [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  rw [e]; exact rOne_hecke qU

theorem rTwo_hecke' :
    (rTwo qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) * rTwo qU = 1 := by
  have e : (rTwo qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) * rTwo qU =
      rTwo qU * (rTwo qU - ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) := by
    rw [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  rw [e]; exact rTwo_hecke qU

/-- `Ř₁` as a unit of `End(V^{⊗3})`. -/
def rOneU : (V3 R →ₗ[R] V3 R)ˣ :=
  ⟨rOne qU, _, rOne_hecke qU, rOne_hecke' qU⟩

/-- `Ř₂` as a unit of `End(V^{⊗3})`. -/
def rTwoU : (V3 R →ₗ[R] V3 R)ˣ :=
  ⟨rTwo qU, _, rTwo_hecke qU, rTwo_hecke' qU⟩

/-- **`ρ₃ : B₃ → GL(V^{⊗3})`**, `σ₁ ↦ Ř ⊗ 1`, `σ₂ ↦ 1 ⊗ Ř`. -/
def rho3 : B3 →* (V3 R →ₗ[R] V3 R)ˣ :=
  b3Lift (rOneU qU) (rTwoU qU) (Units.ext (rOne_rTwo_braid qU))

theorem rho3_s1 : (rho3 qU s1 : V3 R →ₗ[R] V3 R) = rOne qU := by
  rw [rho3, b3Lift_s1]; rfl

theorem rho3_s2 : (rho3 qU s2 : V3 R →ₗ[R] V3 R) = rTwo qU := by
  rw [rho3, b3Lift_s2]; rfl

end Rho3


/-! ### The Burau representation inside `ρ₃`, and faithfulness of `ρ₃` -/

section Rho3Faithful

variable {R : Type*} [CommRing R]

/-- The writhe character `σᵢ ↦ q`. -/
def chi (qU : Rˣ) : B3 →* Rˣ := b3Lift qU qU rfl

theorem chi_of (qU : Rˣ) (i : Fin 2) : chi qU (σ i) = qU := by
  fin_cases i
  · exact b3Lift_s1 _ _ _
  · exact b3Lift_s2 _ _ _

theorem scalU_comm (u : Rˣ) (M : (Matrix (Fin 2) (Fin 2) R)ˣ) : scalU u * M = M * scalU u := by
  apply Units.ext
  simp only [Units.val_mul, scalU_val]
  rw [Matrix.eta_fin_two (M : Matrix (Fin 2) (Fin 2) R), Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext a b; fin_cases a <;> fin_cases b <;> simp <;> ring

/-- `q^{writhe} · Burau`. -/
def burauQ (qU t : Rˣ) : B3 →* (Matrix (Fin 2) (Fin 2) R)ˣ where
  toFun g := scalU (chi qU g) * burau t g
  map_one' := by simp
  map_mul' g h := by
    simp only [map_mul]
    rw [mul_assoc, mul_assoc, ← mul_assoc (scalU (chi qU h)), scalU_comm (chi qU h) (burau t g)]
    simp only [mul_assoc]

/-- `q^{writhe} · Burau(t)` as linear automorphisms of the free module `R²`: the matrix
representation `burauQ` read through `Matrix.toLinAlgEquiv'`, so a braid acts by
application rather than by `mulVec`. -/
noncomputable def burauQE (qU t : Rˣ) : B3 →* (Module.End R (Fin 2 → R))ˣ :=
  (Units.map Matrix.toLinAlgEquiv'.toMonoidHom).comp (burauQ qU t)

/-- `q · σ₁` acting on `R²`. -/
theorem burauQE_s1 (qU t : Rˣ) (x : Fin 2 → R) :
    (burauQE qU t s1 : Module.End R (Fin 2 → R)) x =
      ![(qU : R) * (-(t : R) * x 0 + x 1), (qU : R) * x 1] := by
  have hc : chi qU s1 = qU := chi_of qU 0
  funext k
  fin_cases k <;>
    simp [burauQE, burauQ, hc, burau_s1, scalU_val, bu1, Matrix.mulVec, dotProduct,
      Fin.sum_univ_two]

/-- `q · σ₂` acting on `R²`. -/
theorem burauQE_s2 (qU t : Rˣ) (x : Fin 2 → R) :
    (burauQE qU t s2 : Module.End R (Fin 2 → R)) x =
      ![(qU : R) * x 0, (qU : R) * ((t : R) * x 0 - (t : R) * x 1)] := by
  have hc : chi qU s2 = qU := chi_of qU 1
  funext k
  fin_cases k <;>
    simp [burauQE, burauQ, hc, burau_s2, scalU_val, bu2, Matrix.mulVec, dotProduct,
      Fin.sum_univ_two] <;> ring

/-- **Kernel of the twisted Burau action.** If `burau t` is faithful, a braid with trivial
writhe character that fixes every vector of `R²` is trivial. -/
theorem eq_one_of_burauQE {qU t : Rˣ} (hB : Function.Injective (burau t)) {g : B3}
    (hchi : chi qU g = 1)
    (hfix : ∀ x : Fin 2 → R, (burauQE qU t g : Module.End R (Fin 2 → R)) x = x) : g = 1 := by
  have hE : burauQE qU t g = 1 := Units.ext (LinearMap.ext hfix)
  have hQ : burauQ qU t g = 1 := by
    apply Units.ext
    apply Matrix.toLinAlgEquiv'.injective
    have h := congrArg Units.val hE
    simpa [burauQE] using h
  have hQB : burauQ qU t g = burau t g := by
    show scalU (chi qU g) * burau t g = burau t g
    rw [hchi, map_one, one_mul]
  exact (injective_iff_map_eq_one _).mp hB g (hQB ▸ hQ)

/-- A homomorphism out of `B₃` intertwines two actions once it does so on `σ₁, σ₂`. -/
theorem intertwine {M N G : Type*} [AddCommGroup M] [Module R M] [Group G]
    (ρ : B3 →* (M →ₗ[R] M)ˣ) (τ : B3 →* G)
    (act : G → N → N) (act_one : ∀ x, act 1 x = x)
    (act_mul : ∀ a b x, act (a * b) x = act a (act b x)) (ι : N → M)
    (h : ∀ i : Fin 2, ∀ x, (ρ (QOU.MathlibExt.Braid.σ i) : M →ₗ[R] M) (ι x) =
      ι (act (τ (QOU.MathlibExt.Braid.σ i)) x)) :
    ∀ g x, (ρ g : M →ₗ[R] M) (ι x) = ι (act (τ g) x) := by
  intro g
  have hg : g ∈ Subgroup.closure (Set.range (fun i : Fin 2 => (σ i : B3))) := by
    rw [b3_closure]; trivial
  induction hg using Subgroup.closure_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact h i
  | one => intro x; simp [act_one]
  | mul x y _ _ ihx ihy =>
    intro z; rw [map_mul, map_mul, Units.val_mul, act_mul, Module.End.mul_apply, ihy, ihx]
  | inv x _ ihx =>
    intro z
    have h1 := ihx (act (τ x⁻¹) z)
    rw [← act_mul, ← map_mul, mul_inv_cancel, map_one, act_one] at h1
    have h2 := congrArg (ρ x⁻¹ : M →ₗ[R] M) h1
    rw [← Module.End.mul_apply, ← Units.val_mul, ← map_mul,
      inv_mul_cancel, map_one, Units.val_one, Module.End.one_apply] at h2
    exact h2.symm

end Rho3Faithful


section Rho3Faithful

variable {R : Type*} [CommRing R] (qU : Rˣ)

/-- The Burau plane inside `V^{⊗3}`: `x ↦ x₀ u₁ + x₁ u₂` with
`u₁ = e₀₁₀ - q⁻¹ e₁₀₀` and `u₂ = q e₀₀₁ - e₀₁₀`. -/
def iota (x : Fin 2 → R) : V3 R := fun a b c =>
  if a = 0 then (if b = 0 then (if c = 0 then 0 else (qU : R) * x 1)
    else (if c = 0 then x 0 - x 1 else 0))
  else (if b = 0 then (if c = 0 then -(((qU⁻¹ : Rˣ) : R) * x 0) else 0) else 0)

/-- The highest-weight vector `e₀₀₀`. -/
def e000 : V3 R := fun a b c => if a = 0 then (if b = 0 then (if c = 0 then 1 else 0) else 0) else 0

theorem iota_injective : Function.Injective (iota qU) := by
  intro x y h
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  have h0 := congrFun (congrFun (congrFun h 1) 0) 0
  have h1 := congrFun (congrFun (congrFun h 0) 0) 1
  simp [iota] at h0 h1
  funext k; fin_cases k
  · exact h0
  · exact h1

variable {t : Rˣ}

theorem gen_iota (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (i : Fin 2) (x : Fin 2 → R) :
    (rho3 qU (σ i) : V3 R →ₗ[R] V3 R) (iota qU x) =
      iota qU ((burauQE qU t (σ i) : Module.End R (Fin 2 → R)) x) := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  fin_cases i
  · show (rho3 qU s1 : V3 R →ₗ[R] V3 R) (iota qU x) =
      iota qU ((burauQE qU t s1 : Module.End R (Fin 2 → R)) x)
    rw [rho3_s1, burauQE_s1]
    funext a b c
    fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp [rOne, rck, iota, ht] <;>
      first
        | ring1
        | linear_combination (x 1 - x 0) * hq
        | linear_combination (((qU⁻¹ : Rˣ) : R) * x 0) * hq
        | linear_combination (-x 0) * hq
  · show (rho3 qU s2 : V3 R →ₗ[R] V3 R) (iota qU x) =
      iota qU ((burauQE qU t s2 : Module.End R (Fin 2 → R)) x)
    rw [rho3_s2, burauQE_s2]
    funext a b c
    fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp [rTwo, rck, iota, ht] <;>
      first
        | ring1
        | linear_combination (x 1 - x 0) * hq
        | linear_combination (((qU⁻¹ : Rˣ) : R) * x 0) * hq
        | linear_combination (-x 0) * hq
        | linear_combination (-(x 0 - x 1) * (1 + (qU : R) * ((qU⁻¹ : Rˣ) : R))) * hq
        | linear_combination ((x 0 - x 1) * ((qU⁻¹ : Rˣ) : R)) * hq

theorem gen_e000 (i : Fin 2) (r : R) :
    (rho3 qU (σ i) : V3 R →ₗ[R] V3 R) (r • e000) =
      ((chi qU (σ i) : R) * r) • e000 := by
  rw [chi_of]
  fin_cases i
  · show (rho3 qU s1 : V3 R →ₗ[R] V3 R) (r • e000) = ((qU : R) * r) • e000
    rw [rho3_s1]
    funext a b c
    fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [rOne, rck, e000, mul_comm]
  · show (rho3 qU s2 : V3 R →ₗ[R] V3 R) (r • e000) = ((qU : R) * r) • e000
    rw [rho3_s2]
    funext a b c
    fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [rTwo, rck, e000, mul_comm]

/-- **The Burau subrepresentation.** On the plane spanned by `u₁, u₂`, `ρ₃` acts by
`q^{writhe} · Burau(t)` with `t = q⁻²`. -/
theorem rho3_iota (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (g : B3) (x : Fin 2 → R) :
    (rho3 qU g : V3 R →ₗ[R] V3 R) (iota qU x) =
      iota qU ((burauQE qU t g : Module.End R (Fin 2 → R)) x) :=
  intertwine (rho3 qU) (burauQE qU t) (fun u x => (u : Module.End R (Fin 2 → R)) x)
    (fun x => by simp) (fun a b x => by simp [Module.End.mul_apply]) (iota qU)
    (gen_iota qU ht) g x

/-- On the highest-weight line, `ρ₃` acts by `q^{writhe}`. -/
theorem rho3_e000 (g : B3) (r : R) :
    (rho3 qU g : V3 R →ₗ[R] V3 R) (r • e000) = ((chi qU g : R) * r) • e000 :=
  intertwine (rho3 qU) (chi qU) (fun u r => (u : R) * r) (fun r => by simp)
    (fun a b r => by simp [mul_assoc]) (fun r => r • e000) (gen_e000 qU) g r

/-- **`ρ₃` is faithful** whenever `q⁻²` generates a Laurent polynomial ring inside `R`
(e.g. `q` transcendental): its kernel lies in the kernel of the Burau representation. -/
theorem rho3_injective (φ : LaurentPolynomial ℤ →+* R) (hφ : Function.Injective φ)
    (hφT : φ (LaurentPolynomial.T 1) = ((qU⁻¹ : Rˣ) : R) ^ 2) :
    Function.Injective (rho3 qU) := by
  set t : Rˣ := Units.map φ.toMonoidHom tL with htdef
  have ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2 := by
    rw [htdef, Units.coe_map]; exact hφT
  have hB := burau_injective_of_base burau_laurent_injective φ hφ
  rw [injective_iff_map_eq_one]
  intro g hg
  -- the writhe character is trivial on `g`
  have hchi : chi qU g = 1 := by
    have h := rho3_e000 qU g 1
    rw [hg, Units.val_one, Module.End.one_apply] at h
    have h0 := congrFun (congrFun (congrFun h 0) 0) 0
    simp [e000] at h0
    exact Units.ext h0.symm
  -- the twisted Burau action of `g` fixes the Burau plane, so `g = 1`
  refine eq_one_of_burauQE hB hchi fun x => ?_
  have h := rho3_iota qU ht g x
  rw [hg, Units.val_one, Module.End.one_apply] at h
  exact (iota_injective qU h).symm

/-- **`ρ₃` is faithful for generic `q`** (`R = ℤ[q, q⁻¹]`). -/
theorem rho3_generic_injective : Function.Injective (rho3 tL) := by
  refine rho3_injective tL sqInvSub sqInvSub_injective ?_
  rw [sqInvSub_T]
  show LaurentPolynomial.T (-2 * 1) = (LaurentPolynomial.T (-1)) ^ 2
  rw [LaurentPolynomial.T_pow]
  norm_num

end Rho3Faithful

end QOU.BurauB3

/-!
## the canonical Hecke quotient is faithful on `B₃`

`conj:gauge-hecke-realization`, canonical reading (`GaugeHeckeCanonical.FaithfulVia`), at
`n = 3`. The braid group `B₃` maps to the units of the Iwahori–Hecke algebra `H₃(q)` by
`σᵢ ↦ Tᵢ`; here `H₃(q)` is the concrete model `QOU.HeckeH3Model` (left regular
representation on `R⁶`, basis `T_e, T₀, T₁, T₀₁, T₁₀, T₀₁₀`, `h = q − q⁻¹`).

**Theorem (`heckeB3_injective`).** If `q⁻²` generates a Laurent polynomial ring inside the
commutative ring `R` (for example `R = ℤ[q, q⁻¹]`, `heckeB3_generic_injective`), the
canonical map `B₃ → H₃(q)ˣ` is injective.

**Proof idea.** `H₃(q)` contains two sub-representations of `B₃` that together see every
braid:

* the *trivial line* spanned by `Σ_w q^{ℓ(w)} T_w = (1, q, q, q², q², q³)`, on which every
  `Tᵢ` acts by `q` (`gen_vTriv`); so a braid `g` acts there by `q^{writhe(g)}`;
* a *Burau plane*, the image of `iotaH : R² → R⁶` with columns
  `(−q, 1, −q², q, 0, 0)` and `(0, −q², 0, −q³, q, q²)`, on which `Tᵢ` acts as
  `q · Burau(σᵢ)` at `t = q⁻²` (`gen_iotaH`); `iotaH` is injective because coordinates
  `1` and `5` recover the input (`iotaH_injective`).

If `g` maps to `1`, the trivial line forces `q^{writhe(g)} = 1`, the plane then forces the
reduced Burau matrix of `g` to be the identity, and the Burau representation of `B₃` is
faithful (`QOU.BurauB3.burau_laurent_injective`, via the kernel `⟨Δ⁴⟩` of `B₃ → SL(2, ℤ)`).
So `g = 1`. This is the classical route (Magnus–Peluso) through the Burau summand; the two
intertwiners were found by solving the linear intertwining equations exactly
(rational functions in `q`, no numerics) and are checked here entry by entry.

Base: any commutative ring with a unit `q`; nothing archimedean, no numerical value of `q`.

-- Ref: [kassel2008] Ch. 3 (Burau representation, faithful for `n = 3`); Ch. 4 (Iwahori–Hecke)
-- Ref: [birman1974] §3 (Burau; Magnus–Peluso faithfulness for `n = 3`)
-/

namespace QOU.StandardModel.GaugeHeckeB3

open QOU.MathlibExt.Braid QOU.BurauB3 QOU.HeckeH3Model

variable {R : Type*} [CommRing R] (qU : Rˣ)

/-- `h = q − q⁻¹`. -/
abbrev hq : R := (qU : R) - ((qU⁻¹ : Rˣ) : R)

theorem heckeL0_unit :
    heckeL0 (hq qU) * (heckeL0 (hq qU) - hq qU • 1) = 1 := by
  have := (model_rel (hq qU)).quad_a
  rw [mul_sub, this, mul_smul_comm, mul_one]; abel

theorem heckeL0_unit' :
    (heckeL0 (hq qU) - hq qU • 1) * heckeL0 (hq qU) = 1 := by
  have := (model_rel (hq qU)).quad_a
  rw [sub_mul, this, smul_mul_assoc, one_mul]; abel

theorem heckeL1_unit :
    heckeL1 (hq qU) * (heckeL1 (hq qU) - hq qU • 1) = 1 := by
  have := (model_rel (hq qU)).quad_b
  rw [mul_sub, this, mul_smul_comm, mul_one]; abel

theorem heckeL1_unit' :
    (heckeL1 (hq qU) - hq qU • 1) * heckeL1 (hq qU) = 1 := by
  have := (model_rel (hq qU)).quad_b
  rw [sub_mul, this, smul_mul_assoc, one_mul]; abel

/-- `T₀` as a unit of the model of `H₃(q)`. -/
def T0U : (M6 R)ˣ := ⟨heckeL0 (hq qU), _, heckeL0_unit qU, heckeL0_unit' qU⟩

/-- `T₁` as a unit of the model of `H₃(q)`. -/
def T1U : (M6 R)ˣ := ⟨heckeL1 (hq qU), _, heckeL1_unit qU, heckeL1_unit' qU⟩

/-- **The canonical Hecke quotient** `B₃ → H₃(q)ˣ`, `σ₁ ↦ T₀`, `σ₂ ↦ T₁`. -/
def heckeB3 : B3 →* (M6 R)ˣ :=
  b3Lift (T0U qU) (T1U qU) (Units.ext (model_rel (hq qU)).braid)

theorem heckeB3_s1 : (heckeB3 qU s1 : M6 R) = heckeL0 (hq qU) := by
  rw [heckeB3, b3Lift_s1]; rfl

theorem heckeB3_s2 : (heckeB3 qU s2 : M6 R) = heckeL1 (hq qU) := by
  rw [heckeB3, b3Lift_s2]; rfl

/-! ### The trivial line -/

/-- `Σ_w q^{ℓ(w)} T_w`. -/
def vTriv : Fin 6 → R :=
  ![1, (qU : R), (qU : R), (qU : R) ^ 2, (qU : R) ^ 2, (qU : R) ^ 3]

theorem gen_vTriv (i : Fin 2) (r : R) :
    (heckeB3 qU (σ i) : M6 R) (r • vTriv qU) = ((chi qU (σ i) : R) * r) • vTriv qU := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  rw [chi_of]
  fin_cases i
  · show (heckeB3 qU s1 : M6 R) (r • vTriv qU) = _
    rw [heckeB3_s1]
    funext k; fin_cases k
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)*r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)^2*r) * hq
  · show (heckeB3 qU s2 : M6 R) (r • vTriv qU) = _
    rw [heckeB3_s2]
    funext k; fin_cases k
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-r) * hq
    · simp [vTriv] <;> linear_combination (0) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)*r) * hq
    · simp [vTriv] <;> linear_combination (-(qU : R)^2*r) * hq

theorem heckeB3_vTriv (g : B3) (r : R) :
    (heckeB3 qU g : M6 R) (r • vTriv qU) = ((chi qU g : R) * r) • vTriv qU :=
  intertwine (heckeB3 qU) (chi qU) (fun u r => (u : R) * r) (fun r => by simp)
    (fun a b r => by simp [mul_assoc]) (fun r => r • vTriv qU) (gen_vTriv qU) g r

/-! ### The Burau plane -/

/-- `x ↦ x₀ (−q, 1, −q², q, 0, 0) + x₁ (0, −q², 0, −q³, q, q²)`. -/
def iotaH (x : Fin 2 → R) : Fin 6 → R :=
  ![-((qU : R) * x 0), x 0 - (qU : R) ^ 2 * x 1, -((qU : R) ^ 2 * x 0),
    (qU : R) * x 0 - (qU : R) ^ 3 * x 1, (qU : R) * x 1, (qU : R) ^ 2 * x 1]

theorem iotaH_injective : Function.Injective (iotaH qU) := by
  intro x y h
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  have h1 := congrFun h 1
  have h4 := congrFun h 4
  simp [iotaH] at h1 h4
  have e1 : x 1 = y 1 := h4
  funext k; fin_cases k
  · show x 0 = y 0
    linear_combination h1 + (qU : R) ^ 2 * e1
  · exact e1

theorem gen_iotaH {t : Rˣ} (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (i : Fin 2) (x : Fin 2 → R) :
    (heckeB3 qU (σ i) : M6 R) (iotaH qU x) =
      iotaH qU ((burauQE qU t (σ i) : Module.End R (Fin 2 → R)) x) := by
  have hq : (qU : R) * ((qU⁻¹ : Rˣ) : R) = 1 := qU.mul_inv
  fin_cases i
  · show (heckeB3 qU s1 : M6 R) (iotaH qU x) =
      iotaH qU ((burauQE qU t s1 : Module.End R (Fin 2 → R)) x)
    rw [heckeB3_s1, burauQE_s1]
    funext k; fin_cases k
    · simp [iotaH, ht] <;> linear_combination (-x 0*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, ht] <;> linear_combination ((qU : R)*x 1 + ((qU⁻¹ : Rˣ) : R)*x 0) * hq
    · simp [iotaH, ht] <;> linear_combination (-(qU : R)*x 0*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, ht] <;> linear_combination ((qU : R)*((qU : R)*x 1 + ((qU⁻¹ : Rˣ) : R)*x 0)) * hq
    · simp [iotaH, ht] <;> linear_combination (0) * hq
    · simp [iotaH, ht] <;> linear_combination (-(qU : R)*x 1) * hq
  · show (heckeB3 qU s2 : M6 R) (iotaH qU x) =
      iotaH qU ((burauQE qU t s2 : Module.End R (Fin 2 → R)) x)
    rw [heckeB3_s2, burauQE_s2]
    funext k; fin_cases k
    · simp [iotaH, ht] <;> linear_combination (0) * hq
    · simp [iotaH, ht] <;> linear_combination ((qU : R)*(x 0 - x 1)*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, ht] <;> linear_combination ((qU : R)*x 0) * hq
    · simp [iotaH, ht] <;> linear_combination ((qU : R)^2*(x 0 - x 1)*((qU : R)*((qU⁻¹ : Rˣ) : R) + 1)) * hq
    · simp [iotaH, ht] <;> linear_combination (-(qU : R)*((qU⁻¹ : Rˣ) : R)*x 0 + (qU : R)*((qU⁻¹ : Rˣ) : R)*x 1 - x 0) * hq
    · simp [iotaH, ht] <;> linear_combination (-(qU : R)*((qU : R)*((qU⁻¹ : Rˣ) : R)*x 0 - (qU : R)*((qU⁻¹ : Rˣ) : R)*x 1 + x 0)) * hq

theorem heckeB3_iotaH {t : Rˣ} (ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2) (g : B3) (x : Fin 2 → R) :
    (heckeB3 qU g : M6 R) (iotaH qU x) =
      iotaH qU ((burauQE qU t g : Module.End R (Fin 2 → R)) x) :=
  intertwine (heckeB3 qU) (burauQE qU t) (fun u x => (u : Module.End R (Fin 2 → R)) x)
    (fun x => by simp) (fun a b x => by simp [Module.End.mul_apply]) (iotaH qU)
    (gen_iotaH qU ht) g x

/-! ### Faithfulness -/

/-- **The canonical Hecke quotient `B₃ → H₃(q)ˣ` is faithful** whenever `q⁻²` generates a
Laurent polynomial ring inside `R`. -/
theorem heckeB3_injective (φ : LaurentPolynomial ℤ →+* R) (hφ : Function.Injective φ)
    (hφT : φ (LaurentPolynomial.T 1) = ((qU⁻¹ : Rˣ) : R) ^ 2) :
    Function.Injective (heckeB3 qU) := by
  set t : Rˣ := Units.map φ.toMonoidHom tL with htdef
  have ht : (t : R) = ((qU⁻¹ : Rˣ) : R) ^ 2 := by
    rw [htdef, Units.coe_map]; exact hφT
  have hB := burau_injective_of_base burau_laurent_injective φ hφ
  rw [injective_iff_map_eq_one]
  intro g hg
  -- the trivial line: the writhe character is trivial on `g`
  have hchi : chi qU g = 1 := by
    have h := heckeB3_vTriv qU g 1
    rw [hg, Units.val_one, Module.End.one_apply] at h
    have h0 := congrFun h 0
    simp [vTriv] at h0
    exact Units.ext h0.symm
  -- the Burau plane: the twisted Burau action of `g` fixes every vector, so `g = 1`
  refine eq_one_of_burauQE hB hchi fun x => ?_
  have h := heckeB3_iotaH qU ht g x
  rw [hg, Units.val_one, Module.End.one_apply] at h
  exact (iotaH_injective qU h).symm

/-- **`n = 3` instance of the canonical reading of `conj:gauge-hecke-realization`:** for
generic `q` (`R = ℤ[q, q⁻¹]`), `B₃ → H₃(q)ˣ` is faithful. -/
theorem heckeB3_generic_injective :
    GaugeHeckeCanonical.FaithfulVia (heckeB3 (R := LaurentPolynomial ℤ) tL) := by
  refine heckeB3_injective tL sqInvSub sqInvSub_injective ?_
  rw [sqInvSub_T]
  show LaurentPolynomial.T (-2 * 1) = (LaurentPolynomial.T (-1)) ^ 2
  rw [LaurentPolynomial.T_pow]
  norm_num

end QOU.StandardModel.GaugeHeckeB3
