import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Which function of the trace is the energy

`R` is any commutative ring. The mass `m` of a braid class is a ring element, equal to `1` on the
vacuum, and it multiplies over independent parts. A *rule* assigns to `m` a ring element in every
`R`-algebra and commutes with ring homomorphisms.

* `rule_is_polynomial`: without a further condition the rules are exactly the polynomials, so
  nothing singles out one of them.
* `two_rules`: `m` and `m + (m - 1)²` agree on the vacuum and to first order there, and differ
  wherever `(m - 1)² ≠ 0`.
* `no_additive_rule`: a rule that is additive on the copies of one particle, whose mass has regular
  powers `m^k - 1`, is zero. So the trace itself, or any polynomial in it, is not additive.
* `no_additive_rule_domain`: in a domain it is enough that `m ≠ 0` and no `m^k`, `k ≥ 1`, is `1`.
* `no_additive_rule_electron`: the electron mass `(q⁴ + 1)/(q⁴ (q² + 1))` has this property, so the
  electron alone excludes every additive polynomial rule.
* `additive_unit_rule`: the same for rules defined only on units.
* `first_order_additive_rule`: a rule that may also use the logarithmic derivative `u` of `m`, and is
  additive, is `c u` for one `c` in `R`, and every `c` occurs (`first_order_exists`).
* `log_ne_logDeriv`: the logarithm of `m` and its logarithmic derivative are not proportional, even
  with a factor that depends on `q`, on any `m ≠ 1`.

No measured value enters.
-/

namespace QOU.PreTranscription.TraceEnergyRule

open Polynomial

universe u
variable {R : Type u} [CommRing R]

/-! ## Rules without additivity -/

/-- A rule on ring elements that commutes with `R`-algebra maps is evaluation of one polynomial. -/
theorem rule_is_polynomial (f : ∀ (S : Type u) [CommRing S] [Algebra R S], S → S)
    (nat : ∀ (S T : Type u) [CommRing S] [Algebra R S] [CommRing T] [Algebra R T]
      (φ : S →ₐ[R] T) (s : S), φ (f S s) = f T (φ s)) :
    ∃! P : R[X], ∀ (S : Type u) [CommRing S] [Algebra R S] (s : S), f S s = aeval s P := by
  refine ⟨f R[X] X, fun S _ _ s => ?_, fun P hP => ?_⟩
  · have := nat R[X] S (aeval s) X
    rw [aeval_X] at this
    exact this.symm
  · have := hP R[X] X
    rw [aeval_X_left_apply] at this
    exact this.symm

/-- Two rules with the same vacuum value and the same first-order term, and where they differ. -/
theorem two_rules (m : R) :
    (1 : R) + (1 - 1) ^ 2 = 1 ∧ (m + (m - 1) ^ 2) - m = (m - 1) ^ 2 ∧
      ((m - 1) ^ 2 ≠ 0 → m + (m - 1) ^ 2 ≠ m) :=
  ⟨by ring, by ring, fun h e => h (by linear_combination e)⟩

/-! ## Additive rules -/

/-- A polynomial with infinitely many zeros, whose differences are regular, is zero. -/
theorem eq_zero_of_zeros (n : ℕ) : ∀ (P : R[X]) (a : ℕ → R), P.natDegree < n →
    (∀ i j, i < j → ∀ x : R, (a j - a i) * x = 0 → x = 0) → (∀ i, P.eval (a i) = 0) → P = 0 := by
  induction n with
  | zero => intro P a h; exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
    intro P a hd hr hz
    obtain ⟨Q, hQ⟩ := dvd_iff_isRoot.mpr (hz 0)
    have hQz : ∀ i, Q.eval (a (i + 1)) = 0 := fun i => by
      apply hr 0 (i + 1) (Nat.succ_pos i)
      have := hz (i + 1)
      rwa [hQ, eval_mul, eval_sub, eval_X, eval_C] at this
    by_cases h0 : Q.natDegree < n
    · rw [hQ, ih Q (fun i => a (i + 1)) h0
        (fun i j hij => hr (i + 1) (j + 1) (Nat.succ_lt_succ hij)) hQz, mul_zero]
    · by_contra hP
      have hQ0 : Q ≠ 0 := fun e => hP (by rw [hQ, e, mul_zero])
      have := (monic_X_sub_C (a 0)).natDegree_mul' hQ0
      have hR1 : Nontrivial R := by
        by_contra hn
        rw [not_nontrivial_iff_subsingleton] at hn
        exact hQ0 (Subsingleton.elim _ _)
      rw [← hQ, natDegree_X_sub_C] at this
      omega

