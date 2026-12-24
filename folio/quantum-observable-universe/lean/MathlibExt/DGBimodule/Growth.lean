import MathlibExt.DGBimodule.Macaulay
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.RingTheory.Finiteness.Bilinear
import Mathlib.RingTheory.Finiteness.Subalgebra

/-!
# Growth rates and Gelfand–Kirillov dimension

* `rate f`: `limsup log (f n) / log n`.
* `GKdim_le_rate`, `rate_le_GKdim`: comparison with the dimension of the steps of a filtration.
* `rate_add_one`: the rate of a sum of `n` increasing terms is one more than the rate of the terms.
-/

set_option autoImplicit false

open Filter

noncomputable section

namespace MathlibExt.DGBimodule

universe u

/-- `limsup log (f n) / log n`. -/
def rate (f : ℕ → ℕ) : EReal := limsup (fun n : ℕ => ((Real.log (f n) / Real.log n : ℝ) : EReal)) atTop

theorem rate_le {f : ℕ → ℕ} {r C : ℝ} (h : ∀ᶠ n : ℕ in atTop, Real.log (f n) ≤ r * Real.log n + C) : rate f ≤ r := by
  refine EReal.le_of_forall_lt_iff_le.1 fun z hz => ?_
  have hz : r < z := EReal.coe_lt_coe_iff.1 hz
  refine limsup_le_of_le (by isBoundedDefault) ?_
  have h1 : Tendsto (fun n : ℕ => (z - r) * Real.log n) atTop atTop :=
    (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).const_mul_atTop (sub_pos.2 hz)
  filter_upwards [h, h1.eventually_ge_atTop C, eventually_ge_atTop 2] with n h2 h3 h4
  have hl : 0 < Real.log n := Real.log_pos (by exact_mod_cast h4)
  rw [EReal.coe_le_coe_iff, div_le_iff₀ hl]
  linarith

theorem eventually_of_rate_lt {f : ℕ → ℕ} {r : ℝ} (h : rate f < r) :
    ∀ᶠ n : ℕ in atTop, Real.log (f n) ≤ r * Real.log n := by
  filter_upwards [eventually_lt_of_limsup_lt h, eventually_ge_atTop 2] with n h2 h4
  have hl : 0 < Real.log n := Real.log_pos (by exact_mod_cast h4)
  exact ((div_lt_iff₀ hl).1 (EReal.coe_lt_coe_iff.1 h2)).le

theorem rate_nonneg (f : ℕ → ℕ) : 0 ≤ rate f := by
  refine le_limsup_of_frequently_le (Eventually.frequently ?_) (by isBoundedDefault)
  filter_upwards with n
  exact EReal.coe_nonneg.2 (div_nonneg (Real.log_natCast_nonneg _) (Real.log_natCast_nonneg _))

/-- The rate does not change under an affine change of the variable. -/
theorem rate_le_rate {f h : ℕ → ℕ} (hm : Monotone h) {a b : ℕ} (hf : ∀ n, f n ≤ h (a * n + b)) : rate f ≤ rate h := by
  refine EReal.le_of_forall_lt_iff_le.1 fun z hz => ?_
  have hz0 : 0 < z := by exact_mod_cast (rate_nonneg h).trans_lt hz
  have h1 : Tendsto (fun n : ℕ => (a + 1) * n + b) atTop atTop :=
    tendsto_atTop_mono (fun n => by simp only [id]; nlinarith [Nat.zero_le (a * n)]) tendsto_id
  refine rate_le (C := z * Real.log (a + 1 + b)) ?_
  filter_upwards [h1.eventually (eventually_of_rate_lt hz), eventually_ge_atTop 1] with n h2 h3
  have h4 : Real.log (f n) ≤ Real.log (h ((a + 1) * n + b)) := by
    obtain h0 | h0 := Nat.eq_zero_or_pos (f n)
    · rw [h0]; simpa using Real.log_natCast_nonneg _
    · exact Real.log_le_log (by exact_mod_cast h0) (by exact_mod_cast (hf n).trans (hm (by nlinarith)))
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast h3
  have h5 : Real.log (((a + 1) * n + b : ℕ) : ℝ) ≤ Real.log n + Real.log (a + 1 + b) := by
    rw [← Real.log_mul (by positivity) (by positivity)]
    refine Real.log_le_log (by positivity) ?_
    push_cast
    have : (b : ℝ) ≤ b * n := le_mul_of_one_le_right (by positivity) hn
    linarith
  calc _ ≤ _ := h4
    _ ≤ _ := h2
    _ ≤ z * (Real.log n + Real.log (a + 1 + b)) := mul_le_mul_of_nonneg_left h5 hz0.le
    _ = _ := by ring

