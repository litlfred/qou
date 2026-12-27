import QOU.Transcendental.MathlibExt.QAlien.Joint
import QOU.Transcendental.MathlibExt.QDiffSummation.DifferentiableOnLaurent


/-!
# Laurent series with coefficients that depend on a parameter

Archimedean step: T1 joint_tsum
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `‖aₙ(c)‖ rⁿ` is bounded on `D × ℤ` for every `r > 0`, and each `aₙ` is holomorphic, then
`∑ aₙ(c) zⁿ` is holomorphic in `c ∈ D` and in `z ≠ 0`. -/
theorem joint_tsum {D : Set ℂ} (hD : IsOpen D) {a : ℂ → ℤ → E}
    (hd : ∀ n, DifferentiableOn ℂ (fun c => a c n) D)
    (ha : ∀ r : ℝ, 0 < r → ∃ C, ∀ c ∈ D, ∀ n : ℤ, ‖a c n‖ * r ^ n ≤ C) :
    Joint D (fun c z => ∑' n : ℤ, z ^ n • a c n) ∧
      ∀ c ∈ D, ∀ z : ℂ, z ≠ 0 →
        HasSum (fun n : ℤ => z ^ n • a c n) (∑' n : ℤ, z ^ n • a c n) := by
  have hone : ∀ c ∈ D, ∀ r : ℝ, 0 < r → ∃ C, ∀ n : ℤ, ‖a c n‖ * r ^ n ≤ C := fun c hc r hr =>
    let ⟨C, hC⟩ := ha r hr; ⟨C, hC c hc⟩
  have hsum : ∀ c ∈ D, ∀ z : ℂ, z ≠ 0 →
      HasSum (fun n : ℤ => z ^ n • a c n) (∑' n : ℤ, z ^ n • a c n) := fun c hc z hz =>
    let ⟨_, _, hg⟩ := exists_laurent_sum (hone c hc); (hg z hz).summable.hasSum
  let b : ℤ → ℝ := fun n => ⨆ c : D, ‖a c n‖
  have hbdd : ∀ n, BddAbove (range fun c : D => ‖a c n‖) := fun n => by
    obtain ⟨C, hC⟩ := ha 1 one_pos
    refine ⟨C, ?_⟩
    rintro _ ⟨c, rfl⟩
    simpa using hC c c.2 n
  have hb : ∀ c ∈ D, ∀ n, ‖a c n‖ ≤ b n := fun c hc n => le_ciSup (hbdd n) (⟨c, hc⟩ : D)
  have hb0 : ∀ n, 0 ≤ b n := fun n => Real.iSup_nonneg fun _ => norm_nonneg _
  have hs : ∀ r : ℝ, 0 < r → Summable fun n : ℤ => b n * r ^ n := fun r hr => by
    refine summable_of_bounds hb0 (fun r hr => ?_) hr
    obtain ⟨C, hC⟩ := ha r hr
    refine ⟨max C 0, fun n => ?_⟩
    rw [← le_div_iff₀ (zpow_pos hr n)]
    refine Real.iSup_le (fun c => ?_) (div_nonneg (le_max_right _ _) (zpow_pos hr n).le)
    rw [le_div_iff₀ (zpow_pos hr n)]
    exact (hC c c.2 n).trans (le_max_left _ _)
  have hterm : ∀ c ∈ D, ∀ r₁ r₂ : ℝ, 0 < r₁ → ∀ z : ℂ, r₁ < ‖z‖ → ‖z‖ < r₂ → ∀ n : ℤ,
      ‖z ^ n • a c n‖ ≤ b n * r₁ ^ n + b n * r₂ ^ n := by
    intro c hc r₁ r₂ h1 z hz1 hz2 n
    rw [norm_smul, norm_zpow, ← mul_add, mul_comm]
    have hz := h1.trans hz1
    have hmono : ∀ {x y : ℝ} {k : ℤ}, 0 ≤ k → 0 ≤ x → x ≤ y → x ^ k ≤ y ^ k := by
      intro x y k hk hx hxy
      lift k to ℕ using hk
      simpa only [zpow_natCast] using pow_le_pow_left₀ hx hxy k
    refine mul_le_mul (hb c hc n) ?_ (zpow_nonneg hz.le _) (hb0 n)
    rcases le_total 0 n with hn | hn
    · exact (hmono hn hz.le hz2.le).trans
        (le_add_of_nonneg_left (zpow_pos h1 _).le)
    · refine le_trans ?_ (le_add_of_nonneg_right (zpow_pos (hz.trans hz2) _).le)
      obtain ⟨m, rfl⟩ : ∃ m : ℤ, n = -m := ⟨-n, (neg_neg n).symm⟩
      rw [zpow_neg, zpow_neg]
      exact inv_anti₀ (zpow_pos h1 _) (hmono (by omega) h1.le hz1.le)
  refine ⟨⟨?_, fun z hz => ?_, fun c hc => ?_⟩, hsum⟩
  · rintro ⟨c, z⟩ ⟨hc, hz⟩
    have hz' : 0 < ‖z‖ := norm_pos_iff.2 hz
    let s : Set (ℂ × ℂ) := D ×ˢ ({w | ‖z‖ / 2 < ‖w‖} ∩ {w | ‖w‖ < 2 * ‖z‖})
    have hso : IsOpen s := hD.prod ((isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const))
    have hcont : ContinuousOn (Function.uncurry fun c z => ∑' n : ℤ, z ^ n • a c n) s := by
      refine continuousOn_tsum (fun n => ?_)
        ((hs _ (half_pos hz')).add (hs _ (mul_pos two_pos hz'))) fun n p hp =>
          hterm p.1 hp.1 _ _ (half_pos hz') p.2 hp.2.1 hp.2.2 n
      refine ContinuousOn.smul (ContinuousOn.zpow₀ continuousOn_snd _ fun p hp =>
        Or.inl (norm_pos_iff.1 ((half_pos hz').trans hp.2.1))) ?_
      exact (hd n).continuousOn.comp continuousOn_fst fun p hp => hp.1
    have hzs : (c, z) ∈ s := ⟨hc, half_lt_self hz', by change ‖z‖ < 2 * ‖z‖; linarith⟩
    exact (hcont.continuousAt (hso.mem_nhds hzs)).continuousWithinAt
  · have hz' : 0 < ‖z‖ := norm_pos_iff.2 hz
    exact Complex.differentiableOn_tsum_of_summable_norm
      ((hs _ (half_pos hz')).add (hs _ (mul_pos two_pos hz'))) (fun n => (hd n).const_smul _) hD
      fun n c hc => hterm c hc _ _ (half_pos hz') z (half_lt_self hz') (by linarith) n
  · obtain ⟨g, hg, hgs⟩ := exists_laurent_sum (hone c hc)
    exact hg.congr fun z hz => (hgs z hz).tsum_eq

end MathlibExt.QAlien
