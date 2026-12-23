import QOU.Transcendental.MathlibExt.GrossKoblitz.Telescope
import QOU.Transcendental.MathlibExt.GrossKoblitz.DworkSeries
import Mathlib.NumberTheory.GaussSum
import MathlibExt.Stickelberger.Exponents

/-!
# The Gross–Koblitz formula over a complete field

The Teichmüller character `ω` of `𝔽_p` (`ω(x) ≡ x mod p`), its order `p - 1` and orthogonality.
An additive character with `ψ(1) ≡ 1 + π` modulo `π²` is `x ↦ θ(ω(x))` (`addChar_eq_tsum`), so the
Gauss sum `g(ω^{-a}, ψ)` is `(p - 1)` times the part of Dwork's series in degrees `≡ a mod p - 1`;
by `sum_dworkCoeff_eq_gammaZp` this is the Gross–Koblitz formula over a complete field
(`gaussSum_eq_of_normed`).
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology

namespace MoritaGamma
open DworkExp
variable {p : ℕ} [hp : Fact p.Prime]

/-- `ω(x)` is congruent to `x` modulo `p`. -/
def IsTeichmuller (ω : MulChar (ZMod p) ℤ_[p]) : Prop := ∀ a : ZMod p, toZModPow 1 (ω a) = ZMod.cast a

theorem IsTeichmuller.toZMod {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) (n : ℕ) :
    ‖ω n - n‖ ≤ (p : ℝ)⁻¹ := by
  have h := hω n
  have h1 : ω n - n ∈ RingHom.ker (toZModPow (p := p) 1) := by
    rw [RingHom.mem_ker, map_sub, h, map_natCast, sub_eq_zero]
    haveI : CharP (ZMod (p ^ 1)) p := by rw [pow_one]; infer_instance
    exact ZMod.cast_natCast dvd_rfl n
  rw [ker_toZModPow, ← norm_le_pow_iff_mem_span_pow] at h1
  simpa using h1

theorem IsTeichmuller.orderOf {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) :
    orderOf ω = p - 1 := by
  refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one ?_) ?_
  · have := Stickelberger.mulChar_pow_card_sub_one ω
    rwa [ZMod.card] at this
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := (ZMod p)ˣ)
  have hord : _root_.orderOf g = p - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card, ZMod.card]
  rw [← hord]
  refine orderOf_dvd_of_pow_eq_one (Units.ext ?_)
  have h1 := congrArg (fun χ : MulChar (ZMod p) ℤ_[p] => toZModPow 1 (χ g)) (pow_orderOf_eq_one ω)
  simp only at h1
  rw [MulChar.pow_apply_coe, map_pow, hω, MulChar.one_apply_coe, map_one] at h1
  haveI : CharP (ZMod (p ^ 1)) p := by rw [pow_one]; infer_instance
  haveI : Nontrivial (ZMod (p ^ 1)) := by rw [pow_one]; infer_instance
  have h2 : ZMod.castHom (dvd_refl p) (ZMod (p ^ 1)) ((g : ZMod p) ^ _root_.orderOf ω)
      = ZMod.castHom (dvd_refl p) (ZMod (p ^ 1)) 1 := by
    rw [map_pow, map_one]; exact h1
  have h3 := (ZMod.castHom (dvd_refl p) (ZMod (p ^ 1))).injective h2
  rw [Units.val_pow_eq_pow_val, h3, Units.val_one]

theorem pow_card_eq_self (ω : MulChar (ZMod p) ℤ_[p]) (x : ZMod p) : ω x ^ p = ω x := by
  rw [← map_pow, ZMod.pow_card]

/-- Orthogonality for the powers of the Teichmüller character. -/
theorem IsTeichmuller.sum_inv_mul_pow {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω)
    (a n : ℕ) : ∑ x, (ω ^ a)⁻¹ x * ω x ^ n = if n ≡ a [MOD p - 1] then ((p - 1 : ℕ) : ℤ_[p]) else 0 := by
  have h1 : ∀ x, (ω ^ a)⁻¹ x * ω x ^ n = ((ω ^ a)⁻¹ * ω ^ n) x := fun x => by
    by_cases hx : IsUnit x
    · obtain ⟨u, rfl⟩ := hx
      rw [MulChar.mul_apply, MulChar.pow_apply_coe]
    · rw [MulChar.map_nonunit _ hx, zero_mul, MulChar.map_nonunit _ hx]
  rw [sum_congr rfl fun x _ => h1 x]
  have h2 : (ω ^ a)⁻¹ * ω ^ n = 1 ↔ n ≡ a [MOD p - 1] := by
    rw [inv_mul_eq_one, pow_eq_pow_iff_modEq, hω.orderOf]; exact Nat.ModEq.comm
  split_ifs with h
  · rw [h2.mpr h, MulChar.sum_one_eq_card_units, ZMod.card_units]
  · exact MulChar.sum_eq_zero_of_ne_one (mt h2.mp h)

variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- The inclusion of `ℤ_p` in an algebra over `ℚ_p`. -/
noncomputable def intMap (p : ℕ) [Fact p.Prime] (E : Type*) [NormedField E] [NormedAlgebra ℚ_[p] E] :
    ℤ_[p] →+* E := (algebraMap ℚ_[p] E).comp PadicInt.Coe.ringHom

omit [CompleteSpace E] [IsUltrametricDist E] in
theorem intMap_apply (x : ℤ_[p]) : intMap p E x = algebraMap ℚ_[p] E x := rfl

/-- An additive character with `ψ(1) ≡ 1 + π` modulo `π²` is given by Dwork's series. -/
theorem addChar_eq_tsum (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {ψ : AddChar (ZMod p) E}
    (hψ : ‖ψ 1 - (1 + ϖ)‖ ≤ ‖ϖ‖ ^ 2) {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) (x : ZMod p) :
    ψ x = ∑' n, dworkSeries p ϖ n * intMap p E (ω x) ^ n := by
  obtain ⟨m, rfl⟩ := ZMod.natCast_zmod_surjective x
  have h1 := (norm_uniformizer_lt_one hϖ).le
  have hψp : ∀ y, ψ y ^ p = 1 := fun y => by
    rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, ZMod.natCast_self, zero_mul, AddChar.map_zero_eq_one]
  have hψ1 : ‖ψ 1‖ ≤ 1 := by
    have := congrArg norm (hψp 1)
    rw [norm_pow, norm_one] at this
    exact ((pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this).le
  have hnat : ∀ n : ℕ, ‖(n : E)‖ ≤ 1 := fun n => by
    rw [← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap']
    exact_mod_cast Padic.norm_int_le_one (p := p) n
  -- `ψ(m) ≡ 1 + m π`
  have h2 : ∀ m : ℕ, ‖ψ (m : ZMod p) - (1 + m * ϖ)‖ ≤ ‖ϖ‖ ^ 2 := fun m => by
    induction m with
    | zero => simp
    | succ m ih =>
      have e : ψ ((m + 1 : ℕ) : ZMod p) - (1 + ((m + 1 : ℕ) : E) * ϖ)
          = (ψ m - (1 + m * ϖ)) * ψ 1 + ((1 + m * ϖ) * (ψ 1 - (1 + ϖ)) + m * ϖ ^ 2) := by
        push_cast; rw [AddChar.map_add_eq_mul]; ring
      rw [e]
      have h3 : ‖1 + (m : E) * ϖ‖ ≤ 1 := by
        refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le norm_one.le ?_)
        rw [norm_mul]; exact mul_le_one₀ (hnat m) (norm_nonneg _) h1
      refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_
        ((IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)))
      · rw [norm_mul]; exact (mul_le_of_le_one_right (norm_nonneg _) hψ1).trans ih
      · rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) h3).trans hψ
      · rw [norm_mul, norm_pow]; exact mul_le_of_le_one_left (by positivity) (hnat m)
  refine eq_of_pow_eq_one hϖ (hψp _) (tsum_dworkSeries_pow hp2 hϖ (pow_card_eq_self ω _)) ?_
  have h4 := norm_tsum_dworkSeries_sub_le hp2 hϖ (ω (m : ZMod p))
  have h5 : ‖ϖ * (algebraMap ℚ_[p] E (ω (m : ZMod p)) - m)‖ ≤ ‖ϖ‖ ^ 2 := by
    rw [norm_mul, sq]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    rw [← map_natCast (algebraMap ℚ_[p] E), ← map_sub, norm_algebraMap', ← PadicInt.coe_natCast,
      ← PadicInt.coe_sub, padic_norm_e_of_padicInt]
    refine (hω.toZMod m).trans ?_
    rw [← norm_uniformizer_pow hϖ]
    exact pow_le_of_le_one (norm_nonneg _) h1 (by have := hp.out.one_lt; omega)
  have e : ∀ s : E, ψ (m : ZMod p) - s = (ψ (m : ZMod p) - (1 + m * ϖ))
      + (-(s - (1 + ϖ * algebraMap ℚ_[p] E (ω (m : ZMod p))))
        + -(ϖ * (algebraMap ℚ_[p] E (ω (m : ZMod p)) - m))) := fun s => by ring
  rw [e]
  refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (h2 m)
    ((IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)))
  · rw [norm_neg]; exact h4
  · rw [norm_neg]; exact h5

