import QOU.Transcendental.MathlibExt.BostConnes.Evolution
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Analysis.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The torus of phases

A family `z` in a commutative monoid, one element for each prime, gives the multiplicative function
`n ↦ ∏ z_p^{v_p(n)}` (`primeHom`). For numbers of absolute value one it is a phase (`ph`).
These phases form the compact group `Torus`, and for `a ≠ b` the mean of `ph z a / ph z b` over the group is zero
(`integral_ph`).
-/

set_option autoImplicit false

namespace BostConnes

open MeasureTheory
open scoped ComplexConjugate

/-- One number of absolute value one for each prime. -/
abbrev Torus : Type := Nat.Primes → Circle

noncomputable instance : MeasurableSpace Torus := borel Torus
instance : BorelSpace Torus := ⟨rfl⟩

section

variable {M : Type*} [CommMonoid M]

/-- `n ↦ ∏ z_p^{v_p(n)}`, for a family `z` in a commutative monoid. -/
noncomputable def primeHom (z : Nat.Primes → M) (n : ℕ) : M :=
  n.factorization.prod fun p k => if h : p.Prime then z ⟨p, h⟩ ^ k else 1

theorem primeHom_mul (z : Nat.Primes → M) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    primeHom z (n * m) = primeHom z n * primeHom z m := by
  rw [primeHom, Nat.factorization_mul hn.ne' hm.ne', Finsupp.prod_add_index']
  · rfl
  · intro p; split_ifs <;> simp
  · intro p k l
    split_ifs
    · rw [pow_add]
    · rw [one_mul]

theorem primeHom_mul_left (w z : Nat.Primes → M) (n : ℕ) :
    primeHom (w * z) n = primeHom w n * primeHom z n := by
  rw [primeHom, primeHom, primeHom, ← Finsupp.prod_mul]
  refine Finsupp.prod_congr fun p _ => ?_
  split_ifs
  · rw [Pi.mul_apply, mul_pow]
  · rw [one_mul]

/-- The value for the family that is `c` at one prime and `1` elsewhere. -/
theorem primeHom_single (p : Nat.Primes) (c : M) (n : ℕ) :
    primeHom (fun q => if q = p then c else 1) n = c ^ n.factorization p := by
  rw [primeHom, Finsupp.prod, Finset.prod_eq_single (p : ℕ)]
  · rw [dif_pos p.2]
    exact congrArg (· ^ _) (if_pos rfl)
  · intro q _ hq
    by_cases h : q.Prime
    · rw [dif_pos h, if_neg (fun h' => hq (congrArg Subtype.val h')), one_pow]
    · rw [dif_neg h]
  · intro h
    rw [dif_pos p.2, Finsupp.notMem_support_iff.1 h, pow_zero]

end

/-- `n ↦ ∏ z_p^{v_p(n)}`. -/
noncomputable def ph (z : Torus) (n : ℕ) : Circle := primeHom z n

theorem ph_mul (z : Torus) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) : ph z (n * m) = ph z n * ph z m :=
  primeHom_mul z hn hm

theorem ph_mul_left (w z : Torus) (n : ℕ) : ph (w * z) n = ph w n * ph z n := primeHom_mul_left w z n

/-- The phase that is `c` at one prime and `1` elsewhere. -/
theorem ph_single (p : Nat.Primes) (c : Circle) (n : ℕ) :
    ph (fun q => if q = p then c else 1) n = c ^ n.factorization p := primeHom_single p c n

theorem continuous_ph (n : ℕ) : Continuous fun z => ph z n := by
  show Continuous fun z : Torus => ∏ p ∈ n.factorization.support,
    if h : p.Prime then z ⟨p, h⟩ ^ n.factorization p else 1
  refine continuous_finset_prod _ fun p _ => ?_
  by_cases h : p.Prime
  · simp only [dif_pos h]
    have h1 : Continuous fun z : Torus => z ⟨p, h⟩ := continuous_apply _
    exact h1.pow _
  · simp only [dif_neg h]
    exact continuous_const

theorem isPhase_ph (z : Torus) : IsPhase fun n => (ph z n : ℂ) where
  unit n _ := by
    rw [mul_comm, Complex.mul_conj, Circle.normSq_coe, Complex.ofReal_one]
  mul n m hn hm := by rw [ph_mul z hn hm, Circle.coe_mul]

/-- Different numbers are separated by a phase. -/
theorem exists_ph_ne {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) : ∃ w : Torus, ph w a ≠ ph w b := by
  obtain ⟨p, hp⟩ : ∃ p, a.factorization p ≠ b.factorization p := by
    by_contra h
    push_neg at h
    exact hab (Nat.eq_of_factorization_eq ha.ne' hb.ne' h)
  have hpp : p.Prime := by
    by_contra h
    exact hp (by rw [Nat.factorization_eq_zero_of_non_prime _ h, Nat.factorization_eq_zero_of_non_prime _ h])
  set M := a.factorization p + b.factorization p + 1 with hM
  have hM0 : M ≠ 0 := Nat.succ_ne_zero _
  have h1 := Complex.isPrimitiveRoot_exp M hM0
  let c : Circle := ⟨_, mem_sphere_zero_iff_norm.2 (h1.norm'_eq_one hM0)⟩
  refine ⟨fun q => if q = ⟨p, hpp⟩ then c else 1, fun h => hp ?_⟩
  rw [ph_single, ph_single] at h
  refine h1.pow_inj (by omega) (by omega) ?_
  have h2 := congrArg (fun z : Circle => (z : ℂ)) h
  simpa only [SubmonoidClass.coe_pow] using h2

/-- **Orthogonality.** -/
theorem integral_ph {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) :
    ∫ z : Torus, (ph z a : ℂ) * conj (ph z b : ℂ) ∂Measure.haar = 0 := by
  obtain ⟨w, hw⟩ := exists_ph_ne ha hb hab
  set J := ∫ z : Torus, (ph z a : ℂ) * conj (ph z b : ℂ) ∂Measure.haar with hJ
  have h1 : ((ph w a : ℂ) * conj (ph w b : ℂ)) * J = J := by
    rw [hJ, ← integral_const_mul]
    refine Eq.trans ?_ (integral_mul_left_eq_self (μ := Measure.haar)
      (fun z : Torus => (ph z a : ℂ) * conj (ph z b : ℂ)) w)
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    show _ = (ph (w * z) a : ℂ) * conj (ph (w * z) b : ℂ)
    rw [ph_mul_left, ph_mul_left, Circle.coe_mul, Circle.coe_mul, map_mul]
    ring
  have h2 : (ph w a : ℂ) * conj (ph w b : ℂ) ≠ 1 := fun h => hw (Circle.ext (by
    have h3 := congrArg (· * (ph w b : ℂ)) h
    have h4 := (isPhase_ph w).unit b hb
    simp only [mul_assoc, h4, mul_one, one_mul] at h3
    exact h3))
  by_contra h0
  exact h2 (mul_right_cancel₀ h0 (h1.trans (one_mul J).symm))

end BostConnes
