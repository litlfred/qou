import QOU.Observations.MolecularOrderingSelection
import QOU.Observations.benzene_threading_emergence
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Tactic.NoncommRing

/-!
# The shared ring of six electrons in benzene

Bean `qou-vg0g`, `conj:benzene-threading-emergence`. The conjecture compares three configurations of
six `π` electrons and says that the link `T(2,6) = (σ₁ ⋯ σ₅)²` has the least `Φ₁ = log |tr|`. The
words are compared here by their Markov traces. `a, b, c, d, e` are the five crossings on six
strands, with `σ² = h σ + 1`, and `z` is the trace of a crossing. Replacing `(h, z)` by
`(-h, z - h)` gives the inverse crossings, so both signs are covered.

* `trace_ring`: the ring has trace `z⁴ tr 6`, the trace of `σ⁶` on two strands times `z` for each of
  four strands removed.
* `trace_pairs`: three separate pairs `σ₁² σ₃² σ₅²` have trace `(tr 2)³`. `trace_conj`: moving the
  pairs by a braid does not change it, so candidates that differ by a braid tie.
* `trace_links`: a chain of five bonds has trace `(tr 2)⁵`.
* `ring_lt_bonds_inv`, `ring_lt_bonds`: the ring lies below any number `m ≤ 5` of separate bonds,
  for the inverse crossings at every `q > 1`, and for the crossings themselves when `1 < q` and
  `2 q² ≤ 3`. This covers three pairs (`m = 3`) and the chain of bonds (`m = 5`).
* `selection_inv`, `selection`: these are the first instances of `BenzeneThreadingSelection`.
* `trace_chain`, `chain_lt_ring_inv`, `chain_lt_ring`: the word `σ₁ ⋯ σ₅`, with one crossing for
  each neighbouring pair, has trace `z⁵` and lies below the ring, for both signs and every `q > 1`. It
  is not made of bonds, so the comparison needs the rule that a shared pair is two crossings.
-/

set_option autoImplicit false

namespace QOU.Molecular.RingOfElectrons

open QOU.Molecular.OrderingSelection

section Trace

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A Markov trace on six strands, with the five crossings `a, b, c, d, e`. -/
structure MarkovTrace (h z : R) (a b c d e : A) (t : A → R) : Prop where
  linear : ∀ (r : R) (x y : A), t (r • x + y) = r * t x + t y
  one : t 1 = 1
  cyclic : ∀ x y : A, t (x * y) = t (y * x)
  sq_a : a * a = h • a + 1
  sq_b : b * b = h • b + 1
  sq_c : c * c = h • c + 1
  sq_d : d * d = h • d + 1
  sq_e : e * e = h • e + 1
  ab : a * b * a = b * a * b
  bc : b * c * b = c * b * c
  cd : c * d * c = d * c * d
  de : d * e * d = e * d * e
  ac : a * c = c * a
  ad : a * d = d * a
  ae : a * e = e * a
  bd : b * d = d * b
  be : b * e = e * b
  ce : c * e = e * c
  markov_a : t a = z
  markov_b : ∀ x ∈ Algebra.adjoin R {a}, t (x * b) = z * t x
  markov_c : ∀ x ∈ Algebra.adjoin R {a, b}, t (x * c) = z * t x
  markov_d : ∀ x ∈ Algebra.adjoin R {a, b, c}, t (x * d) = z * t x
  markov_e : ∀ x ∈ Algebra.adjoin R {a, b, c, d}, t (x * e) = z * t x

variable {h z : R} {a b c d e : A} {t : A → R}

