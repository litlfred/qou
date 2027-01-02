import HeckeTemperleyLieb.TLRectMirror
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import QOU.Core.QIntegralTransforms

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Core.CategoricalWickRotation — the categorical Wick rotation

One family of grouplikes `exp s : G →* R` gives two things: the transforms
`L[f](s) = Σ f(g) exp s g` of the group algebra, and, with `A = exp s g` as Kauffman variable,
the braidings of the Temperley–Lieb category. The Wick rotation replaces the parameter `ξ` by
`i ξ`, so it takes the Laplace transform to the Fourier transform (`CategoricalLaplace.toFourier`)
and the crossings at `ξ` to the crossings at `i ξ`. This file proves how conjugation `i ↦ -i`
acts on both.

* **Laplace axis.** At a real parameter conjugation fixes every crossing, and it commutes with
  the Laplace transform.
* **Fourier axis.** At an imaginary parameter conjugation takes every crossing to its inverse,
  and it takes `F[f](ξ)` to `F[f̄](-ξ)`.
* **Twice.** Rotating twice replaces `ξ` by `-ξ`, which reverses every crossing.

"Crossing" means the braiding `X ⊗ Y ⟶ Y ⊗ X` of any two objects, so on the Fourier axis
conjugation is a braided functor from the category to the same category with the reverse
braiding (`conjReverse`). Reading `i` as the orientation of the braiding is therefore correct on
the Fourier axis and wrong on the Laplace axis.

The hypotheses are three identities of the family (`IsRealFamily`): it is additive in the
parameter, trivial at `0`, and has real coefficients. For `q ≠ 1` the `q`-exponential of one
variable is not additive: the coefficient of `s²` in `exp_q(s) exp_q(-s)` is `2/[2]_q - 1`. So
the crossing statements are about additive families, not about `exp_q`. The hypotheses hold for
the group algebra of the Gaussian integers (`gaussian_isRealFamily`), where the crossing at `i`
is not its own inverse (`gaussian_crossing_ne_inv`), so the reversal has content.
-/

namespace QOU.WickRotation

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.TLRect

universe u

variable {R : Type u} [CommRing R] {G S : Type*} [CommMonoid G] [CommRing S]

/-- The family `exp s` is additive in the parameter `s`, trivial at `0`, and has real
coefficients: `σ` on the values is `τ` on the parameters. -/
structure IsRealFamily (L : CategoricalLaplace R G S) (σ : R →+* R) (τ : S →+* S) : Prop where
  exp_zero : L.exp 0 = 1
  exp_add : ∀ s t, L.exp (s + t) = L.exp s * L.exp t
  exp_conj : ∀ s g, σ (L.exp s g) = L.exp (τ s) g

namespace IsRealFamily

variable {L : CategoricalLaplace R G S} {σ : R →+* R} {τ : S →+* S} (h : IsRealFamily L σ τ)

include h in
theorem exp_mul_neg (s : S) (g : G) : L.exp s g * L.exp (-s) g = 1 := by
  rw [← MonoidHom.mul_apply, ← h.exp_add, add_neg_cancel, h.exp_zero, MonoidHom.one_apply]

/-- The Kauffman variable `A = exp s g`, with inverse `exp (-s) g`. -/
def var (s : S) (g : G) : Rˣ where
  val := L.exp s g
  inv := L.exp (-s) g
  val_inv := h.exp_mul_neg s g
  inv_val := (mul_comm _ _).trans (h.exp_mul_neg s g)

theorem var_neg (s : S) (g : G) : h.var (-s) g = (h.var s g)⁻¹ := Units.ext rfl

theorem map_var (s : S) (g : G) :
    Units.map (σ : R →* R) (h.var s g) = h.var (τ s) g := Units.ext (h.exp_conj s g)

end IsRealFamily

/-- The loop value `-(A² + A⁻²)` at `A = exp s g`. -/
def loop (L : CategoricalLaplace R G S) (s : S) (g : G) : R :=
  -(L.exp s g ^ 2 + L.exp (-s) g ^ 2)

