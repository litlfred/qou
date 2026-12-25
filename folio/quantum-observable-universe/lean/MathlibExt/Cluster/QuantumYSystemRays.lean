import MathlibExt.Cluster.QuantumYSystem
import MathlibExt.Cluster.QuantumRankTwoPeriodicity

/-!
# The ray identities of a quantum Y-system of finite type

Let `x` be a quantum Y-system in which every second index has one factor and the others have
`c = 1, 2` or `3` (types `A₂`, `B₂`, `G₂`). A ray is a solution of the tropical recursion with a
value `-1` followed by `0`. For each kind of ray the product of the mutation factors over one
period is `1`.

* `even_one`, `even_two`, `even_three`: the ray starts at an index with one factor. All factors
  occur in full, so they are monomials, and the product is computed by exchanging neighbours.
* `odd_two`, `odd_three`: the ray starts at an index with `c` factors. Then the identity is, up to
  powers of `q`, `(1 + x₋₁) x₂ = (1 + x₃)(1 + x₁)` in type `B₂` and
  `(1 + x₋₁)(1 + x₃) = (1 + x₁)(1 + x₅)` in type `G₂`. In type `G₂` both `1 + q x₋₁` and
  `1 + q⁻¹ x₅` are divisible from the left by the same Laurent polynomial (`leftFactor`).

These are the relations behind the polygons of Fock and Goncharov, Proposition 3.8, for the
coordinates outside the two mutated vertices.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*,
  Ann. Sci. ÉNS 42 (2009), Lemma 3.9 and Proposition 3.8. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumYSystem

open QuantumMutation QuantumRankTwo

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {Q : ℤ → Rˣ} {r : ℤ → ℤ} {κ : Rˣ} {x : ℤ → Aˣ} {u : ℤ → ℤ → Aˣ}

theorem Params.r_add (hp : Params Q r κ) (t k : ℤ) : r (t + 2 * k) = r t := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i ih => rw [← ih, show t + 2 * ((i : ℤ) + 1) = (t + 2 * i + 1) + 1 by ring, hp.perR]
                 congr 1; ring
  | pred i ih => rw [← ih, show t + 2 * (-(i : ℤ)) = (t + 2 * -i - 1) + 1 by ring, hp.perR]
                 congr 1; ring

theorem Params.Q_add (hp : Params Q r κ) (t k : ℤ) : Q (t + 2 * k) = Q t := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i ih => rw [← ih, show t + 2 * ((i : ℤ) + 1) = (t + 2 * i + 1) + 1 by ring, hp.perQ]
                 congr 1; ring
  | pred i ih => rw [← ih, show t + 2 * (-(i : ℤ)) = (t + 2 * -i - 1) + 1 by ring, hp.perQ]
                 congr 1; ring

/-- The other order of the exchange relation. -/
theorem YSystem.rel' (hp : Params Q r κ) (h : YSystem Q r κ x u) (t : ℤ) :
    (shift (u t) (-r t))⁻¹ = x (t + 1) * x (t - 1) := by
  have h1 := h.prev_mul_shift hp t (-r t)
  have h2 := shift_add (u t) (r t) (-r t)
  rw [add_neg_cancel, shift_zero, ← h1, ← h.rel t] at h2
  rw [inv_eq_iff_mul_eq_one]
  have : x (t - 1) * (x (t + 1) * x (t - 1) * shift (u t) (-r t)) * (x (t - 1))⁻¹ = 1 := by
    rw [h2]; group
  have := (mul_inv_eq_one.1 this)
  have h3 : shift (u t) (-r t) = (x (t + 1) * x (t - 1))⁻¹ := by
    have := mul_left_cancel (this.trans (mul_one _).symm)
    exact (inv_eq_of_mul_eq_one_right this).symm
  rw [h3, inv_mul_cancel]

