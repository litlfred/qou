import MathlibExt.TwistedTorsion.BaseChange

/-!
# The torsion of a mapping torus, and change of rings

Let `φ` be an endomorphism of a free group on `x_0, …, x_{n-1}`, given by the words `φ i`. Let `x i`, `y i` and `t` be
endomorphisms of a module `A` over a commutative ring `R`: the images of `x_i`, of its inverse and of the stable letter.
The torsion of the mapping torus has the numerator `det (t δ_ij - ∂φ(x_i)/∂x_j)` and the denominator `det (t - 1)`.
No basis of `A` is used in the definitions.

* `fox_formula`: the fundamental formula `w - 1 = ∑ (∂w/∂x_j) (x_j - 1)`, for any ring.
* `torsionMap_coboundary`: the map of the numerator takes the coboundary of `a` to the coboundary of `(t - 1) a`, so
  numerator and denominator belong to one complex.
* `torsionNum_along`, `torsionDen_along`: both determinants are natural in the ring.
-/

set_option autoImplicit false

namespace TwistedTorsion.MappingTorus

open Finset

section Fox

variable {E ι : Type*} [Ring E] [DecidableEq ι]

/-- The value of a word; the letter `(i, true)` is `x_i` and `(i, false)` its inverse. -/
def ev (x y : ι → E) : List (ι × Bool) → E
  | [] => 1
  | (i, e) :: w => (if e then x i else y i) * ev x y w

/-- The Fox derivative by the generator `j`, evaluated. -/
def fox (x y : ι → E) (j : ι) : List (ι × Bool) → E
  | [] => 0
  | (i, true) :: w => (if i = j then 1 else 0) + x i * fox x y j w
  | (i, false) :: w => (if i = j then -y i else 0) + y i * fox x y j w

/-- **The fundamental formula**: `∑ (∂w/∂x_j) (x_j - 1) = w - 1`. -/
theorem fox_formula [Fintype ι] (x y : ι → E) (h : ∀ i, y i * x i = 1) (w : List (ι × Bool)) :
    ∑ j, fox x y j w * (x j - 1) = ev x y w - 1 := by
  induction w with
  | nil => simp [fox, ev]
  | cons g w ih =>
    obtain ⟨i, _ | _⟩ := g
    · simp only [fox, ev, add_mul, sum_add_distrib, mul_assoc, ← mul_sum, ih]
      simp [ite_mul, mul_sub, h]
      abel
    · simp only [fox, ev, add_mul, sum_add_distrib, mul_assoc, ← mul_sum, ih]
      simp [ite_mul, mul_sub]

end Fox

section Torsion

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {n : ℕ}

/-- The map `z ↦ (t z_i - ∑_j (∂φ(x_i)/∂x_j) z_j)_i`. -/
def torsionMap (φ : Fin n → List (Fin n × Bool)) (x y : Fin n → Module.End R A) (t : Module.End R A) :
    Module.End R (Fin n → A) :=
  LinearMap.pi fun i => t ∘ₗ LinearMap.proj i - ∑ j, fox x y j (φ i) ∘ₗ LinearMap.proj j

theorem torsionMap_apply (φ : Fin n → List (Fin n × Bool)) (x y : Fin n → Module.End R A) (t : Module.End R A)
    (z : Fin n → A) (i : Fin n) : torsionMap φ x y t z i = t (z i) - ∑ j, fox x y j (φ i) (z j) := by
  simp [torsionMap]

/-- **One complex.** If `t x_i = φ(x_i) t`, the map of the numerator takes the coboundary `((x_i - 1) a)_i` to
`((φ(x_i) - 1) (t - 1) a)_i`. -/
theorem torsionMap_coboundary (φ : Fin n → List (Fin n × Bool)) (x y : Fin n → Module.End R A) (t : Module.End R A)
    (h : ∀ i, y i * x i = 1) (ht : ∀ i, t * x i = ev x y (φ i) * t) (a : A) (i : Fin n) :
    torsionMap φ x y t (fun j => (x j - 1) a) i = (ev x y (φ i) - 1) ((t - 1) a) := by
  have h1 := LinearMap.congr_fun (fox_formula x y h (φ i)) a
  simp only [LinearMap.sum_apply, Module.End.mul_apply] at h1
  rw [torsionMap_apply, h1]
  have h2 := LinearMap.congr_fun (ht i) a
  simp only [Module.End.mul_apply] at h2
  simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub, h2]

/-- The numerator of the torsion. -/
noncomputable def torsionNum (φ : Fin n → List (Fin n × Bool)) (x y : Fin n → Module.End R A) (t : Module.End R A) :
    R := LinearMap.det (torsionMap φ x y t)

/-- The denominator of the torsion. -/
noncomputable def torsionDen (t : Module.End R A) : R := LinearMap.det (t - 1)

variable {S A' : Type*} [CommRing S] [AddCommGroup A'] [Module S A'] {f : R →+* S} {j : A →ₛₗ[f] A'}

/-- If the generators agree along `j`, so do the Fox derivatives. -/
theorem fox_along {x y : Fin n → Module.End R A} {x' y' : Fin n → Module.End S A'} (hx : ∀ i a, x' i (j a) = j (x i a))
    (hy : ∀ i a, y' i (j a) = j (y i a)) (k : Fin n) (w : List (Fin n × Bool)) (a : A) :
    fox x' y' k w (j a) = j (fox x y k w a) := by
  induction w with
  | nil => simp [fox]
  | cons g w ih =>
    obtain ⟨i, _ | _⟩ := g <;> by_cases h : i = k <;>
      simp [fox, h, ih, hx, hy]

variable {κ : Type*} [Fintype κ] (b : Module.Basis κ R A) (b' : Module.Basis κ S A')

/-- **The numerator is natural in the ring.** -/
theorem torsionNum_along (hj : ∀ i, j (b i) = b' i) (φ : Fin n → List (Fin n × Bool)) {x y : Fin n → Module.End R A}
    {x' y' : Fin n → Module.End S A'} {t : Module.End R A} {t' : Module.End S A'}
    (hx : ∀ i a, x' i (j a) = j (x i a)) (hy : ∀ i a, y' i (j a) = j (y i a)) (ht : ∀ a, t' (j a) = j (t a)) :
    torsionNum φ x' y' t' = f (torsionNum φ x y t) :=
  det_along (j := tuples j n) (Pi.basis fun _ => b) (Pi.basis fun _ => b') (tuples_basis b b' hj _) fun z =>
    funext fun i => by
      show torsionMap φ x' y' t' (fun k => j (z k)) i = j (torsionMap φ x y t z i)
      rw [torsionMap_apply, torsionMap_apply, map_sub, map_sum, ht]
      exact congrArg _ (sum_congr rfl fun k _ => fox_along hx hy k _ _)

/-- **The denominator is natural in the ring.** -/
theorem torsionDen_along (hj : ∀ i, j (b i) = b' i) {t : Module.End R A} {t' : Module.End S A'}
    (ht : ∀ a, t' (j a) = j (t a)) : torsionDen t' = f (torsionDen t) :=
  det_along b b' hj fun a => by simp [ht]

end Torsion

end TwistedTorsion.MappingTorus
