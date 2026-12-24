import BraidKnotOctonion.WenzlPath.AlcoveWeightFormula
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# Markov traces that factor over a star representation at a root of unity (Wenzl 1988, Theorem 3.6(b))

Let `L` be a commutative star-ordered domain in which nonnegative elements have selfadjoint square roots,
for example `ℂ`. Let `u ∈ L` with `star u = u⁻¹`, let `q = u²` be a primitive `e`-th root of unity, `e ≥ 3`,
and let the quantum integers `[d]`, `0 < d < e`, be nonnegative. This holds for `q = e^{±2πi/e}`.

A star representation of `H_∞(q)` is given by algebras `A_0 ⊂ A_1 ⊂ ⋯` with an involution such that
`a a⋆ = 0` implies `a = 0`, as in a C⋆-algebra, and compatible maps `H_n(q) → A_n` that respect the
involution (`StarRep`).

* There is a Markov trace with `tr(e_i) = η` that factors over a star representation if and only if
  `η = a_{-k}(q)` for some `1 ≤ k ≤ e - 1`.
* Every Markov trace with `η = a_{-k}(q)` is positive, `tr(x x⋆) = 0` holds exactly on the kernel of
  `π^{(k,e)}`, and its weight vector is `(s_{λ,k}(q))_λ`, `λ` in the set of `(k,e)`-diagrams.

Both statements are in `wenzl_theorem_3_6_b`.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion

/-! ## Star representations of `H_∞(q)` -/

/-- A star representation of `H_∞(q) = ⋃ H_n(q)`, in the union of an increasing sequence of algebras with
a proper involution. -/
structure StarRep {L : Type*} [CommRing L] [StarRing L] (u : Lˣ)
    (hu : star (u : L) = ((u⁻¹ : Lˣ) : L)) where
  A : ℕ → Type*
  [ring : ∀ n, Ring (A n)]
  [starRing : ∀ n, StarRing (A n)]
  [algebra : ∀ n, Algebra L (A n)]
  proper : ∀ n (a : A n), a * star a = 0 → a = 0
  incl : ∀ n, A n →ₐ[L] A (n + 1)
  incl_injective : ∀ n, Function.Injective (incl n)
  incl_star : ∀ n a, incl n (star a) = star (incl n a)
  ρ : ∀ n, Hecke L (u : L) ((u⁻¹ : Lˣ) : L) n →ₐ[L] A n
  ρ_star : ∀ n x, ρ n (ustar u.mul_inv hu n x) = star (ρ n x)
  ρ_incl : ∀ n x, ρ (n + 1) (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) n x) = incl n (ρ n x)

attribute [instance] StarRep.ring StarRep.starRing StarRep.algebra

/-- The trace factors over the representation. -/
def FactorsOver {L : Type*} [CommRing L] [StarRing L] {u : Lˣ}
    {hu : star (u : L) = ((u⁻¹ : Lˣ) : L)} (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L))
    (ρ : StarRep u hu) : Prop := ∀ n x, ρ.ρ n x = 0 → τ.tr n x = 0

/-! ## A Markov trace is determined by its parameter -/

