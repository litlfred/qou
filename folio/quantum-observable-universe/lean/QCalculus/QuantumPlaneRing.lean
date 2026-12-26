import QCalculus.KirillovPentagon
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Abel

set_option backward.isDefEq.respectTransparency false

/-!
# The completed quantum plane as a ring, and the adjoint action of the quantum exponentials

`QCalculus.KirillovPentagon` models the completed quantum plane `ab = q·ba` by coefficient
functions `ℕ × ℕ → K` in the normal order `bᵏaⁿ`, with product `qmul`. This file shows that
`qmul` is associative and packages the model as a ring `QPlane q`.

It then computes how the three quantum exponentials of the pentagon

  `e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)`

move a generator across themselves:

* `e_q(a)·b = b(1 - a)·e_q(a)` (`expA_mul_b`);
* `a·e_q(b) = (1 - b)·e_q(b)·a` (`a_mul_expB`);
* `a·e_q(-ba) = (1 + ba)·e_q(-ba)·a` (`a_mul_expC`).

These are the only relations between generators and exponentials that the classical limit of
the pentagon uses. Everything is over a commutative ring `K` in which every `1 - q^(i+1)` is a
unit.
-/

namespace QCalculus.KirillovPentagon

open Finset

variable {K : Type*} [CommRing K] (q : K)

/-- Reindexing a sum over `i + j + k = n`, split as `(i + j) + k` or as `i + (j + k)`. -/
theorem sum_antidiagonal_assoc (n : ℕ) (F : ℕ → ℕ → ℕ → K) :
    ∑ x ∈ antidiagonal n, ∑ x' ∈ antidiagonal x.1, F x'.1 x'.2 x.2 =
      ∑ x ∈ antidiagonal n, ∑ x' ∈ antidiagonal x.2, F x.1 x'.1 x'.2 := by
  rw [sum_sigma', sum_sigma']
  refine sum_nbij' (fun s => ⟨(s.2.1, s.2.2 + s.1.2), (s.2.2, s.1.2)⟩)
    (fun s => ⟨(s.1.1 + s.2.1, s.2.2), (s.1.1, s.2.1)⟩) ?_ ?_ ?_ ?_ ?_ <;>
    rintro ⟨⟨i, j⟩, ⟨k, l⟩⟩ h <;>
    simp only [mem_sigma, mem_antidiagonal] at h <;>
    obtain ⟨h₁, rfl⟩ := h <;>
    simp only [mem_sigma, mem_antidiagonal, and_true]
  all_goals omega