/-- All `r t` factors at once: a monomial. -/
theorem YSystem.factor_full (hp : Params Q r κ) (h : YSystem Q r κ x u) {t : ℤ} (hr : 0 ≤ r t) :
    factor (Q t) (x t) (u t) (r t)
      = (x (t + 1) * x (t - 1))⁻¹ * (sc A (κ ^ (-r t)) * x t ^ r t) := by
  rw [factor_of_nonneg_aux hr, ← h.rel' hp, inv_inv, ← hp.pow t, ← zpow_mul]
  congr 4; ring_nf

theorem shift_neg_two {G : Type*} [Group G] (t : ℤ → G) :
    shift t (-2) = (t (-1))⁻¹ * (t (-2))⁻¹ := rfl

theorem YSystem.factor_two (hp : Params Q r κ) (h : YSystem Q r κ x u) {t : ℤ} (hr : r t = 1) :
    factor (Q t) (x t) (u t) 2
      = (x (t + 1) ^ 2 * x (t - 1) ^ 2)⁻¹ * (sc A (κ ^ (-4 : ℤ)) * x t ^ 2) := by
  have hQ : Q t = κ := by simpa [hr] using hp.pow t
  have e1 := h.rel' hp t
  have e2 : x (t - 1) * (u t (-2))⁻¹ = (u t (-1))⁻¹ * x (t - 1) := by
    have h1 : x (t - 1) * (u t (-1))⁻¹ * (x (t - 1))⁻¹ = (u t (-1 + r t))⁻¹ := by
      have := h.prev_mul_shift hp t (-1)
      rwa [shift_neg_one, shift_neg_one] at this
    have h2 : x (t - 1) * ((u t (-1))⁻¹ * (u t (-2))⁻¹) * (x (t - 1))⁻¹
        = (u t (-1 + r t))⁻¹ * (u t (-2 + r t))⁻¹ := by
      have := h.prev_mul_shift hp t (-2)
      rwa [shift_neg_two, shift_neg_two] at this
    rw [← h1, hr] at h2
    rw [mul_inv_eq_iff_eq_mul] at h2
    have h3 : x (t - 1) * (u t (-1))⁻¹ * (u t (-2))⁻¹
        = x (t - 1) * (u t (-1))⁻¹ * ((x (t - 1))⁻¹ * (u t (-2 + 1))⁻¹ * x (t - 1)) := by
      rw [mul_assoc, h2]; group
    have h4 := mul_left_cancel h3
    rw [h4]; norm_num; group
  rw [hr, shift_neg_one, inv_inv] at e1
  have e3 : shift (u t) (-2) = (u t (-1))⁻¹ * (u t (-2))⁻¹ := shift_neg_two _
  have e4 : u t (-2) = (x (t - 1))⁻¹ * u t (-1) * x (t - 1) := by
    have : (u t (-2))⁻¹ = (x (t - 1))⁻¹ * (u t (-1))⁻¹ * x (t - 1) := by
      rw [mul_assoc, eq_inv_mul_iff_mul_eq]; exact e2
    rw [← inv_inv (u t (-2)), this]; group
  rw [factor_of_nonneg_aux (by norm_num), hQ, e3, ← mul_inv_rev, ← ((h.factors t).commute _ _).eq,
    e4, e1]
  congr 1
  group

/-- Neighbours form a Laurent pair. -/
theorem YSystem.pair (h : YSystem Q r κ x u) {t n : ℤ} (hn : t + 1 = n) :
    LaurentPair ((κ : R) ^ 2) (((κ⁻¹ : Rˣ) : R) ^ 2) (x t : A) ((x t)⁻¹ : Aˣ) (x n : A)
      ((x n)⁻¹ : Aˣ) where
  st := by rw [← mul_pow, Units.mul_inv, one_pow]
  aa' := Units.mul_inv _
  a'a := Units.inv_mul _
  bb' := Units.mul_inv _
  b'b := Units.inv_mul _
  ab := by
    subst hn
    have := congrArg Units.val (h.comm t)
    rw [Units.val_mul, Units.val_mul (sc A _), sc_val, Units.val_mul] at this
    rw [this]; rfl

theorem YSystem.val_one (hp : Params Q r κ) (h : YSystem Q r κ x u) {m t n : ℤ} (hr : r t = 1)
    (hm : t - 1 = m) (hn : t + 1 = n) : ((factor (Q t) (x t) (u t) 1 : Aˣ) : A)
      = ((κ⁻¹ : Rˣ) : R) • (((x m)⁻¹ : Aˣ) * (((x n)⁻¹ : Aˣ) * (x t : A))) := by
  have := h.factor_full hp (t := t) (by omega)
  rw [hr, hm, hn] at this
  rw [this, Units.val_mul, Units.val_mul, sc_val, mul_smul_comm, mul_inv_rev, Units.val_mul,
    mul_assoc, zpow_one, zpow_neg_one]

theorem YSystem.val_two (hp : Params Q r κ) (h : YSystem Q r κ x u) {m t n : ℤ} (hr : r t = 1)
    (hm : t - 1 = m) (hn : t + 1 = n) : ((factor (Q t) (x t) (u t) 2 : Aˣ) : A)
      = ((κ⁻¹ : Rˣ) : R) ^ 4 • (((x m)⁻¹ : Aˣ) * (((x m)⁻¹ : Aˣ) * (((x n)⁻¹ : Aˣ)
        * (((x n)⁻¹ : Aˣ) * ((x t : A) * x t))))) := by
  rw [h.factor_two hp hr, hm, hn, Units.val_mul, Units.val_mul, sc_val, mul_smul_comm, mul_inv_rev,
    show κ ^ (-4 : ℤ) = κ⁻¹ ^ 4 by group, Units.val_pow_eq_pow_val, pow_two, pow_two, pow_two]
  simp only [mul_inv_rev, Units.val_mul, mul_assoc]

theorem YSystem.val_full (hp : Params Q r κ) (h : YSystem Q r κ x u) {m t n : ℤ} {c : ℕ}
    (hr : r t = c) (hm : t - 1 = m) (hn : t + 1 = n) :
    ((factor (Q t) (x t) (u t) c : Aˣ) : A)
      = ((κ⁻¹ : Rˣ) : R) ^ c • (((x m)⁻¹ : Aˣ) * (((x n)⁻¹ : Aˣ) * (x t : A) ^ c)) := by
  have := h.factor_full hp (t := t) (by omega)
  rw [hr, hm, hn] at this
  rw [this, Units.val_mul, Units.val_mul, sc_val, mul_smul_comm, mul_inv_rev, Units.val_mul,
    mul_assoc, zpow_natCast, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val]

theorem smul_one_eq {s : R} (h : s = 1) : s • (1 : A) = 1 := by rw [h, one_smul]

/-- Normal form of a word in the `x t`, by exchanging neighbours. -/
macro "words" L₁:term "," L₂:term "," L₃:term "," L₄:term : tactic => `(tactic|
  simp only [mul_assoc, mul_one, one_mul, pow_succ, pow_zero, smul_smul, smul_mul_assoc,
    mul_smul_comm,
    ($L₁).ab, ($L₁).ab', ($L₁).a'b, ($L₁).a'b', ($L₁).aa', ($L₁).a'a, ($L₁).bb', ($L₁).b'b,
    ($L₁).assoc_ab, ($L₁).assoc_ab', ($L₁).assoc_a'b, ($L₁).assoc_a'b',
    ($L₁).assoc_aa', ($L₁).assoc_a'a, ($L₁).assoc_bb', ($L₁).assoc_b'b,
    ($L₂).ab, ($L₂).ab', ($L₂).a'b, ($L₂).a'b', ($L₂).aa', ($L₂).a'a, ($L₂).bb', ($L₂).b'b,
    ($L₂).assoc_ab, ($L₂).assoc_ab', ($L₂).assoc_a'b, ($L₂).assoc_a'b',
    ($L₂).assoc_aa', ($L₂).assoc_a'a, ($L₂).assoc_bb', ($L₂).assoc_b'b,
    ($L₃).ab, ($L₃).ab', ($L₃).a'b, ($L₃).a'b', ($L₃).aa', ($L₃).a'a, ($L₃).bb', ($L₃).b'b,
    ($L₃).assoc_ab, ($L₃).assoc_ab', ($L₃).assoc_a'b, ($L₃).assoc_a'b',
    ($L₃).assoc_aa', ($L₃).assoc_a'a, ($L₃).assoc_bb', ($L₃).assoc_b'b,
    ($L₄).ab, ($L₄).ab', ($L₄).a'b, ($L₄).a'b', ($L₄).aa', ($L₄).a'a, ($L₄).bb', ($L₄).b'b,
    ($L₄).assoc_ab, ($L₄).assoc_ab', ($L₄).assoc_a'b, ($L₄).assoc_a'b',
    ($L₄).assoc_aa', ($L₄).assoc_a'a, ($L₄).assoc_bb', ($L₄).assoc_b'b])

/-- The recursion of Fock and Goncharov, started at an index with one factor. -/
theorem YSystem.isYSystem (hp : Params Q r κ) (h : YSystem Q r κ x u) {c : ℕ} (hc : c ≠ 0)
    (h0 : r 0 = 1) (h1 : r 1 = c) : IsYSystem (Q 1 : R) c x where
  even m hm := by
    obtain ⟨k, rfl⟩ := hm
    have hr : r (k + k) = 1 := by rw [← h0, ← hp.r_add 0 k]; congr 1; ring
    have hQ : Q (k + k) = Q 1 ^ c := by
      have e1 := hp.pow (k + k); have e2 := hp.pow 1
      rw [hr, zpow_one] at e1; rw [e1, ← e2, h1, zpow_natCast]
    rw [← Units.val_mul, h.rel, hr, shift_one, h.factors, hQ]
    obtain ⟨c, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hc
    simp [evenFactor]
  odd m hm := by
    obtain ⟨k, rfl⟩ := hm
    have hr : r (2 * k + 1) = c := by rw [← h1, ← hp.r_add 1 k]; congr 1; ring
    have hQ : Q (2 * k + 1) = Q 1 := by rw [← hp.Q_add 1 k]; congr 1; ring
    rw [← Units.val_mul, h.rel, hr]
    clear hr h1 hc
    induction c with
    | zero => simp [oddFactor]
    | succ c ih =>
      rw [Nat.cast_succ, shift_add_one, Units.val_mul, ih, oddFactor, h.factors, hQ]
      congr 3
  comm := by
    have := congrArg Units.val (h.comm 1)
    rw [Units.val_mul, Units.val_mul (sc A _), sc_val, Units.val_mul] at this
    rw [show (2 : ℤ) = 1 + 1 by norm_num, this, ← hp.pow 1, h1]
    congr 1
    rw [← zpow_mul, ← Units.val_pow_eq_pow_val, ← zpow_natCast]; congr 2; push_cast; ring

section Even

variable (hp : Params Q r κ) (h : YSystem Q r κ x u)
include hp h

/-- Type `A₂`: the exponents are `-1, 0, 1, 1, 0`. -/
theorem even_one (h0 : r 0 = 1) (h1 : r 1 = (1 : ℕ)) (hx : x 4 = x (-1)) :
    factor (Q 0) (x 0) (u 0) (-1) * factor (Q 2) (x 2) (u 2) 1
      * factor (Q 3) (x 3) (u 3) (1 : ℕ) = 1 := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have h3 : r 3 = (1 : ℕ) := by rw [← h1, ← hp.r_add 1 1]; norm_num
  have f0 := h.rel 0
  rw [h0, shift_one, show (0 : ℤ) - 1 = -1 by norm_num, zero_add, ← hx] at f0
  have hK : (κ : R) * ((κ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  ext
  rw [Units.val_mul, Units.val_mul, factor_of_nonpos (by norm_num), neg_neg, shift_one, ← f0,
    Units.val_mul, h.val_one hp h2 (m := 1) (n := 3) rfl rfl,
    h.val_full hp h3 (m := 2) (n := 4) rfl rfl, Units.val_one]
  have L1 := h.pair (t := 1) (n := 2) rfl
  have L2 := h.pair (t := 2) (n := 3) rfl
  have L3 := h.pair (t := 3) (n := 4) rfl
  words L1, L2, L3, L3
  refine smul_one_eq (R := R) (A := A) ?_
  grind

/-- Type `B₂`: the exponents are `-1, 0, 1, 2, 1, 0`. -/
theorem even_two (h0 : r 0 = 1) (h1 : r 1 = (2 : ℕ)) (hx : x 5 = x (-1)) :
    factor (Q 0) (x 0) (u 0) (-1) * factor (Q 2) (x 2) (u 2) 1
      * factor (Q 3) (x 3) (u 3) (2 : ℕ) * factor (Q 4) (x 4) (u 4) 1 = 1 := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have h4 : r 4 = 1 := by rw [← h0, ← hp.r_add 0 2]; norm_num
  have h3 : r 3 = (2 : ℕ) := by rw [← h1, ← hp.r_add 1 1]; norm_num
  have f0 := h.rel 0
  rw [h0, shift_one, show (0 : ℤ) - 1 = -1 by norm_num, zero_add, ← hx] at f0
  have hK : (κ : R) * ((κ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  ext
  rw [Units.val_mul, Units.val_mul, Units.val_mul, factor_of_nonpos (by norm_num), neg_neg,
    shift_one, ← f0, Units.val_mul, h.val_one hp h2 (m := 1) (n := 3) rfl rfl,
    h.val_full hp h3 (m := 2) (n := 4) rfl rfl, h.val_one hp h4 (m := 3) (n := 5) rfl rfl,
    Units.val_one]
  have L1 := h.pair (t := 1) (n := 2) rfl
  have L2 := h.pair (t := 2) (n := 3) rfl
  have L3 := h.pair (t := 3) (n := 4) rfl
  have L4 := h.pair (t := 4) (n := 5) rfl
  words L1, L2, L3, L4
  refine smul_one_eq (R := R) (A := A) ?_
  grind

/-- Type `G₂`: the exponents are `-1, 0, 1, 3, 2, 3, 1, 0`. -/
theorem even_three (h0 : r 0 = 1) (h1 : r 1 = (3 : ℕ)) (hx : x 7 = x (-1)) :
    factor (Q 0) (x 0) (u 0) (-1) * factor (Q 2) (x 2) (u 2) 1
      * factor (Q 3) (x 3) (u 3) (3 : ℕ) * factor (Q 4) (x 4) (u 4) 2
      * factor (Q 5) (x 5) (u 5) (3 : ℕ) * factor (Q 6) (x 6) (u 6) 1 = 1 := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have h4 : r 4 = 1 := by rw [← h0, ← hp.r_add 0 2]; norm_num
  have h6 : r 6 = 1 := by rw [← h0, ← hp.r_add 0 3]; norm_num
  have h3 : r 3 = (3 : ℕ) := by rw [← h1, ← hp.r_add 1 1]; norm_num
  have h5 : r 5 = (3 : ℕ) := by rw [← h1, ← hp.r_add 1 2]; norm_num
  have f0 := h.rel 0
  rw [h0, shift_one, show (0 : ℤ) - 1 = -1 by norm_num, zero_add, ← hx] at f0
  have hK : (κ : R) * ((κ⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  ext
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul,
    factor_of_nonpos (by norm_num), neg_neg,
    shift_one, ← f0, Units.val_mul, h.val_one hp h2 (m := 1) (n := 3) rfl rfl,
    h.val_full hp h3 (m := 2) (n := 4) rfl rfl, h.val_two hp h4 (m := 3) (n := 5) rfl rfl,
    h.val_full hp h5 (m := 4) (n := 6) rfl rfl, h.val_one hp h6 (m := 5) (n := 7) rfl rfl,
    Units.val_one]
  have L1 := h.pair (t := 1) (n := 2) rfl
  have L3 := h.pair (t := 3) (n := 4) rfl
  have L4 := h.pair (t := 4) (n := 5) rfl
  have L5 := h.pair (t := 5) (n := 6) rfl
  have L6 := h.pair (t := 6) (n := 7) rfl
  words L1, L1, L1, L1
  words L3, L4, L5, L6
  refine smul_one_eq (R := R) (A := A) ?_
  grind

end Even

section Odd

/-- Type `B₂`, in Laurent monomials. -/
theorem core_odd_two {q p : R} (hqp : q * p = 1) {a a' b b' : A}
    (L : LaurentPair ((q ^ 2) ^ 2) ((p ^ 2) ^ 2) a a' b b') :
    1 + q • ((1 + q ^ 2 • ((1 + q • a) * (1 + q ^ 3 • a) * b')) * a')
      = (1 + p • (a' * (1 + q ^ 2 • b))) * b' * (1 + p • a) := by
  laurent L

/-- Type `G₂`: the common left factor of `1 + q x₋₁` and `1 + q⁻¹ x₅`. -/
def leftFactor (q p : R) (a a' b' : A) : A :=
  q • ((1 + q ^ 3 • (b' * ((1 + p ^ 5 • a) * (1 + p ^ 3 • a)))) * a')

theorem core_odd_three_left {q p : R} (hqp : q * p = 1) {a a' b b' : A}
    (L : LaurentPair ((q ^ 3) ^ 2) ((p ^ 3) ^ 2) a a' b b') :
    1 + q • ((1 + q ^ 3 • ((1 + q • a) * (1 + q ^ 3 • a) * (1 + q ^ 5 • a) * b')) * a')
      = leftFactor q p a a' b' * (1 + p • a) := by
  unfold leftFactor
  laurent L

theorem core_odd_three_mid {q p : R} (hqp : q * p = 1) {a a' b b' : A}
    (L : LaurentPair ((q ^ 3) ^ 2) ((p ^ 3) ^ 2) a a' b b') {y : A}
    (hy : y = a' * (1 + q ^ 3 • b)) :
    y * leftFactor q p a a' b'
      = p • (1 + q ^ 3 • (b' * ((1 + q ^ 3 • y) * (1 + q ^ 5 • y)))) := by
  subst hy
  unfold leftFactor
  laurent L

theorem YSystem.val_u (h : YSystem Q r κ x u) (t i : ℤ) :
    (u t i : A) = 1 + ((Q t ^ (2 * i + 1) : Rˣ) : R) • (x t : A) := h.factors t i

/-- One factor, for any `r t`. -/
theorem YSystem.val_single (h : YSystem Q r κ x u) (t : ℤ) :
    ((factor (Q t) (x t) (u t) 1 : Aˣ) : A)
      = (((Q t)⁻¹ : Rˣ) : R) • ((x t : A) * ((u t (-1))⁻¹ : Aˣ)) := by
  rw [factor_of_nonneg_aux (by norm_num), shift_neg_one, Units.val_mul, Units.val_mul, sc_val,
    mul_smul_comm, zpow_one, mul_one, zpow_neg_one, ← Units.val_mul, ← Units.val_mul,
    ((h.factors t).self_commute (-1)).inv_right.eq]

variable (hp : Params Q r κ) (h : YSystem Q r κ x u)
include hp h

/-- The two terms before `x 1`, as Laurent polynomials in `x 1`, `x 2`. -/
theorem odd_start (h0 : r 0 = 1) : (x 0 : A) = (shift (u 1) (r 1) : Aˣ) * ((x 2)⁻¹ : Aˣ) ∧
    (u (-1) 0 : A) = 1 + (Q 1 : R) • ((1 + (κ : R) • (x 0 : A)) * ((x 1)⁻¹ : Aˣ)) ∧
    (x 3 : A) = ((x 1)⁻¹ : Aˣ) * (1 + (κ : R) • (x 2 : A)) := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have q0 : Q 0 = κ := by simpa [h0] using hp.pow 0
  have q2 : Q 2 = κ := by simpa [h2] using hp.pow 2
  have qm : Q (-1) = Q 1 := by rw [← hp.Q_add 1 (-1)]; norm_num
  have e0 := h.rel 0
  have e1 := h.rel 1
  have e2 := h.rel 2
  rw [h0, shift_one, show (0 : ℤ) - 1 = -1 by norm_num, zero_add] at e0
  rw [show (1 : ℤ) - 1 = 0 by norm_num, show (1 : ℤ) + 1 = 2 by norm_num] at e1
  rw [h2, shift_one, show (2 : ℤ) - 1 = 1 by norm_num, show (2 : ℤ) + 1 = 3 by norm_num] at e2
  refine ⟨?_, ?_, ?_⟩
  · rw [← Units.val_mul, ← e1, mul_inv_cancel_right]
  · have v0 := h.val_u 0 0
    rw [← e0, q0] at v0
    rw [h.val_u, qm]
    simp only [mul_zero, zero_add, zpow_one] at v0 ⊢
    rw [← v0, Units.val_mul, Units.mul_inv_cancel_right]
  · have v2 := h.val_u 2 0
    rw [← e2, q2] at v2
    simp only [mul_zero, zero_add, zpow_one] at v2
    rw [← v2, Units.val_mul, Units.inv_mul_cancel_left]

/-- Type `B₂`: the exponents are `-1, 0, 1, 1, 1, 0`, from the index `-1` on. -/
theorem odd_two (h0 : r 0 = 1) (h1 : r 1 = (2 : ℕ)) :
    factor (Q (-1)) (x (-1)) (u (-1)) (-1) * factor (Q 1) (x 1) (u 1) 1
      * factor (Q 2) (x 2) (u 2) 1 * factor (Q 3) (x 3) (u 3) 1 = 1 := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have q3 : Q 3 = Q 1 := by rw [← hp.Q_add 1 1]; norm_num
  have hκ : κ = Q 1 ^ 2 := by rw [← hp.pow 1, h1]; rfl
  obtain ⟨s0, s1, s3⟩ := odd_start hp h h0
  have hK : (Q 1 : R) * (((Q 1)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  have L1 := h.pair (t := 1) (n := 2) rfl
  have L2 := h.pair (t := 2) (n := 3) rfl
  have hF : ((shift (u 1) (r 1) : Aˣ) : A)
      = (1 + (Q 1 : R) • (x 1 : A)) * (1 + (Q 1 : R) ^ 3 • (x 1 : A)) := by
    rw [h1]
    change ((1 * u 1 0 * u 1 1 : Aˣ) : A) = _
    rw [one_mul, Units.val_mul, h.val_u, h.val_u]
    norm_num
    (try rfl)
  have k1 : ((κ⁻¹ : Rˣ) : R) = (((Q 1)⁻¹ : Rˣ) : R) ^ 2 := by rw [hκ]; simp [← inv_pow]
  have k0 : (κ : R) = (Q 1 : R) ^ 2 := by rw [hκ]; rfl
  have key : (u (-1) 0 : A) = (u 3 (-1) : A) * ((x 2)⁻¹ : Aˣ) * u 1 (-1) := by
    rw [k1, k0] at L1
    have p1 : ∀ t, Q t = Q 1 → (u t (-1) : A) = 1 + (((Q 1)⁻¹ : Rˣ) : R) • (x t : A) := by
      intro t ht; rw [h.val_u, ht]; norm_num
    rw [s1, s0, hF, p1 1 rfl, p1 3 q3, s3, k0]
    exact core_odd_two hK L1
  ext
  rw [Units.val_mul, Units.val_mul, Units.val_mul, factor_of_nonpos (by norm_num), neg_neg,
    shift_one, key, h.val_single 1, h.val_one hp h2 (m := 1) (n := 3) rfl rfl, h.val_single 3,
    Units.val_one, q3]
  have c1 : (u 1 (-1) : A) * (x 1 : A) = x 1 * u 1 (-1) := by
    rw [← Units.val_mul, ← Units.val_mul, ((h.factors 1).self_commute (-1)).eq]
  have c1' : ∀ z : A, (u 1 (-1) : A) * ((x 1 : A) * z) = x 1 * (u 1 (-1) * z) := fun z => by
    rw [← mul_assoc, c1, mul_assoc]
  words L1, L2, L2, L2
  simp only [c1', Units.mul_inv_cancel_left]
  words L1, L2, L2, L2
  rw [Units.mul_inv]
  refine smul_one_eq (R := R) (A := A) ?_
  rw [k0, k1]
  grind

/-- Type `G₂`: the exponents are `-1, 0, 1, 1, 2, 1, 1, 0`, from the index `-1` on. -/
theorem odd_three (h0 : r 0 = 1) (h1 : r 1 = (3 : ℕ)) :
    factor (Q (-1)) (x (-1)) (u (-1)) (-1) * factor (Q 1) (x 1) (u 1) 1
      * factor (Q 2) (x 2) (u 2) 1 * factor (Q 3) (x 3) (u 3) 2
      * factor (Q 4) (x 4) (u 4) 1 * factor (Q 5) (x 5) (u 5) 1 = 1 := by
  have h2 : r 2 = 1 := by rw [← h0, ← hp.r_add 0 1]; norm_num
  have h4 : r 4 = 1 := by rw [← h0, ← hp.r_add 0 2]; norm_num
  have h3 : r 3 = (3 : ℕ) := by rw [← h1, ← hp.r_add 1 1]; norm_num
  have q3 : Q 3 = Q 1 := by rw [← hp.Q_add 1 1]; norm_num
  have q5 : Q 5 = Q 1 := by rw [← hp.Q_add 1 2]; norm_num
  have q4 : Q 4 = κ := by simpa [h4] using hp.pow 4
  have hκ : κ = Q 1 ^ 3 := by rw [← hp.pow 1, h1]; rfl
  obtain ⟨s0, s1, s3⟩ := odd_start hp h h0
  have hK : (Q 1 : R) * (((Q 1)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  have L1 := h.pair (t := 1) (n := 2) rfl
  have L2 := h.pair (t := 2) (n := 3) rfl
  have L3 := h.pair (t := 3) (n := 4) rfl
  have L4 := h.pair (t := 4) (n := 5) rfl
  have hF : ∀ t, r t = (3 : ℕ) → Q t = Q 1 → ((shift (u t) (r t) : Aˣ) : A)
      = (1 + (Q 1 : R) • (x t : A)) * (1 + (Q 1 : R) ^ 3 • (x t : A))
        * (1 + (Q 1 : R) ^ 5 • (x t : A)) := by
    intro t ht hq
    rw [ht]
    change ((1 * u t 0 * u t 1 * u t 2 : Aˣ) : A) = _
    rw [one_mul, Units.val_mul, Units.val_mul, h.val_u, h.val_u, h.val_u, hq]
    norm_num
    (try rfl)
  have k1 : ((κ⁻¹ : Rˣ) : R) = (((Q 1)⁻¹ : Rˣ) : R) ^ 3 := by rw [hκ]; simp [← inv_pow]
  have k0 : (κ : R) = (Q 1 : R) ^ 3 := by rw [hκ]; rfl
  -- the terms `x 4` and `x 5`
  have s4 : (x 4 : A) = ((x 2)⁻¹ : Aˣ) * (shift (u 3) (r 3) : Aˣ) := by
    rw [← h.rel 3, show (3 : ℤ) - 1 = 2 by norm_num, show (3 : ℤ) + 1 = 4 by norm_num,
      Units.val_mul, Units.inv_mul_cancel_left]
  have s5 : (x 5 : A) = ((x 3)⁻¹ : Aˣ) * (1 + (κ : R) • (x 4 : A)) := by
    have e4 := h.rel 4
    rw [h4, shift_one, show (4 : ℤ) - 1 = 3 by norm_num, show (4 : ℤ) + 1 = 5 by norm_num] at e4
    have v4 := h.val_u 4 0
    rw [← e4, q4] at v4
    simp only [mul_zero, zero_add, zpow_one] at v4
    rw [← v4, Units.val_mul, Units.inv_mul_cancel_left]
  -- the common left factor
  set g : A := leftFactor (Q 1 : R) (((Q 1)⁻¹ : Rˣ) : R) (x 1 : A) ((x 1)⁻¹ : Aˣ) ((x 2)⁻¹ : Aˣ)
    with hg
  have p1 : ∀ t, Q t = Q 1 → (u t (-1) : A) = 1 + (((Q 1)⁻¹ : Rˣ) : R) • (x t : A) := by
    intro t ht; rw [h.val_u, ht]; norm_num
  have p0 : (u 3 0 : A) = 1 + (Q 1 : R) • (x 3 : A) := by rw [h.val_u, q3]; norm_num
  have key : (u (-1) 0 : A) = g * u 1 (-1) := by
    rw [k1, k0] at L1
    rw [s1, s0, hF 1 h1 rfl, p1 1 rfl, k0]
    exact core_odd_three_left hK L1
  have key' : (u 5 (-1) : A) = g * u 3 0 := by
    have hm := core_odd_three_mid (y := (x 3 : A)) hK (by rw [k1, k0] at L1; exact L1)
      (by rw [s3, k0])
    apply (x 3).isUnit.mul_left_cancel
    rw [← mul_assoc, ← hg] at *
    rw [hm, p1 5 q5, p0, s5, s4, hF 3 h3 q3, k0, mul_add, mul_smul_comm, ← mul_assoc,
      Units.mul_inv, one_mul]
    simp only [mul_add, add_mul, mul_one, one_mul, smul_add, smul_smul, smul_mul_assoc,
      mul_smul_comm, mul_assoc]
    match_scalars <;> grind
  -- two of the three factors at the index `3`
  have f3 : ((factor (Q 3) (x 3) (u 3) 2 : Aˣ) : A) = (((Q 1)⁻¹ : Rˣ) : R) ^ 4 •
      (((x 2)⁻¹ : Aˣ) * ((u 3 0 : A) * (((x 4)⁻¹ : Aˣ) * ((x 3 : A) * x 3)))) := by
    have e := h.rel' hp 3
    have e1 := shift_add_one (u 3) (-3)
    have c := ((h.factors 3).shift_comm (-3) (-3 + 1)).eq
    have c' : Commute (shift (u 3) (-3)) (u 3 (-3)) := by
      have : u 3 (-3) = (shift (u 3) (-3))⁻¹ * shift (u 3) (-3 + 1) := by
        rw [e1, inv_mul_cancel_left]
      rw [this]
      exact (Commute.refl _).inv_right.mul_right c
    rw [h3, show (3 : ℤ) - 1 = 2 by norm_num, show (3 : ℤ) + 1 = 4 by norm_num] at e
    have e2 : shift (u 3) (-2) = u 3 (-3) * ((x 2)⁻¹ * (x 4)⁻¹) := by
      rw [← mul_inv_rev, ← e, inv_inv]
      exact e1.trans c'.eq
    have hV : (u 3 (-3) : A) * ((x 2)⁻¹ : Aˣ) = ((x 2)⁻¹ : Aˣ) * u 3 0 := by
      rw [h.val_u, p0, q3, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, L2.a'b, smul_smul, k1,
        mul_one, one_mul, show Q 1 ^ (2 * (-3 : ℤ) + 1) = (Q 1)⁻¹ ^ 5 by group,
        Units.val_pow_eq_pow_val]
      congr 2
      grind
    rw [factor_of_nonneg_aux (by norm_num), e2, Units.val_mul, Units.val_mul, Units.val_mul,
      Units.val_mul (sc A _), sc_val, q3, mul_smul_comm, ← mul_assoc (u 3 (-3) : A), hV]
    rw [show Q 1 ^ (-((2 : ℤ) * 2)) = (Q 1)⁻¹ ^ 4 by group]
    simp only [mul_assoc, Units.val_pow_eq_pow_val]
    rw [zpow_two, Units.val_mul]
  ext
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul,
    factor_of_nonpos (by norm_num), neg_neg,
    shift_one, key, h.val_single 1, h.val_one hp h2 (m := 1) (n := 3) rfl rfl, f3,
    h.val_one hp h4 (m := 3) (n := 5) rfl rfl, h.val_single 5, Units.val_one, q5]
  have c1 : (u 1 (-1) : A) * (x 1 : A) = x 1 * u 1 (-1) := by
    rw [← Units.val_mul, ← Units.val_mul, ((h.factors 1).self_commute (-1)).eq]
  have c1' : ∀ z : A, (u 1 (-1) : A) * ((x 1 : A) * z) = x 1 * (u 1 (-1) * z) := fun z => by
    rw [← mul_assoc, c1, mul_assoc]
  have c3 : ((x 3)⁻¹ : Aˣ) * (u 3 0 : A) = u 3 0 * ((x 3)⁻¹ : Aˣ) := by
    rw [← Units.val_mul, ← Units.val_mul, ((h.factors 3).self_commute 0).inv_left.eq]
  have c3' : ∀ z : A, ((x 3)⁻¹ : Aˣ) * ((u 3 0 : A) * z) = u 3 0 * (((x 3)⁻¹ : Aˣ) * z) :=
    fun z => by rw [← mul_assoc, c3, mul_assoc]
  words L1, L2, L3, L4
  simp only [c1', c3', Units.mul_inv_cancel_left]
  words L1, L2, L3, L4
  rw [← mul_assoc g, ← key', Units.mul_inv]
  refine smul_one_eq (R := R) (A := A) ?_
  rw [k0, k1]
  grind

end Odd

end MathlibExt.Cluster.QuantumYSystem