/-- **The Gross–Koblitz formula over a complete field.** -/
theorem gaussSum_eq_of_normed (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E))
    {ψ : AddChar (ZMod p) E} (hψ : ‖ψ 1 - (1 + ϖ)‖ ≤ ‖ϖ‖ ^ 2) {ω : MulChar (ZMod p) ℤ_[p]}
    (hω : IsTeichmuller ω) {a : ℕ} (ha : a < p - 1) {t : ℤ_[p]} (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    gaussSum ((ω ^ a)⁻¹.ringHomComp (intMap p E)) ψ = -(ϖ ^ a * intMap p E (gammaZp hp2 t)) := by
  have hp1 := hp.out.one_lt
  have h1 : HasSum (fun n => ∑ x, intMap p E ((ω ^ a)⁻¹ x) * (dworkSeries p ϖ n * intMap p E (ω x) ^ n))
      (gaussSum ((ω ^ a)⁻¹.ringHomComp (intMap p E)) ψ) := by
    rw [gaussSum]
    refine hasSum_sum fun x _ => ?_
    rw [addChar_eq_tsum hp2 hϖ hψ hω x, MulChar.ringHomComp_apply]
    exact (summable_dworkSeries hp2 hϖ (ω x)).hasSum.mul_left _
  have h2 : ∀ n, ∑ x, intMap p E ((ω ^ a)⁻¹ x) * (dworkSeries p ϖ n * intMap p E (ω x) ^ n)
      = if n ≡ a [MOD p - 1] then ((p : E) - 1) * dworkSeries p ϖ n else 0 := fun n => by
    have h3 := congrArg (intMap p E) (hω.sum_inv_mul_pow a n)
    rw [map_sum] at h3
    rw [sum_congr rfl fun x _ => mul_left_comm _ _ _, ← mul_sum,
      sum_congr rfl fun x _ => by rw [← map_pow, ← map_mul], h3]
    split_ifs
    · rw [map_natCast, Nat.cast_sub hp1.le, Nat.cast_one, mul_comm]
    · rw [map_zero, mul_zero]
  rw [funext h2] at h1
  obtain ⟨hs, hsum⟩ := sum_dworkCoeff_eq_gammaZp hp2 (ha.trans (by omega)) ht
  have hinj : Function.Injective fun j => a + (p - 1) * j := fun i j h =>
    Nat.eq_of_mul_eq_mul_left (by omega : 0 < p - 1) (Nat.add_left_cancel h)
  have h3 := (hinj.hasSum_iff fun n hn => if_neg fun h => hn ?_).mpr h1
  · have h4 : ((fun n => if n ≡ a [MOD p - 1] then ((p : E) - 1) * dworkSeries p ϖ n else 0)
        ∘ fun j => a + (p - 1) * j)
        = fun j => ((p : E) - 1) * (ϖ ^ a * algebraMap ℚ_[p] E
            ((-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ))) := by
      ext j
      simp only [Function.comp_apply]
      rw [if_pos (by rw [Nat.ModEq, Nat.add_mul_mod_self_left]), dworkSeries, pow_add, pow_mul, hϖ, map_mul,
        map_pow, map_neg, map_natCast]
      ring
    rw [h4] at h3
    have h5 := ((hs.hasSum.map (algebraMap ℚ_[p] E) (continuous_algebraMap ℚ_[p] E)).mul_left
      (ϖ ^ a)).mul_left ((p : E) - 1)
    rw [h3.unique h5, intMap_apply]
    have h6 := congrArg (algebraMap ℚ_[p] E) hsum
    rw [map_mul, map_sub, map_natCast, map_one, map_neg] at h6
    linear_combination ϖ ^ a * h6
  · have h7 : a ≤ n := by
      rw [Nat.ModEq, Nat.mod_eq_of_lt ha] at h
      exact h ▸ Nat.mod_le _ _
    obtain ⟨j, hj⟩ := (Nat.modEq_iff_dvd' h7).mp h.symm
    exact ⟨j, by simp only; omega⟩
end MoritaGamma
