import HeckeTemperleyLieb.TLPositiveTrace
import QOU.BraidsAndKnots.LinkCarrier
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The Jones trace detects the kernel, and bounds the number of strands

Let `s` be a unit of a commutative ring `K` (it stands for `√t`), let `δ = s + s⁻¹` be a unit, and
let `τ` be the Markov trace on the Temperley–Lieb tower at `δ`. Jones's representation sends `σ_i`
to `s² e_i − s` (`jonesRep`), and

  `V(closure of b) = (−δ)^m τ(b)`,   `b` a braid on `m + 1` strands,

does not change under the Markov moves (`traceInvariant`); it satisfies
`t⁻¹ V₊ − t V₋ = (√t − 1/√t) V₀` (`skein`), is `1` on the unknot, and an unlinked strand multiplies
it by `−(√t + 1/√t)`.

Let `K` be ordered with an involution, `star s = s⁻¹`, and let `τ` be positive. Write `r` for the
representation on the quotient of the Temperley–Lieb algebra by the radical of the trace form
(`jonesQuotRep`); this is Jones's `r_t`. Then:

* `traceInvariant_eq_iff` (Jones 1985, Theorem 10): `V(closure of b) = (−(√t + 1/√t))^m` exactly
  when `r b = 1`;
* `strands_le_of_scalar` (Theorem 8): if `δ² > 1` and `r b` is a scalar, no braid with the same
  closure has fewer strands;
* `strands_le_of_dvd_exponents` (Corollary 9): if `(−t)^d = 1` this holds for every `b` in the
  normal closure of the `d`-th powers of the generators, so for every word whose exponents are
  divisible by `d`.

The roots of unity `t = e^{2πi/k}` at which `τ` is positive are in
`QOU.Transcendental.BraidsAndKnots.JonesBraidIndex`.

Closures are taken up to the Markov moves (`BraidClosure`).
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

section Rep

variable {K : Type*} [CommRing K] (s : Kˣ)

/-- The loop value `√t + 1/√t`. -/
abbrev loop : K := (s : K) + ↑s⁻¹

/-- The image `s² e_i − s` of a generator. -/
noncomputable def jonesGen {m : ℕ} (i : Fin m) : (TLFin K (loop s) m)ˣ where
  val := ((s : K) ^ 2) • e K (loop s) adjFin i - (s : K) • 1
  inv := ((↑s⁻¹ : K) ^ 2) • e K (loop s) adjFin i - (↑s⁻¹ : K) • 1
  val_inv := by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    simp only [sub_mul, mul_sub, smul_mul_smul_comm, e_sq', one_mul, mul_one, smul_smul, h, one_smul]
    rw [show ∀ a b c : K, (a • e K (loop s) adjFin i - b • e K (loop s) adjFin i - (c • e K (loop s) adjFin i - 1)
      : TLFin K (loop s) m) = (a - b - c) • e K (loop s) adjFin i + 1 from fun a b c => by module]
    rw [show (s : K) ^ 2 * ↑s⁻¹ ^ 2 * loop s - ↑s * ↑s⁻¹ ^ 2 - ↑s ^ 2 * ↑s⁻¹ = 0 by
      linear_combination (loop s * (s * ↑s⁻¹ + 1) - s - ↑s⁻¹) * h, zero_smul, zero_add]
  inv_val := by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    simp only [sub_mul, mul_sub, smul_mul_smul_comm, e_sq', one_mul, mul_one, smul_smul, mul_comm (↑s⁻¹ : K) s, h,
      one_smul]
    rw [show ∀ a b c : K, (a • e K (loop s) adjFin i - b • e K (loop s) adjFin i - (c • e K (loop s) adjFin i - 1)
      : TLFin K (loop s) m) = (a - b - c) • e K (loop s) adjFin i + 1 from fun a b c => by module]
    rw [show (↑s⁻¹ : K) ^ 2 * ↑s ^ 2 * loop s - ↑s⁻¹ * ↑s ^ 2 - ↑s⁻¹ ^ 2 * ↑s = 0 by
      linear_combination (loop s * (s * ↑s⁻¹ + 1) - s - ↑s⁻¹) * h, zero_smul, zero_add]

/-- **Jones's representation** `σ_i ↦ t e_i − √t` of the braid group in the Temperley–Lieb algebra.
-/
noncomputable def jonesRep (m : ℕ) : Braid m →* (TLFin K (loop s) m)ˣ :=
  lift (jonesGen s)
    (fun i j hij => Units.ext (by
      have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
      have h1 : e K (loop s) adjFin i * e K (loop s) adjFin j * e K (loop s) adjFin i = e K (loop s) adjFin i :=
        e_adjacent (Or.inl hij)
      have h2 : e K (loop s) adjFin j * e K (loop s) adjFin i * e K (loop s) adjFin j = e K (loop s) adjFin j :=
        e_adjacent (Or.inr hij)
      have h3 := e_sq' (loop s) i
      have h4 := e_sq' (loop s) j
      simp only [Units.val_mul, jonesGen]
      set a := e K (loop s) adjFin i
      set b := e K (loop s) adjFin j
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1, h2, h3, h4, smul_smul,
        smul_sub]
      match_scalars <;>
        first | ring1 | linear_combination ((s : K) ^ 4) * h | linear_combination -((s : K) ^ 4) * h))
    (fun i j hij => Units.ext (by
      have h1 : e K (loop s) adjFin i * e K (loop s) adjFin j = e K (loop s) adjFin j * e K (loop s) adjFin i :=
        e_farCommute (by simp only [adjFin]; omega)
      simp only [Units.val_mul, jonesGen]
      set a := e K (loop s) adjFin i
      set b := e K (loop s) adjFin j
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h1, smul_smul, smul_sub]
      module))