theorem markov_unique_of_isUnit {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (h2 : IsUnit (1 + q ^ 2)) {τ σ : TraceTower q qi} {η : R} (h : τ.IsMarkov η) (h' : σ.IsMarkov η) :
    τ.tr = σ.tr := by
  let T (ρ : TraceTower q qi) (hρ : ρ.IsMarkov η) :
      HeckeCoset.MarkovTraceFamily R q qi (q - (q + qi) * η) :=
    ⟨ρ.tr, ρ.tr_one, ρ.tr_cyclic, ρ.tr_incl, tr_incl_mul_σ ρ hρ hqi h2⟩
  exact funext fun n => LinearMap.ext fun x => HeckeCoset.markovTrace_unique (T τ h) (T σ h') n x

universe v

section Star

variable {L : Type v} [CommRing L] [StarRing L]

theorem ustar_ustar {q qi : L} (hqi : q * qi = 1) (hs : star q = qi) (n : ℕ) (x : Hecke L q qi n) :
    ustar hqi hs n (ustar hqi hs n x) = x := by
  induction x using hecke_induction with
  | h1 => rw [ustar_one, ustar_one]
  | hσ i =>
    have e : ∀ y : Hecke L q qi n, y - (q - qi) • 1 = y + (-(q - qi)) • 1 := fun y => by
      rw [neg_smul, sub_eq_add_neg]
    rw [ustar_σ, sinv, e, ustar_add, ustar_σ, ustar_smul, ustar_one, sinv, star_neg, star_sub, hs,
      star_qi hs, sub_add, sub_eq_self, ← sub_smul]
    simp
  | hm x y hx hy => rw [ustar_mul, ustar_mul, hx, hy]
  | ha x y hx hy => rw [ustar_add, ustar_add, hx, hy]
  | hs r x hx => rw [ustar_smul, ustar_smul, hx, star_star]

theorem heckeIncl_ustar {q qi : L} (hqi : q * qi = 1) (hs : star q = qi) (n : ℕ) (x : Hecke L q qi n) :
    heckeIncl L q qi n (ustar hqi hs n x) = ustar hqi hs (n + 1) (heckeIncl L q qi n x) := by
  induction x using hecke_induction with
  | h1 => rw [ustar_one, map_one, ustar_one]
  | hσ i => rw [ustar_σ, heckeIncl_σ, ustar_σ, sinv, sinv, map_sub, heckeIncl_σ, map_smul, map_one]
  | hm x y hx hy => rw [ustar_mul, map_mul, map_mul, ustar_mul, hx, hy]
  | ha x y hx hy => rw [ustar_add, map_add, map_add, ustar_add, hx, hy]
  | hs r x hx => rw [ustar_smul, map_smul, map_smul, ustar_smul, hx]

/-! ## The star representation `π^{(k,e)}` of `H_∞(q)` -/

variable {u : Lˣ} {e k : ℕ} (hu : star (u : L) = ((u⁻¹ : Lˣ) : L)) (h : Root u e) {s : ℤ → L}
  (hs : AlcCouplings u e s) (hs1 : ∀ d, star (s d) = s d) (hs2 : ∀ d, s (-d) = s d)
  (hk : 1 ≤ k) (hke : k < e)

include hu h hs1 hs2 in
theorem piRep_ustar_eq_zero (m : ℕ) {x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m}
    (hx : piRep k h hs m x = 0) : piRep k h hs m (ustar u.mul_inv hu m x) = 0 := by
  refine LinearMap.ext fun w => funext fun T => ?_
  have h1 := piRep_ustar hu h hs hs1 hs2 m x (Pi.single T 1) w
  rw [hx, LinearMap.zero_apply] at h1
  have h2 : ∀ v : Path e k (m + 1) → L, form (Pi.single T 1) v = star (v T) := fun v => by
    rw [form, sum_eq_single T]
    · rw [Pi.single_eq_same, one_mul]
    · intro U' _ hU
      rw [Pi.single_eq_of_ne hU, zero_mul]
    · exact fun h => absurd (mem_univ T) h
  have h3 : form (0 : Path e k (m + 1) → L) w = 0 := by simp [form]
  rw [h3, h2] at h1
  exact star_eq_zero.1 h1.symm

/-- The kernel of `π^{(k,e)}` in `H_{m+1}(q)`. -/
noncomputable def kerPi (m : ℕ) : Ideal (Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :=
  RingHom.ker (piRep k h hs m)

noncomputable instance (m : ℕ) : (kerPi (k := k) h hs m).IsTwoSided :=
  inferInstanceAs (RingHom.ker (piRep k h hs m)).IsTwoSided

omit [StarRing L] in
theorem mem_kerPi (m : ℕ) (x) : x ∈ kerPi (k := k) h hs m ↔ piRep k h hs m x = 0 := RingHom.mem_ker

/-- The image of `H_{m+1}(q)` under `π^{(k,e)}`. -/
abbrev Img (m : ℕ) : Type _ := Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m ⧸ kerPi (k := k) h hs m

/-- The quotient map. -/
noncomputable abbrev toImg (m : ℕ) : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m →ₐ[L] Img (k := k) h hs m :=
  Ideal.Quotient.mkₐ L _

omit [StarRing L] in
theorem toImg_surjective (m : ℕ) : Function.Surjective (toImg (k := k) h hs m) :=
  Ideal.Quotient.mk_surjective

omit [StarRing L] in
theorem toImg_eq_zero (m : ℕ) (x) : toImg (k := k) h hs m x = 0 ↔ piRep k h hs m x = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.trans (mem_kerPi h hs m x)

theorem ustar_sub (m : ℕ) (x y : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    ustar u.mul_inv hu m (x - y) = ustar u.mul_inv hu m x - ustar u.mul_inv hu m y := by
  simp only [ustar, map_sub, MulOpposite.unop_sub]

/-- The involution of the image. -/
noncomputable def imgStar (m : ℕ) : Img (k := k) h hs m → Img (k := k) h hs m :=
  Quotient.lift (fun x => toImg h hs m (ustar u.mul_inv hu m x)) fun x y hxy => by
    have h1 : x - y ∈ kerPi (k := k) h hs m := (Submodule.quotientRel_def _).1 hxy
    rw [← sub_eq_zero, ← map_sub, ← ustar_sub, toImg_eq_zero]
    exact piRep_ustar_eq_zero hu h hs hs1 hs2 m ((mem_kerPi h hs m _).1 h1)

theorem imgStar_toImg (m : ℕ) (x) : imgStar (k := k) hu h hs hs1 hs2 m (toImg h hs m x)
    = toImg h hs m (ustar u.mul_inv hu m x) := rfl

/-- The image is a star ring. -/
noncomputable abbrev imgStarRing (m : ℕ) : StarRing (Img (k := k) h hs m) where
  star := imgStar hu h hs hs1 hs2 m
  star_involutive a := by
    obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
    rw [imgStar_toImg, imgStar_toImg, ustar_ustar]
  star_mul a b := by
    obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
    obtain ⟨y, rfl⟩ := toImg_surjective h hs m b
    rw [← map_mul, imgStar_toImg, imgStar_toImg, imgStar_toImg, ustar_mul, map_mul]
  star_add a b := by
    obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
    obtain ⟨y, rfl⟩ := toImg_surjective h hs m b
    rw [← map_add, imgStar_toImg, imgStar_toImg, imgStar_toImg, ustar_add, map_add]

section Order

variable [PartialOrder L] [StarOrderedRing L] [NoZeroDivisors L] (hp : PosRoot u e)

include hu hs1 hs2 hp hk hke in
/-- `π^{(k,e)}` on `H_{n+1}(q)` has the same kernel on `H_n(q)` as `π^{(k,e)}` on `H_n(q)`. -/
theorem piRep_incl_eq_zero_iff (m : ℕ) (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    piRep k h hs (m + 1) (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) m x) = 0 ↔ piRep k h hs m x = 0 := by
  rw [← alcTr_null_iff hu h hs hs1 hs2 (m + 1) hp hk hke, ← alcTr_null_iff hu h hs hs1 hs2 m hp hk hke,
    ← heckeIncl_ustar, ← map_mul, alcTr_incl h hs m hk hke]

/-- The inclusion of the images. -/
noncomputable def imgIncl (m : ℕ) : Img (k := k) h hs m →ₐ[L] Img (k := k) h hs (m + 1) :=
  Ideal.quotientMapₐ _ (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) m) fun x hx =>
    (mem_kerPi h hs (m + 1) _).2 ((piRep_incl_eq_zero_iff hu h hs hs1 hs2 hk hke hp m x).2
      ((mem_kerPi h hs m x).1 hx))

theorem imgIncl_toImg (m : ℕ) (x) : imgIncl (k := k) hu h hs hs1 hs2 hk hke hp m (toImg h hs m x)
    = toImg h hs (m + 1) (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) m x) := rfl

theorem imgIncl_injective (m : ℕ) :
    Function.Injective (imgIncl (k := k) hu h hs hs1 hs2 hk hke hp m) := fun a b hab => by
  obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
  obtain ⟨y, rfl⟩ := toImg_surjective h hs m b
  rw [imgIncl_toImg, imgIncl_toImg, ← sub_eq_zero, ← map_sub, ← map_sub, toImg_eq_zero,
    piRep_incl_eq_zero_iff hu h hs hs1 hs2 hk hke hp] at hab
  rw [← sub_eq_zero, ← map_sub]
  exact (toImg_eq_zero h hs m _).2 hab

/-- **`π^{(k,e)}` as a star representation of `H_∞(q)`.** -/
noncomputable def alcStarRep : StarRep u hu :=
  letI := fun m => imgStarRing (k := k) hu h hs hs1 hs2 m
  { A := fun m => Img (k := k) h hs m
    proper := fun m a ha => by
      obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
      change toImg h hs m x * imgStar hu h hs hs1 hs2 m _ = 0 at ha
      rw [imgStar_toImg, ← map_mul, toImg_eq_zero, map_mul] at ha
      rw [toImg_eq_zero, ← alcTr_null_iff hu h hs hs1 hs2 m hp hk hke, alcTr_apply, map_mul, ha]
      simp
    incl := imgIncl hu h hs hs1 hs2 hk hke hp
    incl_injective := imgIncl_injective hu h hs hs1 hs2 hk hke hp
    incl_star := fun m a => by
      obtain ⟨x, rfl⟩ := toImg_surjective h hs m a
      change toImg h hs (m + 1) (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) m (ustar u.mul_inv hu m x))
        = toImg h hs (m + 1) (ustar u.mul_inv hu (m + 1) (heckeIncl L (u : L) ((u⁻¹ : Lˣ) : L) m x))
      rw [heckeIncl_ustar]
    ρ := fun m => toImg h hs m
    ρ_star := fun m x => rfl
    ρ_incl := fun m x => rfl }

theorem alcTrace_factors :
    FactorsOver (alcTrace k h hs hk hke) (alcStarRep hu h hs hs1 hs2 hk hke hp) := by
  intro m x hx
  have h1 : piRep k h hs m x = 0 := (toImg_eq_zero h hs m x).1 hx
  change alcTr k h hs m x = 0
  rw [alcTr_apply, h1]
  simp

/-! ## Square roots -/

omit [NoZeroDivisors L] in
include h hp in
theorem coeff_mul_nonneg {d : ℤ} (hd : d ≠ 0) (hb : d.natAbs ≤ e - 1) :
    0 ≤ coeff (u : L) ((u⁻¹ : Lˣ) : L) d * coeff (u : L) ((u⁻¹ : Lˣ) : L) (-d) := by
  have h3 := h.three_le
  have h1 : IsUnit (br u 1) := isUnit_br h.sep one_ne_zero (by simp; omega)
  have e1 := Ring.mul_inverse_cancel _ h1
  -- `[d]/[1] ≥ 0` for `0 ≤ d ≤ e`
  have hq : ∀ n : ℕ, n ≤ e → 0 ≤ br u n * Ring.inverse (br u 1) := fun n hn => by
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · rw [Nat.cast_zero, br_zero, zero_mul]
    rcases Nat.lt_or_ge n e with h4 | h4
    · exact hp n h0 h4
    · obtain rfl : n = e := by omega
      have h5 := br_sub h (n : ℤ)
      rw [sub_self, br_zero] at h5
      rw [((Units.isUnit _).mul_right_eq_zero).1 h5.symm, zero_mul]
  have key : ∀ d : ℕ, 1 ≤ d → d ≤ e - 1 →
      0 ≤ coeff (u : L) ((u⁻¹ : Lˣ) : L) d * coeff (u : L) ((u⁻¹ : Lˣ) : L) (-d) := fun d h4 h5 => by
    have c1 := coeff_mul_br h (d := d) (by omega) (by omega)
    have c2 := coeff_neg_k h4 h (by omega : d < e)
    have hd' := isUnit_br h.sep (d := (d : ℤ)) (by omega) (by omega)
    have h2 : IsUnit (1 + (u : L) ^ 2) := isUnit_one_add_sq h
    have e2 := Ring.mul_inverse_cancel _ hd'
    have e3 := Ring.mul_inverse_cancel _ h2
    have b2 : br u 1 * (1 + (u : L) ^ 2) = u * br u 2 := by
      have : (u : L) * ((u⁻¹ : Lˣ) : L) = 1 := u.mul_inv
      simp only [br, zpow_one, zpow_neg]
      rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val,
        Units.val_pow_eq_pow_val]
      linear_combination ((u : L) + (((u⁻¹ : Lˣ) : L)) - (u : L) ^ 1 - ((u⁻¹ : Lˣ) : L)
        - (u : L) + ((u⁻¹ : Lˣ) : L)) * this
    have hb2 : IsUnit (br u 2) := isUnit_br h.sep (by omega) (by simp; omega)
    set x := br u ((d : ℤ) + 1) * Ring.inverse (br u 1)
    set y := br u ((d : ℤ) - 1) * Ring.inverse (br u 1)
    set z := br u d * Ring.inverse (br u 1) with hz
    set t := br u 2 * Ring.inverse (br u 1) with ht
    have hx0 : 0 ≤ x := by have := hq (d + 1) (by omega); exact_mod_cast this
    have hy0 : 0 ≤ y := by
      have := hq (d - 1) (by omega)
      rwa [Nat.cast_sub h4, Nat.cast_one] at this
    have hz0 : 0 ≤ z := hq d (by omega)
    have ht0 : 0 ≤ t := by have := hq 2 (by omega); exact_mod_cast this
    have hzu : IsUnit z := hd'.mul h1.ringInverse
    have htu : IsUnit t := hb2.mul h1.ringInverse
    have hi : coeff (u : L) ((u⁻¹ : Lˣ) : L) d * coeff (u : L) ((u⁻¹ : Lˣ) : L) (-d)
        = x * y * (Ring.inverse z * Ring.inverse z * (Ring.inverse t * Ring.inverse t)) := by
      have f1 := Ring.mul_inverse_cancel _ hzu
      have f2 := Ring.mul_inverse_cancel _ htu
      have g : ∀ (c b : L), (1 + (u : L) ^ 2) * br u d * c = u * b →
          c = b * Ring.inverse (br u 1) * (Ring.inverse z * Ring.inverse t) := fun c b hc => by
        have g1 : z * t * c = b * Ring.inverse (br u 1) := by
          apply (u.isUnit).mul_left_cancel
          rw [hz, ht]
          linear_combination Ring.inverse (br u 1) * hc
            - (br u d * Ring.inverse (br u 1) * Ring.inverse (br u 1) * c) * b2
            + (br u d * Ring.inverse (br u 1) * c * (1 + (u : L) ^ 2)) * e1
        rw [← g1]
        linear_combination (-c * t * Ring.inverse t) * f1 - c * f2
      rw [g _ _ c1, g _ _ c2]
      ring
    rw [hi]
    have p1 := inverse_nonneg_of_star hz0
    have p2 := inverse_nonneg_of_star ht0
    exact mul_nonneg_of_star (mul_nonneg_of_star hx0 hy0)
      (mul_nonneg_of_star (mul_nonneg_of_star p1 p1) (mul_nonneg_of_star p2 p2))
  rcases lt_or_gt_of_ne hd with h4 | h4
  · have := key d.natAbs (by omega) hb
    rw [show ((d.natAbs : ℕ) : ℤ) = -d by omega, neg_neg, mul_comm] at this
    exact this
  · have := key d.natAbs (by omega) hb
    rwa [show ((d.natAbs : ℕ) : ℤ) = d by omega] at this

include h hp in
/-- Selfadjoint and even couplings exist if nonnegative elements have selfadjoint square roots. -/
theorem exists_couplings (hsq : ∀ x : L, 0 ≤ x → ∃ y, star y = y ∧ y * y = x) :
    ∃ s : ℤ → L, AlcCouplings u e s ∧ (∀ d, star (s d) = s d) ∧ ∀ d, s (-d) = s d := by
  have h3 := h.three_le
  set a := coeff (u : L) ((u⁻¹ : Lˣ) : L)
  have h1 : ∀ n : ℕ, ∃ y, star y = y ∧ (1 ≤ n → n ≤ e - 1 → y * y = a n * a (-n)) := fun n => by
    by_cases hn : 1 ≤ n ∧ n ≤ e - 1
    · obtain ⟨y, hy, hy2⟩ := hsq _ (coeff_mul_nonneg h hp (d := (n : ℤ)) (by omega) (by omega))
      exact ⟨y, hy, fun _ _ => hy2⟩
    · exact ⟨0, star_zero _, fun h4 h5 => absurd ⟨h4, h5⟩ hn⟩
  choose f hf hf2 using h1
  have f1 : f 1 = 0 := mul_self_eq_zero.1 (by
    rw [hf2 1 le_rfl (by omega), show a (-((1 : ℕ) : ℤ)) = 0 from coeff_neg_one _ _, mul_zero])
  have fe : f (e - 1) = 0 := mul_self_eq_zero.1 (by
    rw [hf2 (e - 1) (by omega) le_rfl, Nat.cast_sub (by omega), Nat.cast_one,
      show a ((e : ℤ) - 1) = 0 from h.coeff_wall, zero_mul])
  refine ⟨fun d => f d.natAbs, ⟨f1, f1, ?_, ?_, fun d hd hb => ?_⟩, fun d => hf _,
    fun d => by simp only [Int.natAbs_neg]⟩
  · simp only [show ((e : ℤ) - 1).natAbs = e - 1 by omega, fe]
  · simp only [show (-((e : ℤ) - 1)).natAbs = e - 1 by omega, fe]
  · simp only [Int.natAbs_neg]
    rw [hf2 _ (by omega) hb]
    rcases lt_or_gt_of_ne hd with h4 | h4
    · rw [show ((d.natAbs : ℕ) : ℤ) = -d by omega, neg_neg, mul_comm]
    · rw [show ((d.natAbs : ℕ) : ℤ) = d by omega]

/-! ## The theorem -/

omit [StarRing L] [PartialOrder L] [StarOrderedRing L] [NoZeroDivisors L] in
include h hk hke in
/-- At a root of unity `W_λ = s_{λ,k}(q)` for every diagram `λ` with at most `k` rows whose hook lengths
give units in (3.8). -/
theorem weylWeight_eq_of_root {μ : YoungDiagram} (hμ : μ.colLen 0 ≤ k)
    (hH : IsUnit (∏ c ∈ μ.cells, (1 - ((u : L) ^ 2) ^ hookLength μ c))) :
    weylWeight u k μ
      = schurWeight (u : L) (1 - coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k) * (1 + (u : L) ^ 2))
          ((u : L) ^ 2 - coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k) * (1 + (u : L) ^ 2)) μ :=
  weylWeight_eq_schurWeight u hμ (isUnit_br_k h hk hke)
    (isUnit_dim h.sep fun r s hrs => by have := Fin.lt_def.1 hrs; have := s.isLt; omega) hH
    (coeff_neg_k hk h hke)

