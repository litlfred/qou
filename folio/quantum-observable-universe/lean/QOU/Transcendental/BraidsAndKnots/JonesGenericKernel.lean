import QOU.BraidsAndKnots.JonesRepBaseChange
import QOU.Transcendental.BraidsAndKnots.JonesBraidIndex
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Jones 1985, Corollary 11: for transcendental `t` the trace invariant detects the kernel

`jones_corollary_11`: let `K` be a commutative ring and `s` a unit (it stands for `√t`) with `t = s²` transcendental over
the integers and `√t + 1/√t` a unit. For a braid `b` on `m + 1` strands,

  `V(closure of b) = (−(√t + 1/√t))^m`  exactly when  `b` acts as the identity in the Temperley–Lieb algebra,

and then `b` is also in the kernel of the quotient representation `r_t` (`jones_corollary_11_ker`).

Proof. The value of `V` is an identity between Laurent polynomials in `√t` with integer coefficients, so it holds at every
root of unity `e^{iπ/k}`. There the trace is positive and Theorem 10 applies: `b` acts as the identity modulo the radical
of the trace form, and for `k > m + 2` the radical is zero. The coefficients of `b − 1` in the basis of normal words are
Laurent polynomials that vanish at infinitely many points, so they are zero.

Archimedean step: positivity of the trace at the roots of unity (`positive_root`).
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov QOU.FluidDynamics.AetherTLCell
open LaurentPolynomial
open scoped ComplexOrder

/-! ## The loop value at a root of unity -/

theorem qint_loop_mul {K : Type*} [CommRing K] (s : Kˣ) :
    ∀ j, qint (loop s) j * ((s : K) - ↑s⁻¹) = (s : K) ^ j - (↑s⁻¹ : K) ^ j
  | 0 => by simp
  | 1 => by simp
  | j + 2 => by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    rw [qint_add_two]
    linear_combination loop s * qint_loop_mul s (j + 1) - qint_loop_mul s j
      + ((s : K) ^ j - (↑s⁻¹ : K) ^ j) * h

theorem rootS_sq (k : ℕ) : (rootS k : ℂ) ^ 2 = Complex.exp (2 * Real.pi * Complex.I / k) := by
  change Complex.exp _ ^ 2 = _
  rw [← Complex.exp_nat_mul]
  congr 1
  push_cast; ring

theorem qint_rootS_ne_zero {k j : ℕ} (hj : 0 < j) (hjk : j < k) : qint (loop (rootS k)) j ≠ 0 := by
  intro h0
  have h := qint_loop_mul (rootS k) j
  rw [h0, zero_mul] at h
  have h2 : ((rootS k : ℂ) ^ 2) ^ j = 1 := by
    have e : (rootS k : ℂ) ^ j * (↑(rootS k)⁻¹ : ℂ) ^ j = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
    rw [← pow_mul, mul_comm 2 j, pow_mul]
    linear_combination (rootS k : ℂ) ^ j * -h + e
  rw [rootS_sq] at h2
  exact absurd (Nat.le_of_dvd hj ((Complex.isPrimitiveRoot_exp k (by omega)).dvd_of_pow_eq_one _ h2)) (by omega)

