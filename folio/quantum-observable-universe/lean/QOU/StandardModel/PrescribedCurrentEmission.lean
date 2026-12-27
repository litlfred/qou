import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Star.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# Photon counts from a prescribed current, as ring identities

What a field of oscillators emits when it is driven linearly by a prescribed current. This is the
algebraic part of a known result (Bloch and Nordsieck 1937, Glauber 1951); nothing here is new
physics, and no term is fitted. The premises are explicit hypotheses:

* **quantisation**: finitely many modes `a i`, `b i` with `a i * b j - b j * a i = δ_ij`, and a
  vacuum functional `φ`. `QOU.StandardModel.StrandSumQuantisation` derives this for neutral strands
  from the sum over strands;
* **quadratic action, linear coupling**: the equation of motion `D a = -i (ω a + j)` of one mode,
  with `j` a central element (the prescribed current).

## What is proved

* `eqOfMotion_iff`: every solution of the driven equation is `u (c + α)`, with `c` constant in time,
  `u` the free phase and `α` the time integral of the current. The current only shifts the mode.
* `vacuum_normalMoment`: for shifted modes, the `k`-th normally ordered count has expectation
  `(∑ i, β i * α i) ^ k`.
* `normalMoment_eq_descPochhammer`: that normally ordered element is the falling factorial
  `N (N - 1) ⋯ (N - k + 1)` of the count `N`.
* `vacuum_descPochhammer_count`: so the `k`-th factorial moment of the count is the `k`-th power of
  the mean, for every `k`. These are the factorial moments of the Poisson law. The law itself is
  `QOU.Transcendental.StandardModel.PoissonFromFactorialMoments`.
* `shift_deformed`: with a deformed relation `a b - p b a = c` the shift changes the relation, so
  this argument does not apply unless `p = 1`.

Ring-first: `R` is any commutative ring, with no order, no division and no completeness.

-- Ref: [glauber1951] [bloch-nordsieck1937] docs/audits/2026-12-26-photon-emission-law.md
-/

namespace QOU.StandardModel.PrescribedCurrentEmission

/-! ## One mode in time -/

section Motion

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The current only shifts the mode.** `D` is the time derivative, an additive map obeying the
Leibniz rule. Let `u`, `v` be mutually inverse with `D u = -i ω u` (the free phase) and let `α` solve
`u * D α = -i j`. Then `a` obeys the driven equation `D a = -i (ω a + j)` exactly when
`v * a - α` is constant in time. -/
theorem eqOfMotion_iff (D : A →+ A) (leib : ∀ x y, D (x * y) = D x * y + x * D y)
    (i ω : R) (j u v α a : A) (huv : u * v = 1) (hvu : v * u = 1)
    (hu : D u = -(i * ω) • u) (hα : u * D α = -i • j) :
    D a = -i • (ω • a + j) ↔ D (v * a - α) = 0 := by
  have key : u * D (v * a - α) = D a - -i • (ω • a + j) := by
    have h1 : D a = D u * (v * a) + u * D (v * a) := by
      rw [← leib, ← mul_assoc, huv, one_mul]
    rw [map_sub, mul_sub, hα, h1, hu, smul_mul_assoc, ← mul_assoc, huv, one_mul]
    module
  constructor
  · intro h
    have h0 : u * D (v * a - α) = 0 := by rw [key, h, sub_self]
    calc D (v * a - α) = v * (u * D (v * a - α)) := by rw [← mul_assoc, hvu, one_mul]
      _ = 0 := by rw [h0, mul_zero]
  · intro h
    rw [h, mul_zero] at key
    exact (sub_eq_zero.mp key.symm)

end Motion

/-! ## Counting -/

section Count

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι]

/-- A vacuum for the modes `a i`, `b i`: a normalised function, additive and homogeneous over `R`,
that kills `a i` on the right and `b i` on the left. -/
structure IsVacuum (a b : ι → A) (φ : A → R) : Prop where
  add : ∀ x y, φ (x + y) = φ x + φ y
  smul : ∀ (r : R) x, φ (r • x) = r * φ x
  one : φ 1 = 1
  ann : ∀ i x, φ (x * a i) = 0
  cre : ∀ i x, φ (b i * x) = 0

/-- The mode after the current has acted: the old mode plus a number. -/
def shift (a : ι → A) (α : ι → R) (i : ι) : A := a i + algebraMap R A (α i)

/-- The number of quanta, all modes together. -/
def count (a b : ι → A) : A := ∑ i, b i * a i

/-- The normally ordered `k`-th power of the count. -/
def normalMoment (a b : ι → A) : ℕ → A
  | 0 => 1
  | k + 1 => ∑ i, b i * normalMoment a b k * a i