include h hp in
/-- **Wenzl 1988, Theorem 3.6(b).** Let `L` be a commutative star-ordered domain in which nonnegative
elements have selfadjoint square roots, and let `q = u²` be a primitive `e`-th root of unity with
`star u = u⁻¹` and `[d] ≥ 0` for `0 < d < e`; for `L = ℂ` this is `q = e^{±2πi/e}`.

1. There is a Markov trace with `tr(e_i) = η` that factors over a star representation of `H_∞(q)` if
   and only if `η = a_{-k}(q)` for some `1 ≤ k ≤ e - 1`.
2. Let `1 ≤ k ≤ e - 1` and let `τ` be a Markov trace with `η = a_{-k}(q)`. Let `π = π^{(k,e)}` be the
   representation on the paths of `(k,e)`-diagrams, for couplings that make it a star representation.
   Then `τ(x x⋆) ≥ 0`, and `τ(x x⋆) = 0` if and only if `π(x) = 0`, so `π` is the representation that
   belongs to `τ`. Moreover `τ(x) = ∑_w s_{λ(w),k}(q) π(x)_{ww}`, where `w` runs over the paths and
   `λ(w)` is the diagram in which `w` ends: the weight vector of `τ` on `H_{n+1}(q)` is
   `(s_{λ,k}(q))_λ`. The weight `s_{λ,k}(q)` is the rational function (3.8) after cancellation, see
   `weylWeight_eq_schurWeight` and `map_weylWeight`. -/