theorem loop_neg (L : CategoricalLaplace R G S) (s : S) (g : G) :
    loop L (-s) g = loop L s g := by
  rw [loop, loop, neg_neg, add_comm]

variable {L : CategoricalLaplace R G S} {σ : R →+* R} {τ : S →+* S}

/-- The braiding of `n` strands over `m` strands at `A = exp s g`. -/
noncomputable def crossing (h : IsRealFamily L σ τ) (s : S) (g : G) (n m : ℕ) :
    obj (loop L s g) n ⊗ obj (loop L s g) m ≅ obj (loop L s g) m ⊗ obj (loop L s g) n :=
  brIso (h.var s g) rfl n m

theorem loop_conj (h : IsRealFamily L σ τ) (s : S) (g : G) :
    σ (loop L s g) = loop L (τ s) g := by
  rw [loop, loop, map_neg, map_add, map_pow, map_pow, h.exp_conj, h.exp_conj, map_neg]

theorem loop_real (h : IsRealFamily L σ τ) {s : S} (hs : τ s = s) (g : G) :
    σ (loop L s g) = loop L s g := by rw [loop_conj h, hs]

theorem loop_imag (h : IsRealFamily L σ τ) {s : S} (hs : τ s = -s) (g : G) :
    σ (loop L s g) = loop L s g := by rw [loop_conj h, hs, loop_neg]

/-- The braidings at equal variables are equal, whatever the proofs about the loop value. -/
theorem brIso_congr {δ : R} {A B : Rˣ} (hAB : A = B)
    (hA : δ = -((A : R) ^ 2 + ((A⁻¹ : Rˣ) : R) ^ 2))
    (hB : δ = -((B : R) ^ 2 + ((B⁻¹ : Rˣ) : R) ^ 2)) (n m : ℕ) :
    brIso A hA n m = brIso B hB n m := by subst hAB; rfl

/-- **Laplace axis.** At a real parameter conjugation fixes every crossing. -/
-- Ref: [kauffman1987]
theorem conj_crossing_real (h : IsRealFamily L σ τ) {s : S} (hs : τ s = s) (g : G) (n m : ℕ) :
    (coeff σ (loop_real h hs g)).map (crossing h s g n m).hom = (crossing h s g n m).hom :=
  (coeffHom_brIso σ (loop_real h hs g) (h.var s g) rfl n m).trans
    (congrArg Iso.hom (brIso_congr ((h.map_var s g).trans (by rw [hs])) _ _ n m))

/-- **Fourier axis.** At an imaginary parameter conjugation takes every crossing to its
inverse. -/
-- Ref: [kauffman1987]
theorem conj_crossing_imag (h : IsRealFamily L σ τ) {s : S} (hs : τ s = -s) (g : G) (n m : ℕ) :
    (coeff σ (loop_imag h hs g)).map (crossing h s g n m).hom = (crossing h s g m n).inv :=
  (coeffHom_brIso σ (loop_imag h hs g) (h.var s g) rfl n m).trans
    ((congrArg Iso.hom (brIso_congr
      ((h.map_var s g).trans ((congrArg (h.var · g) hs).trans (h.var_neg s g))) _
      (loop_inv (h.var s g) rfl) n m)).trans
      (bK_inv (h.var s g) rfl (obj _ n) (obj _ m)))

/-- **On the Fourier axis conjugation is a braided functor to the reverse braiding.** -/
noncomputable def conjReverse (h : IsRealFamily L σ τ) {s : S} (hs : τ s = -s) (g : G) :
    @Functor.Braided (TLCat R (loop L s g)) _ _ (kaufBraided (h.var s g) rfl)
      (TLCat R (loop L s g)) _ _
      (@reverseBraiding (TLCat R (loop L s g)) _ _ (kaufBraided (h.var s g) rfl))
      (coeff σ (loop_imag h hs g)) :=
  @Functor.Braided.mk _ _ _ (kaufBraided (h.var s g) rfl) _ _ _
    (@reverseBraiding (TLCat R (loop L s g)) _ _ (kaufBraided (h.var s g) rfl)) _ _
    fun X Y => (Category.id_comp _).trans
      ((conj_crossing_imag h hs g X.n Y.n).trans (Category.comp_id _).symm)

