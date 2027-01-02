import QOU.Transcendental.MathlibExt.LiouvilleThird.NormExpTwoPiIMul
import QOU.Transcendental.MathlibExt.EllipticDivisorDegree
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.AnnulusPullbackMul
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# LiouvilleThird — Liouville's third theorem, proved

**Theorem** (`EllipticDivisorDegree.elliptic_divisor_degree_zero`). For
`f` meromorphic on `ℂ` and periodic under `ℝ`-independent `ω₁, ω₂`, the divisor of
`f` sums to zero over the half-open fundamental parallelogram: zeros and poles in
one cell are equinumerous with multiplicity.

Bean `qou-z4jb` (owner ruling 2026-11-20 on #8526). Route:

1. degenerate case — if `f` vanishes locally anywhere it does everywhere
   (connectedness of `ℂ`), the divisor is `0` and the sum is trivially `0`;
2. orient the second period so `p = exp (2πi ω₂'/ω₁)` has `‖p‖ > 1`;
3. pull back along `w = exp (2πi z/ω₁)`
   (`EllipticAnnulusDescent`): meromorphic on `ℂ*`, orders preserved,
   and `g (p w) = g w`;
4. choose a radius `ρ` whose circles `|w| = ρ, ‖p‖ρ` avoid every zero, pole and
   removable irregularity of `g` (`exists_clean_radius`);
5. the annulus argument principle plus the winding identity give
   `Σ_{ρ < |w| < ‖p‖ρ} ord_w g = 0`
   (`EllipticAnnulusWinding.annulus_divisor_sum_eq_zero`);
6. `w ↦ red (ω₁/2πi · log w)` is a bijection from the annulus support onto the
   parallelogram support preserving orders (`red` = reduction modulo the lattice),
   so the two sums agree.

No `sorry`, no axiom beyond Lean's three; nonconstancy of `f` is not used.
The main proof raises `maxHeartbeats` (it is one long declaration).

This file is split into a chain under `LiouvilleThird/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

The lattice coordinates and reduction (`sc`, `tc`, `red`, `decomp`, `sc_lin`, `tc_lin`, `red_eq`,
`red_add`) and the integer-power windows (`zpow_eq_zero_of_bounds`, `exists_zpow_window`) are
algebraic and live in `QOU.MathlibExt.LiouvilleThirdLattice` (names unchanged).

-/

open Filter Topology Complex Metric
namespace LiouvilleThird
section Coords

variable {ω₁ ω₂ : ℂ}

theorem red_mem (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) (z : ℂ) :
    red ω₁ ω₂ z ∈ EllipticDivisorDegree.fundamentalParallelogram ω₁ ω₂ :=
  ⟨Int.fract (sc ω₁ ω₂ z), Int.fract (tc ω₁ ω₂ z),
    ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩, ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩,
    by rw [red_eq hω him]; simp [Complex.real_smul]⟩

theorem red_of_mem (hω : ω₁ ≠ 0) (him : (ω₂ / ω₁).im ≠ 0) {z : ℂ}
    (hz : z ∈ EllipticDivisorDegree.fundamentalParallelogram ω₁ ω₂) : red ω₁ ω₂ z = z := by
  obtain ⟨s, t, hs, ht, rfl⟩ := hz
  simp only [Complex.real_smul] at *
  rw [red_eq hω him, sc_lin hω him, tc_lin hω him, Int.fract_eq_self.mpr hs,
    Int.fract_eq_self.mpr ht]

end Coords
open EllipticDivisorDegree EllipticAnnulusDescent EllipticAnnulusWinding
  ArgumentPrincipleAnnulus

/-- The divisor of a doubly periodic meromorphic function is lattice-periodic. -/
theorem divisor_lattice {f : ℂ → ℂ} {ω₁ ω₂ : ℂ} (hf : IsElliptic f ω₁ ω₂) (z : ℂ) (m n : ℤ) :
    MeromorphicOn.divisor f Set.univ (z + (m : ℂ) * ω₁ + (n : ℂ) * ω₂)
      = MeromorphicOn.divisor f Set.univ z := by
  have hper : Function.Periodic f ((m : ℂ) * ω₁ + (n : ℂ) * ω₂) :=
    (hf.periodic₁.int_mul m).add_period (hf.periodic₂.int_mul n)
  rw [add_assoc]
  exact divisor_translate hf.meromorphic hper z

theorem divisor_red {f : ℂ → ℂ} {ω₁ ω₂ : ℂ} (hf : IsElliptic f ω₁ ω₂) (z : ℂ) :
    MeromorphicOn.divisor f Set.univ (red ω₁ ω₂ z) = MeromorphicOn.divisor f Set.univ z := by
  have : red ω₁ ω₂ z = z + ((-⌊sc ω₁ ω₂ z⌋ : ℤ) : ℂ) * ω₁ + ((-⌊tc ω₁ ω₂ z⌋ : ℤ) : ℂ) * ω₂ := by
    simp only [red]; push_cast; ring
  rw [this, divisor_lattice hf]

set_option maxHeartbeats 1000000 in
/-- **Liouville's third theorem.** The divisor of an elliptic function sums to
zero over the half-open fundamental parallelogram. -/
theorem divisor_sum_eq_zero {f : ℂ → ℂ} {ω₁ ω₂ : ℂ}
    (hf : IsElliptic f ω₁ ω₂)
    (hindep : LinearIndependent ℝ ![ω₁, ω₂])
    (S : Finset ℂ)
    (hS : (S : Set ℂ) =
      {z | z ∈ fundamentalParallelogram ω₁ ω₂ ∧
        (MeromorphicOn.divisor f Set.univ) z ≠ 0}) :
    ∑ z ∈ S, (MeromorphicOn.divisor f Set.univ) z = 0 := by
  set D := MeromorphicOn.divisor f Set.univ with hD
  have hSD : ∀ z ∈ S, z ∈ fundamentalParallelogram ω₁ ω₂ ∧ D z ≠ 0 := by
    intro z hz
    have : z ∈ (S : Set ℂ) := hz
    rw [hS] at this; exact this
  have hmero : ∀ z, MeromorphicAt f z := fun z => hf.meromorphic z trivial
  -- the degenerate case: `f` vanishes locally somewhere, hence everywhere
  by_cases htop : ∃ z, meromorphicOrderAt f z = ⊤
  · have hall : ∀ z, meromorphicOrderAt f z = ⊤ := by
      intro z
      by_contra hz
      obtain ⟨z₀, hz₀⟩ := htop
      have := (hf.meromorphic.exists_meromorphicOrderAt_ne_top_iff_forall isConnected_univ).mp
        ⟨⟨z, trivial⟩, hz⟩ ⟨z₀, trivial⟩
      exact this hz₀
    refine Finset.sum_eq_zero fun z _ => ?_
    rw [hD, MeromorphicOn.divisor_apply hf.meromorphic (Set.mem_univ z), hall z]; rfl
  push_neg at htop
  -- nondegenerate periods
  have hω : ω₁ ≠ 0 := by
    have := hindep.ne_zero 0; simpa using this
  have him : (ω₂ / ω₁).im ≠ 0 := by
    intro h
    have hτ : ω₂ / ω₁ = ((ω₂ / ω₁).re : ℂ) := Complex.ext (by simp) (by simp [h])
    have h2 : ω₂ = ((ω₂ / ω₁).re : ℂ) * ω₁ := by
      rw [← hτ]; field_simp
    have := LinearIndependent.pair_iff.mp hindep ((ω₂ / ω₁).re) (-1)
      (by rw [Complex.real_smul, Complex.real_smul, ← h2]; push_cast; ring)
    norm_num at this
  -- orient the second period so that the dilation factor has norm `> 1`
  set σ : ℤ := if (ω₂ / ω₁).im < 0 then 1 else -1 with hσ
  have hσσ : (σ : ℝ) * σ = 1 := by rw [hσ]; split_ifs <;> norm_num
  set ω₂' : ℂ := (σ : ℂ) * ω₂ with hω₂'
  have hper₂' : Function.Periodic f ω₂' := hf.periodic₂.int_mul σ
  set τ' : ℂ := ω₂' / ω₁ with hτ'
  have hτ'im : τ'.im = σ * (ω₂ / ω₁).im := by
    rw [hτ', hω₂', mul_div_assoc]; simp
  have hτ'neg : τ'.im < 0 := by
    rw [hτ'im, hσ]
    split_ifs with h
    · simpa using h
    · push_neg at h; have := lt_of_le_of_ne h (Ne.symm him); simp; linarith
  set a : ℝ := -(2 * Real.pi * τ'.im) with ha
  have ha0 : 0 < a := by rw [ha]; nlinarith [Real.pi_pos]
  set p : ℂ := exp (2 * Real.pi * I * τ') with hp
  have hpn : ‖p‖ = Real.exp a := by rw [hp, norm_exp_two_pi_I_mul]
  have hp1 : 1 < ‖p‖ := by rw [hpn]; exact Real.one_lt_exp_iff.mpr ha0
  have hpn0 : 0 < ‖p‖ := by linarith
  -- the pull-back
  set c : ℂ := ω₁ / (2 * Real.pi * I) with hc
  have h2pi : (2 * (Real.pi : ℂ) * I) ≠ 0 := by simp [Real.pi_ne_zero, I_ne_zero]
  set g := annulusPullback f ω₁ with hg
  have hmg : ∀ w, w ≠ 0 → MeromorphicAt g w ∧
      meromorphicOrderAt g w = meromorphicOrderAt f (c * log w) :=
    fun w hw => annulusPullback_meromorphicAt_order hω hmero hf.periodic₁ hw
  have hinv : ∀ w, w ≠ 0 → g (p * w) = g w :=
    fun w hw => annulusPullback_mul hω hf.periodic₁ hper₂' hw
  obtain ⟨ρ, hρ1, -, hbd⟩ := exists_clean_radius hp1 (fun w hw => (hmg w hw).1)
    (fun w hw => by rw [(hmg w hw).2]; exact htop _)
  have hρ0 : 0 < ρ := by linarith
  set K := closedAnnulus ρ (‖p‖ * ρ) with hK
  have hK0 : ∀ w ∈ K, w ≠ 0 := by
    intro w hw h
    have := (mem_closedAnnulus.mp hw).1; rw [h, norm_zero] at this; linarith
  have hKm : MeromorphicOn g K := fun w hw => (hmg w (hK0 w hw)).1
  have hS'fin : {z : ℂ | (ρ < ‖z‖ ∧ ‖z‖ < ‖p‖ * ρ) ∧
      (MeromorphicOn.divisor g K) z ≠ 0}.Finite :=
    ((MeromorphicOn.divisor g K).finiteSupport (isCompact_closedAnnulus _ _)).subset
      fun _ hz => hz.2
  set S' : Finset ℂ := hS'fin.toFinset with hS'def
  have hS' : (S' : Set ℂ) = {z | (ρ < ‖z‖ ∧ ‖z‖ < ‖p‖ * ρ) ∧
      (MeromorphicOn.divisor g K) z ≠ 0} :=
    Set.Finite.coe_toFinset hS'fin
  have h0 := annulus_divisor_sum_eq_zero hp1 hρ0 (fun w hw => (hmg w hw).1) hinv S' hbd hS'
  -- the divisor of `g` on the open annulus is the divisor of `f` at the reduced point
  have hDg : ∀ w, ρ < ‖w‖ → ‖w‖ < ‖p‖ * ρ →
      MeromorphicOn.divisor g K w = D (red ω₁ ω₂ (c * log w)) := by
    intro w h1 h2
    have hwK : w ∈ K := mem_closedAnnulus.mpr ⟨h1.le, h2.le⟩
    rw [MeromorphicOn.divisor_apply hKm hwK, (hmg w (hK0 w hwK)).2, divisor_red hf,
      MeromorphicOn.divisor_apply hf.meromorphic (Set.mem_univ _)]
  have hlog : ∀ w, w ≠ 0 → 2 * Real.pi * I * (c * log w / ω₁) = log w := by
    intro w hw; rw [hc]; field_simp
  rw [← h0]
  symm
  refine Finset.sum_bij (fun w _ => red ω₁ ω₂ (c * log w)) ?_ ?_ ?_ ?_
  · -- lands in `S`
    intro w hw
    have hw' : w ∈ (S' : Set ℂ) := hw
    rw [hS'] at hw'
    obtain ⟨⟨h1, h2⟩, hne⟩ := hw'
    have : (red ω₁ ω₂ (c * log w)) ∈ (S : Set ℂ) := by
      rw [hS]
      exact ⟨red_mem hω him _, by rw [← hDg w h1 h2]; exact hne⟩
    exact this
  · -- injective
    intro w₁ hw₁ w₂ hw₂ heq
    have hw₁' : w₁ ∈ (S' : Set ℂ) := hw₁
    have hw₂' : w₂ ∈ (S' : Set ℂ) := hw₂
    rw [hS'] at hw₁' hw₂'
    obtain ⟨⟨h11, h12⟩, -⟩ := hw₁'
    obtain ⟨⟨h21, h22⟩, -⟩ := hw₂'
    have hw₁0 : w₁ ≠ 0 := by intro h; rw [h, norm_zero] at h11; linarith
    have hw₂0 : w₂ ≠ 0 := by intro h; rw [h, norm_zero] at h21; linarith
    simp only [red] at heq
    set m : ℤ := ⌊sc ω₁ ω₂ (c * log w₁)⌋ - ⌊sc ω₁ ω₂ (c * log w₂)⌋ with hm
    set n : ℤ := ⌊tc ω₁ ω₂ (c * log w₁)⌋ - ⌊tc ω₁ ω₂ (c * log w₂)⌋ with hn
    have hdiff : c * log w₁ = c * log w₂ + (m : ℂ) * ω₁ + (n : ℂ) * ω₂ := by
      rw [hm, hn]; push_cast; linear_combination heq
    have hσ2 : (σ : ℂ) * σ = 1 := by exact_mod_cast hσσ
    have hτσ : ((n * σ : ℤ) : ℂ) * (2 * Real.pi * I * τ') = (n : ℂ) * (2 * Real.pi * I * (ω₂ / ω₁)) := by
      rw [hτ', hω₂']; push_cast
      linear_combination ((n : ℂ) * (2 * Real.pi * I) * (ω₂ / ω₁)) * hσ2
    have hlog1 : log w₁ = log w₂ + (m : ℂ) * (2 * Real.pi * I)
        + ((n * σ : ℤ) : ℂ) * (2 * Real.pi * I * τ') := by
      rw [hτσ, ← hlog w₁ hw₁0, ← hlog w₂ hw₂0, hdiff]
      field_simp
    have hw : w₁ = w₂ * p ^ (n * σ) := by
      rw [← exp_log hw₁0, hlog1, Complex.exp_add, Complex.exp_add, exp_log hw₂0,
        Complex.exp_int_mul_two_pi_mul_I, mul_one, Complex.exp_int_mul, hp]
    have hnorm : ‖w₁‖ = ‖w₂‖ * ‖p‖ ^ (n * σ) := by rw [hw, norm_mul, norm_zpow]
    have hk' : n * σ = 0 := zpow_eq_zero_of_bounds hp1 hρ0 hnorm h11 h12 h21 h22
    rw [hw, hk', zpow_zero, mul_one]
  · -- surjective
    intro z hz
    obtain ⟨hzP, hzD⟩ := hSD z hz
    obtain ⟨e, he⟩ : ∃ e : ℂ, e = exp (2 * Real.pi * I * (z / ω₁)) := ⟨_, rfl⟩
    have he0 : 0 < ‖e‖ := by rw [he]; exact norm_pos_iff.mpr (exp_ne_zero _)
    obtain ⟨k, hwlo0, hwhi0⟩ := exists_zpow_window he0 hρ0 hp1
    obtain ⟨w, hwdef⟩ : ∃ w : ℂ, w = e * p ^ (-k) := ⟨_, rfl⟩
    have hw0 : w ≠ 0 := by
      rw [hwdef]
      exact mul_ne_zero (norm_pos_iff.mp he0) (zpow_ne_zero _ (by
        intro h; rw [h, norm_zero] at hpn0; linarith))
    have hwn : ‖w‖ = ‖e‖ * ‖p‖ ^ (-k) := by rw [hwdef, norm_mul, norm_zpow]
    have hwlo : ρ < ‖w‖ := hwn ▸ hwlo0
    have hwhi : ‖w‖ ≤ ‖p‖ * ρ := hwn ▸ hwhi0
    -- `c log w` is `z` up to the lattice
    obtain ⟨m, hm⟩ : ∃ m : ℤ, log w = 2 * Real.pi * I * (z / ω₁)
        + (-k : ℤ) * (2 * Real.pi * I * τ') + m * (2 * Real.pi * I) := by
      have : exp (log w) = exp (2 * Real.pi * I * (z / ω₁) + (-k : ℤ) * (2 * Real.pi * I * τ')) := by
        rw [exp_log hw0, Complex.exp_add, Complex.exp_int_mul, hwdef, he, hp]
      obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.mp this
      exact ⟨m, hm⟩
    have hcl : c * log w = z + (m : ℂ) * ω₁ + ((-k * σ : ℤ) : ℂ) * ω₂ := by
      rw [hm, hc, hτ', hω₂']; push_cast; field_simp; ring
    have hred : red ω₁ ω₂ (c * log w) = z := by
      rw [hcl, red_add hω him, red_of_mem hω him hzP]
    have hDw : D (c * log w) ≠ 0 := by
      rw [← divisor_red hf, hred]; exact hzD
    have hwhi' : ‖w‖ < ‖p‖ * ρ := by
      refine lt_of_le_of_ne hwhi fun heq => hDw ?_
      obtain ⟨han, hne⟩ := hbd w (Or.inr heq)
      have hord0 : meromorphicOrderAt g w = 0 := by
        rw [han.meromorphicOrderAt_eq, analyticOrderAt_eq_zero.mpr (Or.inr hne)]; rfl
      rw [(hmg w hw0).2] at hord0
      rw [hD, MeromorphicOn.divisor_apply hf.meromorphic (Set.mem_univ _), hord0]; rfl
    refine ⟨w, ?_, hred⟩
    have : w ∈ (S' : Set ℂ) := by
      rw [hS']
      exact ⟨⟨hwlo, hwhi'⟩, by rw [hDg w hwlo hwhi', hred]; exact hzD⟩
    exact this
  · -- summands agree
    intro w hw
    have hw' : w ∈ (S' : Set ℂ) := hw
    rw [hS'] at hw'
    exact hDg w hw'.1.1 hw'.1.2

end LiouvilleThird

namespace EllipticDivisorDegree

/-- **Liouville's third theorem: the degree of an elliptic divisor is zero.**
For `f` meromorphic on `ℂ`, periodic under `ℝ`-independent `ω₁, ω₂`, and `S` the
finite set of points of the half-open fundamental parallelogram where the divisor
is nonzero, `Σ_{z∈S} ord_z f = 0`. Proved sorry-free; see
`LiouvilleThird.divisor_sum_eq_zero`. (The earlier statement carried
a nonconstancy hypothesis; it is not needed.) -/
-- Ref: [ahlfors1979] Ahlfors, Complex Analysis, 3rd ed., Ch. 7 §2 (Liouville's
--   third theorem on elliptic functions).
theorem elliptic_divisor_degree_zero {f : ℂ → ℂ} {ω₁ ω₂ : ℂ}
    (hf : IsElliptic f ω₁ ω₂)
    (hindep : LinearIndependent ℝ ![ω₁, ω₂])
    (S : Finset ℂ)
    (hS : (S : Set ℂ) =
      {z | z ∈ fundamentalParallelogram ω₁ ω₂ ∧
        (MeromorphicOn.divisor f Set.univ) z ≠ 0}) :
    ∑ z ∈ S, (MeromorphicOn.divisor f Set.univ) z = 0 :=
  LiouvilleThird.divisor_sum_eq_zero hf hindep S hS

end EllipticDivisorDegree