theorem wenzl_theorem_3_6_b (hsq : ∀ x : L, 0 ≤ x → ∃ y, star y = y ∧ y * y = x) :
    (∀ η : L, (∃ (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L)) (ρ : StarRep.{v, v} u hu),
        τ.IsMarkov η ∧ FactorsOver τ ρ)
      ↔ ∃ k : ℕ, 1 ≤ k ∧ k < e ∧ η = coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k)) ∧
    (∃ s : ℤ → L, AlcCouplings u e s ∧ (∀ d, star (s d) = s d) ∧ ∀ d, s (-d) = s d) ∧
    ∀ (k : ℕ) (_ : 1 ≤ k) (_ : k < e) (s : ℤ → L) (hs : AlcCouplings u e s)
      (_ : ∀ d, star (s d) = s d) (_ : ∀ d, s (-d) = s d)
      (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L)) (_ : τ.IsMarkov (coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k)))
      (n : ℕ) (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) n),
      0 ≤ τ.tr n (x * ustar u.mul_inv hu n x) ∧
      (τ.tr n (x * ustar u.mul_inv hu n x) = 0 ↔ piRep k h hs n x = 0) ∧
      ∃ shape : Path e k (n + 1) → YoungDiagram,
        (∀ w, (shape w).colLen 0 ≤ k ∧ (shape w).rowLen 0 + k ≤ (shape w).rowLen (k - 1) + e ∧
          (shape w).cells.card = n + 1 ∧ ∀ r : Fin k, pos w.1 (n + 1) r = (shape w).rowLen r - (r : ℕ)) ∧
        τ.tr n x = ∑ w, weylWeight u k (shape w) * piRep k h hs n x (Pi.single w 1) w := by
  obtain ⟨s, hs, hs1, hs2⟩ := exists_couplings h hp hsq
  refine ⟨fun η => ⟨?_, ?_⟩, ⟨s, hs, hs1, hs2⟩, ?_⟩
  · rintro ⟨τ, ρ, hτ, hρ⟩
    exact exists_eq_coeff_of_factors h hu τ hτ ρ.proper ρ.ρ ρ.ρ_star hρ
  · rintro ⟨k, hk, hke, rfl⟩
    exact ⟨alcTrace k h hs hk hke, alcStarRep hu h hs hs1 hs2 hk hke hp,
      alcTrace_isMarkov h hs hk hke, alcTrace_factors hu h hs hs1 hs2 hk hke hp⟩
  · intro k hk hke s hs hs1 hs2 τ hτ n x
    have e1 : τ.tr = alcTr k h hs :=
      markov_unique_of_isUnit u.mul_inv (isUnit_one_add_sq h) hτ (alcTrace_isMarkov h hs hk hke)
    rw [e1]
    refine ⟨alcTr_nonneg hu h hs hs1 hs2 n hp hk hke x, alcTr_null_iff hu h hs hs1 hs2 n hp hk hke x, ?_⟩
    choose shape h1 h2 h3 h4 using fun w : Path e k (n + 1) => exists_shape hk hke w
    refine ⟨shape, fun w => ⟨h1 w, h2 w, h3 w, fun r => congrFun (h4 w) r⟩, ?_⟩
    rw [alcTr_apply]
    exact sum_congr rfl fun w _ => by rw [wt_eq_weylWeight w (h3 w) (h4 w)]

end Order

end Star

end QOU.WenzlPath.Alcove