/-- **No additive polynomial rule.** If `m` and all `m^k - 1`, `k ≥ 1`, are regular, and `P` takes
twice its value on `m^k` at `m^(2k)`, then `P = 0`. -/
theorem no_additive_rule (m : R) (hm : ∀ x : R, m * x = 0 → x = 0)
    (hk : ∀ k : ℕ, 0 < k → ∀ x : R, (m ^ k - 1) * x = 0 → x = 0) (P : R[X])
    (hP : ∀ k : ℕ, P.eval (m ^ k * m ^ k) = P.eval (m ^ k) + P.eval (m ^ k)) : P = 0 := by
  have hmp : ∀ (i : ℕ) (x : R), m ^ i * x = 0 → x = 0 := by
    intro i
    induction i with
    | zero => intro x h; simpa using h
    | succ i ih => intro x h; exact hm x (ih _ (by rw [← mul_assoc, ← pow_succ]; exact h))
  have key : expand R 2 P - (P + P) = 0 := by
    refine eq_zero_of_zeros _ _ (fun i => m ^ i) (Nat.lt_succ_self _) ?_ ?_
    · intro i j hij x hx
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hij
      apply hk (d + 1) (Nat.succ_pos d)
      apply hmp i
      rw [← mul_assoc, mul_sub, mul_one, ← pow_add]
      exact hx
    · intro i
      rw [eval_sub, eval_add, expand_eval, pow_two, hP, sub_self]
  have e : expand R 2 P = P + P := sub_eq_zero.mp key
  have hd : P.natDegree = 0 := by
    have h1 := natDegree_expand 2 P
    have h2 : (P + P).natDegree ≤ P.natDegree := (natDegree_add_le _ _).trans (max_self _).le
    rw [e] at h1
    omega
  rw [eq_C_of_natDegree_eq_zero hd] at e ⊢
  rw [expand_C, ← C_add] at e
  have := C_injective e
  rw [show P.coeff 0 = 0 by linear_combination -this, C_0]

/-- In particular neither the trace nor the trace minus its vacuum value is additive. -/
theorem trace_not_additive [Nontrivial R] (m b : R) (hm : ∀ x : R, m * x = 0 → x = 0)
    (hk : ∀ k : ℕ, 0 < k → ∀ x : R, (m ^ k - 1) * x = 0 → x = 0) :
    ¬ ∀ k : ℕ, m ^ k * m ^ k - b = (m ^ k - b) + (m ^ k - b) := by
  intro h
  have := no_additive_rule m hm hk (X - C b) (fun k => by simpa using h k)
  exact X_sub_C_ne_zero b this

/-- In a domain it is enough that `m ≠ 0` and that no positive power of `m` is `1`. -/
theorem no_additive_rule_domain [IsDomain R] (m : R) (hm : m ≠ 0)
    (hk : ∀ k : ℕ, 0 < k → m ^ k ≠ 1) (P : R[X])
    (hP : ∀ k : ℕ, P.eval (m ^ k * m ^ k) = P.eval (m ^ k) + P.eval (m ^ k)) : P = 0 :=
  no_additive_rule m (fun _ hx => (mul_eq_zero.mp hx).resolve_left hm)
    (fun k h0 _ hx => (mul_eq_zero.mp hx).resolve_left fun h => hk k h0 (sub_eq_zero.mp h)) P hP

