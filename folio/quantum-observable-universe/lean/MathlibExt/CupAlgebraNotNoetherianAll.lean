/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.CupAlgebraNotNoetherian
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Zhang's direction over every commutative ring

**Theorem** (`not_isNoetherianRing_of_three_le`, `not_isNoetherianRing_op_of_three_le`). Let `R` be
any nontrivial commutative ring, `n ≥ 3`, and `E : Fin n → Fin n → R` any coefficient array. Then
the cup algebra `R⟨x₁, …, xₙ⟩ / (Σ E_ij x_i x_j)` is neither left nor right Noetherian.
Consequently a left Noetherian cup algebra over a nontrivial ring has `n ≤ 2`
(`le_two_of_isNoetherianRing`).

Zhang (Proc. AMS 126 (1998), Thm. 0.2(1)) proves the field case for invertible `E`, through
exponential growth and Stephenson–Zhang. Here there is no growth argument, no invertibility, and no
field in the statement.

**Proof.** The criterion `not_isNoetherianRing_of_flag` of `MathlibExt.CupAlgebraNotNoetherian`
needs, over some domain `L` that is an `R`-algebra, an isotropic vector `α` (`αᵀEα = 0`), a vector
`β` with `βᵀEα = 0`, and two vectors `u, v` *with entries in `R`* such that `⟨v, α⟩ = 0`,
`⟨u, α⟩ ≠ 0`, `⟨v, β⟩ ≠ 0`. Take `L` the algebraic closure of the fraction field of `R ⧸ P` for a
prime `P` (`Clo P`), and work in the first three coordinates.

* Each of the six `0/1`-vectors `v = e₀, e₁, e₂, e₀+e₁, e₀+e₂, e₁+e₂` has a 2-plane `ker v`, and
  a binary quadratic form over an algebraically closed field has an isotropic vector `α` there
  (`isotropic_in_plane`). With `c = Eα`, either some `β` has `⟨β, c⟩ = 0`, `⟨v, β⟩ ≠ 0` (a flag,
  done), or `v` is a multiple of `c` (`good_or_prop`), and then `a_v = μα` solves `E a_v = v`
  with `⟨v, a_v⟩ = 0` (`flag_or_preimage`).
* If all six fail (`no_six`): `E aᵢ = eᵢ` makes `E` surjective, so injective, so
  `a_{ij} = aᵢ + aⱼ`. The conditions `⟨v, a_v⟩ = 0` then say that the matrix with columns `aᵢ` is
  alternating. A 3 × 3 alternating matrix has the kernel vector `(a₁₂, −a₀₂, a₀₁)`; applying `E`
  forces all its entries to vanish, so `e₀ = E a₀ = 0`, a contradiction.

The vectors `u, v` are `0/1`-vectors, so they have entries in every ring. The fields appear only as
the constructed object `Clo P`, never as a hypothesis. No measured value enters.
-/

namespace CupAlgebra

open Finset

section Closure

variable {R : Type*} [CommRing R] (P : Ideal R) [P.IsPrime]

/-- An algebraically closed field over `R`: the algebraic closure of the fraction field of
`R ⧸ P`. -/
def Clo : Type _ := AlgebraicClosure (FractionRing (R ⧸ P))

noncomputable instance : Field (Clo P) :=
  inferInstanceAs (Field (AlgebraicClosure (FractionRing (R ⧸ P))))

instance : IsAlgClosed (Clo P) :=
  inferInstanceAs (IsAlgClosed (AlgebraicClosure (FractionRing (R ⧸ P))))

noncomputable instance : Algebra R (Clo P) :=
  inferInstanceAs (Algebra R (AlgebraicClosure (FractionRing (R ⧸ P))))

/-- The quadratic form `w ↦ Σ F_ij w_i w_j` on `𝕃³`. -/
noncomputable def quad3 (F : Fin 3 → Fin 3 → Clo P) (w : Fin 3 → Clo P) : Clo P :=
  ∑ i, ∑ j, F i j * w i * w j