/-- One step: the last strand of the ring is removed, and a power of the one before it grows. -/
theorem step {x u v : A} {S : Subalgebra R A} (hx : x ∈ S) (hu : u ∈ S)
    (hm : ∀ y ∈ S, t (y * v) = z * t y) (hc : ∀ y w : A, t (y * w) = t (w * y))
    (hb : u * v * u = v * u * v) (hxv : x * v = v * x) (k : ℕ) :
    t (x * u * v * (x * u * v) * v ^ k) = z * t (x * u * (x * u) * u ^ (k + 1)) := by
  have h1 : ∀ k : ℕ, u * v * u ^ k = v ^ k * (u * v) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, hb, pow_succ, mul_assoc, mul_assoc]
  have h2 : ∀ k : ℕ, v * u * v ^ k = u ^ k * (v * u) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, ← hb, pow_succ, mul_assoc, mul_assoc]
  have e : x * u * v * (x * u * v) * v ^ k = x * u * x * u ^ (k + 1) * v * u := by
    calc x * u * v * (x * u * v) * v ^ k = x * u * (v * x) * u * (v * v ^ k) := by
          simp only [mul_assoc]
      _ = x * u * x * (v * u * v ^ (k + 1)) := by rw [← hxv, pow_succ']; simp only [mul_assoc]
      _ = _ := by rw [h2]; simp only [mul_assoc]
  rw [e, hc]
  have e' : u * (x * u * x * u ^ (k + 1) * v) = u * (x * u * x * u ^ (k + 1)) * v := by
    simp only [mul_assoc]
  rw [e', hm _ (S.mul_mem hu (S.mul_mem (S.mul_mem (S.mul_mem hx hu) hx) (S.pow_mem hu _))), hc]
  congr 2
  have : x * u * x * u ^ (k + 1) * u = x * u * x * (u * u ^ (k + 1)) := by
    rw [mul_assoc, ← pow_succ, ← pow_succ']
  rw [this]
  simp only [mul_assoc]

/-- **The ring** `(σ₁ ⋯ σ₅)²` has trace `z⁴ tr 6`. -/
theorem trace_ring (T : MarkovTrace h z a b c d e t) :
    t ((a * b * c * d * e) * (a * b * c * d * e)) = z ^ 4 * tr h z 6 := by
  have m4 : ∀ y ∈ ({a, b, c, d} : Set A), y ∈ Algebra.adjoin R ({a, b, c, d} : Set A) :=
    fun _ hy => Algebra.subset_adjoin hy
  have m3 : ∀ y ∈ ({a, b, c} : Set A), y ∈ Algebra.adjoin R ({a, b, c} : Set A) :=
    fun _ hy => Algebra.subset_adjoin hy
  have m2 : ∀ y ∈ ({a, b} : Set A), y ∈ Algebra.adjoin R ({a, b} : Set A) :=
    fun _ hy => Algebra.subset_adjoin hy
  have m1 : a ∈ Algebra.adjoin R ({a} : Set A) := Algebra.subset_adjoin rfl
  have s4 := step (x := a * b * c) (k := 0)
    (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (m4 a (by simp)) (m4 b (by simp))) (m4 c (by simp)))
    (m4 d (by simp)) T.markov_e T.cyclic T.de
    (by rw [mul_assoc, T.ce, ← mul_assoc, mul_assoc a, T.be, ← mul_assoc, T.ae]
        simp only [mul_assoc])
  have s3 := step (x := a * b) (k := 1) (Subalgebra.mul_mem _ (m3 a (by simp)) (m3 b (by simp)))
    (m3 c (by simp)) T.markov_d T.cyclic T.cd
    (by rw [mul_assoc, T.bd, ← mul_assoc, T.ad]; simp only [mul_assoc])
  have s2 := step (x := a) (k := 2) (m2 a (by simp)) (m2 b (by simp)) T.markov_c T.cyclic T.bc T.ac
  have s1 := step (x := (1 : A)) (k := 3) (Subalgebra.one_mem _) m1 T.markov_b T.cyclic T.ab
    (by simp)
  simp only [pow_zero, mul_one, one_mul, zero_add] at s4 s3 s2 s1
  have s0 := trace_pow T.sq_a T.linear T.one T.markov_a 6
  have e6 : a * a * a ^ 4 = a ^ 6 := by rw [← pow_two, ← pow_add]
  rw [s4, s3, s2, s1, e6, s0]
  ring

/-- A bond is a crossing squared; on a new strand it multiplies the trace by `tr 2`. -/
theorem bond (T : MarkovTrace h z a b c d e t) {x v : A} (hv : v * v = h • v + 1)
    (hx : t (x * v) = z * t x) : t (x * v ^ 2) = tr h z 2 * t x := by
  rw [pow_two, hv, mul_add, mul_one, mul_smul_comm, T.linear, hx]
  simp only [tr]
  ring

/-- **Three separate pairs** `σ₁² σ₃² σ₅²` have trace `(tr 2)³`. -/
theorem trace_pairs (T : MarkovTrace h z a b c d e t) :
    t (a ^ 2 * c ^ 2 * e ^ 2) = tr h z 2 ^ 3 := by
  have ma : a ^ 2 ∈ Algebra.adjoin R ({a, b} : Set A) :=
    Subalgebra.pow_mem _ (Algebra.subset_adjoin (by simp)) 2
  have mac : a ^ 2 * c ^ 2 ∈ Algebra.adjoin R ({a, b, c, d} : Set A) :=
    Subalgebra.mul_mem _ (Subalgebra.pow_mem _ (Algebra.subset_adjoin (by simp)) 2)
      (Subalgebra.pow_mem _ (Algebra.subset_adjoin (by simp)) 2)
  rw [bond T T.sq_e (T.markov_e _ mac), bond T T.sq_c (T.markov_c _ ma),
    trace_pow T.sq_a T.linear T.one T.markov_a 2]
  ring

/-- **The chain of five bonds** `σ₁² σ₂² σ₃² σ₄² σ₅²` has trace `(tr 2)⁵`. -/
theorem trace_links (T : MarkovTrace h z a b c d e t) :
    t (a ^ 2 * b ^ 2 * c ^ 2 * d ^ 2 * e ^ 2) = tr h z 2 ^ 5 := by
  have g : ∀ {S : Set A} {y : A}, y ∈ S → y ^ 2 ∈ Algebra.adjoin R S := fun hy =>
    Subalgebra.pow_mem _ (Algebra.subset_adjoin hy) 2
  rw [bond T T.sq_e (T.markov_e _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _
      (Subalgebra.mul_mem _ (g (by simp)) (g (by simp))) (g (by simp))) (g (by simp)))),
    bond T T.sq_d (T.markov_d _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (g (by simp))
      (g (by simp))) (g (by simp)))),
    bond T T.sq_c (T.markov_c _ (Subalgebra.mul_mem _ (g (by simp)) (g (by simp)))),
    bond T T.sq_b (T.markov_b _ (g (by simp))),
    trace_pow T.sq_a T.linear T.one T.markov_a 2]
  ring