/-- **The electron alone excludes additivity.** `R` is a domain with units `q` (inverse `qi`) and
`q² + 1` (inverse `u`) and a ring map to `ℚ` with `q ↦ 2`, for instance `ℤ[q, q⁻¹, (q² + 1)⁻¹]`. The
electron mass is `m = (q⁴ + 1) q⁻⁴ (q² + 1)⁻¹`. A polynomial rule that doubles from `m^k` to `m^(2k)`
is zero. -/
theorem no_additive_rule_electron [IsDomain R] (q qi u : R) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * u = 1) (φ : R →+* ℚ) (hφ : φ q = 2) (P : R[X])
    (hP : ∀ k : ℕ, P.eval (((q ^ 4 + 1) * qi ^ 4 * u) ^ k * ((q ^ 4 + 1) * qi ^ 4 * u) ^ k)
      = P.eval (((q ^ 4 + 1) * qi ^ 4 * u) ^ k) + P.eval (((q ^ 4 + 1) * qi ^ 4 * u) ^ k)) :
    P = 0 := by
  have h1 : φ qi = 1 / 2 := by
    have := congrArg φ hq
    rw [map_mul, hφ, map_one] at this
    linarith
  have h2 : φ u = 1 / 5 := by
    have := congrArg φ hu
    rw [map_mul, map_add, map_pow, hφ, map_one] at this
    linarith
  have hv : φ ((q ^ 4 + 1) * qi ^ 4 * u) = 17 / 80 := by
    simp only [map_mul, map_add, map_pow, map_one, hφ, h1, h2]; norm_num
  refine no_additive_rule_domain _ (fun h => ?_) (fun k hk h => ?_) P hP
  · rw [h, map_zero] at hv; norm_num at hv
  · have := congrArg φ h
    rw [map_pow, hv, map_one] at this
    exact absurd this (pow_lt_one₀ (by norm_num) (by norm_num) hk.ne').ne

/-! ### Rules on units -/

/-- The unit `T` of `R[T, T⁻¹]`. -/
noncomputable def tUnit (R : Type u) [CommRing R] : (LaurentPolynomial R)ˣ where
  val := LaurentPolynomial.T 1
  inv := LaurentPolynomial.T (-1)
  val_inv := by rw [← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← LaurentPolynomial.T_add]; simp

/-- The algebra map `R[T, T⁻¹] → S` with `T ↦ a`. -/
noncomputable def evalUnit {S : Type u} [CommRing S] [Algebra R S] (a : Sˣ) :
    LaurentPolynomial R →ₐ[R] S :=
  AddMonoidAlgebra.lift R S ℤ ((Units.coeHom S).comp (zpowersHom Sˣ a))

theorem evalUnit_single {S : Type u} [CommRing S] [Algebra R S] (a : Sˣ) (n : ℤ) (r : R) :
    evalUnit a (AddMonoidAlgebra.single n r : LaurentPolynomial R) = r • ((a ^ n : Sˣ) : S) := by
  exact (AddMonoidAlgebra.lift_single _ _ _).trans (by simp)

theorem evalUnit_tUnit {S : Type u} [CommRing S] [Algebra R S] (a : Sˣ) :
    Units.map (evalUnit (R := R) a : LaurentPolynomial R →* S) (tUnit R) = a := by
  ext
  exact (evalUnit_single (R := R) a 1 1).trans (by simp)

/-- Under `T ↦ T²` the coefficient of `T^n` moves to `T^(2n)`. -/
theorem coeff_double (p : LaurentPolynomial R) (n : ℤ) :
    (evalUnit (tUnit R * tUnit R) p : LaurentPolynomial R).coeff (2 * n) = p.coeff n := by
  induction p using AddMonoidAlgebra.induction_linear with
  | zero =>
    exact congrArg (fun z : LaurentPolynomial R => z.coeff (2 * n))
      (map_zero (evalUnit (R := R) (tUnit R * tUnit R)))
  | add f g hf hg =>
    have := map_add (evalUnit (R := R) (tUnit R * tUnit R)) f g
    refine (congrArg (fun z : LaurentPolynomial R => z.coeff (2 * n)) this).trans ?_
    exact congrArg₂ (· + ·) hf hg
  | single k r =>
    have h := evalUnit_single (R := R) (tUnit R * tUnit R) k r
    have hT : (((tUnit R * tUnit R) ^ k : (LaurentPolynomial R)ˣ) : LaurentPolynomial R)
        = LaurentPolynomial.T (2 * k) := by
      have h1 : tUnit R * tUnit R = Units.map
          (AddMonoidAlgebra.of R ℤ) (toUnits (Multiplicative.ofAdd (2 : ℤ))) := by
        ext1
        exact (LaurentPolynomial.T_add 1 1).symm
      rw [h1, ← map_zpow, ← map_zpow, ← ofAdd_zsmul, smul_eq_mul, mul_comm]
      rfl
    rw [hT] at h
    refine (congrArg (fun z : LaurentPolynomial R => z.coeff (2 * n)) h).trans ?_
    change r • (Finsupp.single (2 * k) (1 : R)) (2 * n) = (Finsupp.single k r) n
    rw [Finsupp.single_apply, Finsupp.single_apply]
    by_cases hkn : k = n
    · simp [hkn]
    · rw [if_neg hkn, if_neg (by omega), smul_zero]

/-- A Laurent polynomial that doubles under `T ↦ T²` is zero. -/
theorem double_eq_zero (p : LaurentPolynomial R)
    (h : evalUnit (tUnit R * tUnit R) p = p + p) : p = 0 := by
  have hc : ∀ n : ℤ, p.coeff n = p.coeff (2 * n) + p.coeff (2 * n) := fun n => by
    rw [← coeff_double p n, h]; rfl
  have h0 : p.coeff 0 = 0 := by have := hc 0; rw [mul_zero] at this; linear_combination -this
  by_contra hp
  obtain ⟨n, hn, hmax⟩ := Finset.exists_max_image p.coeff.support Int.natAbs
    (Finsupp.support_nonempty_iff.mpr fun h0 =>
      hp (LaurentPolynomial.ext fun n => DFunLike.congr_fun h0 n))
  have hn0 : n ≠ 0 := fun e => (Finsupp.mem_support_iff.mp hn) (e ▸ h0)
  have h2 : (2 * n) ∈ p.coeff.support := by
    rw [Finsupp.mem_support_iff]
    intro e
    exact (Finsupp.mem_support_iff.mp hn) (by rw [hc n, e, add_zero])
  have := hmax _ h2
  omega

/-- **No additive rule on units.** A rule on the units of every `R`-algebra that commutes with
algebra maps and turns products into sums is zero. -/
theorem additive_unit_rule (f : ∀ (S : Type u) [CommRing S] [Algebra R S], Sˣ → S)
    (nat : ∀ (S T : Type u) [CommRing S] [Algebra R S] [CommRing T] [Algebra R T]
      (φ : S →ₐ[R] T) (s : Sˣ), φ (f S s) = f T (Units.map (φ : S →* T) s))
    (add : ∀ (S : Type u) [CommRing S] [Algebra R S] (a b : Sˣ), f S (a * b) = f S a + f S b)
    (S : Type u) [CommRing S] [Algebra R S] (a : Sˣ) : f S a = 0 := by
  have h := nat (LaurentPolynomial R) _ (evalUnit (tUnit R * tUnit R)) (tUnit R)
  rw [evalUnit_tUnit, add] at h
  have := nat (LaurentPolynomial R) S (evalUnit a) (tUnit R)
  rw [evalUnit_tUnit, double_eq_zero _ h, map_zero] at this
  exact this.symm

/-- **A rule that may use one derivative.** `a` is the mass and `v` its logarithmic derivative; for
independent parts `a` multiplies and `v` adds. If the positive integers are regular in `R`, an
additive rule is `c v` for exactly one `c`. -/
theorem first_order_additive_rule (hR : ∀ n : ℕ, 0 < n → ∀ x : R, (n : R) * x = 0 → x = 0)
    (f : ∀ (S : Type u) [CommRing S] [Algebra R S], Sˣ → S → S)
    (nat : ∀ (S T : Type u) [CommRing S] [Algebra R S] [CommRing T] [Algebra R T]
      (φ : S →ₐ[R] T) (s : Sˣ) (v : S), φ (f S s v) = f T (Units.map (φ : S →* T) s) (φ v))
    (add : ∀ (S : Type u) [CommRing S] [Algebra R S] (a b : Sˣ) (v w : S),
      f S (a * b) (v + w) = f S a v + f S b w) :
    ∃! c : R, ∀ (S : Type u) [CommRing S] [Algebra R S] (a : Sˣ) (v : S),
      f S a v = algebraMap R S c * v := by
  have h0 : ∀ (S : Type u) [CommRing S] [Algebra R S] (a : Sˣ), f S a 0 = 0 := fun S _ _ a =>
    additive_unit_rule (fun S _ _ a => f S a 0)
      (fun S T _ _ _ _ φ s => by have := nat S T φ s 0; rwa [map_zero] at this)
      (fun S _ _ a b => by have := add S a b 0 0; rwa [add_zero] at this) S a
  obtain ⟨g, hg, -⟩ := rule_is_polynomial (R := R) (fun S _ _ v => f S 1 v)
    (fun S T _ _ _ _ φ v => by have := nat S T φ 1 v; rwa [map_one] at this)
  have hsplit : ∀ (S : Type u) [CommRing S] [Algebra R S] (a : Sˣ) (v : S),
      f S a v = aeval v g := fun S _ _ a v => by
    have := add S a 1 0 v
    rw [mul_one, zero_add, h0, zero_add] at this
    exact this.trans (hg S v)
  have hgc : ∀ n, n ≠ 1 → g.coeff n = 0 := by
    have e : aeval (C 2 * X : R[X]) g = g + g := by
      have h1 := add R[X] 1 1 X X
      rw [mul_one, hsplit, hsplit, aeval_X_left_apply] at h1
      rw [← h1, show (C 2 : R[X]) = 2 from map_ofNat C 2, two_mul]
    intro n hn
    have hc := congrArg (fun p => coeff p n) e
    simp only [← comp_eq_aeval, comp_C_mul_X_coeff, coeff_add] at hc
    rcases n with _ | _ | n
    · rw [pow_zero] at hc; linear_combination -hc
    · exact absurd rfl hn
    · apply hR (2 ^ (n + 2) - 2)
      · have : 2 ^ (n + 2) = 4 * 2 ^ n := by ring
        have := Nat.one_le_two_pow (n := n)
        omega
      · have : 2 ≤ 2 ^ (n + 2) := by
          have : 2 ^ (n + 2) = 4 * 2 ^ n := by ring
          have := Nat.one_le_two_pow (n := n)
          omega
        rw [Nat.cast_sub this]; push_cast
        linear_combination hc
  have hgX : g = C (g.coeff 1) * X := by
    ext n
    by_cases h : n = 1
    · subst h; simp
    · rw [hgc n h, coeff_C_mul, coeff_X, if_neg (Ne.symm h), mul_zero]
  refine ⟨g.coeff 1, fun S _ _ a v => ?_, fun c hc => ?_⟩
  · rw [hsplit, hgX]; simp
  · have h1 := hc R 1 1
    rw [hsplit, hgX] at h1
    simpa using h1.symm

/-- Every `c` gives such a rule. -/
theorem first_order_exists {S : Type u} [CommRing S] [Algebra R S] (c : R) (v w : S) :
    algebraMap R S c * (v + w) = algebraMap R S c * v + algebraMap R S c * w := mul_add _ _ _

/-- The logarithmic derivative of a product is the sum, for any map with the Leibniz rule. -/
theorem logDeriv_mul (D : R → R) (hD : ∀ x y, D (x * y) = D x * y + x * D y) (a b : Rˣ) :
    D (a * b : R) * ((a * b)⁻¹ : Rˣ) = D a * (a⁻¹ : Rˣ) + D b * (b⁻¹ : Rˣ) := by
  have ha : (a : R) * (a⁻¹ : Rˣ) = 1 := a.mul_inv
  have hb : (b : R) * (b⁻¹ : Rˣ) = 1 := b.mul_inv
  rw [hD, mul_inv, Units.val_mul]
  linear_combination (D a * (a⁻¹ : Rˣ)) * hb + (D b * (b⁻¹ : Rˣ)) * ha

/-! ## The logarithm against the logarithmic derivative -/

/-- The derivative of a power series. -/
noncomputable def der (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => ((n + 1 : ℕ) : R) * PowerSeries.coeff (n + 1) f

/-- **Two additive energies that are never proportional.** Write `q = 1 + X`, so `q ∂_q = (1+X) d/dX`.
Let `m ≠ 1` have value `1` at `q = 1`, let `L` be its logarithm (`L(0) = 0`, `m L' = m'`) and `v` its
logarithmic derivative (`m v = q ∂_q m`). Then `v ≠ c L` for every series `c`. -/
theorem log_ne_logDeriv (hR : ∀ n : ℕ, 0 < n → ∀ x : R, (n : R) * x = 0 → x = 0)
    (m L v c : PowerSeries R) (h1 : PowerSeries.coeff 0 m = 1) (hm : m ≠ 1)
    (hL0 : PowerSeries.coeff 0 L = 0) (hL : m * der L = der m)
    (hv : m * v = (1 + PowerSeries.X) * der m) : v ≠ c * L := by
  intro hvc
  have reg : ∀ x : PowerSeries R, m * x = 0 → x = 0 := by
    intro x hx
    ext n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have := congrArg (PowerSeries.coeff n) hx
      rw [PowerSeries.coeff_mul, Finset.sum_eq_single (0, n), h1, one_mul] at this
      · exact this
      · rintro ⟨i, j⟩ hij hne
        rw [Finset.mem_antidiagonal] at hij
        have hj : j < n := by
          rcases Nat.eq_zero_or_pos i with rfl | hi
          · exact absurd (by rw [← hij, zero_add]) hne
          · simp only at hij; omega
        simp only
        rw [ih j hj, map_zero, mul_zero]
      · intro h; exact absurd (Finset.mem_antidiagonal.mpr (zero_add n)) h
  have hvL : c * L = (1 + PowerSeries.X) * der L := by
    have : m * (v - (1 + PowerSeries.X) * der L) = 0 := by
      linear_combination hv - (1 + PowerSeries.X) * hL
    rw [← hvc]; exact sub_eq_zero.mp (reg _ this)
  have hLz : ∀ n, PowerSeries.coeff n L = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      rcases n with _ | n
      · exact hL0
      · have e := congrArg (PowerSeries.coeff n) hvL
        have hl : PowerSeries.coeff n (c * L) = 0 := by
          rw [PowerSeries.coeff_mul]
          refine Finset.sum_eq_zero fun p hp => ?_
          rw [ih p.2 (by have := Finset.mem_antidiagonal.mp hp; omega), mul_zero]
        have hx : PowerSeries.coeff n (PowerSeries.X * der L) = 0 := by
          rcases n with _ | n
          · simp
          · rw [PowerSeries.coeff_succ_X_mul, der, PowerSeries.coeff_mk, ih (n + 1) (by omega),
              mul_zero]
        rw [hl, add_mul, one_mul, map_add, hx, add_zero, der, PowerSeries.coeff_mk] at e
        exact hR (n + 1) (Nat.succ_pos n) _ e.symm
  apply hm
  have hdm : der m = 0 := by
    rw [← hL]
    have : der L = 0 := by ext n; rw [der, PowerSeries.coeff_mk, hLz, mul_zero, map_zero]
    rw [this, mul_zero]
  ext n
  rcases n with _ | n
  · rw [h1]; simp
  · have := congrArg (PowerSeries.coeff n) hdm
    rw [der, PowerSeries.coeff_mk, map_zero] at this
    rw [hR (n + 1) (Nat.succ_pos n) _ this, PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero n)]

/-! ## The statements together -/

/-- **The energy as a function of the trace.** (1) Rules on the trace are the polynomials. (2) In a
domain, no non-zero one is additive on the copies of a particle whose mass is not zero and has no
positive power equal to `1`. (3) A rule that may use the logarithmic derivative and is additive is `c v`.
(4) The logarithm is never a multiple of the logarithmic derivative. -/
theorem trace_energy_rule :
    (∀ f : ∀ (S : Type u) [CommRing S] [Algebra R S], S → S,
      (∀ (S T : Type u) [CommRing S] [Algebra R S] [CommRing T] [Algebra R T]
        (φ : S →ₐ[R] T) (s : S), φ (f S s) = f T (φ s)) →
      ∃! P : R[X], ∀ (S : Type u) [CommRing S] [Algebra R S] (s : S), f S s = aeval s P) ∧
    (IsDomain R → ∀ m : R, m ≠ 0 → (∀ k : ℕ, 0 < k → m ^ k ≠ 1) → ∀ P : R[X],
      (∀ k : ℕ, P.eval (m ^ k * m ^ k) = P.eval (m ^ k) + P.eval (m ^ k)) → P = 0) ∧
    ((∀ n : ℕ, 0 < n → ∀ x : R, (n : R) * x = 0 → x = 0) →
      (∀ f : ∀ (S : Type u) [CommRing S] [Algebra R S], Sˣ → S → S,
        (∀ (S T : Type u) [CommRing S] [Algebra R S] [CommRing T] [Algebra R T]
          (φ : S →ₐ[R] T) (s : Sˣ) (v : S),
          φ (f S s v) = f T (Units.map (φ : S →* T) s) (φ v)) →
        (∀ (S : Type u) [CommRing S] [Algebra R S] (a b : Sˣ) (v w : S),
          f S (a * b) (v + w) = f S a v + f S b w) →
        ∃! c : R, ∀ (S : Type u) [CommRing S] [Algebra R S] (a : Sˣ) (v : S),
          f S a v = algebraMap R S c * v) ∧
      (∀ m L v c : PowerSeries R, PowerSeries.coeff 0 m = 1 → m ≠ 1 → PowerSeries.coeff 0 L = 0 →
        m * der L = der m → m * v = (1 + PowerSeries.X) * der m → v ≠ c * L)) :=
  ⟨rule_is_polynomial, fun _ => no_additive_rule_domain, fun hR =>
    ⟨first_order_additive_rule hR, log_ne_logDeriv hR⟩⟩

end QOU.PreTranscription.TraceEnergyRule
