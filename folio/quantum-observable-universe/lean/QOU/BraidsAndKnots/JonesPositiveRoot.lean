import QOU.BraidsAndKnots.JonesPositivityBaseChange
import Mathlib.Algebra.Order.Star.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# Jones 1985, Corollaries 9 and 11, from positivity at roots of unity

`PositiveRoot s k` says that `s = √t` is a primitive `2k`-th root of unity in an ordered ring `C`
with an involution, with `star s = s⁻¹`, at which the Markov trace is positive. Assume that `C` has
such a root for every `k ≥ 3`. Then

* `strands_le_of_roots` (Corollary 9): for `d ≠ 1` a braid in the normal closure of the `d`-th
  powers of the generators has the least number of strands among all braids with its closure;
* `traceInvariant_eq_iff_of_roots` (Corollary 11): let `K` be any commutative ring and `s` a unit
  with `t = s²` transcendental over the integers and `√t + 1/√t` a unit. For a braid `b` on `m + 1`
  strands, `V(closure of b) = (−(√t + 1/√t))^m` exactly when `b` acts as the identity in the
  Temperley–Lieb algebra.

Proof of Corollary 11. The value of `V` is an identity between Laurent polynomials in `√t` with
integer coefficients, so it holds at every root of unity. There the trace is positive and Theorem 10
applies: `b` acts as the identity modulo the radical of the trace form, and for `k > m + 2` the
radical is zero. The coefficients of `b − 1` in the basis of normal words are Laurent polynomials
that vanish at infinitely many points, so they are zero.

The complex numbers have such roots: `QOU.Transcendental.BraidsAndKnots.JonesBraidIndex`.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov QOU.MathlibExt.TemperleyLiebPath
open QOU.FluidDynamics.AetherTLCell
open Finset LaurentPolynomial

/-- There is a Markov trace whenever the loop value is a unit, over every commutative ring. -/
theorem exists_markovTower {K : Type*} [CommRing K] (s : Kˣ) {ε : K} (hε : loop s * ε = 1) :
    Nonempty (MarkovTower (loop s) ε) :=
  ⟨aetherMarkovTower (loop s) s.mul_inv rfl (by rw [mul_comm]; exact hε)⟩

theorem qint_loop_mul {K : Type*} [CommRing K] (s : Kˣ) :
    ∀ j, qint (loop s) j * ((s : K) - ↑s⁻¹) = (s : K) ^ j - (↑s⁻¹ : K) ^ j
  | 0 => by simp
  | 1 => by simp
  | j + 2 => by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    rw [qint_add_two]
    linear_combination loop s * qint_loop_mul s (j + 1) - qint_loop_mul s j
      + ((s : K) ^ j - (↑s⁻¹ : K) ^ j) * h

