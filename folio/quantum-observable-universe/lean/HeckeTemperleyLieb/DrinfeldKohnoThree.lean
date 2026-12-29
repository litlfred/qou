import HeckeTemperleyLieb.PureBraidThree
import HeckeTemperleyLieb.MalcevQuillenAndJucysMurphyDeformation
import MathlibExt.Algebra.MonoidDegreeFiltration
import QOU.StandardModel.DrinfeldKohnoAlgebra

/-!
# Kohno's theorem on three strands, over every commutative ring

Let `P₃` be the pure braid group on three strands, `R` a commutative ring, and `I` the augmentation ideal of `R[P₃]`.
The associated graded ring of the powers of `I` is the enveloping algebra `U(𝔱₃)` of the Drinfeld–Kohno Lie
algebra: `t_{ij}` goes to the class of `A_{ij} - 1`. In terms of noncommutative polynomials `P` of degree `n` in the
`t_{ij}` (`kohno_three`):

* every element of `I^n` is `P(A - 1)` for such a `P`, modulo `I^(n+1)`;
* `P(A - 1)` lies in `I^(n+1)` if and only if `P = 0` in `U(𝔱₃)`.

Proof. `P₃ ≅ F₂ × ℤ`. So `U(𝔱₃)` and the graded ring are both compared with the algebra `B` of the monoid
`FreeMonoid 2 × ℕ`, the polynomials in a central `z` with coefficients in the free algebra on `x₀`, `x₁`. The Magnus map
sends `A₀₁`, `A₁₂` and the full twist to `1 + x₀`, `1 + x₁`, `1 + z` in the truncations of `B`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.KohnoThree

open MathlibExt.DegreeFiltration HeckeTemperleyLieb.PureBraidThree
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy
open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid QOU.QFTMath.InfPureBraid

universe u v

noncomputable section

/-! ## The model algebra -/

/-- Words in two letters times powers of a central letter. -/
abbrev W : Type := FreeMonoid (Fin 2) × Multiplicative ℕ

/-- The total degree. -/
def deg : W →* Multiplicative ℕ :=
  (FreeMonoid.lift fun _ => Multiplicative.ofAdd 1).coprod (MonoidHom.id _)

variable (R : Type u) [CommRing R]

/-- The model algebra: polynomials in a central `z` over the free algebra on two letters. -/
abbrev B : Type u := MonoidAlgebra R W

/-- The two free letters. -/
def x (i : Fin 2) : B R := MonoidAlgebra.of R W (FreeMonoid.of i, 1)

/-- The central letter. -/
def z : B R := MonoidAlgebra.of R W (1, Multiplicative.ofAdd 1)

theorem x_homog (i : Fin 2) : x R i ∈ Homog R deg 1 := of_mem_homog (by simp [deg])
theorem z_homog : z R ∈ Homog R deg 1 := of_mem_homog (by simp [deg])

section Out

variable {R} {A : Type v} [Ring A] [Algebra R A]

/-- An algebra map out of the model: two elements and a third that commutes with them. -/
def out (a : Fin 2 → A) (c : A) (hc : ∀ i, Commute (a i) c) : B R →ₐ[R] A :=
  MonoidAlgebra.lift R A W ((FreeMonoid.lift a).noncommCoprod (powersHom A c) fun w n => by
    show Commute (FreeMonoid.lift a w) (c ^ Multiplicative.toAdd n)
    refine Commute.pow_right ?_ _
    induction w using FreeMonoid.inductionOn' with
    | one => rw [map_one]; exact Commute.one_left _
    | of_mul i w ih => rw [map_mul, FreeMonoid.lift_eval_of]; exact (hc i).mul_left ih)

theorem out_x (a : Fin 2 → A) (c : A) (hc : ∀ i, Commute (a i) c) (i : Fin 2) : out (R := R) a c hc (x R i) = a i := by
  simp [out, x, MonoidHom.noncommCoprod_apply]