/-- Moving a word by a braid does not change its trace. -/
theorem trace_conj (T : MarkovTrace h z a b c d e t) {g g' : A} (hg : g' * g = 1) (x : A) :
    t (g * x * g') = t x := by
  rw [T.cyclic, ← mul_assoc, hg, one_mul]

/-- **The open chain** `σ₁ ⋯ σ₅` has trace `z⁵`. -/
theorem trace_chain (T : MarkovTrace h z a b c d e t) : t (a * b * c * d * e) = z ^ 5 := by
  have g : ∀ {S : Set A} {y : A}, y ∈ S → y ∈ Algebra.adjoin R S := fun hy =>
    Algebra.subset_adjoin hy
  rw [T.markov_e _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (g (by simp))
      (g (by simp))) (g (by simp))) (g (by simp))),
    T.markov_d _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (g (by simp)) (g (by simp)))
      (g (by simp))),
    T.markov_c _ (Subalgebra.mul_mem _ (g (by simp)) (g (by simp))),
    T.markov_b _ (g (by simp)), T.markov_a]
  ring

end Trace

section Compare

variable {R : Type*} [CommRing R] {q p z : R}

/-- The closed form of `tr n`, cleared of denominators. -/
theorem tr_closed (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) : ∀ n : ℕ,
    (q ^ 2 + 1) ^ 2 * tr (q - p) z n = q ^ n * (q ^ 4 + q ^ 2 + 1) + (-p) ^ n * q ^ 2
  | 0 => by simp only [tr]; ring
  | 1 => by
    simp only [tr]
    linear_combination (q ^ 2 + 1) * hz + q * hqp
  | n + 2 => by
    have h1 := tr_closed hqp hz (n + 1)
    have h0 := tr_closed hqp hz n
    rw [tr]
    linear_combination (q - p) * h1 + h0 +
      (-(q ^ n * (q ^ 4 + q ^ 2 + 1)) - (-p) ^ n * q ^ 2) * hqp

/-- The same for the inverse crossing. -/
theorem trInv_closed (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) : ∀ n : ℕ,
    (q ^ 2 + 1) ^ 2 * tr (-(q - p)) (z - (q - p)) n =
      p ^ n * (q ^ 4 + q ^ 2 + 1) + (-q) ^ n * q ^ 2
  | 0 => by simp only [tr]; ring
  | 1 => by
    simp only [tr]
    linear_combination (q ^ 2 + 1) * hz + q * hqp
  | n + 2 => by
    have h1 := trInv_closed hqp hz (n + 1)
    have h0 := trInv_closed hqp hz n
    rw [tr]
    linear_combination (-(q - p)) * h1 + h0 +
      (-(p ^ n * (q ^ 4 + q ^ 2 + 1)) - (-q) ^ n * q ^ 2) * hqp