/-- The normal-ordered product is associative. -/
theorem qmul_assoc (f g h : ℕ × ℕ → K) :
    qmul q (qmul q f g) h = qmul q f (qmul q g h) := by
  funext ⟨k, n⟩
  let F : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → K := fun i j l r s t =>
    q ^ (r * j + r * l + s * l) * f (i, r) * g (j, s) * h (l, t)
  have hL : qmul q (qmul q f g) h (k, n) =
      ∑ x ∈ antidiagonal k, ∑ x' ∈ antidiagonal x.1,
        ∑ y ∈ antidiagonal n, ∑ y' ∈ antidiagonal y.1,
          F x'.1 x'.2 x.2 y'.1 y'.2 y.2 := by
    simp only [qmul]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun y _ => ?_
    rw [mul_sum, sum_mul]
    refine sum_congr rfl fun x' _ => ?_
    rw [mul_sum, sum_mul]
    refine sum_congr rfl fun y' hy' => ?_
    rw [← mem_antidiagonal.mp hy']
    simp only [F]
    ring
  have hR : qmul q f (qmul q g h) (k, n) =
      ∑ x ∈ antidiagonal k, ∑ x' ∈ antidiagonal x.2,
        ∑ y ∈ antidiagonal n, ∑ y' ∈ antidiagonal y.2,
          F x.1 x'.1 x'.2 y.1 y'.1 y'.2 := by
    simp only [qmul]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun y _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun x' hx' => ?_
    rw [mul_sum]
    refine sum_congr rfl fun y' _ => ?_
    rw [← mem_antidiagonal.mp hx']
    simp only [F]
    ring
  rw [hL, hR, sum_antidiagonal_assoc k (fun i j l =>
    ∑ y ∈ antidiagonal n, ∑ y' ∈ antidiagonal y.1, F i j l y'.1 y'.2 y.2)]
  refine sum_congr rfl fun x _ => sum_congr rfl fun x' _ => ?_
  exact sum_antidiagonal_assoc n (F x.1 x'.1 x'.2)

theorem qmul_add (f g h : ℕ × ℕ → K) : qmul q f (g + h) = qmul q f g + qmul q f h := by
  funext kn
  simp only [qmul, Pi.add_apply, mul_add, sum_add_distrib]

theorem add_qmul (f g h : ℕ × ℕ → K) : qmul q (f + g) h = qmul q f h + qmul q g h := by
  funext kn
  simp only [qmul, Pi.add_apply, mul_add, add_mul, sum_add_distrib]

/-- Left multiplication by a monomial, coefficient by coefficient. -/
theorem mono_qmul (i r : ℕ) (c : K) (g : ℕ × ℕ → K) (k n : ℕ) :
    qmul q (mono (i, r) c) g (i + k, r + n) = q ^ (r * k) * c * g (k, n) := by
  unfold qmul
  rw [sum_eq_single (i, k), sum_eq_single (r, n)]
  · simp [mono]
  · rintro ⟨s, t⟩ hy hne
    have : s ≠ r := by
      rintro rfl
      exact hne (by simpa using mem_antidiagonal.mp hy)
    simp [mono, this]
  · intro h; simp at h
  · rintro ⟨s, t⟩ hy hne
    have : s ≠ i := by
      rintro rfl
      exact hne (by simpa using mem_antidiagonal.mp hy)
    simp [mono, this]
  · intro h; simp at h

/-- Right multiplication by a monomial, coefficient by coefficient. -/
theorem qmul_mono_right (i r : ℕ) (c : K) (f : ℕ × ℕ → K) (k n : ℕ) :
    qmul q f (mono (i, r) c) (k + i, n + r) = q ^ (n * i) * f (k, n) * c := by
  unfold qmul
  rw [sum_eq_single (k, i), sum_eq_single (n, r)]
  · simp [mono]
  · rintro ⟨s, t⟩ hy hne
    have : t ≠ r := by
      rintro rfl
      exact hne (by simpa using mem_antidiagonal.mp hy)
    simp [mono, this]
  · intro h; simp at h
  · rintro ⟨s, t⟩ hy hne
    have : t ≠ i := by
      rintro rfl
      exact hne (by simpa using mem_antidiagonal.mp hy)
    simp [mono, this]
  · intro h; simp at h

/-- The completed quantum plane `ab = q·ba`: coefficient functions in the order `bᵏaⁿ`. -/
def QPlane (_q : K) : Type _ := ℕ × ℕ → K

namespace QPlane

instance : AddCommGroup (QPlane q) := inferInstanceAs (AddCommGroup (ℕ × ℕ → K))

/-- The completed quantum plane is a ring under the normal-ordered product. -/
instance : Ring (QPlane q) where
  __ := (inferInstance : AddCommGroup (QPlane q))
  mul := qmul q
  one := mono (0, 0) 1
  mul_assoc := qmul_assoc q
  one_mul f := by
    funext ⟨k, n⟩
    change qmul q (mono (0, 0) 1) f (k, n) = f (k, n)
    simpa using mono_qmul q 0 0 1 f k n
  mul_one f := by
    funext ⟨k, n⟩
    change qmul q f (mono (0, 0) 1) (k, n) = f (k, n)
    simpa using qmul_mono_right q 0 0 1 f k n
  left_distrib := qmul_add q
  right_distrib := add_qmul q
  zero_mul f := by
    funext kn
    change qmul q 0 f kn = 0
    simp [qmul]
  mul_zero f := by
    funext kn
    change qmul q f 0 kn = 0
    simp [qmul]

variable {q}

theorem mul_def (f g : QPlane q) : f * g = qmul q f g := rfl

theorem one_def : (1 : QPlane q) = mono (0, 0) 1 := rfl

/-- `f` has no term of total degree below `d`. -/
def OrderGE (d : ℕ) (f : QPlane q) : Prop := ∀ k n, k + n < d → f (k, n) = 0

theorem OrderGE.mul {d e : ℕ} {f g : QPlane q} (hf : OrderGE d f) (hg : OrderGE e g) :
    OrderGE (d + e) (f * g) := by
  intro k n hkn
  rw [mul_def]
  unfold qmul
  refine sum_eq_zero fun x hx => sum_eq_zero fun y hy => ?_
  have hx := mem_antidiagonal.mp hx
  have hy := mem_antidiagonal.mp hy
  dsimp only at hx hy
  rcases lt_or_ge (x.1 + y.1) d with h | h
  · rw [hf _ _ h]; ring
  · rw [hg _ _ (by omega)]; ring

theorem OrderGE.pow {g : QPlane q} (hg : OrderGE 1 g) : ∀ j : ℕ, OrderGE j (g ^ j)
  | 0 => fun _ _ h => absurd h (Nat.not_lt_zero _)
  | j + 1 => by rw [pow_succ]; exact (OrderGE.pow hg j).mul hg

theorem sum_apply {ι : Type*} (s : Finset ι) (f : ι → QPlane q) (kn : ℕ × ℕ) :
    (∑ i ∈ s, f i) kn = ∑ i ∈ s, f i kn :=
  Finset.sum_apply (M := fun _ : ℕ × ℕ => K) kn s f

theorem sub_apply (f g : QPlane q) (kn : ℕ × ℕ) : (f - g) kn = f kn - g kn := rfl

/-- The geometric series `Σ gʲ`, a finite sum in each coefficient. -/
def geom (g : QPlane q) : QPlane q := fun kn => ∑ j ∈ range (kn.1 + kn.2 + 1), (g ^ j) kn

theorem geom_sub_partial {g : QPlane q} (hg : OrderGE 1 g) (N : ℕ) :
    OrderGE N (geom g - ∑ j ∈ range N, g ^ j) := by
  intro k n hkn
  rw [sub_apply, sum_apply, sub_eq_zero]
  refine sum_subset (range_mono (by omega)) fun j _ hj => OrderGE.pow hg j k n ?_
  simp only [mem_range] at hj
  omega

theorem eq_zero_of_orderGE {f : QPlane q} (h : ∀ N, OrderGE N f) : f = 0 := by
  funext ⟨k, n⟩
  exact h (k + n + 1) k n (Nat.lt_succ_self _)

theorem OrderGE.sub {d : ℕ} {f g : QPlane q} (hf : OrderGE d f) (hg : OrderGE d g) :
    OrderGE d (f - g) := fun k n h => by rw [sub_apply, hf k n h, hg k n h, sub_zero]

theorem orderGE_zero (f : QPlane q) : OrderGE 0 f := fun _ _ h => absurd h (Nat.not_lt_zero _)

/-- A series with constant coefficient `1` is a unit. -/
theorem isUnit_of_constCoeff {f : QPlane q} (hf : f (0, 0) = 1) : IsUnit f := by
  have hg : OrderGE 1 (1 - f) := by
    intro k n h
    obtain ⟨rfl, rfl⟩ : k = 0 ∧ n = 0 := by omega
    rw [sub_apply, hf]
    (try simp [one_def, mono])
  have hf' : f = 1 - (1 - f) := by abel
  refine ⟨⟨f, geom (1 - f), ?_, ?_⟩, rfl⟩
  · refine sub_eq_zero.mp (eq_zero_of_orderGE fun N => ?_)
    have h : f * geom (1 - f) - 1 =
        f * (geom (1 - f) - ∑ j ∈ range N, (1 - f) ^ j) - (1 - f) ^ N := by
      have := mul_neg_geom_sum (1 - f) N
      rw [← hf'] at this
      rw [mul_sub, this]; abel
    rw [h]
    have := (orderGE_zero f).mul (geom_sub_partial hg N)
    rw [zero_add] at this
    exact this.sub (OrderGE.pow hg N)
  · refine sub_eq_zero.mp (eq_zero_of_orderGE fun N => ?_)
    have h : geom (1 - f) * f - 1 =
        (geom (1 - f) - ∑ j ∈ range N, (1 - f) ^ j) * f - (1 - f) ^ N := by
      have := geom_sum_mul_neg (1 - f) N
      rw [← hf'] at this
      rw [sub_mul, this]; abel
    rw [h]
    have := (geom_sub_partial hg N).mul (orderGE_zero f)
    exact this.sub (OrderGE.pow hg N)

variable (q)

/-- The generator `a` of the ring `QPlane q`. -/
def a : QPlane q := gen_a

/-- The generator `b` of the ring `QPlane q`. -/
def b : QPlane q := gen_b

/-- `e_q(a)`. -/
noncomputable def expA : QPlane q := eSeries q gen_a

/-- `e_q(b)`. -/
noncomputable def expB : QPlane q := eSeries q gen_b

/-- `e_q(-ba)`. -/
noncomputable def expC : QPlane q := eSeries q fun kn => -(qmul q gen_b gen_a kn)

theorem isUnit_expA : IsUnit (expA q) :=
  isUnit_of_constCoeff (by (try simp [expA, eSeries, poch, qpow, mono]))

theorem isUnit_expB : IsUnit (expB q) :=
  isUnit_of_constCoeff (by (try simp [expB, eSeries, poch, qpow, mono]))

theorem isUnit_expC : IsUnit (expC q) :=
  isUnit_of_constCoeff (by (try simp [expC, eSeries, poch, qpow, mono]))

/-- The pentagon identity in the ring `QPlane q`. -/
theorem pentagon (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    expA q * expB q = expB q * expC q * expA q :=
  (kirillov_theorem_I q hq).1

variable {q}

theorem b_mul_zero (f : QPlane q) (n : ℕ) : (b q * f) (0, n) = 0 := by
  simp [mul_def, b, qmul, gen_b, mono]

theorem b_mul_succ (f : QPlane q) (k n : ℕ) : (b q * f) (k + 1, n) = f (k, n) := by
  have := mono_qmul q 1 0 1 f k n
  rw [add_comm 1 k, zero_add] at this
  simpa [mul_def, b, a, gen_a, gen_b] using this

theorem a_mul_zero (f : QPlane q) (k : ℕ) : (a q * f) (k, 0) = 0 := by
  simp [mul_def, a, qmul, gen_a, mono]

theorem a_mul_succ (f : QPlane q) (k n : ℕ) : (a q * f) (k, n + 1) = q ^ k * f (k, n) := by
  have := mono_qmul q 0 1 1 f k n
  rw [add_comm 1 n, zero_add] at this
  simpa [mul_def, b, a, gen_a, gen_b] using this

theorem mul_b_zero (f : QPlane q) (n : ℕ) : (f * b q) (0, n) = 0 := by
  simp [mul_def, b, qmul, gen_b, mono]

theorem mul_b_succ (f : QPlane q) (k n : ℕ) : (f * b q) (k + 1, n) = q ^ n * f (k, n) := by
  simpa [mul_def, b, a, gen_a, gen_b] using qmul_mono_right q 1 0 1 f k n

theorem mul_a_zero (f : QPlane q) (k : ℕ) : (f * a q) (k, 0) = 0 := by
  simp [mul_def, a, qmul, gen_a, mono]

theorem mul_a_succ (f : QPlane q) (k n : ℕ) : (f * a q) (k, n + 1) = f (k, n) := by
  simpa [mul_def, b, a, gen_a, gen_b] using qmul_mono_right q 0 1 1 f k n

/-- `1/(q;q)_n = (1 - q^{n+1})/(q;q)_{n+1}`. -/
theorem inverse_poch_succ (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (n : ℕ) :
    Ring.inverse (poch q n) = Ring.inverse (poch q (n + 1)) * (1 - q ^ (n + 1)) := by
  rw [poch_succ, Ring.mul_inverse_rev, mul_comm, ← mul_assoc,
    Ring.mul_inverse_cancel _ (hq n), one_mul]

/-- `e_q(a)·b = b(1 - a)·e_q(a)`. -/
theorem expA_mul_b (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    expA q * b q = b q * (1 - a q) * expA q := by
  have hE : expA q = EA q := eSeries_a q
  rw [hE, mul_assoc, sub_mul, one_mul]
  funext ⟨k, n⟩
  rcases k with _ | k
  · rw [mul_b_zero, b_mul_zero]
  · rw [mul_b_succ, b_mul_succ, sub_apply]
    rcases n with _ | n
    · rw [a_mul_zero]; simp
    · rw [a_mul_succ]
      rcases k with _ | k
      · simp only [EA, if_true, inverse_poch_succ hq n]; ring
      · simp [EA]

/-- `e_q(b)` commutes with `b`. -/
theorem expB_mul_b : expB q * b q = b q * expB q := by
  have hE : expB q = EB q := eSeries_b q
  rw [hE]
  funext ⟨k, n⟩
  rcases k with _ | k
  · rw [mul_b_zero, b_mul_zero]
  · rw [mul_b_succ, b_mul_succ]
    rcases n with _ | n <;> simp [EB]

/-- `a·e_q(b) = (1 - b)·e_q(b)·a`. -/
theorem a_mul_expB (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    a q * expB q = (1 - b q) * expB q * a q := by
  have hE : expB q = EB q := eSeries_b q
  rw [hE]
  funext ⟨k, n⟩
  rcases n with _ | n
  · rw [mul_a_zero, a_mul_zero]
  · rw [mul_a_succ, a_mul_succ, sub_mul, one_mul, sub_apply]
    rcases k with _ | k
    · rw [b_mul_zero]; simp
    · rw [b_mul_succ]
      rcases n with _ | n
      · simp only [EB, if_true, inverse_poch_succ hq k]; ring
      · simp [EB]

/-- `a·e_q(-ba) = (1 + ba)·e_q(-ba)·a`. -/
theorem a_mul_expC (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    a q * expC q = (1 + b q * a q) * expC q * a q := by
  have hE : expC q = EBA q := eSeries_neg_ba q
  rw [hE]
  funext ⟨k, n⟩
  rcases n with _ | n
  · rw [mul_a_zero, a_mul_zero]
  · rw [mul_a_succ, a_mul_succ, add_mul, one_mul, mul_assoc]
    let E : QPlane q := EBA q
    change _ = E (k, n) + (b q * (a q * E)) (k, n)
    rcases k with _ | k
    · rw [b_mul_zero]; simp [E]
    · rw [b_mul_succ]
      rcases n with _ | n
      · rw [a_mul_zero]; simp [E, EBA]
      · rw [a_mul_succ]
        by_cases h : k = n
        · subst h
          have hc : (k + 1).choose 2 = k.choose 2 + k := by
            rw [Nat.choose_succ_succ' k 1, Nat.choose_one_right, add_comm]
          simp only [E, EBA, if_true, inverse_poch_succ hq k, hc]; ring
        · simp [E, EBA, h]

end QPlane

end QCalculus.KirillovPentagon