theorem out_z (a : Fin 2 → A) (c : A) (hc : ∀ i, Commute (a i) c) : out (R := R) a c hc (z R) = c := by
  simp [out, z, MonoidHom.noncommCoprod_apply]

end Out

theorem z_comm (b : B R) : Commute b (z R) := by
  induction b using MonoidAlgebra.induction_on with
  | of w =>
    show MonoidAlgebra.of R W w * MonoidAlgebra.of R W _ = MonoidAlgebra.of R W _ * MonoidAlgebra.of R W w
    rw [← map_mul, ← map_mul]
    congr 1
    exact Prod.ext (by simp) (mul_comm _ _)
  | add a b ha hb => exact ha.add_left hb
  | smul r a ha => exact ha.smul_left r

/-! ## `U(𝔱₃)` is the model algebra -/

/-- The images of `t_{ij}` in the model: `t₀₁ = x₀`, `t₁₂ = x₁`, `t₀₂ = z - x₀ - x₁`. -/
def fam (i j : Fin 3) : B R :=
  if i = j then 0 else if i ≠ 2 ∧ j ≠ 2 then x R 0 else if i ≠ 0 ∧ j ≠ 0 then x R 1 else z R - x R 0 - x R 1

theorem fam_inf : IsInfPureBraid (fam R) where
  symm i j := by fin_cases i <;> fin_cases j <;> simp [fam]
  far i j a b h1 h2 h3 h4 := by
    by_cases h : i = j
    · subst h; simp [fam]
    · have : a = b := by omega
      subst this; simp [fam]
  near i j l h1 h2 h3 := by
    have c0 := z_comm R (x R 0)
    have c1 := z_comm R (x R 1)
    have e0 : x R 1 + (z R - x R 0 - x R 1) = z R - x R 0 := by abel
    have e0' : z R - x R 0 - x R 1 + x R 1 = z R - x R 0 := by abel
    have e1 : x R 0 + (z R - x R 0 - x R 1) = z R - x R 1 := by abel
    have e1' : z R - x R 0 - x R 1 + x R 0 = z R - x R 1 := by abel
    have k0 : Commute (x R 0) (z R - x R 0) := c0.sub_right (Commute.refl _)
    have k1 : Commute (x R 1) (z R - x R 1) := c1.sub_right (Commute.refl _)
    have k2 : Commute (z R - x R 0 - x R 1) (x R 0 + x R 1) := by
      rw [sub_sub]; exact (z_comm R _).symm.sub_left (Commute.refl _)
    have k3 : Commute (z R - x R 0 - x R 1) (x R 1 + x R 0) := by rw [add_comm]; exact k2
    fin_cases i <;> fin_cases j <;> fin_cases l <;>
      first
        | exact (h1 rfl).elim
        | exact (h2 rfl).elim
        | exact (h3 rfl).elim
        | simp [fam, e0, e0', e1, e1', k0, k1, k2, k3]

theorem fam_diag (i : Fin 3) : fam R i i = 0 := by simp [fam]

/-- `U(𝔱₃) → B`. -/
def toModel : UT R 3 →ₐ[R] B R := lift (fam R) (fam_inf R) (fam_diag R)

/-- `B → U(𝔱₃)`. -/
def ofModel : B R →ₐ[R] UT R 3 :=
  out (fun i => if i = 0 then ut R 3 0 1 else ut R 3 1 2) (ut R 3 0 1 + ut R 3 0 2 + ut R 3 1 2) (by
    have h := ut_isInfPureBraid R 3
    have h0 := h.near 0 1 2 (by decide) (by decide) (by decide)
    have h1 := h.near 1 2 0 (by decide) (by decide) (by decide)
    rw [h.symm 1 0, h.symm 2 0] at h1
    intro i
    fin_cases i
    · show Commute (ut R 3 0 1) _
      rw [add_assoc]; exact (Commute.refl _).add_right h0
    · show Commute (ut R 3 1 2) _
      exact h1.add_right (Commute.refl _))