/-- Over a domain in which the numbers `[j]`, `3 ≤ j ≤ n + 2`, are not zero, the trace form is
nondegenerate. -/
theorem eq_zero_of_trace_form {C : Type*} [CommRing C] [IsDomain C] {s : Cˣ} {ε : C} (T : MarkovTower (loop s) ε)
    (hε : loop s * ε = 1) {n : ℕ} (hq : ∀ j, 3 ≤ j → j ≤ n + 2 → qint (loop s) j ≠ 0) {x : TLFin C (loop s) n}
    (hx : ∀ y, T.τ n (x * y) = 0) : x = 0 := by
  let φ := algebraMap C (FractionRing C)
  have hφ : Function.Injective φ := IsFractionRing.injective C (FractionRing C)
  have h : φ (loop s) = loop (Units.map φ.toMonoidHom s) := map_loop s
  have hε' : loop (Units.map φ.toMonoidHom s) * φ ε = 1 := by rw [← h, ← map_mul, hε, map_one]
  obtain ⟨S⟩ := exists_markovTower _ hε'
  have hqint (j : ℕ) : qint (loop (Units.map φ.toMonoidHom s)) j = φ (qint (loop s) j) := by
    rw [← h]
    induction j using Nat.twoStepInduction with
    | zero => simp
    | one => simp
    | more j h1 h2 => rw [qint_add_two, qint_add_two, h1, h2, map_sub, map_mul]
  have h0 : mapTL φ h n x = 0 := by
    refine (nondegenerate_iff S hε' n).2 (fun j h3 hj => ?_) _ fun y => ?_
    · rw [hqint, Ne, map_eq_zero_iff φ hφ]; exact hq j h3 hj
    · let B := HeckeTemperleyLieb.TLRect.normalBasis (loop (Units.map φ.toMonoidHom s)) n
      have hB (p) : B p = mapTL φ h n (p.elt (loop s)) := by
        rw [mapTL_elt]; simp [B, HeckeTemperleyLieb.TLRect.normalBasis]
      rw [← B.sum_repr y, mul_sum, map_sum]
      refine sum_eq_zero fun p _ => ?_
      rw [mul_smul_comm, map_smul, hB, ← map_mul, tau_mapTL_tower h rfl S T, hx, map_zero, smul_zero]
  exact eq_zero_of_mapTL (ι := Unit) (fun _ => φ) (fun _ => h) (fun c hc => (map_eq_zero_iff φ hφ).1 (hc ()))
    fun _ => h0

/-- A nonnegative rational number is a sum of squares. -/
theorem starOrderedRing_rat : StarOrderedRing ℚ := by
  refine StarOrderedRing.of_nonneg_iff (R := ℚ) (fun h z => by linarith) fun x => ⟨fun h => ?_, fun h => ?_⟩
  · have e : x = (x.num.toNat * x.den) • (star (x.den : ℚ)⁻¹ * (x.den : ℚ)⁻¹) := by
      have hn : ((x.num.toNat : ℕ) : ℚ) = x.num := by exact_mod_cast Int.toNat_of_nonneg (Rat.num_nonneg.2 h)
      have hd : (x.den : ℚ) * (x.den : ℚ)⁻¹ = 1 := mul_inv_cancel₀ (by exact_mod_cast x.den_nz)
      have hx : x = x.num * (x.den : ℚ)⁻¹ := by rw [← div_eq_mul_inv, Rat.num_div_den]
      rw [nsmul_eq_mul, Nat.cast_mul, hn, star_trivial]
      linear_combination hx - x.num * (x.den : ℚ)⁻¹ * hd
    rw [e]
    exact nsmul_mem (AddSubmonoid.subset_closure (Set.mem_range_self (x.den : ℚ)⁻¹)) _
  · induction h using AddSubmonoid.closure_induction with
    | mem y hy => obtain ⟨a, rfl⟩ := hy; exact mul_self_nonneg a
    | zero => exact le_rfl
    | add a b _ _ ha hb => exact add_nonneg ha hb

/-! ## Positive roots of unity -/

section Root

variable {C : Type*} [CommRing C] [StarRing C] [PartialOrder C]

/-- `s = √t` is a primitive `2k`-th root of unity at which the Markov trace is positive. -/
structure PositiveRoot (s : Cˣ) (k : ℕ) : Prop where
  star_eq : star (s : C) = ↑s⁻¹
  prim : IsPrimitiveRoot (s : C) (2 * k)
  exists_inv : ∃ ε, loop s * ε = 1
  one_lt : 4 ≤ k → 1 < loop s ^ 2
  pos : ∀ {ε : C}, loop s * ε = 1 → ∀ (T : MarkovTower (loop s) ε) (n : ℕ), Positive T (star_loop star_eq) n

variable {s : Cˣ} {k : ℕ}

theorem PositiveRoot.qint_ne_zero (h : PositiveRoot s k) {j : ℕ} (hj : 0 < j) (hjk : j < k) : qint (loop s) j ≠ 0 := by
  intro h0
  have h1 := qint_loop_mul s j
  rw [h0, zero_mul] at h1
  have h2 : (s : C) ^ (2 * j) = 1 := by
    have e : (s : C) ^ j * (↑s⁻¹ : C) ^ j = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
    rw [two_mul, pow_add]
    linear_combination (s : C) ^ j * -h1 + e
  exact absurd (Nat.le_of_dvd (by omega) (h.prim.dvd_of_pow_eq_one _ h2)) (by omega)

/-- **Jones 1985, Corollary 9**, from positive roots of unity: for `d ≠ 1`, a braid in the normal
closure of the `d`-th powers of the generators has the least number of strands among all braids with
the same closure. -/
theorem strands_le_of_roots [StarOrderedRing C] [IsDomain C] (H : ∀ k, 3 ≤ k → ∃ s : Cˣ, PositiveRoot s k) {d : ℕ}
    (hd : d ≠ 1) {m : ℕ} {b : Braid m} (hb : b ∈ Subgroup.normalClosure (Set.range fun i : Fin m => σ i ^ d))
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' := by
  rcases Nat.even_or_odd d with he | ho
  · have := starOrderedRing_rat
    have e2 : loop (1 : ℚˣ) = 2 := by simp [loop]; norm_num
    have hε : loop (1 : ℚˣ) * (1 / 2) = 1 := by rw [e2]; norm_num
    have hs : star ((1 : ℚˣ) : ℚ) = ↑(1 : ℚˣ)⁻¹ := by simp
    let T := pathTower (V := Fin 3) (A := fun a b => a ≠ b) (fun _ _ h => h.symm) (ν := fun _ => (1 : ℚ))
      (ν' := fun _ => 1) (δ := loop (1 : ℚˣ)) (fun _ => one_mul 1) (fun a => by
        have h : #{x : Fin 3 | a ≠ x} = 2 := by fin_cases a <;> decide
        simp only [one_pow, sum_const, h, nsmul_eq_mul, e2]; norm_num) 0 hε
    refine strands_le_of_dvd_exponents (T := T) (hs := hs) (fun n => positive_pathTower _ _ _ _ _ (by norm_num) n) hε
      (by rw [e2]; norm_num) (d := d) ?_ hb h
    rw [Units.val_one, one_pow, he.neg_one_pow]
  · have h3 : 3 ≤ d := by obtain ⟨r, rfl⟩ := ho; omega
    obtain ⟨s, hs⟩ := H (2 * d) (by omega)
    obtain ⟨ε, hε⟩ := hs.exists_inv
    obtain ⟨T⟩ := exists_markovTower s hε
    refine strands_le_of_dvd_exponents (hs := hs.star_eq) (hs.pos hε T) hε (hs.one_lt (by omega)) (d := d) ?_ hb h
    have e : ((s : C) ^ (2 * d)) * (s : C) ^ (2 * d) = 1 := by
      rw [← pow_add, ← two_mul]; exact hs.prim.pow_eq_one
    have e' : (s : C) ^ (2 * d) = -1 := (mul_self_eq_one_iff.1 e).resolve_left fun h1 =>
      absurd (Nat.le_of_dvd (by omega) (hs.prim.dvd_of_pow_eq_one _ h1)) (by omega)
    rw [ho.neg_pow, ← pow_mul, e', neg_neg]

end Root

/-! ## Laurent polynomials -/

/-- The variable `√t` of `ℤ[√t, 1/√t]`, as a unit. -/
noncomputable def laurentRoot : ℤ[T;T⁻¹]ˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- Evaluation of integer Laurent polynomials at a unit. -/
noncomputable def evalAt {K : Type*} [CommRing K] (s : Kˣ) : ℤ[T;T⁻¹] →+* K := eval₂ (Int.castRingHom K) s

theorem map_laurentRoot {K : Type*} [CommRing K] (s : Kˣ) : Units.map (evalAt s).toMonoidHom laurentRoot = s := by
  ext; simp [laurentRoot, evalAt]

/-- For a transcendental unit, evaluation is injective. -/
theorem evalAt_injective {K : Type*} [CommRing K] {s : Kˣ} (hs : Transcendental ℤ (s : K)) :
    Function.Injective (evalAt s) := by
  rw [injective_iff_map_eq_zero]
  intro c hc
  obtain ⟨n, p, hp⟩ := exists_T_pow c
  have h : Polynomial.aeval (s : K) p = 0 := by
    have := congrArg (evalAt s) hp
    rw [map_mul, hc, zero_mul, evalAt, eval₂_toLaurent] at this
    exact this
  have hp0 : p = 0 := by
    by_contra h0
    exact hs ⟨p, h0, h⟩
  rw [hp0, map_zero] at hp
  exact (isUnit_T (n : ℤ)).mul_left_eq_zero.1 hp.symm

/-- An integer Laurent polynomial that vanishes at a primitive `2k`-th root of unity of a domain of
characteristic zero for all large `k` is zero. -/
theorem eq_zero_of_roots {C : Type*} [CommRing C] [IsDomain C] [CharZero C] {c : ℤ[T;T⁻¹]} (N : ℕ) (s : ℕ → Cˣ)
    (hs : ∀ k, N < k → IsPrimitiveRoot (s k : C) (2 * k)) (hc : ∀ k, N < k → evalAt (s k) c = 0) : c = 0 := by
  obtain ⟨n, p, hp⟩ := exists_T_pow c
  have h (k : ℕ) (hk : N < k) : (p.map (Int.castRingHom C)).IsRoot (s k : C) := by
    have := congrArg (evalAt (s k)) hp
    rw [map_mul, hc k hk, zero_mul, evalAt, eval₂_toLaurent] at this
    rwa [Polynomial.IsRoot.def, Polynomial.eval_map]
  have hinj : Set.InjOn (fun k => (s k : C)) (Set.Ioi N) := fun k hk l hl e => by
    have h1 : IsPrimitiveRoot (s k : C) (2 * l) := by
      have := hs l hl
      rwa [← show (s k : C) = s l from e] at this
    have := (hs k hk).unique h1
    omega
  have hp0 : p = 0 := by
    have h0 := Polynomial.eq_zero_of_infinite_isRoot _
      (((Set.Ioi_infinite N).image hinj).mono (by rintro _ ⟨k, hk, rfl⟩; exact h k hk))
    exact (Polynomial.map_eq_zero_iff (Int.castRingHom C).injective_int).1 h0
  rw [hp0, map_zero] at hp
  exact (isUnit_T (n : ℤ)).mul_left_eq_zero.1 hp.symm

/-! ## Corollary 11 -/

section Generic

variable {C : Type*} [CommRing C] [StarRing C] [PartialOrder C] [StarOrderedRing C] [IsDomain C] [CharZero C]
variable {K : Type*} [CommRing K] {s : Kˣ} {ε : K}

/-- The extreme value of the trace invariant, as an identity over any ring that maps to `K`. -/
theorem traceInvariant_eq_iff_markovTr (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1) {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔
      evalAt s (markovTr (loop laurentRoot) ↑laurentRoot ↑laurentRoot⁻¹ m (jonesRep laurentRoot m b)
        - loop laurentRoot ^ (m + 1)) = 0 := by
  have hl : evalAt s (loop laurentRoot) = loop s := by rw [map_loop, map_laurentRoot]
  have ht : T.τ m (jonesRep s m b)
      = ε ^ (m + 1) * evalAt s (markovTr (loop laurentRoot) ↑laurentRoot ↑laurentRoot⁻¹ m (jonesRep laurentRoot m b)) := by
    rw [← tau_mapTL hl T hε laurentRoot.mul_inv rfl,
      mapTL_jonesRep (map_laurentRoot s) hl]
  rw [traceInvariant_close, ht, map_sub, map_pow, hl]
  set x := evalAt s (markovTr (loop laurentRoot) ↑laurentRoot ↑laurentRoot⁻¹ m (jonesRep laurentRoot m b))
  have e1 : (-ε) ^ m * (-loop s) ^ m = 1 := by rw [← mul_pow, neg_mul_neg, mul_comm, hε, one_pow]
  have e2 : ε ^ (m + 1) * loop s ^ (m + 1) = 1 := by rw [← mul_pow, mul_comm, hε, one_pow]
  constructor
  · intro h
    linear_combination loop s ^ (m + 1) * (-ε) ^ m * h - (x * ε ^ (m + 1) * loop s ^ (m + 1) - loop s ^ (m + 1)) * e1
      - x * e2
  · intro h
    linear_combination (-loop s) ^ m * ε ^ (m + 1) * h + (-loop s) ^ m * e2

/-- A braid whose trace invariant is extreme over `ℤ[√t, 1/√t]` acts as the identity in the
Temperley–Lieb algebra. -/
theorem jonesRep_laurent_eq_one (H : ∀ k, 3 ≤ k → ∃ s : Cˣ, PositiveRoot s k) {m : ℕ} {b : Braid m}
    (h : markovTr (loop laurentRoot) ↑laurentRoot ↑laurentRoot⁻¹ m (jonesRep laurentRoot m b)
      = loop laurentRoot ^ (m + 1)) : (jonesRep laurentRoot m b : TLFin ℤ[T;T⁻¹] (loop laurentRoot) m) = 1 := by
  have H' (k : ℕ) : ∃ s : Cˣ, 3 ≤ k → PositiveRoot s k := by
    by_cases hk : 3 ≤ k
    · obtain ⟨s, hs⟩ := H k hk; exact ⟨s, fun _ => hs⟩
    · exact ⟨1, fun h => absurd h hk⟩
  choose r hr using H'
  rw [← sub_eq_zero]
  refine eq_zero_of_mapTL (ι := {k : ℕ // m + 2 < k}) (fun k => evalAt (r k)) (δ' := fun k => loop (r k))
    (fun k => by rw [map_loop, map_laurentRoot])
    (fun c hc => eq_zero_of_roots (m + 2) r (fun k hk => (hr k (by omega)).prim) fun k hk => hc ⟨k, hk⟩) ?_
  rintro ⟨k, hk⟩
  have hs := hr k (by omega)
  obtain ⟨ε, hε⟩ := hs.exists_inv
  obtain ⟨S⟩ := exists_markovTower (r k) hε
  have hV := (traceInvariant_eq_iff_markovTr S hε b).2 (by rw [h, sub_self, map_zero])
  have hker := (jonesQuotRep_eq_one_iff S b).1 ((traceInvariant_eq_iff (hs := hs.star_eq) (hs.pos hε S m) hε b).1 hV)
  have hone : (jonesRep (r k) m b : TLFin C (loop (r k)) m) - (1 : C) • 1 = 0 :=
    eq_zero_of_trace_form S hε
    (fun j hj hjm => hs.qint_ne_zero (by omega) (by omega)) hker
  rw [one_smul] at hone
  rw [map_sub, map_one, ← hone]
  exact congrArg (· - 1) (mapTL_jonesRep (map_laurentRoot (r k)) _ b)

/-- **Jones 1985, Corollary 11**, from positive roots of unity, over every commutative ring: for `t`
transcendental over the integers, the trace invariant of the closure of a braid `b` on `m + 1`
strands is `(−(√t + 1/√t))^m` exactly when `b` acts as the identity in the Temperley–Lieb algebra.
-/
theorem traceInvariant_eq_iff_of_roots (H : ∀ k, 3 ≤ k → ∃ s : Cˣ, PositiveRoot s k) (hs : Transcendental ℤ ((s : K) ^ 2))
    (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1) {m : ℕ} (b : Braid m) : traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ jonesRep s m b = 1 := by
  constructor
  · intro h
    have hs' : Transcendental ℤ (s : K) := fun h => hs (h.pow 2)
    have h1 := jonesRep_laurent_eq_one H (b := b) (sub_eq_zero.1 (evalAt_injective hs'
      (((traceInvariant_eq_iff_markovTr T hε b).1 h).trans (map_zero _).symm)))
    rw [Units.ext_iff, Units.val_one, ← mapTL_jonesRep (map_laurentRoot s) (by rw [map_loop, map_laurentRoot]) b, h1,
      map_one]
  · intro h
    rw [traceInvariant_close, h, Units.val_one, tau_one', mul_one]

end Generic

end QOU.LinkCarrier