/-- **Coherent state.** In the old vacuum the shifted modes take the values `α` and `β`, so the
normally ordered `k`-th moment is the `k`-th power of the mean `∑ β i α i`. -/
theorem vacuum_normalMoment {a b : ι → A} {φ : A → R} (h : IsVacuum a b φ) (α β : ι → R)
    (k : ℕ) : φ (normalMoment (shift a α) (shift b β) k) = (∑ i, β i * α i) ^ k := by
  induction k with
  | zero => simpa [normalMoment] using h.one
  | succ k ih =>
    have step : ∀ i x, φ (shift b β i * x * shift a α i) = β i * α i * φ x := by
      intro i x
      have e : shift b β i * x * shift a α i
          = b i * (x * shift a α i) + β i • (x * a i) + (β i * α i) • x := by
        simp only [shift, add_mul, mul_add, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
          mul_smul_comm, one_mul, mul_one, mul_assoc]
        module
      rw [e, h.add, h.add, h.cre, h.smul, h.ann, h.smul]
      ring
    have sum (f : ι → A) : φ (∑ i, f i) = ∑ i, φ (f i) := map_sum (AddMonoidHom.mk' φ h.add) f _
    simp only [normalMoment, sum, step, ih, ← Finset.sum_mul]
    rw [pow_succ']

variable [DecidableEq ι]

/-- The commutation relations of independent modes. -/
structure IsModes (a b : ι → A) : Prop where
  ab : ∀ i j, a i * b j - b j * a i = if i = j then 1 else 0
  aa : ∀ i j, a i * a j = a j * a i

omit [Fintype ι] in
/-- Shifting by numbers keeps the commutation relations. -/
theorem IsModes.shift {a b : ι → A} (h : IsModes a b) (α β : ι → R) :
    IsModes (shift a α) (shift b β) where
  ab i j := by
    rw [← h.ab i j]
    simp only [PrescribedCurrentEmission.shift, add_mul, mul_add,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  aa i j := by
    simp only [PrescribedCurrentEmission.shift, add_mul, mul_add, h.aa i j,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module

/-- Removing a quantum lowers the count by one: `a i * N = (N + 1) * a i`. -/
theorem ann_mul_count {a b : ι → A} (h : IsModes a b) (i : ι) :
    a i * count a b = (count a b + 1) * a i := by
  have e : ∀ j, a i * (b j * a j) = b j * a j * a i + (if i = j then a j else 0) := by
    intro j
    have h1 : a i * b j = b j * a i + if i = j then 1 else 0 := by
      rw [← h.ab i j]; abel
    rw [← mul_assoc, h1, add_mul, mul_assoc, h.aa i j, ← mul_assoc, ite_mul, one_mul, zero_mul]
  simp only [count, Finset.mul_sum, e, Finset.sum_add_distrib, add_mul, Finset.sum_mul, one_mul,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- The recursion of the falling factorial: `(N)_{k+1} = (N)_k (N - k)`. -/
theorem normalMoment_succ {a b : ι → A} (h : IsModes a b) (k : ℕ) :
    normalMoment a b (k + 1) = normalMoment a b k * (count a b - (k : A)) := by
  induction k with
  | zero => simp [normalMoment, count]
  | succ k ih =>
    change ∑ i, b i * normalMoment a b (k + 1) * a i
      = (∑ i, b i * normalMoment a b k * a i) * (count a b - ((k + 1 : ℕ) : A))
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hc : a i * (count a b - ((k + 1 : ℕ) : A)) = (count a b - (k : A)) * a i := by
      rw [mul_sub, ann_mul_count h, (Nat.cast_commute (k + 1) (a i)).symm.eq]
      push_cast
      noncomm_ring
    rw [ih, mul_assoc (b i * normalMoment a b k), hc]
    simp only [mul_assoc]

/-- **The normally ordered moment is the falling factorial** `N (N - 1) ⋯ (N - k + 1)`. -/
theorem normalMoment_eq_descPochhammer {a b : ι → A} (h : IsModes a b) (k : ℕ) :
    normalMoment a b k = Polynomial.aeval (count a b) (descPochhammer ℤ k) := by
  induction k with
  | zero => simp [normalMoment]
  | succ k ih => rw [normalMoment_succ h, ih, descPochhammer_succ_right]; simp

/-- **Factorial moments of the photon count.** Drive finitely many quantised modes from the vacuum
by a prescribed current that shifts them by `α` and `β`. Then for every `k` the expectation of
`N (N - 1) ⋯ (N - k + 1)` is the `k`-th power of the mean number `∑ β i α i`. -/
theorem vacuum_descPochhammer_count {a b : ι → A} {φ : A → R} (hm : IsModes a b)
    (h : IsVacuum a b φ) (α β : ι → R) (k : ℕ) :
    φ (Polynomial.aeval (count (shift a α) (shift b β)) (descPochhammer ℤ k))
      = (∑ i, β i * α i) ^ k := by
  rw [← normalMoment_eq_descPochhammer (hm.shift α β), vacuum_normalMoment h]

end Count

/-! ## The deformed relation -/

section Deformed

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **A deformed relation is not kept by the shift.** If `a b - p b a = c` instead, as for the
paper's position and momentum with `p = q⁻¹`, then shifting by numbers changes the relation by
`(1 - p) (α b + β a + α β)`. So the argument above needs `p = 1`, the ordinary relation. -/
theorem shift_deformed {a b : A} {p : R} {c : A} (h : a * b - p • (b * a) = c) (α β : R) :
    (a + algebraMap R A α) * (b + algebraMap R A β)
        - p • ((b + algebraMap R A β) * (a + algebraMap R A α))
      = c + (1 - p) • (α • b + β • a + algebraMap R A (α * β)) := by
  rw [← h]
  simp only [add_mul, mul_add, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one]
  module

end Deformed

end QOU.StandardModel.PrescribedCurrentEmission