/-- Every binary quadratic form over `Clo P` has an isotropic vector in the plane of `p, q`. -/
theorem isotropic_in_plane (F : Fin 3 → Fin 3 → Clo P) (p q : Fin 3 → Clo P)
    (hp : p ≠ 0) (hq : ∀ t : Clo P, t • p + q ≠ 0) :
    ∃ s t : Clo P, s • p + t • q ≠ 0 ∧ quad3 P F (s • p + t • q) = 0 := by
  by_cases h0 : quad3 P F p = 0
  · refine ⟨1, 0, ?_, by simpa using h0⟩
    simpa using hp
  · obtain ⟨t, ht⟩ := IsAlgClosed.exists_root
      (Polynomial.C (quad3 P F p) * Polynomial.X ^ 2 +
        Polynomial.C (∑ i, ∑ j, F i j * (p i * q j + q i * p j)) * Polynomial.X +
          Polynomial.C (quad3 P F q))
      (by rw [Polynomial.degree_quadratic h0]; decide)
    simp only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_pow, Polynomial.eval_X] at ht
    refine ⟨t, 1, by simpa using hq t, ?_⟩
    simp only [quad3, Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at ht ⊢
    linear_combination ht

/-- Either some `β` is orthogonal to `c` but not to `v`, or `v` is a multiple of `c`. -/
theorem good_or_prop (c v : Fin 3 → Clo P) (hv : v ≠ 0) :
    (∃ β : Fin 3 → Clo P, ∑ i, β i * c i = 0 ∧ ∑ i, β i * v i ≠ 0) ∨
      ∃ μ : Clo P, ∀ i, v i = μ * c i := by
  by_cases hc : ∃ i, c i ≠ 0
  · obtain ⟨i, hi⟩ := hc
    by_cases hall : ∀ j, c i * v j = c j * v i
    · right
      refine ⟨v i * (c i)⁻¹, fun j => ?_⟩
      calc v j = (c i)⁻¹ * (c i * v j) := (inv_mul_cancel_left₀ hi _).symm
        _ = v i * (c i)⁻¹ * c j := by rw [hall j]; ring
    · left
      push_neg at hall
      obtain ⟨j, hj⟩ := hall
      refine ⟨fun k => c i * (if k = j then 1 else 0) - c j * (if k = i then 1 else 0), ?_, ?_⟩
      · simp only [sub_mul, mul_assoc, Finset.sum_sub_distrib, ← Finset.mul_sum, ite_mul,
          one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
        ring
      · simp only [sub_mul, mul_assoc, Finset.sum_sub_distrib, ← Finset.mul_sum, ite_mul,
          one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
        exact sub_ne_zero.mpr hj
  · push_neg at hc
    left
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
    refine ⟨fun k => if k = i then 1 else 0, by simp [hc], ?_⟩
    simpa using hi

/-- The flag condition on `Clo P`, in three coordinates, for the `0/1`-vector of `S`. -/
def IsFlag3 (F : Fin 3 → Fin 3 → Clo P) (α β : Fin 3 → Clo P) (S : Finset (Fin 3)) (i : Fin 3) :
    Prop :=
  quad3 P F α = 0 ∧ ∑ k, ∑ l, F k l * β k * α l = 0 ∧ ∑ k ∈ S, α k = 0 ∧ α i ≠ 0 ∧
    ∑ k ∈ S, β k ≠ 0

theorem sum_mem_eq (S : Finset (Fin 3)) (w : Fin 3 → Clo P) :
    ∑ k ∈ S, w k = ∑ k, w k * (if k ∈ S then 1 else 0) := by
  simp [mul_ite, Finset.sum_ite_mem]

/-- For one `0/1`-vector `v = 1_S` with `ker v ⊇ span(p, q)`: a flag, or a preimage `a` of `v`
with `⟨v, a⟩ = 0`. -/
theorem flag_or_preimage (F : Fin 3 → Fin 3 → Clo P) (S : Finset (Fin 3)) (hS : S.Nonempty)
    (p q : Fin 3 → Clo P) (hp : p ≠ 0) (hq : ∀ t : Clo P, t • p + q ≠ 0)
    (hpS : ∑ k ∈ S, p k = 0) (hqS : ∑ k ∈ S, q k = 0) :
    (∃ α β i, IsFlag3 P F α β S i) ∨
      ∃ a : Fin 3 → Clo P, (∀ r, ∑ s, F r s * a s = if r ∈ S then 1 else 0) ∧
        ∑ k ∈ S, a k = 0 := by
  obtain ⟨s, t, hne, hiso⟩ := isotropic_in_plane P F p q hp hq
  set α := s • p + t • q with hαdef
  have hαS : ∑ k ∈ S, α k = 0 := by
    simp only [hαdef, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum, hpS, hqS, mul_zero, add_zero]
  set c : Fin 3 → Clo P := fun r => ∑ l, F r l * α l with hc
  have hv : (fun r : Fin 3 => if r ∈ S then (1 : Clo P) else 0) ≠ 0 := by
    obtain ⟨k, hk⟩ := hS
    intro h
    have := congrFun h k
    simp [hk] at this
  rcases good_or_prop P c _ hv with ⟨β, hβc, hβv⟩ | ⟨μ, hμ⟩
  · left
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    refine ⟨α, β, i, hiso, ?_, hαS, hi, ?_⟩
    · rw [← hβc]
      refine Finset.sum_congr rfl fun k _ => ?_
      simp only [hc, Finset.mul_sum]
      exact Finset.sum_congr rfl fun l _ => by ring
    · rw [sum_mem_eq]; exact hβv
  · right
    refine ⟨μ • α, fun r => ?_, ?_⟩
    · rw [hμ r]
      simp only [hc, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun l _ => by ring
    · simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hαS, mul_zero]

/-- **The six preimages cannot all exist.** -/
theorem no_six (F : Fin 3 → Fin 3 → Clo P) (a0 a1 a2 a01 a02 a12 : Fin 3 → Clo P)
    (h0 : ∀ r, ∑ s, F r s * a0 s = if r ∈ ({0} : Finset (Fin 3)) then 1 else 0)
    (h1 : ∀ r, ∑ s, F r s * a1 s = if r ∈ ({1} : Finset (Fin 3)) then 1 else 0)
    (h2 : ∀ r, ∑ s, F r s * a2 s = if r ∈ ({2} : Finset (Fin 3)) then 1 else 0)
    (h01 : ∀ r, ∑ s, F r s * a01 s = if r ∈ ({0, 1} : Finset (Fin 3)) then 1 else 0)
    (h02 : ∀ r, ∑ s, F r s * a02 s = if r ∈ ({0, 2} : Finset (Fin 3)) then 1 else 0)
    (h12 : ∀ r, ∑ s, F r s * a12 s = if r ∈ ({1, 2} : Finset (Fin 3)) then 1 else 0)
    (z0 : ∑ k ∈ ({0} : Finset (Fin 3)), a0 k = 0) (z1 : ∑ k ∈ ({1} : Finset (Fin 3)), a1 k = 0)
    (z2 : ∑ k ∈ ({2} : Finset (Fin 3)), a2 k = 0)
    (z01 : ∑ k ∈ ({0, 1} : Finset (Fin 3)), a01 k = 0)
    (z02 : ∑ k ∈ ({0, 2} : Finset (Fin 3)), a02 k = 0)
    (z12 : ∑ k ∈ ({1, 2} : Finset (Fin 3)), a12 k = 0) : False := by
  -- the linear map `w ↦ F w`
  let f : (Fin 3 → Clo P) →ₗ[Clo P] (Fin 3 → Clo P) :=
    { toFun := fun w r => ∑ s, F r s * w s
      map_add' := fun w w' => by
        funext r; simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
      map_smul' := fun c w => by
        funext r
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring }
  have hf : ∀ w r, f w r = ∑ s, F r s * w s := fun _ _ => rfl
  have surj : Function.Surjective f := by
    intro w
    refine ⟨w 0 • a0 + w 1 • a1 + w 2 • a2, funext fun r => ?_⟩
    have e0 := h0 r; have e1 := h1 r; have e2 := h2 r
    rw [hf]
    simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at e0 e1 e2 ⊢
    fin_cases r <;> simp at e0 e1 e2 ⊢ <;>
      linear_combination w 0 * e0 + w 1 * e1 + w 2 * e2
  have inj : Function.Injective f := LinearMap.injective_iff_surjective.mpr surj
  have hpair : ∀ (x y xy : Fin 3 → Clo P),
      (∀ r, f xy r = f x r + f y r) → xy = x + y := fun x y xy h => by
    apply inj
    funext r
    rw [h r, map_add, Pi.add_apply]
  have e01 : a01 = a0 + a1 := hpair _ _ _ fun r => by
    rw [hf, hf, hf, h0, h1, h01]; fin_cases r <;> simp
  have e02 : a02 = a0 + a2 := hpair _ _ _ fun r => by
    rw [hf, hf, hf, h0, h2, h02]; fin_cases r <;> simp
  have e12 : a12 = a1 + a2 := hpair _ _ _ fun r => by
    rw [hf, hf, hf, h1, h2, h12]; fin_cases r <;> simp
  subst e01 e02 e12
  have y0 : a0 0 = 0 := by simpa using z0
  have y1 : a1 1 = 0 := by simpa using z1
  have y2 : a2 2 = 0 := by simpa using z2
  have y01 : a0 1 + a1 0 = 0 := by
    rw [Finset.sum_pair (by decide)] at z01
    simp only [Pi.add_apply] at z01
    linear_combination z01 - y0 - y1
  have y02 : a0 2 + a2 0 = 0 := by
    rw [Finset.sum_pair (by decide)] at z02
    simp only [Pi.add_apply] at z02
    linear_combination z02 - y0 - y2
  have y12 : a1 2 + a2 1 = 0 := by
    rw [Finset.sum_pair (by decide)] at z12
    simp only [Pi.add_apply] at z12
    linear_combination z12 - y1 - y2
  -- the alternating matrix with columns `a₀, a₁, a₂` kills `w = (a₂ 1, −a₂ 0, a₁ 0)`
  have w0 : a2 1 * a0 0 - a2 0 * a1 0 + a1 0 * a2 0 = 0 := by
    linear_combination a2 1 * y0
  have w1 : a2 1 * a0 1 - a2 0 * a1 1 + a1 0 * a2 1 = 0 := by
    linear_combination a2 1 * y01 - a2 0 * y1
  have w2 : a2 1 * a0 2 - a2 0 * a1 2 + a1 0 * a2 2 = 0 := by
    linear_combination -(a2 0) * y12 + a2 1 * y02 + a1 0 * y2
  have ex : ∀ (a : Fin 3 → Clo P) (r : Fin 3) (b : Clo P),
      (∑ s, F r s * a s = b) → F r 0 * a 0 + F r 1 * a 1 + F r 2 * a 2 = b := by
    intro a r b h; rwa [Fin.sum_univ_three] at h
  have k0 := ex _ _ _ ((h0 0).trans (if_pos (by decide)))
  have k1 := ex _ _ _ ((h1 0).trans (if_neg (by decide)))
  have k2 := ex _ _ _ ((h2 0).trans (if_neg (by decide)))
  have l0 := ex _ _ _ ((h0 1).trans (if_neg (by decide)))
  have l1 := ex _ _ _ ((h1 1).trans (if_pos (by decide)))
  have l2 := ex _ _ _ ((h2 1).trans (if_neg (by decide)))
  have m0 := ex _ _ _ ((h0 2).trans (if_neg (by decide)))
  have m1 := ex _ _ _ ((h1 2).trans (if_neg (by decide)))
  have m2 := ex _ _ _ ((h2 2).trans (if_pos (by decide)))
  -- applying `F` to `w` gives `(a₂ 1, a₂ 0, a₁ 0)` up to sign, so all three vanish
  have hx : a1 0 = 0 := by
    linear_combination (-(a2 1)) * m0 + a2 0 * m1 - a1 0 * m2 + F 2 0 * w0 + F 2 1 * w1 +
      F 2 2 * w2
  have hy : a2 0 = 0 := by
    linear_combination a2 1 * l0 - a2 0 * l1 + a1 0 * l2 - F 1 0 * w0 - F 1 1 * w1 -
      F 1 2 * w2
  have hz : a2 1 = 0 := by
    linear_combination (-(a2 1)) * k0 + a2 0 * k1 - a1 0 * k2 + F 0 0 * w0 + F 0 1 * w1 +
      F 0 2 * w2
  -- then `a₀ = 0`, but `F a₀ = e₀`
  have : (1 : Clo P) = 0 := by
    linear_combination -k0 + F 0 0 * y0 + F 0 1 * y01 + F 0 2 * y02 - F 0 1 * hx - F 0 2 * hy
  exact one_ne_zero this

/-- **A flag exists in three coordinates**, for every `F` over `Clo P`. -/
theorem flag3 (F : Fin 3 → Fin 3 → Clo P) : ∃ α β S i, IsFlag3 P F α β S i := by
  have hp : ∀ (p : Fin 3 → Clo P) (j : Fin 3), p j = 1 → p ≠ 0 :=
    fun p j h h0 => one_ne_zero (h.symm.trans (congrFun h0 j))
  have hq : ∀ (p q : Fin 3 → Clo P) (k : Fin 3), p k = 0 → q k = 1 →
      ∀ t : Clo P, t • p + q ≠ 0 := fun p q k hpk hqk t h => by
    have := congrFun h k
    simp [hpk, hqk] at this
  rcases flag_or_preimage P F {0} (by simp) ![0, 1, 0] ![0, 0, 1] (hp _ 1 (by simp))
    (hq _ _ 2 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a0, h0, z0⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  rcases flag_or_preimage P F {1} (by simp) ![1, 0, 0] ![0, 0, 1] (hp _ 0 (by simp))
    (hq _ _ 2 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a1, h1, z1⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  rcases flag_or_preimage P F {2} (by simp) ![1, 0, 0] ![0, 1, 0] (hp _ 0 (by simp))
    (hq _ _ 1 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a2, h2, z2⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  rcases flag_or_preimage P F {0, 1} (by simp) ![1, -1, 0] ![0, 0, 1] (hp _ 0 (by simp))
    (hq _ _ 2 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a01, h01, z01⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  rcases flag_or_preimage P F {0, 2} (by simp) ![1, 0, -1] ![0, 1, 0] (hp _ 0 (by simp))
    (hq _ _ 1 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a02, h02, z02⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  rcases flag_or_preimage P F {1, 2} (by simp) ![0, 1, -1] ![1, 0, 0] (hp _ 1 (by simp))
    (hq _ _ 0 (by simp) (by simp)) (by simp) (by simp) with h | ⟨a12, h12, z12⟩
  · obtain ⟨α, β, i, h⟩ := h; exact ⟨α, β, _, i, h⟩
  exact (no_six P F a0 a1 a2 a01 a02 a12 h0 h1 h2 h01 h02 h12 z0 z1 z2 z01 z02 z12).elim

end Closure

section Main

variable {R : Type*} [CommRing R]

/-- Extend a vector on the first three coordinates by zero. -/
def pad {A : Type*} [Zero A] {m : ℕ} (w : Fin 3 → A) : Fin (3 + m) → A :=
  Fin.addCases w fun _ => 0

@[simp] theorem pad_left {A : Type*} [Zero A] {m : ℕ} (w : Fin 3 → A) (i : Fin 3) :
    pad (m := m) w (Fin.castAdd m i) = w i := Fin.addCases_left _

@[simp] theorem pad_right {A : Type*} [Zero A] {m : ℕ} (w : Fin 3 → A) (i : Fin m) :
    pad (m := m) w (Fin.natAdd 3 i) = 0 := Fin.addCases_right _

/-- The three-coordinate corner of a base-changed array. -/
noncomputable def corner {m : ℕ} (P : Ideal R) [P.IsPrime] (E : Fin (3 + m) → Fin (3 + m) → R) :
    Fin 3 → Fin 3 → Clo P :=
  fun i j => algebraMap R (Clo P) (E (Fin.castAdd m i) (Fin.castAdd m j))

/-- The `0/1`-vector of `S ⊆ Fin 3`, with entries in `R`. -/
def ind (S : Finset (Fin 3)) : Fin 3 → R := fun k => if k ∈ S then 1 else 0

theorem sum_pad_quad {m : ℕ} (P : Ideal R) [P.IsPrime] (E : Fin (3 + m) → Fin (3 + m) → R)
    (α β : Fin 3 → Clo P) :
    ∑ i, ∑ j, baseChange E i j * pad (m := m) β i * pad (m := m) α j =
      ∑ k, ∑ l, corner P E k l * β k * α l := by
  simp [Fin.sum_univ_add, baseChange, corner]

theorem sum_pad_lin {m : ℕ} (P : Ideal R) [P.IsPrime] (w : Fin 3 → R) (α : Fin 3 → Clo P) :
    ∑ i, algebraMap R (Clo P) (pad (m := m) w i) * pad (m := m) α i =
      ∑ k, algebraMap R (Clo P) (w k) * α k := by
  simp [Fin.sum_univ_add]

theorem sum_ind (P : Ideal R) [P.IsPrime] (S : Finset (Fin 3)) (α : Fin 3 → Clo P) :
    ∑ k, algebraMap R (Clo P) (ind S k) * α k = ∑ k ∈ S, α k := by
  simp [ind, apply_ite (algebraMap R (Clo P)), ite_mul, Finset.sum_ite_mem]

theorem sum_single (P : Ideal R) [P.IsPrime] (i : Fin 3) (α : Fin 3 → Clo P) :
    ∑ k, algebraMap R (Clo P) (if k = i then 1 else 0) * α k = α i := by
  simp [apply_ite (algebraMap R (Clo P)), ite_mul]

variable [Nontrivial R]

/-- **Zhang's direction over any ring.** For every nontrivial commutative ring `R`, every
`n ≥ 3` and every `E`, the cup algebra is not left Noetherian. -/
theorem not_isNoetherianRing_of_three_le {n : ℕ} (hn : 3 ≤ n) (E : Fin n → Fin n → R) :
    ¬ IsNoetherianRing (CupAlg E) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨P, hP⟩ := Ideal.exists_maximal R
  haveI := hP.isPrime
  obtain ⟨α, β, S, i, hα, hβ, hS, hi, hβS⟩ := flag3 P (corner P E)
  refine not_isNoetherianRing_of_flag (L := Clo P) (pad α) (pad β)
    (pad fun k => if k = i then 1 else 0) (pad (ind S)) ?_ ?_ ?_ ?_ ?_
  · rw [sum_pad_quad]; exact hα
  · rw [sum_pad_quad]; exact hβ
  · rw [sum_pad_lin, sum_ind]; exact hS
  · rw [sum_pad_lin, sum_single]; exact hi
  · rw [sum_pad_lin, sum_ind]; exact hβS

/-- **Zhang's direction over any ring, right-hand version**: the cup algebra is not right
Noetherian either. -/
theorem not_isNoetherianRing_op_of_three_le {n : ℕ} (hn : 3 ≤ n) (E : Fin n → Fin n → R) :
    ¬ IsNoetherianRing (CupAlg E)ᵐᵒᵖ := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨P, hP⟩ := Ideal.exists_maximal R
  haveI := hP.isPrime
  obtain ⟨α, β, S, i, hα, hβ, hS, hi, hβS⟩ := flag3 P fun k l => corner P E l k
  refine not_isNoetherianRing_op_of_flag (L := Clo P) (pad α) (pad β)
    (pad fun k => if k = i then 1 else 0) (pad (ind S)) ?_ ?_ ?_ ?_ ?_
  · rw [sum_pad_quad, ← hα, quad3, Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  · rw [sum_pad_quad, ← hβ, Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  · rw [sum_pad_lin, sum_ind]; exact hS
  · rw [sum_pad_lin, sum_single]; exact hi
  · rw [sum_pad_lin, sum_ind]; exact hβS

/-- A left Noetherian cup algebra over a nontrivial commutative ring has at most two
generators. -/
theorem le_two_of_isNoetherianRing {n : ℕ} (E : Fin n → Fin n → R)
    (h : IsNoetherianRing (CupAlg E)) : n ≤ 2 := by
  by_contra hn
  exact not_isNoetherianRing_of_three_le (by omega) E h

end Main


end CupAlgebra