@[simp] theorem jonesRep_σ {m : ℕ} (i : Fin m) :
    (jonesRep s m (σ i) : TLFin K (loop s) m) = ((s : K) ^ 2) • e K (loop s) adjFin i - (s : K) • 1 := by
  rw [jonesRep, lift_σ]; rfl

@[simp] theorem jonesRep_σ_inv {m : ℕ} (i : Fin m) :
    (jonesRep s m (σ i)⁻¹ : TLFin K (loop s) m) = ((↑s⁻¹ : K) ^ 2) • e K (loop s) adjFin i - (↑s⁻¹ : K) • 1 := by
  rw [map_inv, jonesRep, lift_σ]; rfl

/-- Adding a strand is the inclusion of the Temperley–Lieb algebras. -/
theorem jonesRep_stab (m : ℕ) (b : Braid m) :
    (jonesRep s (m + 1) (stab m b) : TLFin K (loop s) (m + 1)) = incl (loop s) m (jonesRep s m b) := by
  have h : (jonesRep s (m + 1)).comp (stab m) = (Units.map (incl (loop s) m).toMonoidHom).comp (jonesRep s m) :=
    hom_ext fun i => Units.ext (by
      rw [MonoidHom.comp_apply, stab_σ, jonesRep_σ, MonoidHom.comp_apply, Units.coe_map]
      change _ = incl (loop s) m _
      rw [jonesRep_σ, map_sub, map_smul, map_smul, map_one, incl_e])
  exact congrArg Units.val (DFunLike.congr_fun h b)

end Rep

section Trace

variable {K : Type*} [CommRing K] {s : Kˣ} {ε : K} (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1)

/-- The trace of the representation is a Markov trace on braids; both stabilisations multiply it by
`−ε`. -/
noncomputable def jonesMarkovTrace : MarkovTrace K where
  tr m b := T.τ m (jonesRep s m b)
  conj m g b := by
    rw [map_mul, map_mul, map_inv, Units.val_mul, T.tr_comm, Units.val_mul, ← mul_assoc, Units.inv_mul, one_mul]
  zp := -ε
  zm := -ε
  stab_pos m b := by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    rw [map_mul, Units.val_mul, jonesRep_stab, σlast, jonesRep_σ, mul_sub, mul_smul_comm, mul_smul_comm, mul_one,
      map_sub, map_smul, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul, smul_eq_mul]
    linear_combination (T.τ m (jonesRep s m b)) * (s * hε - ε * h)
  stab_neg m b := by
    have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
    rw [map_mul, Units.val_mul, jonesRep_stab, σlast, jonesRep_σ_inv, mul_sub, mul_smul_comm, mul_smul_comm, mul_one,
      map_sub, map_smul, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul, smul_eq_mul]
    linear_combination (T.τ m (jonesRep s m b)) * (↑s⁻¹ * hε - ε * h)