/-- Upper bound for a sum of terms. -/
theorem rate_sum_le {f g : ℕ → ℕ} (h : ∀ n, f n ≤ (n + 1) * g n) : rate f ≤ rate g + 1 := by
  refine EReal.le_of_forall_lt_iff_le.1 fun z hz => ?_
  have hz' : rate g < ((z - 1 : ℝ) : EReal) := by
    have : ((z - 1 : ℝ) : EReal) = (z : EReal) - 1 := by push_cast; rfl
    rw [this]
    exact (EReal.lt_sub_iff_add_lt (Or.inl (EReal.coe_ne_bot 1)) (Or.inl (EReal.coe_ne_top 1))).2 hz
  refine rate_le (C := Real.log 2) ?_
  filter_upwards [eventually_of_rate_lt hz', eventually_ge_atTop 1] with n h2 h3
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast h3
  obtain h0 | h0 := Nat.eq_zero_or_pos (f n)
  · have hz0 : 0 < z - 1 := by exact_mod_cast (rate_nonneg g).trans_lt hz'
    rw [h0, Nat.cast_zero, Real.log_zero]
    have := Real.log_nonneg hn; have := Real.log_nonneg (show (1 : ℝ) ≤ 2 by norm_num)
    have : 0 ≤ z * Real.log n := mul_nonneg (by linarith) (by assumption)
    linarith
  · have hg : 0 < g n := Nat.pos_of_ne_zero fun e => by have := h n; rw [e, mul_zero] at this; omega
    have h4 : Real.log (f n) ≤ Real.log ((n + 1) * g n) := Real.log_le_log (by exact_mod_cast h0) (by exact_mod_cast h n)
    have hg' : (0 : ℝ) < g n := by exact_mod_cast hg
    rw [Real.log_mul (by positivity) hg'.ne'] at h4
    have h5 : Real.log ((n : ℝ) + 1) ≤ Real.log n + Real.log 2 := by
      rw [← Real.log_mul (by positivity) (by norm_num)]
      exact Real.log_le_log (by positivity) (by linarith)
    linarith

/-- Lower bound for a sum of terms. -/
theorem rate_le_sub {f g : ℕ → ℕ} (h : ∀ n, n * g n ≤ f (2 * n)) (h0 : ∀ᶠ n in atTop, g n ≠ 0) {r : ℝ} (hr : rate f ≤ r) :
    rate g ≤ ((r - 1 : ℝ) : EReal) := by
  refine EReal.le_of_forall_lt_iff_le.1 fun z hz => ?_
  have hz : r - 1 < z := EReal.coe_lt_coe_iff.1 hz
  have hz' : rate f < ((z + 1 : ℝ) : EReal) := hr.trans_lt (EReal.coe_lt_coe_iff.2 (by linarith))
  have h1 : Tendsto (fun n : ℕ => 2 * n) atTop atTop := tendsto_atTop_mono (fun n => by simp only [id]; omega) tendsto_id
  refine rate_le (C := (z + 1) * Real.log 2) ?_
  filter_upwards [h1.eventually (eventually_of_rate_lt hz'), eventually_ge_atTop 1, h0] with n h2 h3 h4
  have hn : (0 : ℝ) < n := by exact_mod_cast h3
  have hg : (0 : ℝ) < g n := by exact_mod_cast Nat.pos_of_ne_zero h4
  have h5 : Real.log (n * g n) ≤ Real.log (f (2 * n)) := Real.log_le_log (by positivity) (by exact_mod_cast h n)
  rw [Real.log_mul hn.ne' hg.ne'] at h5
  push_cast at h2
  rw [Real.log_mul (by norm_num) hn.ne'] at h2
  linarith

variable {k S M : Type u} [Field k] [Ring S] [Algebra k S] [AddCommGroup M] [Module k M] [Module S M] [IsScalarTower k S M]

/-- `V^n W`. -/
abbrev span₂ (V : Submodule k S) (W : Submodule k M) : Submodule k M :=
  Submodule.map₂ (Algebra.lsmul k k M).toLinearMap V W

theorem GKdim_le_rate {F : ℕ → Submodule k M} (hF : Monotone F) (hf : ∀ n, Module.Finite k (F n))
    (h : ∀ (V : Submodule k S) (W : Submodule k M), Module.Finite k V → Module.Finite k W →
      ∃ a b : ℕ, ∀ n, span₂ (V ^ n) W ≤ F (a * n + b)) : GKdim k S M ≤ rate fun n => Module.finrank k (F n) := by
  refine iSup_le fun V => iSup_le fun W => iSup_le fun _ => iSup_le fun hV => iSup_le fun hW => ?_
  obtain ⟨a, b, hab⟩ := h V W hV hW
  exact rate_le_rate (f := fun n => growth V W n) (fun m n hmn => Submodule.finrank_mono (hF hmn))
    fun n => Submodule.finrank_mono (hab n)

theorem rate_le_GKdim {F : ℕ → Submodule k M} {V : Submodule k S} {W : Submodule k M} (h1 : 1 ∈ V) (hV : Module.Finite k V)
    (hW : Module.Finite k W) (h : ∀ n, F n ≤ span₂ (V ^ (n + 1)) W) :
    (rate fun n => Module.finrank k (F n)) ≤ GKdim k S M := by
  have hfin : ∀ n, Module.Finite k (span₂ (V ^ n) W) := fun n => by
    have hVn : (V ^ n).FG := (Module.Finite.iff_fg.1 hV).pow n
    exact Module.Finite.iff_fg.2 (hVn.map₂ _ (Module.Finite.iff_fg.1 hW))
  have hmono : Monotone fun n => growth V W n := monotone_nat_of_le_succ fun n => by
    haveI := hfin (n + 1)
    exact Submodule.finrank_mono (Submodule.map₂_le_map₂_left (by
      rw [pow_succ]
      exact le_mul_of_one_le_right' (Submodule.one_le.2 h1)))
  refine le_trans (rate_le_rate (h := fun n => growth V W n) hmono (a := 1) (b := 1) fun n => ?_) ?_
  · haveI := hfin (n + 1)
    rw [one_mul]
    exact Submodule.finrank_mono (h n)
  · exact le_iSup_of_le V (le_iSup_of_le W (le_iSup_of_le h1 (le_iSup_of_le hV (le_iSup_of_le hW le_rfl))))

end MathlibExt.DGBimodule
