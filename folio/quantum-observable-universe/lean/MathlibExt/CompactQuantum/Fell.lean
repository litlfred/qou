import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Star.Subalgebra
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Fell absorption for a Haar functional, on coefficients

Let `A` be a bialgebra over a commutative ring `R` and `h : A → R` a left invariant functional:
`(h ⊗ id) Δ(x) = h(x) 1`. Let `u`, `v` be matrices over `A` with `Δ(v_{ij}) = Σ_k v_{ik} ⊗ v_{kj}`, and
let `s`, `t` be matrices with `Δ(s_{ij}) = Σ_k s_{ik} ⊗ s_{kj}`, `Σ_j u_{kj} s_{lj} = δ_{kl}` and
`Σ_j v_{kj} t_{lj} = δ_{kl}`. For a unitary corepresentation `u`, `s_{ij}` is `u_{ij}*`.

`haar_absorb`: for every functional `φ` on `A` and every `b`,

  `(h(s_{ik} · v_{i'k'}) ⊗ φ)(Δ b) = Σ_{j,j'} h(s_{ij} b v_{i'j'}) φ(u_{kj} t_{k'j'})`.

The left side is a coefficient of `(λ ⊗ π)Δ(b)`, for the regular representation `λ` and a representation
`π`. The right side is a coefficient of `λ(b) ⊗ 1`. So the identity says that `λ ⊗ π` is a multiple of
`λ`.

`haar_absorb_sum`: the same for `h(x* · x)`, where `x` is any combination of coefficients of unitary
corepresentations and `A` is a star ring. The right side is then a Gram sum
`Σ_{p,p'} h(z_p* b z_{p'}) φ(y_p* y_{p'})`, with `z` and `y` not depending on `b` or `φ`.

`counit_star`: the counit commutes with the star when it does so on generators.

-- Ref: [banica1998-quantum-subfactors] Section 6; Fell, Weak containment and induced representations.
-/

set_option autoImplicit false

open Finset TensorProduct Coalgebra

namespace MathlibExt.CompactQuantum

variable {R A : Type*} [CommRing R] [Ring A] [Bialgebra R A]
variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- `φ(a · b)` as a functional. -/
def sandwich (φ : A →ₗ[R] R) (a b : A) : A →ₗ[R] R :=
  φ ∘ₗ LinearMap.mulLeft R a ∘ₗ LinearMap.mulRight R b

theorem sandwich_apply (φ : A →ₗ[R] R) (a b x : A) : sandwich φ a b x = φ (a * (x * b)) := rfl