theorem rootS_injOn : Set.InjOn (fun k => (rootS k : ℂ)) {k | 0 < k} := by
  intro k hk l hl h
  have hb (j : ℕ) (hj : 0 < j) : 0 < Real.pi / j ∧ Real.pi / j ≤ Real.pi :=
    ⟨by positivity, div_le_self Real.pi_pos.le (by exact_mod_cast hj)⟩
  have e := Complex.exp_inj_of_neg_pi_lt_of_le_pi (x := ((Real.pi / k : ℝ) : ℂ) * Complex.I)
    (y := ((Real.pi / l : ℝ) : ℂ) * Complex.I)
    (by rw [Complex.im_ofReal_mul, Complex.I_im]; linarith [hb k hk, Real.pi_pos])
    (by rw [Complex.im_ofReal_mul, Complex.I_im]; linarith [hb k hk])
    (by rw [Complex.im_ofReal_mul, Complex.I_im]; linarith [hb l hl, Real.pi_pos])
    (by rw [Complex.im_ofReal_mul, Complex.I_im]; linarith [hb l hl]) h
  have e' := Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero e)
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast (Set.mem_setOf.1 hk).ne'
  have hl' : (l : ℝ) ≠ 0 := by exact_mod_cast (Set.mem_setOf.1 hl).ne'
  rw [div_eq_div_iff hk' hl'] at e'
  exact_mod_cast (mul_left_cancel₀ Real.pi_ne_zero e').symm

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

/-- A Laurent polynomial that vanishes at `e^{iπ/k}` for all large `k` is zero. -/
theorem eq_zero_of_rootS {c : ℤ[T;T⁻¹]} (N : ℕ) (hc : ∀ k, N < k → evalAt (rootS k) c = 0) : c = 0 := by
  obtain ⟨n, p, hp⟩ := exists_T_pow c
  have h (k : ℕ) (hk : N < k) : (p.map (Int.castRingHom ℂ)).IsRoot (rootS k : ℂ) := by
    have := congrArg (evalAt (rootS k)) hp
    rw [map_mul, hc k hk, zero_mul, evalAt, eval₂_toLaurent] at this
    rwa [Polynomial.IsRoot.def, Polynomial.eval_map]
  have hinf : Set.Infinite ((fun k => (rootS k : ℂ)) '' Set.Ioi N) :=
    (Set.Ioi_infinite N).image (rootS_injOn.mono fun k hk => Nat.zero_lt_of_lt hk)
  have hp0 : p = 0 := by
    have h0 := Polynomial.eq_zero_of_infinite_isRoot _ (hinf.mono (by rintro _ ⟨k, hk, rfl⟩; exact h k hk))
    exact (Polynomial.map_eq_zero_iff (Int.castRingHom ℂ).injective_int).1 h0
  rw [hp0, map_zero] at hp
  exact (isUnit_T (n : ℤ)).mul_left_eq_zero.1 hp.symm

/-! ## Corollary 11 -/

section Generic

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

/-- A braid whose trace invariant is extreme over `ℤ[√t, 1/√t]` acts as the identity in the Temperley–Lieb algebra. -/
theorem jonesRep_laurent_eq_one {m : ℕ} {b : Braid m}
    (h : markovTr (loop laurentRoot) ↑laurentRoot ↑laurentRoot⁻¹ m (jonesRep laurentRoot m b)
      = loop laurentRoot ^ (m + 1)) : (jonesRep laurentRoot m b : TLFin ℤ[T;T⁻¹] (loop laurentRoot) m) = 1 := by
  rw [← sub_eq_zero]
  refine eq_zero_of_mapTL (ι := {k : ℕ // m + 2 < k}) (fun k => evalAt (rootS k)) (δ' := fun k => loop (rootS k))
    (fun k => by rw [map_loop, map_laurentRoot]) (fun c hc => eq_zero_of_rootS (m + 2) fun k hk => hc ⟨k, hk⟩) ?_
  rintro ⟨k, hk⟩
  have h0 : loop (rootS k) ≠ 0 := by
    have := qint_rootS_ne_zero (k := k) (j := 2) two_pos (by omega)
    rwa [qint_two] at this
  have hε := mul_inv_cancel₀ h0
  obtain ⟨S⟩ := exists_markovTower (rootS k) hε
  have hV := (traceInvariant_eq_iff_markovTr S hε b).2 (by rw [h, sub_self, map_zero])
  have hker := (jonesQuotRep_eq_one_iff S b).1
    ((traceInvariant_eq_iff (hs := star_rootS k) (positive_root (by omega) hε S m) hε b).1 hV)
  have hone : (jonesRep (rootS k) m b : TLFin ℂ (loop (rootS k)) m) - (1 : ℂ) • 1 = 0 :=
    (nondegenerate_iff S hε m).2 (fun j hj hjm => qint_rootS_ne_zero (by omega) (by omega)) _ hker
  rw [one_smul] at hone
  rw [map_sub, map_one, ← hone]
  exact congrArg (· - 1) (mapTL_jonesRep (map_laurentRoot (rootS k)) _ b)

/-- **Jones 1985, Corollary 11**, over every commutative ring: for `t` transcendental over the integers, the trace
invariant of the closure of a braid `b` on `m + 1` strands is `(−(√t + 1/√t))^m` exactly when `b` acts as the identity in
the Temperley–Lieb algebra.

Cited result: s0273-0979-1985-15304-2#corollary:11 -/
theorem jones_corollary_11 (hs : Transcendental ℤ ((s : K) ^ 2)) (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1)
    {m : ℕ} (b : Braid m) : traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ jonesRep s m b = 1 := by
  constructor
  · intro h
    have hs' : Transcendental ℤ (s : K) := fun h => hs (h.pow 2)
    have h1 := jonesRep_laurent_eq_one (b := b) (sub_eq_zero.1 (evalAt_injective hs'
      (((traceInvariant_eq_iff_markovTr T hε b).1 h).trans (map_zero _).symm)))
    rw [Units.ext_iff, Units.val_one, ← mapTL_jonesRep (map_laurentRoot s) (by rw [map_loop, map_laurentRoot]) b, h1,
      map_one]
  · intro h
    rw [traceInvariant_close, h, Units.val_one, tau_one', mul_one]

/-- For transcendental `t`, the kernel of `r_t` is the kernel of the representation in the Temperley–Lieb algebra. -/
theorem jones_corollary_11_ker (hs : Transcendental ℤ ((s : K) ^ 2)) (T : MarkovTower (loop s) ε)
    (hε : loop s * ε = 1) {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ b ∈ (jonesQuotRep T m).ker := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [MonoidHom.mem_ker, jonesQuotRep, MonoidHom.comp_apply, (jones_corollary_11 hs T hε b).1 h, map_one]
  · have := (jonesQuotRep_eq_one_iff T b).1 (MonoidHom.mem_ker.1 h) 1
    rw [mul_one, map_sub, one_smul, tau_one', sub_eq_zero] at this
    rw [traceInvariant_close, this, mul_one]

end Generic

end QOU.LinkCarrier