/-- The unit `−(√t + 1/√t)`. -/
def negLoop : Kˣ := ⟨-loop s, -ε, by rw [neg_mul_neg, hε], by rw [neg_mul_neg, mul_comm, hε]⟩

/-- **The trace invariant** of a closed braid, `(−(√t + 1/√t))^m τ(b)` for `b` on `m + 1` strands.
-/
noncomputable def traceInvariant : BraidClosure → K :=
  (jonesMarkovTrace T hε).invClosure 1 (negLoop hε)
    (by change ((1 : Kˣ) : K) * -ε * -loop s = 1; rw [Units.val_one]; linear_combination hε)
    (by change ((1⁻¹ : Kˣ) : K) * -ε * -loop s = 1; rw [inv_one, Units.val_one]; linear_combination hε)

theorem traceInvariant_close {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m * T.τ m (jonesRep s m b) := by
  change ((1 ^ _ : Kˣ) : K) * (-loop s) ^ m * T.τ m (jonesRep s m b) = _
  rw [one_zpow, Units.val_one, one_mul]

/-- The trace invariant of the unknot is `1`. -/
theorem traceInvariant_unknot : traceInvariant T hε (close ⟨0, 1⟩) = 1 := by
  rw [traceInvariant_close, pow_zero, one_mul, map_one, Units.val_one, T.tr_one]

/-- An unlinked strand multiplies the trace invariant by `−(√t + 1/√t)`. -/
theorem traceInvariant_stab {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m + 1, stab m b⟩) = -loop s * traceInvariant T hε (close ⟨m, b⟩) := by
  rw [traceInvariant_close, traceInvariant_close, jonesRep_stab, T.tr_incl, pow_succ']; ring

/-- **The skein relation** `t⁻¹ V₊ − t V₋ = (√t − 1/√t) V₀`. -/
theorem traceInvariant_skein {m : ℕ} (β γ : Braid m) (i : Fin m) :
    (↑s⁻¹ : K) ^ 2 * traceInvariant T hε (close ⟨m, β * σ i * γ⟩)
        - (s : K) ^ 2 * traceInvariant T hε (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = ((s : K) - ↑s⁻¹) * traceInvariant T hε (close ⟨m, β * γ⟩) := by
  have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  simp only [traceInvariant_close, map_mul, Units.val_mul, jonesRep_σ, jonesRep_σ_inv, mul_sub, sub_mul,
    mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul, smul_eq_mul]
  linear_combination ((-loop s) ^ m * T.τ m (jonesRep s m β * jonesRep s m γ)) * (s - ↑s⁻¹) * h

end Trace

/-! ## The representation on the quotient by the radical -/

section Quotient

variable {K : Type*} [CommRing K] {s : Kˣ} {ε : K} (T : MarkovTower (loop s) ε)

/-- The radical of the trace form, a two-sided ideal. -/
def traceRadical (m : ℕ) : Ideal (TLFin K (loop s) m) where
  carrier := {x | ∀ y, T.τ m (x * y) = 0}
  zero_mem' y := by rw [zero_mul, map_zero]
  add_mem' {a b} ha hb y := by rw [add_mul, map_add, ha y, hb y, add_zero]
  smul_mem' c x hx y := rad_mul_left T hx c y

instance (m : ℕ) : (traceRadical T m).IsTwoSided := ⟨fun {a} b ha y => by rw [mul_assoc]; exact ha _⟩

theorem mem_traceRadical {m : ℕ} {x : TLFin K (loop s) m} : x ∈ traceRadical T m ↔ ∀ y, T.τ m (x * y) = 0 := Iff.rfl

/-- **Jones's `r_t`**: the representation of the braid group on the quotient of the Temperley–Lieb
algebra by the radical of the trace form. -/
noncomputable def jonesQuotRep (m : ℕ) : Braid m →* (TLFin K (loop s) m ⧸ traceRadical T m)ˣ :=
  (Units.map (Ideal.Quotient.mk (traceRadical T m)).toMonoidHom).comp (jonesRep s m)

theorem jonesQuotRep_eq_one_iff {m : ℕ} (b : Braid m) :
    jonesQuotRep T m b = 1 ↔ ∀ y, T.τ m (((jonesRep s m b : TLFin K (loop s) m) - (1 : K) • 1) * y) = 0 := by
  rw [Units.ext_iff, one_smul]
  exact Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _

end Quotient

/-! ## Positive traces -/

section Positive

variable {K : Type*} [CommRing K] [StarRing K] {s : Kˣ} {ε : K}

theorem star_loop (hs : star (s : K) = ↑s⁻¹) : star (loop s) = loop s := by
  have h : star (↑s⁻¹ : K) = s := by rw [← hs, star_star]
  rw [loop, star_add, hs, h, add_comm]

theorem star_eps (hs : star (s : K) = ↑s⁻¹) (hε : loop s * ε = 1) : star ε = ε := by
  have h := congrArg star hε
  rw [star_mul', star_loop hs, star_one] at h
  linear_combination ε * h - star ε * hε

/-- The reversal takes the image of a braid to its inverse. -/
theorem rev_jonesRep (hs : star (s : K) = ↑s⁻¹) {m : ℕ} (b : Braid m) :
    rev (star_loop hs) (jonesRep s m b : TLFin K (loop s) m) = (jonesRep s m b⁻¹ : TLFin K (loop s) m) := by
  have hb : b ∈ Subgroup.closure (Set.range (σ (m := m))) := by
    have : Subgroup.closure (Set.range (σ (m := m))) = ⊤ := PresentedGroup.closure_range_of _
    rw [this]; trivial
  induction hb using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [jonesRep_σ, jonesRep_σ_inv, map_sub, rev_smul, rev_smul, rev_e, rev_one, star_pow, hs]
  | one => rw [inv_one, map_one, Units.val_one, rev_one]
  | mul x y _ _ hx hy => rw [map_mul, Units.val_mul, rev_mul, hx, hy, mul_inv_rev, map_mul, Units.val_mul]
  | inv x _ hx => rw [← hx, rev_rev, inv_inv]

theorem rev_jonesRep_mul (hs : star (s : K) = ↑s⁻¹) {m : ℕ} (b : Braid m) :
    rev (star_loop hs) (jonesRep s m b : TLFin K (loop s) m) * jonesRep s m b = 1 := by
  rw [rev_jonesRep hs, ← Units.val_mul, ← map_mul, inv_mul_cancel, map_one, Units.val_one]

variable [PartialOrder K] [StarOrderedRing K] [NoZeroDivisors K] {T : MarkovTower (loop s) ε}
  {hs : star (s : K) = ↑s⁻¹}

/-- **Jones 1985, Theorem 10**, for every positive trace: the trace invariant of the closure of a
braid `b` on `m + 1` strands is `(−(√t + 1/√t))^m` exactly when `b` is in the kernel of `r_t`.

Cited result: s0273-0979-1985-15304-2#theorem:10 -/
theorem traceInvariant_eq_iff {m : ℕ} (hT : Positive T (star_loop hs) m) (hε : loop s * ε = 1) (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ b ∈ (jonesQuotRep T m).ker := by
  rw [MonoidHom.mem_ker, jonesQuotRep_eq_one_iff,
    ← hT.eq_scalar_iff (star_eps hs hε) (rev_jonesRep_mul hs b) (c := 1) (by rw [star_one, one_mul]),
    traceInvariant_close]
  constructor
  · intro h
    have e : (-ε) ^ m * (-loop s) ^ m = 1 := by rw [← mul_pow, neg_mul_neg, mul_comm, hε, one_pow]
    linear_combination (-ε) ^ m * h - (T.τ m (jonesRep s m b) - 1) * e
  · intro h; rw [h, mul_one]

/-- **Jones 1985, Theorem 8**, for every positive trace with `(√t + 1/√t)² > 1`: if `r_t b` is a
scalar of absolute value one, in particular if `b` is in the kernel of `r_t`, then no braid with the
same closure has fewer strands than `b`. -/
theorem strands_le_of_scalar (hT : ∀ m, Positive T (star_loop hs) m) (hε : loop s * ε = 1) (h1 : 1 < loop s ^ 2)
    {m : ℕ} {b : Braid m} {c : K} (hc : star c * c = 1)
    (hb : (jonesRep s m b : TLFin K (loop s) m) - c • 1 ∈ traceRadical T m)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' := by
  by_contra! hlt
  have hδ := star_loop hs
  have hsp (k : ℕ) : star ((-loop s) ^ k) = (-loop s) ^ k := by rw [star_pow, star_neg, hδ]
  have hsq (k : ℕ) : (-loop s) ^ k * (-loop s) ^ k = (loop s ^ 2) ^ k := by
    rw [← mul_pow, neg_mul_neg, ← sq]
  have hτ : T.τ m (jonesRep s m b) = c :=
    ((hT m).eq_scalar_iff (star_eps hs hε) (rev_jonesRep_mul hs b) hc).2 hb
  have e := congrArg (fun x => star x * x) (congrArg (traceInvariant T hε) h)
  simp only [traceInvariant_close, star_mul', hsp, hτ] at e
  -- the two sides are `δ^{2m'} |τ'|²` and `δ^{2m}`
  have hle : (loop s ^ 2) ^ m ≤ (loop s ^ 2) ^ m' := by
    have := star_left_conjugate_le_conjugate
      ((hT m').star_mul_self_le_one (star_eps hs hε) (rev_jonesRep_mul hs b')) ((-loop s) ^ m')
    rw [hsp, mul_one, hsq] at this
    convert this using 1
    rw [← hsq]
    linear_combination -e - ((-loop s) ^ m * (-loop s) ^ m) * hc
  have hstep (k : ℕ) : (loop s ^ 2) ^ k ≤ (loop s ^ 2) ^ (k + 1) := by
    have := star_left_conjugate_le_conjugate h1.le ((-loop s) ^ k)
    rw [hsp, mul_one, hsq] at this
    convert this using 1
    rw [pow_succ, ← hsq]; ring
  have hmono := monotone_nat_of_le_succ hstep
  have heq : (loop s ^ 2) ^ (m' + 1) = (loop s ^ 2) ^ m' := ((hmono hlt).trans hle).antisymm (hstep m')
  have hinv : (ε ^ 2) ^ m' * (loop s ^ 2) ^ m' = 1 := by
    rw [← mul_pow, ← mul_pow, mul_comm ε, hε, one_pow, one_pow]
  refine h1.ne' ?_
  rw [pow_succ] at heq
  linear_combination (ε ^ 2) ^ m' * heq - (loop s ^ 2 - 1) * hinv

/-- Theorem 8 for a braid in the kernel of `r_t`.

Cited result: s0273-0979-1985-15304-2#theorem:8 (closed-braid form) -/
theorem strands_le_of_mem_ker (hT : ∀ m, Positive T (star_loop hs) m) (hε : loop s * ε = 1) (h1 : 1 < loop s ^ 2)
    {m : ℕ} {b : Braid m} (hb : b ∈ (jonesQuotRep T m).ker)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' :=
  strands_le_of_scalar (hs := hs) hT hε h1 (c := 1) (by rw [star_one, one_mul])
    ((jonesQuotRep_eq_one_iff T b).1 (MonoidHom.mem_ker.1 hb)) h

omit [StarRing K] [PartialOrder K] [StarOrderedRing K] [NoZeroDivisors K] in
/-- `(s² e_i − s)^d = (−s)^d + ε ((s³)^d − (−s)^d) e_i`. -/
theorem jonesRep_σ_pow (hε : loop s * ε = 1) {m : ℕ} (i : Fin m) (d : ℕ) :
    (jonesRep s m (σ i ^ d) : TLFin K (loop s) m)
      = (-(s : K)) ^ d • 1 + (ε * (((s : K) ^ 3) ^ d - (-(s : K)) ^ d)) • e K (loop s) adjFin i := by
  have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  induction d with
  | zero => simp
  | succ d ih =>
    rw [pow_succ, map_mul, Units.val_mul, ih, jonesRep_σ, pow_succ (-(s : K)), pow_succ ((s : K) ^ 3)]
    simp only [add_mul, mul_sub, smul_mul_smul_comm, e_sq', one_mul, mul_one, smul_smul]
    set x := (-(s : K)) ^ d
    set y := ((s : K) ^ 3) ^ d
    match_scalars
    all_goals first | ring1 | linear_combination ε * y * s * h - x * s ^ 2 * hε

/-- The braids on `m + 1` strands that `r_t` sends to a scalar of absolute value one. -/
def unitScalars (T : MarkovTower (loop s) ε) (m : ℕ) : Subgroup (Braid m) where
  carrier := {b | ∃ c : K, star c * c = 1 ∧ (jonesRep s m b : TLFin K (loop s) m) - c • 1 ∈ traceRadical T m}
  one_mem' := ⟨1, by rw [star_one, one_mul], by rw [map_one, Units.val_one, one_smul, sub_self]; exact zero_mem _⟩
  mul_mem' := by
    rintro x y ⟨c, hc, hx⟩ ⟨d, hd, hy⟩
    refine ⟨c * d, by rw [star_mul']; linear_combination star d * d * hc + hd, ?_⟩
    have e : (jonesRep s m (x * y) : TLFin K (loop s) m) - (c * d) • 1
        = (jonesRep s m x : TLFin K (loop s) m) * ((jonesRep s m y : TLFin K (loop s) m) - d • 1)
          + (d • 1) * ((jonesRep s m x : TLFin K (loop s) m) - c • 1) := by
      rw [map_mul, Units.val_mul, mul_sub, smul_one_mul, mul_smul_one, smul_sub, smul_smul, mul_comm d c]; abel
    rw [e]
    exact add_mem (Ideal.mul_mem_left _ _ hy) (Ideal.mul_mem_left _ _ hx)
  inv_mem' := by
    rintro x ⟨c, hc, hx⟩
    refine ⟨star c, by rw [star_star, mul_comm]; exact hc, ?_⟩
    have e : (jonesRep s m x⁻¹ : TLFin K (loop s) m) - star c • 1
        = (-(star c)) • (1 : TLFin K (loop s) m)
          * ((jonesRep s m x⁻¹ : TLFin K (loop s) m) * ((jonesRep s m x : TLFin K (loop s) m) - c • 1)) := by
      rw [mul_sub, map_inv, Units.inv_mul, mul_smul_one, smul_one_mul, smul_sub, smul_smul, neg_mul, hc]
      module
    rw [e]
    exact Ideal.mul_mem_left _ _ (Ideal.mul_mem_left _ _ hx)

instance (T : MarkovTower (loop s) ε) (m : ℕ) : (unitScalars T m).Normal := ⟨by
  rintro x ⟨c, hc, hx⟩ g
  refine ⟨c, hc, ?_⟩
  have e : (jonesRep s m (g * x * g⁻¹) : TLFin K (loop s) m) - c • 1
      = (jonesRep s m g : TLFin K (loop s) m) * ((jonesRep s m x : TLFin K (loop s) m) - c • 1)
        * (jonesRep s m g⁻¹ : TLFin K (loop s) m) := by
    rw [mul_sub, sub_mul, map_mul, map_mul, Units.val_mul, Units.val_mul, mul_smul_one, smul_mul_assoc, map_inv,
      Units.mul_inv]
  rw [e]
  exact Ideal.mul_mem_right _ _ (Ideal.mul_mem_left _ _ hx)⟩

/-- **Jones 1985, Corollary 9**, for every positive trace with `(√t + 1/√t)² > 1` and `(−t)^d = 1`:
if `b` is in the normal closure of the `d`-th powers of the generators, for example a word whose
exponents are all divisible by `d`, then no braid with the same closure has fewer strands than `b`.
-/
theorem strands_le_of_dvd_exponents (hT : ∀ m, Positive T (star_loop hs) m) (hε : loop s * ε = 1)
    (h1 : 1 < loop s ^ 2) {d : ℕ} (hd : (-(s : K) ^ 2) ^ d = 1) {m : ℕ} {b : Braid m}
    (hb : b ∈ Subgroup.normalClosure (Set.range fun i : Fin m => σ i ^ d))
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' := by
  have hle : Subgroup.normalClosure (Set.range fun i : Fin m => σ i ^ d) ≤ unitScalars T m := by
    refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨(-(s : K)) ^ d, ?_, ?_⟩
    · rw [star_pow, star_neg, hs, ← mul_pow, neg_mul_neg, Units.inv_mul, one_pow]
    · have e : ((s : K) ^ 3) ^ d = (-(s : K)) ^ d := by
        rw [show (s : K) ^ 3 = -s * -(s : K) ^ 2 by ring, mul_pow, hd, mul_one]
      rw [jonesRep_σ_pow hε, e, sub_self, mul_zero, zero_smul, add_zero, sub_self]
      exact zero_mem _
  obtain ⟨c, hc, hbc⟩ := hle hb
  exact strands_le_of_scalar (hs := hs) hT hε h1 hc hbc h

end Positive

end QOU.LinkCarrier
