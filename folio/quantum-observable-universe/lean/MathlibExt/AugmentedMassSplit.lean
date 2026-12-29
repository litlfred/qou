import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Data.Finsupp.Weight
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Trace.Basic
import Mathlib.Tactic.Abel

/-!
# How a linear form and a trace split over an augmented algebra

`B` is an algebra over a commutative ring `A` with a retraction `r : B →ₐ[A] A`. The kernel of `r` is the
new part of `B`. A cycle `x : B` is the sum of its lifted part `r x` and of `x - r x`, which lies in the
kernel.

* `form_split`: an additive form `J` with a density `u` splits along any finite decomposition of the new
  part, `J (u x) = J (u · r x) + ∑ i, J (u · c i x)`. This is an identity of values, with no norm.
* `form_lift_eq_iff`: the first summand is the value of a form `J₀` with density `u₀` on `A` exactly when the
  two forms agree on the lifts.
* `exists_ker_form_ne_zero`: if `ker r ≠ 0`, `J` is nondegenerate and `u` is a unit, then some cycle in the
  kernel has `J (u x) ≠ 0`.
* `repr_mul_self`: let `B` be free over `A` on a basis with degrees, on which the kernel raises the degree.
  Then the diagonal coefficient of left multiplication by `x` at every basis element is `r x`. So a trace of
  left multiplication, taken over any finite set of basis elements, only sees `r x`, and it is zero on the
  kernel. `A` can have any rank over the ground ring.
* `mass_split`: these statements together. If the form does not vanish on the kernel, its value is not a
  function of the diagonal coefficients, while the traces themselves split exactly, also after absolute
  values.
* `raises_of_sq_zero`: a level cut at first order satisfies the degree hypothesis.
* `mvPolynomial_raises`: the polynomial algebra, which is the symmetric algebra of a free module, satisfies
  the degree hypothesis with its monomials.

Everything is over commutative rings. An order enters only in the statement on absolute values.
-/

set_option autoImplicit false

namespace MathlibExt.AugmentedMassSplit

open Finset

universe v w

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] (r : B →ₐ[A] A)

theorem sub_mem_ker (x : B) : x - algebraMap A B (r x) ∈ RingHom.ker r := by
  rw [RingHom.mem_ker, map_sub, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self]

/-- The value of an additive form splits along a decomposition of the new part of the cycle. -/
theorem form_split {R ι : Type*} [AddCommGroup R] [Fintype ι] (J : B →+ R) (u x : B) (c : ι → B)
    (hc : ∑ i, c i = x - algebraMap A B (r x)) :
    J (u * x) = J (u * algebraMap A B (r x)) + ∑ i, J (u * c i) := by
  rw [← map_sum, ← mul_sum, hc, ← map_add, ← mul_add, add_sub_cancel]

/-- The lifted part has the value of the form below for every cycle exactly when the two forms agree on
the lifts. -/
theorem form_lift_eq_iff {R : Type*} [AddCommGroup R] (J : B →+ R) (J₀ : A →+ R) (u : B) (u₀ : A) :
    (∀ x, J (u * algebraMap A B (r x)) = J₀ (u₀ * r x)) ↔
      ∀ a, J (u * algebraMap A B a) = J₀ (u₀ * a) :=
  ⟨fun h a => by simpa using h (algebraMap A B a), fun h x => h (r x)⟩

/-- A nondegenerate form sees the kernel of the retraction. -/
theorem exists_ker_form_ne_zero {R : Type*} [AddCommGroup R] (J : B →+ R)
    (hJ : ∀ a, (∀ b, J (a * b) = 0) → a = 0) (hr : RingHom.ker r ≠ ⊥) {u : B} (hu : IsUnit u) :
    ∃ x ∈ RingHom.ker r, J (u * x) ≠ 0 := by
  obtain ⟨w, hw, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hr
  by_contra! h
  refine hw0 (hJ w fun b => ?_)
  obtain ⟨v, rfl⟩ := hu
  have := h (↑v⁻¹ * (w * b)) (Ideal.mul_mem_left _ _ (Ideal.mul_mem_right _ _ hw))
  rwa [Units.mul_inv_cancel_left] at this

variable {S : Type*} (e : Module.Basis S A B)

/-- The kernel of `r` raises the degree of the basis `e`. -/
def Raises (deg : S → ℕ) : Prop :=
  ∀ x ∈ RingHom.ker r, ∀ s t, e.repr (x * e s) t ≠ 0 → deg s < deg t

variable {r e}

/-- Every diagonal coefficient of left multiplication by `x` is `r x`. -/
theorem repr_mul_self {deg : S → ℕ} (h : Raises r e deg) (x : B) (s : S) :
    e.repr (x * e s) s = r x := by
  have h0 : e.repr ((x - algebraMap A B (r x)) * e s) s = 0 := by
    by_contra h1
    exact lt_irrefl _ (h _ (sub_mem_ker r x) s s h1)
  rw [sub_mul, map_sub, Finsupp.sub_apply, sub_eq_zero, ← Algebra.smul_def, map_smul,
    Finsupp.smul_apply, e.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one] at h0
  exact h0

/-- For a finite basis the trace of `B` over `A` is the rank times the retraction. -/
theorem trace_eq [Fintype S] [DecidableEq S] {deg : S → ℕ} (h : Raises r e deg) (x : B) :
    Algebra.trace A B x = Fintype.card S * r x := by
  rw [Algebra.trace_eq_matrix_trace e]
  change ∑ s, Algebra.leftMulMatrix e x s s = _
  simp only [Algebra.leftMulMatrix_eq_repr_mul, repr_mul_self h, sum_const, card_univ, nsmul_eq_mul]