/-- The inverse crossing has trace `p / (q² + 1)`. -/
theorem zInv (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (z - (q - p)) * (q ^ 2 + 1) = p := by
  linear_combination hz + q * hqp

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Ring below separate bonds, inverse crossings, every `q > 1`**: `m ≤ 5` pairs have trace
`(tr 2)ᵐ`, and the ring lies below. -/
theorem ring_lt_bonds_inv (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) {m : ℕ}
    (hm : m ≤ 5) :
    (z - (q - p)) ^ 4 * tr (-(q - p)) (z - (q - p)) 6 < tr (-(q - p)) (z - (q - p)) 2 ^ m := by
  have h6 := trInv_closed hqp hz 6
  have h2 := trInv_closed hqp hz 2
  have hw := zInv hqp hz
  set w := z - (q - p)
  set X := tr (-(q - p)) w 6
  set Y := tr (-(q - p)) w 2
  have q0 : 0 < q := by linarith
  have q2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have e2 : q ^ 2 * (q ^ 2 + 1) * Y = q ^ 4 + 1 := by
    have : (q ^ 2 + 1) * (q ^ 2 * (q ^ 2 + 1) * Y) = (q ^ 2 + 1) * (q ^ 4 + 1) := by
      calc _ = q ^ 2 * ((q ^ 2 + 1) ^ 2 * Y) := by ring
        _ = (q * p) ^ 2 * (q ^ 4 + q ^ 2 + 1) + q ^ 6 := by rw [h2]; ring
        _ = _ := by rw [hqp]; ring
    exact mul_left_cancel₀ (by positivity : (q ^ 2 + 1 : R) ≠ 0) this
  have Y0 : 0 < Y := pos_of_mul_pos_right (by rw [e2]; positivity) (by positivity)
  have Y1 : Y ≤ 1 := by
    refine le_of_mul_le_mul_left ?_ (by positivity : (0 : R) < q ^ 2 * (q ^ 2 + 1))
    rw [e2]
    have : q ^ 2 * (q ^ 2 + 1) * 1 = q ^ 4 + q ^ 2 := by ring
    linarith
  refine lt_of_lt_of_le ?_ (pow_le_pow_of_le_one Y0.le Y1 hm)
  refine lt_of_mul_lt_mul_left ?_ (by positivity : (0 : R) ≤ q ^ 10 * (q ^ 2 + 1) ^ 6)
  have e1 : q ^ 10 * (q ^ 2 + 1) ^ 6 * (w ^ 4 * X) = q ^ 14 + q ^ 4 + q ^ 2 + 1 := by
    calc _ = q ^ 10 * (w * (q ^ 2 + 1)) ^ 4 * ((q ^ 2 + 1) ^ 2 * X) := by ring
      _ = (q * p) ^ 10 * (q ^ 4 + q ^ 2 + 1) + (q * p) ^ 4 * q ^ 14 := by rw [hw, h6]; ring
      _ = _ := by rw [hqp]; ring
  have e3 : q ^ 10 * (q ^ 2 + 1) ^ 6 * Y ^ 5 = (q ^ 2 + 1) * (q ^ 4 + 1) ^ 5 := by
    rw [← e2]; ring
  rw [e1, e3]
  have a1 : q ^ 14 ≤ q ^ 22 := pow_le_pow_right₀ hq.le (by norm_num)
  have a2 : (q ^ 2 + 1) * (q ^ 4 + 1) ^ 5 = q ^ 22 + q ^ 4 + q ^ 2 + 1 + (q ^ 20 + 5 * q ^ 18
      + 5 * q ^ 16 + 10 * q ^ 14 + 10 * q ^ 12 + 10 * q ^ 10 + 10 * q ^ 8 + 5 * q ^ 6
      + 4 * q ^ 4) := by ring
  have a3 : 0 < q ^ 20 + 5 * q ^ 18 + 5 * q ^ 16 + 10 * q ^ 14 + 10 * q ^ 12 + 10 * q ^ 10
      + 10 * q ^ 8 + 5 * q ^ 6 + 4 * q ^ 4 := by positivity
  linarith

/-- **Ring below separate bonds, for the crossings themselves**, any number of bonds (none
included), when `1 < q` and `2 q² ≤ 3`. -/
theorem ring_lt_bonds (hq : 1 < q) (hq2 : 2 * q ^ 2 ≤ 3) (hqp : q * p = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (m : ℕ) :
    z ^ 4 * tr (q - p) z 6 < tr (q - p) z 2 ^ m := by
  have q0 : 0 < q := by linarith
  have p1 : p ≤ 1 := by
    by_contra hp
    push_neg at hp
    have := mul_lt_mul'' hq hp zero_le_one zero_le_one
    linarith
  have z0 : 0 < z := pos_of_mul_pos_left (by rw [hz]; positivity) (by positivity)
  have Y1 : 1 ≤ tr (q - p) z 2 := by
    have : 0 ≤ (q - p) * z := mul_nonneg (by linarith) z0.le
    simp only [tr]
    linarith
  refine lt_of_lt_of_le ?_ (one_le_pow₀ Y1)
  have h6 := tr_closed hqp hz 6
  set X := tr (q - p) z 6
  have e1 : (q ^ 2 + 1) ^ 6 * (z ^ 4 * X) = q ^ 18 * (q ^ 4 + q ^ 2 + 1) + q ^ 8 := by
    calc _ = (z * (q ^ 2 + 1)) ^ 4 * ((q ^ 2 + 1) ^ 2 * X) := by ring
      _ = q ^ 18 * (q ^ 4 + q ^ 2 + 1) + (q * p) ^ 6 * q ^ 8 := by rw [hz, h6]; ring
      _ = _ := by rw [hqp]; ring
  refine lt_of_mul_lt_mul_left ?_ (by positivity : (0 : R) ≤ (q ^ 2 + 1) ^ 6)
  rw [e1, mul_one]
  obtain ⟨x, hx⟩ : ∃ x, x = q ^ 2 - 1 := ⟨_, rfl⟩
  have x0 : 0 < x := by rw [hx]; exact sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have x1 : 2 * x ≤ 1 := by rw [hx]; linarith
  have half : ∀ k, 2 * x ^ (k + 1) ≤ x ^ k := fun k => by
    calc 2 * x ^ (k + 1) = 2 * x * x ^ k := by ring
      _ ≤ 1 * x ^ k := mul_le_mul_of_nonneg_right x1 (by positivity)
      _ = _ := one_mul _
  have b2 := half 1
  have b3 := half 2
  have b4 := half 3
  have b5 := half 4
  have b6 := half 5
  have b7 := half 6
  have b8 := half 7
  have b9 := half 8
  have b10 := half 9
  have b11 := half 10
  have key : (q ^ 2 + 1) ^ 6 - (q ^ 18 * (q ^ 4 + q ^ 2 + 1) + q ^ 8) =
      (x + 2) ^ 6 - ((x + 1) ^ 11 + (x + 1) ^ 10 + (x + 1) ^ 9 + (x + 1) ^ 4) := by
    rw [hx]; ring
  have exp : (x + 2) ^ 6 - ((x + 1) ^ 11 + (x + 1) ^ 10 + (x + 1) ^ 9 + (x + 1) ^ 4) =
      60 + 158 * x + 98 * x ^ 2 - 213 * x ^ 3 - 607 * x ^ 4 - 828 * x ^ 5
        - 755 * x ^ 6 - 486 * x ^ 7 - 219 * x ^ 8 - 66 * x ^ 9 - 12 * x ^ 10 - 1 * x ^ 11 := by ring
  norm_num at b2 b3 b4 b5 b6 b7 b8 b9 b10 b11
  linarith

/-- **Open chain below ring, inverse crossings, every `q > 1`.** -/
theorem chain_lt_ring_inv (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (z - (q - p)) ^ 5 < (z - (q - p)) ^ 4 * tr (-(q - p)) (z - (q - p)) 6 := by
  have h6 := trInv_closed hqp hz 6
  have hw := zInv hqp hz
  set w := z - (q - p)
  set X := tr (-(q - p)) w 6
  have q0 : 0 < q := by linarith
  have p0 : 0 < p := pos_of_mul_pos_right (by rw [hqp]; exact one_pos) q0.le
  have w0 : 0 < w := pos_of_mul_pos_left (by rw [hw]; exact p0) (by positivity)
  rw [pow_succ]
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  refine lt_of_mul_lt_mul_left ?_ (by positivity : (0 : R) ≤ q ^ 6 * (q ^ 2 + 1) ^ 2)
  have e1 : q ^ 6 * (q ^ 2 + 1) ^ 2 * w = q ^ 7 + q ^ 5 := by
    calc _ = q ^ 6 * (q ^ 2 + 1) * (w * (q ^ 2 + 1)) := by ring
      _ = q * p * (q ^ 7 + q ^ 5) := by rw [hw]; ring
      _ = _ := by rw [hqp, one_mul]
  have e2 : q ^ 6 * (q ^ 2 + 1) ^ 2 * X = q ^ 4 + q ^ 2 + 1 + q ^ 14 := by
    calc _ = q ^ 6 * ((q ^ 2 + 1) ^ 2 * X) := by ring
      _ = (q * p) ^ 6 * (q ^ 4 + q ^ 2 + 1) + q ^ 14 := by rw [h6]; ring
      _ = _ := by rw [hqp]; ring
  rw [e1, e2]
  have a1 : q ^ 5 ≤ q ^ 7 := pow_le_pow_right₀ hq.le (by norm_num)
  have a2 : 0 ≤ (q ^ 7 - 1) ^ 2 := sq_nonneg _
  have a3 : 0 < q ^ 4 + q ^ 2 := by positivity
  have a4 : (q ^ 7 - 1) ^ 2 = q ^ 14 - 2 * q ^ 7 + 1 := by ring
  linarith

/-- **Open chain below ring, for the crossings themselves, every `q > 1`.** -/
theorem chain_lt_ring (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    z ^ 5 < z ^ 4 * tr (q - p) z 6 := by
  have h6 := tr_closed hqp hz 6
  set X := tr (q - p) z 6
  have q0 : 0 < q := by linarith
  have z0 : 0 < z := pos_of_mul_pos_left (by rw [hz]; positivity) (by positivity)
  rw [pow_succ]
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  refine lt_of_mul_lt_mul_left ?_ (by positivity : (0 : R) ≤ (q ^ 2 + 1) ^ 2)
  have e1 : (q ^ 2 + 1) ^ 2 * z = q ^ 5 + q ^ 3 := by linear_combination (q ^ 2 + 1) * hz
  rw [e1, h6]
  have a1 : q ^ 5 ≤ q ^ 10 := pow_le_pow_right₀ hq.le (by norm_num)
  have a2 : q ^ 3 ≤ q ^ 8 := pow_le_pow_right₀ hq.le (by norm_num)
  have a3 : 0 < q ^ 6 := by positivity
  have a4 : 0 ≤ (-p) ^ 6 * q ^ 2 := by
    have : (-p) ^ 6 * q ^ 2 = (p ^ 3 * q) ^ 2 := by ring
    rw [this]; exact sq_nonneg _
  have a5 : q ^ 6 * (q ^ 4 + q ^ 2 + 1) = q ^ 10 + q ^ 8 + q ^ 6 := by ring
  linarith

end Compare

section Selection

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p z : R}

/-- The paper's table of candidates, with the trace of each word in the place of `Φ₁`. The logarithm
is increasing, so the order is the same. Both localised candidates are three pairs. -/
noncomputable def traceContext (q h z : R) : BenzeneThreadingEmergenceContext R where
  n_shared_threading := 12
  n_shared_threading_def := rfl
  n_shared_localised := 6
  n_shared_localised_def := rfl
  symmetry_order := Fintype.card (DihedralGroup 6)
  symmetry_order_def := rfl
  q := q
  alexander_weight := q ^ 2 + 1 + Ring.inverse (q ^ 2)
  alexander_weight_def := rfl
  Phi1_config
    | .threading => z ^ 4 * tr h z 6
    | .kekule => tr h z 2 ^ 3
    | .dewar => tr h z 2 ^ 3

/-- **The selection hypothesis holds for the inverse crossings, at every `q > 1`.** -/
theorem selection_inv (hq : 1 < q) (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    BenzeneThreadingSelection (traceContext q (-(q - p)) (z - (q - p))) where
  threading_minimises
    | .threading => le_rfl
    | .kekule => (ring_lt_bonds_inv hq hqp hz (by norm_num)).le
    | .dewar => (ring_lt_bonds_inv hq hqp hz (by norm_num)).le

/-- **The selection hypothesis holds for the crossings themselves, when `1 < q` and `2 q² ≤ 3`.** -/
theorem selection (hq : 1 < q) (hq2 : 2 * q ^ 2 ≤ 3) (hqp : q * p = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) : BenzeneThreadingSelection (traceContext q (q - p) z) where
  threading_minimises
    | .threading => le_rfl
    | .kekule => (ring_lt_bonds hq hq2 hqp hz 3).le
    | .dewar => (ring_lt_bonds hq hq2 hqp hz 3).le

end Selection

end QOU.Molecular.RingOfElectrons