theorem ofModel_toModel (u : UT R 3) : ofModel R (toModel R u) = u := by
  have h := ut_isInfPureBraid R 3
  have hd : ∀ i, ut R 3 i i = 0 := fun i => by simp [ut, ft]
  have key : ∀ i j, ofModel R (toModel R (ut R 3 i j)) = ut R 3 i j := fun i j => by
    rw [toModel, lift_ut]
    have e0 : ofModel R (x R 0) = ut R 3 0 1 := out_x _ _ _ 0
    have e1 : ofModel R (x R 1) = ut R 3 1 2 := out_x _ _ _ 1
    have e : ofModel R (z R) = ut R 3 0 1 + ut R 3 0 2 + ut R 3 1 2 := out_z _ _ _
    have e2 : ut R 3 0 1 + ut R 3 0 2 + ut R 3 1 2 - ut R 3 0 1 - ut R 3 1 2 = ut R 3 0 2 := by abel
    fin_cases i <;> fin_cases j <;> simp [fam, hd, e, e0, e1, e2, h.symm 1 0, h.symm 2 0, h.symm 2 1]
  exact DFunLike.congr_fun (lift_unique ((ofModel R).comp (toModel R)) (AlgHom.id R _) key) u

theorem toModel_ofModel (b : B R) : toModel R (ofModel R b) = b := by
  have h0 : toModel R (ut R 3 0 1) = x R 0 := by rw [toModel, lift_ut]; simp [fam]
  have h1 : toModel R (ut R 3 1 2) = x R 1 := by rw [toModel, lift_ut]; simp [fam]
  have h2 : toModel R (ut R 3 0 2) = z R - x R 0 - x R 1 := by rw [toModel, lift_ut]; simp [fam]
  have hx : ∀ i, toModel R (ofModel R (x R i)) = x R i := fun i => by
    rw [ofModel, out_x]; fin_cases i <;> simp [h0, h1]
  have hz : toModel R (ofModel R (z R)) = z R := by
    rw [ofModel, out_z, map_add, map_add, h0, h1, h2]; abel
  have e : ((toModel R).comp (ofModel R)) = AlgHom.id R _ := by
    refine MonoidAlgebra.algHom_ext (fun w => ?_) (Subsingleton.elim _ _)
    obtain ⟨w, n⟩ := w
    have hw : MonoidAlgebra.of R W (w, n) = MonoidAlgebra.of R W ((w, 1) : W) * z R ^ Multiplicative.toAdd n := by
      rw [z, ← map_pow, ← map_mul]; congr 1
      exact Prod.ext (by simp) (by simp [← ofAdd_nsmul])
    show toModel R (ofModel R (MonoidAlgebra.of R W (w, n))) = MonoidAlgebra.of R W (w, n)
    rw [hw, map_mul, map_mul, map_pow, map_pow, hz]
    congr 1
    induction w using FreeMonoid.inductionOn' with
    | one => exact (congrArg _ (map_one _)).trans (map_one _)
    | of_mul i w ih =>
      have e : MonoidAlgebra.of R W (FreeMonoid.of i * w, 1) = x R i * MonoidAlgebra.of R W ((w, 1) : W) := by
        rw [x, ← map_mul]; congr 1
      rw [e, map_mul, map_mul, hx, ih (by
        rw [z, ← map_pow, ← map_mul]; congr 1
        exact Prod.ext (by simp) (by simp [← ofAdd_nsmul]))]
  exact DFunLike.congr_fun e b

/-- **`U(𝔱₃) ≅ R⟨x₀, x₁⟩[z]`.** The sum `t₀₁ + t₀₂ + t₁₂` is the central letter `z`, and `t₀₁`, `t₁₂` are free. -/
def modelEquiv : UT R 3 ≃ₐ[R] B R :=
  AlgEquiv.ofAlgHom (toModel R) (ofModel R) (AlgHom.ext (toModel_ofModel R)) (AlgHom.ext (ofModel_toModel R))

end

end HeckeTemperleyLieb.KohnoThree