/-- **The form splits as a value; the traces do not compute it.** -/
theorem mass_split {R : Type*} [CommRing R] {deg : S → ℕ} (h : Raises r e deg) (J : B →+ R)
    (u : B) :
    -- the value splits
    (∀ (x : B) (ι : Type v) [Fintype ι] (c : ι → B), ∑ i, c i = x - algebraMap A B (r x) →
      J (u * x) = J (u * algebraMap A B (r x)) + ∑ i, J (u * c i)) ∧
    -- a transient cycle that the form sees changes every value and no trace
    (∀ w ∈ RingHom.ker r, J (u * w) ≠ 0 → ∀ x, J (u * (x + w)) ≠ J (u * x) ∧
      ∀ s, e.repr (u * (x + w) * e s) s = e.repr (u * x * e s) s) ∧
    -- a nondegenerate form sees one
    ((∀ a, (∀ b, J (a * b) = 0) → a = 0) → RingHom.ker r ≠ ⊥ → IsUnit u →
      ∃ w ∈ RingHom.ker r, J (u * w) ≠ 0) ∧
    -- the traces split exactly
    ∀ (T : A →+ R) (K : Type w) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (φ : R →+* K)
      (x : B) (ι : Type v) [Fintype ι] (F : ι → Finset S),
      (∀ i, T (∑ s ∈ F i, e.repr (x * e s) s) = (F i).card * T (r x)) ∧
      |φ (∑ i, T (∑ s ∈ F i, e.repr (x * e s) s))|
        = ∑ i, |φ (T (∑ s ∈ F i, e.repr (x * e s) s))| := by
  refine ⟨fun x ι _ c hc => form_split r J u x c hc, fun w hw hne x => ⟨?_, fun s => ?_⟩,
    fun hJ hr hu => exists_ker_form_ne_zero r J hJ hr hu, fun T K _ _ _ φ x ι _ F => ?_⟩
  · rw [mul_add, map_add]
    exact fun h1 => hne (left_eq_add.1 h1.symm)
  · rw [repr_mul_self h, repr_mul_self h, map_mul, map_mul, map_add, (RingHom.mem_ker (f := r)).1 hw,
      add_zero]
  · have h1 : ∀ i, T (∑ s ∈ F i, e.repr (x * e s) s) = (F i).card * T (r x) := fun i => by
      simp only [repr_mul_self h, sum_const]
      rw [map_nsmul, nsmul_eq_mul]
    refine ⟨h1, ?_⟩
    simp only [h1, ← sum_mul, map_mul, map_sum, map_natCast, abs_mul, Nat.abs_cast]
    rw [abs_of_nonneg (sum_nonneg fun i _ => Nat.cast_nonneg _)]

/-- A level cut at first order satisfies the hypothesis: the kernel has square zero, and the basis is `1`
together with elements of the kernel. -/
theorem raises_of_sq_zero (s₀ : S) (h0 : e s₀ = 1) (h1 : ∀ s ≠ s₀, r (e s) = 0)
    (h2 : ∀ x ∈ RingHom.ker r, ∀ y ∈ RingHom.ker r, x * y = 0) [DecidableEq S] :
    Raises r e fun s => if s = s₀ then 0 else 1 := by
  intro x hx s t ht
  have hs : s = s₀ := by
    by_contra hs
    exact ht (by rw [h2 x hx (e s) (h1 s hs), map_zero, Finsupp.zero_apply])
  have hx0 : e.repr x s₀ = 0 := by
    have h3 : r x = e.repr x s₀ := by
      conv_lhs => rw [← e.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
      rw [map_sum, Finset.sum_eq_single s₀]
      · rw [map_smul, h0, map_one, smul_eq_mul, mul_one]
      · intro s _ hs
        rw [map_smul, h1 s hs, smul_zero]
      · intro hs
        rw [Finsupp.notMem_support_iff.1 hs, zero_smul, map_zero]
    exact h3.symm.trans hx
  have htne : t ≠ s₀ := by
    rintro rfl
    rw [hs, h0, mul_one] at ht
    exact ht hx0
  simp [hs, htne]

/-- The monomials of a polynomial algebra, graded by total degree, satisfy the hypothesis. -/
theorem mvPolynomial_raises (σ A : Type*) [DecidableEq σ] [CommRing A] :
    Raises (MvPolynomial.aeval (fun _ : σ => (0 : A))) (MvPolynomial.basisMonomials σ A)
      Finsupp.degree := by
  intro x hx s t ht
  have hx0 : MvPolynomial.constantCoeff x = 0 := by
    have h : MvPolynomial.aeval (fun _ : σ => (0 : A)) x = 0 := hx
    simpa using h
  rw [MvPolynomial.coe_basisMonomials] at ht
  change MvPolynomial.coeff t (x * MvPolynomial.monomial s 1) ≠ 0 at ht
  rw [MvPolynomial.coeff_mul_monomial'] at ht
  split_ifs at ht with hst
  · rcases eq_or_ne t s with rfl | hne
    · rw [tsub_self, mul_one] at ht
      exact absurd hx0 ht
    · obtain ⟨d, rfl⟩ := exists_add_of_le hst
      have hd : d ≠ 0 := fun h => hne (by simp [h])
      rw [Finsupp.degree_add]
      exact Nat.lt_add_of_pos_right (Nat.pos_of_ne_zero fun h => hd ((Finsupp.degree_eq_zero_iff d).1 h))
  · exact absurd rfl ht

end MathlibExt.AugmentedMassSplit