/-- `f ⊗ g` as a functional on `A ⊗ A`. -/
noncomputable def pair (f g : A →ₗ[R] R) : A ⊗[R] A →ₗ[R] R :=
  (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map f g

@[simp] theorem pair_tmul (f g : A →ₗ[R] R) (x y : A) : pair f g (x ⊗ₜ y) = f x * g y := by
  simp [pair]

variable (h φ : A →ₗ[R] R) {u s : ι → ι → A} {v t : κ → κ → A}

theorem tensor_absorb (hs : ∀ i j, comul (R := R) (s i j) = ∑ k, s i k ⊗ₜ[R] s k j)
    (hv : ∀ i j, comul (R := R) (v i j) = ∑ k, v i k ⊗ₜ[R] v k j)
    (hu : ∀ k l, ∑ j, u k j * s l j = if k = l then 1 else 0)
    (ht : ∀ k l, ∑ j, v k j * t l j = if k = l then 1 else 0)
    (T : A ⊗[R] A) (i k : ι) (i' k' : κ) :
    ∑ j, ∑ j', pair h (sandwich φ (u k j) (t k' j'))
        (comul (R := R) (s i j) * T * comul (R := R) (v i' j'))
      = pair (sandwich h (s i k) (v i' k')) φ T := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | add x y hx hy => simp only [mul_add, add_mul, map_add, sum_add_distrib, hx, hy]
  | tmul p q =>
    have h1 : ∀ j j', pair h (sandwich φ (u k j) (t k' j'))
        (comul (R := R) (s i j) * p ⊗ₜ[R] q * comul (R := R) (v i' j'))
        = ∑ l, ∑ l', h (s i l * (p * v i' l')) * φ (u k j * s l j * q * (v l' j' * t k' j')) := by
      intro j j'
      rw [hs, hv, sum_mul, sum_mul, map_sum]
      refine sum_congr rfl fun l _ => ?_
      rw [mul_sum, map_sum]
      refine sum_congr rfl fun l' _ => ?_
      rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, pair_tmul,
        sandwich_apply]
      simp only [mul_assoc]
    simp only [h1]
    have h2 : ∀ l l', ∑ j, ∑ j', φ (u k j * s l j * q * (v l' j' * t k' j'))
        = if k = l ∧ l' = k' then φ q else 0 := by
      intro l l'
      have : ∑ j, ∑ j', φ (u k j * s l j * q * (v l' j' * t k' j'))
          = φ ((∑ j, u k j * s l j) * q * ∑ j', v l' j' * t k' j') := by
        simp only [sum_mul, mul_sum, map_sum]
        exact sum_comm
      rw [this, hu, ht]
      by_cases h1 : k = l <;> by_cases h2 : l' = k' <;> simp [h1, h2]
    calc _ = ∑ l, ∑ l', h (s i l * (p * v i' l')) *
          ∑ j, ∑ j', φ (u k j * s l j * q * (v l' j' * t k' j')) := by
            simp only [mul_sum]
            rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
            refine sum_congr rfl fun l _ => ?_
            rw [sum_congr rfl fun j _ => sum_comm, sum_comm]
      _ = _ := by
            simp only [h2]
            rw [sum_eq_single k, sum_eq_single k']
            · simp [sandwich_apply]
            · intro l' _ hl'; simp [hl']
            · simp
            · intro l _ hl; simp [Ne.symm hl]
            · simp

/-- **Fell absorption**, on coefficients. -/
theorem haar_absorb (hh : ∀ x, TensorProduct.lid R A (h.rTensor A (comul x)) = h x • (1 : A))
    (hs : ∀ i j, comul (R := R) (s i j) = ∑ k, s i k ⊗ₜ[R] s k j)
    (hv : ∀ i j, comul (R := R) (v i j) = ∑ k, v i k ⊗ₜ[R] v k j)
    (hu : ∀ k l, ∑ j, u k j * s l j = if k = l then 1 else 0)
    (ht : ∀ k l, ∑ j, v k j * t l j = if k = l then 1 else 0)
    (b : A) (i k : ι) (i' k' : κ) :
    pair (sandwich h (s i k) (v i' k')) φ (comul b)
      = ∑ j, ∑ j', h (s i j * b * v i' j') * φ (u k j * t k' j') := by
  rw [← tensor_absorb h φ hs hv hu ht (comul b) i k i' k']
  refine sum_congr rfl fun j _ => sum_congr rfl fun j' _ => ?_
  rw [← Bialgebra.comul_mul, ← Bialgebra.comul_mul]
  have e : ∀ (g : A →ₗ[R] R) (T : A ⊗[R] A),
      pair h g T = g (TensorProduct.lid R A (h.rTensor A T)) := by
    intro g T
    induction T using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp
  rw [e, hh, map_smul, sandwich_apply, one_mul, smul_eq_mul]

variable [StarRing R] [StarRing A] [StarModule R A]

/-- **Fell absorption for a vector** `x = Σ_l c_l m^l_{a_l b_l}`: the functional `(h(x* · x) ⊗ φ) Δ` is a
Gram sum. -/
theorem haar_absorb_sum (hh : ∀ x, TensorProduct.lid R A (h.rTensor A (comul x)) = h x • (1 : A))
    {L : Type*} (S : Finset L) {J : L → Type*} [∀ l, Fintype (J l)] [∀ l, DecidableEq (J l)]
    (m : ∀ l, J l → J l → A) (hm : ∀ l i j, comul (R := R) (m l i j) = ∑ k, m l i k ⊗ₜ[R] m l k j)
    (hs : ∀ l i j, comul (R := R) (star (m l i j)) = ∑ k, star (m l i k) ⊗ₜ[R] star (m l k j))
    (hu : ∀ l i k, ∑ j, m l i j * star (m l k j) = if i = k then 1 else 0)
    (a b : ∀ l, J l) (c : L → R) (t : A) :
    pair (sandwich h (star (∑ l ∈ S, c l • m l (a l) (b l))) (∑ l ∈ S, c l • m l (a l) (b l))) φ
        (comul t) =
      ∑ p ∈ S.sigma fun _ => univ, ∑ p' ∈ S.sigma fun _ => univ,
        h (star (c p.1 • m p.1 (a p.1) p.2) * t * (c p'.1 • m p'.1 (a p'.1) p'.2)) *
          φ (star (star (m p.1 (b p.1) p.2)) * star (m p'.1 (b p'.1) p'.2)) := by
  have h2 : ∀ T : A ⊗[R] A,
      pair (sandwich h (star (∑ l ∈ S, c l • m l (a l) (b l))) (∑ l ∈ S, c l • m l (a l) (b l))) φ T
        = ∑ l ∈ S, ∑ l' ∈ S, star (c l) * c l' *
          pair (sandwich h (star (m l (a l) (b l))) (m l' (a l') (b l'))) φ T := by
    intro T
    induction T using TensorProduct.induction_on with
    | zero => simp
    | add T T' h h' => simp only [map_add, h, h', mul_add, sum_add_distrib]
    | tmul p q =>
      simp only [pair_tmul, sandwich_apply, star_sum, sum_mul, mul_sum, map_sum, star_smul,
        smul_mul_assoc, mul_smul_comm, map_smul, smul_eq_mul]
      rw [sum_comm]
      refine sum_congr rfl fun l _ => sum_congr rfl fun l' _ => ?_
      ring
  rw [h2, sum_sigma]
  refine sum_congr rfl fun l _ => ?_
  simp only [sum_sigma]
  rw [sum_comm]
  refine sum_congr rfl fun l' _ => ?_
  rw [haar_absorb h φ hh (hs l) (hm l') (hu l) (hu l'), mul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j' _ => ?_
  simp only [star_smul, smul_mul_assoc, mul_smul_comm, map_smul, smul_eq_mul, star_star]
  ring

/-- The counit is a *-homomorphism when it is one on a set of generators. -/
theorem counit_star {X : Set A} (hX : StarAlgebra.adjoin R X = ⊤)
    (h : ∀ x ∈ X, counit (R := R) (star x) = star (counit (R := R) x)) (a : A) :
    counit (R := R) (star a) = star (counit (R := R) a) := by
  have ha : a ∈ Algebra.adjoin R (X ∪ star X) := by
    have : a ∈ StarAlgebra.adjoin R X := by rw [hX]; exact StarSubalgebra.mem_top
    exact this
  induction ha using Algebra.adjoin_induction with
  | mem x hx =>
    rcases hx with hx | hx
    · exact h x hx
    · have := h _ hx
      rw [star_star] at this
      rw [this, star_star]
  | algebraMap c =>
    rw [Algebra.algebraMap_eq_smul_one, star_smul, star_one]
    simp
  | add x y _ _ hx hy => rw [star_add, map_add, map_add, hx, hy, star_add]
  | mul x y _ _ hx hy =>
    rw [star_mul, Bialgebra.counit_mul, Bialgebra.counit_mul, hx, hy, star_mul]

end MathlibExt.CompactQuantum