/-- **Twice.** The crossing at `-s` is the inverse of the crossing at `s`. -/
theorem crossing_neg (h : IsRealFamily L σ τ) (s : S) (g : G) (n m : ℕ) :
    (brIso (h.var (-s) g) ((loop_neg L s g).symm) n m).hom = (crossing h s g m n).inv :=
  (congrArg Iso.hom (brIso_congr (h.var_neg s g) _ (loop_inv (h.var s g) rfl) n m)).trans
    (bK_inv (h.var s g) rfl (obj _ n) (obj _ m))

/-- Conjugation commutes with the transform: `σ (L[f](s)) = L[f̄](τ s)`. -/
theorem conj_transform (h : IsRealFamily L σ τ) (s : S) (f : MonoidAlgebra R G) :
    σ (L.transform s f) = L.transform (τ s) (MonoidAlgebra.mapRingHom G σ f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single g r =>
    rw [MonoidAlgebra.mapRingHom_single, L.transform_single, L.transform_single, map_mul,
      h.exp_conj]

/-- **The categorical Wick rotation.** Let `i² = -1` and `τ i = -i`, let `ξ` be a real
parameter, and let `F` be the Fourier transform `F[f](ξ) = L[f](i ξ)`. Then conjugation

1. commutes with the Laplace transform at `ξ` and takes `F[f](ξ)` to `F[f̄](-ξ)`;
2. fixes every crossing at `ξ` and takes every crossing at `i ξ` to its inverse.

3. Rotating twice takes every crossing at `ξ` to its inverse. -/
-- Ref: [kauffman1987]
theorem categorical_wick_rotation (h : IsRealFamily L σ τ) (i : S) (hi : i * i = -1)
    (hτ : τ i = -i) {ξ : S} (hξ : τ ξ = ξ) :
    (∀ f, σ (L.transform ξ f) = L.transform ξ (MonoidAlgebra.mapRingHom G σ f)) ∧
    (∀ f, σ ((L.toFourier i hi).transform ξ f) =
      (L.toFourier i hi).transform (-ξ) (MonoidAlgebra.mapRingHom G σ f)) ∧
    (∀ g n m, (coeff σ (loop_real h hξ g)).map (crossing h ξ g n m).hom =
      (crossing h ξ g n m).hom) ∧
    (∀ g n m, (coeff σ (loop_imag h (s := i * ξ) (by rw [map_mul, hτ, hξ, neg_mul]) g)).map
      (crossing h (i * ξ) g n m).hom = (crossing h (i * ξ) g m n).inv) ∧
    (∀ g n m, (brIso (h.var (i * (i * ξ)) g)
      (by rw [← mul_assoc, hi, neg_one_mul]; exact (loop_neg L ξ g).symm) n m).hom =
        (crossing h ξ g m n).inv) := by
  have him : τ (i * ξ) = -(i * ξ) := by rw [map_mul, hτ, hξ, neg_mul]
  refine ⟨fun f => ?_, fun f => ?_, fun g n m => conj_crossing_real h hξ g n m,
    fun g n m => conj_crossing_imag h him g n m, fun g n m => ?_⟩
  · rw [conj_transform h, hξ]
  · rw [L.toFourier_transform, L.toFourier_transform, conj_transform h, him, mul_neg]
  · refine (congrArg Iso.hom (brIso_congr ?_ _ ((loop_neg L ξ g).symm) n m)).trans
      (crossing_neg h ξ g n m)
    rw [← mul_assoc, hi, neg_one_mul]

/-- The coefficient of two parallel strands in the crossing is the Kauffman variable. -/
theorem kauf_apply_id {δ : R} (A : Rˣ) : kauf δ A (RTL.TLDiagram.id 2) = A := by
  have h0 : RTL.TLDiagram.id 2 ≠ U 2 0 (by omega) := by decide
  change (A : R) * (if RTL.TLDiagram.id 2 = RTL.TLDiagram.id 2 then 1 else 0) +
    ((A⁻¹ : Rˣ) : R) * (if RTL.TLDiagram.id 2 = U 2 0 (by omega) then 1 else 0) = A
  rw [if_pos rfl, if_neg h0, mul_one, mul_zero, add_zero]

/-- The crossing of two strands is its own inverse only if `exp s g = exp (-s) g`. -/
theorem exp_eq_of_crossing_eq_inv (h : IsRealFamily L σ τ) (s : S) (g : G)
    (hc : (crossing h s g 1 1).hom = (crossing h s g 1 1).inv) :
    L.exp s g = L.exp (-s) g := by
  have h1 : (crossing h s g 1 1).hom = kauf _ (h.var s g) := kaufBraided_one_one (h.var s g) rfl
  have h2 : (crossing h s g 1 1).inv = kauf _ (h.var s g)⁻¹ :=
    (bK_inv (h.var s g) rfl (obj _ 1) (obj _ 1)).symm.trans
      (kaufBraided_one_one (h.var s g)⁻¹ (loop_inv (h.var s g) rfl))
  have h3 := congrFun (h1.symm.trans (hc.trans h2)) (RTL.TLDiagram.id 2)
  exact (kauf_apply_id _).symm.trans (h3.trans (kauf_apply_id _))

/-! ### The Gaussian integers -/

/-- The family `exp s n = e^{n s}` in the group ring of the Gaussian integers. -/
noncomputable def gaussian :
    CategoricalLaplace (AddMonoidAlgebra ℤ GaussianInt) (Multiplicative ℤ) GaussianInt where
  exp s := (AddMonoidAlgebra.of ℤ GaussianInt).comp
    (AddMonoidHom.toMultiplicative ((zmultiplesHom GaussianInt) s))

theorem gaussian_exp (s : GaussianInt) (n : Multiplicative ℤ) :
    gaussian.exp s n = AddMonoidAlgebra.single (n.toAdd • s) 1 := rfl

/-- Conjugation of the Gaussian integers. -/
def conjG : GaussianInt →+* GaussianInt := starRingEnd GaussianInt

theorem gaussian_isRealFamily : IsRealFamily gaussian
    (AddMonoidAlgebra.mapDomainRingHom ℤ (conjG : GaussianInt →+ GaussianInt)) conjG where
  exp_zero := MonoidHom.ext fun n => by
    rw [gaussian_exp, smul_zero]; rfl
  exp_add s t := MonoidHom.ext fun n => by
    rw [MonoidHom.mul_apply, gaussian_exp, gaussian_exp, gaussian_exp, smul_add,
      AddMonoidAlgebra.single_mul_single, one_mul]
  exp_conj s n := by
    rw [gaussian_exp, gaussian_exp, ← map_zsmul]
    exact AddMonoidAlgebra.mapDomain_single

/-- **The reversal has content:** in the Gaussian example the crossing at `i` is not its own
inverse. -/
theorem gaussian_crossing_ne_inv :
    (crossing gaussian_isRealFamily ⟨0, 1⟩ (Multiplicative.ofAdd 1) 1 1).hom ≠
      (crossing gaussian_isRealFamily ⟨0, 1⟩ (Multiplicative.ofAdd 1) 1 1).inv := fun hc => by
  have h := exp_eq_of_crossing_eq_inv _ _ _ hc
  rw [gaussian_exp, gaussian_exp] at h
  have h' := (AddMonoidAlgebra.single_left_inj (one_ne_zero (α := ℤ))).mp h
  exact absurd h' (by decide)

end QOU.WickRotation
