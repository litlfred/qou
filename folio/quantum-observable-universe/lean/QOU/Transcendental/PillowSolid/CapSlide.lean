import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import QOU.Transcendental.SimplexGluing.HalfTwists
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# The half turn of two corners can be deformed to any path in the upper half disc

In the round chart of the cap of the pillowcase, two corners make a half turn: at the time `t` they are at `± rotate t (1/2, 0)`. Let `v` be a path from `(1/2, 0)`
to `(-1/2, 0)` in the open disc, on or above the first axis and not through the centre.

* `exists_cap_slide`: there is an isotopy `Θ` of the pillowcase that is the identity at the times `0` and `1`, does not move the other half of the
  pillowcase, and takes `± rotate t (1/2, 0)` to `± v t` at the time `t`.

**Why.** The quotient of the two paths has a continuous logarithm `ℓ`. On the disc the map is `z ↦ z exp (χ(|z|) ℓ t)`, where `χ` is `1` up to the radius `1/2`
and `- log₂` after it. It is increasing on each radius because `|v| < 1`.

Archimedean step: T3 `exists_cap_slide`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.SimplexGluing

/-- **The half turn can be deformed to any path in the upper half disc.** -/
theorem exists_cap_slide {v : ℝ → ℝ × ℝ} (cv : ContinuousOn v (Icc 0 1)) (v0 : v 0 = (1 / 2, 0)) (v1 : v 1 = (-1 / 2, 0))
    (up : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ (v t).2) (ne : ∀ t ∈ Icc (0 : ℝ) 1, v t ≠ 0) (lt : ∀ t ∈ Icc (0 : ℝ) 1, (v t).1 ^ 2 + (v t).2 ^ 2 < 1) :
    ∃ Θ : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ, Continuous (fun p : ℝ × Pillowcase ℝ => Θ p.1 p.2) ∧
      Continuous (fun p : ℝ × Pillowcase ℝ => (Θ p.1).symm p.2) ∧ (∀ t, t ≤ 0 ∨ 1 ≤ t → Θ t = Equiv.refl _) ∧
      (∀ t z, 0 ≤ capLevel z → Θ t z = z) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ z, capLevel z ≤ 0 →
        (capChart z = rotate t (1 / 2, 0) → capLevel (Θ t z) ≤ 0 ∧ capChart (Θ t z) = v t) ∧
        (capChart z = -rotate t (1 / 2, 0) → capLevel (Θ t z) ≤ 0 ∧ capChart (Θ t z) = -v t) := by
  obtain ⟨cl, cc, hdisc, inv, cinv, hinv, hinv'⟩ := exists_cap_chart
  haveI := pillow_topology.2.2.1
  -- complex coordinates
  let C : ℝ × ℝ → ℂ := fun p => ⟨p.1, p.2⟩
  let P : ℂ → ℝ × ℝ := fun z => (z.re, z.im)
  have cC : Continuous C := Complex.equivRealProdCLM.symm.continuous
  have cP : Continuous P := Complex.continuous_re.prodMk Complex.continuous_im
  have PC : ∀ p, P (C p) = p := fun p => rfl
  have CP : ∀ z, C (P z) = z := fun z => rfl
  have nC : ∀ z : ℂ, ‖z‖ ^ 2 = (P z).1 ^ 2 + (P z).2 ^ 2 := fun z => by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; change _ = z.re ^ 2 + z.im ^ 2; ring
  have disc : ∀ z : ℂ, ‖z‖ ≤ 1 ↔ (P z).1 ^ 2 + (P z).2 ^ 2 ≤ 1 := fun z => by
    rw [← nC, sq_le_one_iff₀ (norm_nonneg z)]
  have nd : ∀ z, capLevel z ≤ 0 → ‖C (capChart z)‖ ≤ 1 := fun z hz => (disc _).2 (hdisc z hz)
  -- the round path
  let u : ℝ → ℂ := fun t => C (rotate t (1 / 2, 0))
  have hu : ∀ t, u t = ⟨1 / 2 * cos (π * t), 1 / 2 * sin (π * t)⟩ := fun t => by
    change (⟨1 / 2 * cos (π * t) - 0 * sin (π * t), 1 / 2 * sin (π * t) + 0 * cos (π * t)⟩ : ℂ) = _
    rw [zero_mul, zero_mul, sub_zero, add_zero]
  have cu : Continuous u := by
    refine cC.comp ?_
    unfold rotate; fun_prop
  have nu : ∀ t, ‖u t‖ = 1 / 2 := fun t => by
    have : ‖u t‖ ^ 2 = (1 / 2) ^ 2 := by
      rw [nC, hu]; change (1 / 2 * cos (π * t)) ^ 2 + (1 / 2 * sin (π * t)) ^ 2 = _
      linear_combination 1 / 4 * sin_sq_add_cos_sq (π * t)
    exact (pow_left_inj₀ (norm_nonneg _) (by norm_num) two_ne_zero).1 this
  have u0 : ∀ t, u t ≠ 0 := fun t h => by have := nu t; rw [h, norm_zero] at this; norm_num at this
  -- the logarithm of the quotient
  have slit : ∀ t ∈ Icc (0 : ℝ) 1, C (v t) / u t ∈ Complex.slitPlane := by
    intro t ht
    rw [Complex.mem_slitPlane_iff_not_le_zero]
    intro h
    obtain ⟨h1, h2⟩ := Complex.le_def.1 h
    let r : ℝ := (C (v t) / u t).re
    have hr : C (v t) = r * u t := by
      rw [← div_eq_iff (u0 t)]
      exact Complex.ext (by simp [r]) (by simpa using h2)
    have r0 : r ≤ 0 := h1
    have hv : v t = (r * (1 / 2 * cos (π * t)), r * (1 / 2 * sin (π * t))) := by
      rw [← PC (v t), hr, hu]
      exact Prod.ext (by simp [P]) (by simp [P])
    rcases ht.1.eq_or_lt with rfl | h0
    · rw [v0, mul_zero, cos_zero] at hv
      have := congrArg Prod.fst hv
      dsimp only at this; linarith
    rcases ht.2.eq_or_lt with rfl | h1
    · rw [v1, mul_one, cos_pi] at hv
      have := congrArg Prod.fst hv
      dsimp only at this; linarith
    · have hs : 0 < sin (π * t) := sin_pos_of_pos_of_lt_pi (mul_pos pi_pos h0) (by nlinarith [pi_pos])
      have := up t ht
      rw [hv] at this
      dsimp only at this
      have : r = 0 := by nlinarith
      exact ne t ht (by rw [hv, this, zero_mul, zero_mul]; rfl)
  let ℓ : ℝ → ℂ := fun t => Complex.log (C (v t) / u t)
  have cℓ : ContinuousOn ℓ (Icc 0 1) := ((cC.comp_continuousOn cv).div cu.continuousOn fun t _ => u0 t).clog slit
  have eℓ : ∀ t ∈ Icc (0 : ℝ) 1, u t * Complex.exp (ℓ t) = C (v t) := fun t ht => by
    rw [Complex.exp_log (Complex.slitPlane_ne_zero (slit t ht)), mul_div_cancel₀ _ (u0 t)]
  have ℓ0 : ℓ 0 = 0 := by
    have : C (v 0) = u 0 := by rw [v0, hu, mul_zero, cos_zero, sin_zero, mul_one, mul_zero]
    change Complex.log _ = 0
    rw [this, div_self (u0 0), Complex.log_one]
  have ℓ1 : ℓ 1 = 0 := by
    have : C (v 1) = u 1 := by
      rw [v1, hu, mul_one, cos_pi, sin_pi, mul_zero]
      exact Complex.ext (by change (-1 / 2 : ℝ) = 1 / 2 * -1; norm_num) rfl
    change Complex.log _ = 0
    rw [this, div_self (u0 1), Complex.log_one]
  have ℓ2 : ∀ t ∈ Icc (0 : ℝ) 1, (ℓ t).re < log 2 := fun t ht => by
    have h1 : ‖C (v t)‖ < 1 := by
      have := lt t ht
      rw [← PC (v t), ← nC] at this
      exact (sq_lt_one_iff₀ (norm_nonneg _)).1 this
    have h2 : ‖C (v t)‖ = 1 / 2 * rexp (ℓ t).re := by rw [← eℓ t ht, norm_mul, nu, Complex.norm_exp]
    rw [lt_log_iff_exp_lt two_pos]
    linarith
  -- the cut-off function
  let χ : ℝ → ℝ := fun r => -(log (max r (1 / 2)) / log 2)
  have l2 : 0 < log 2 := log_pos one_lt_two
  have cχ : Continuous χ := ((continuous_id.max continuous_const).log fun r => (lt_max_of_lt_right (by norm_num)).ne').div_const _ |>.neg
  have χh : ∀ r ≤ 1 / 2, χ r = 1 := fun r hr => by
    change -(log (max r (1 / 2)) / log 2) = 1
    rw [max_eq_right hr, one_div, log_inv, neg_div, neg_neg, div_self l2.ne']
  have χ1 : χ 1 = 0 := by
    change -(log (max 1 (1 / 2)) / log 2) = 0
    rw [max_eq_left (by norm_num), log_one, zero_div, neg_zero]
  let g : ℝ → ℝ → ℝ := fun m r => r * rexp (χ r * m)
  have cg : ∀ m, Continuous (g m) := fun m => continuous_id.mul (continuous_exp.comp (cχ.mul continuous_const))
  have mg : ∀ m < log 2, ∀ r s : ℝ, 0 ≤ r → r < s → g m r < g m s := by
    intro m hm r s hr hrs
    have hs := hr.trans_lt hrs
    rcases hr.eq_or_lt with rfl | hr
    · change 0 * _ < _; rw [zero_mul]; exact mul_pos hs (exp_pos _)
    have e : ∀ {r : ℝ}, 0 < r → g m r = rexp (log r + χ r * m) := fun h => by rw [exp_add, exp_log h]
    rw [e hr, e hs, exp_lt_exp]
    have d0 : log r < log s := log_lt_log hr hrs
    have hh : (0 : ℝ) < 1 / 2 := by norm_num
    have d1 : log (max r (1 / 2)) ≤ log (max s (1 / 2)) := log_le_log (lt_max_of_lt_right hh) (max_le_max_right _ hrs.le)
    have d2 : log (max s (1 / 2)) - log (max r (1 / 2)) ≤ log s - log r := by
      rcases le_total s (1 / 2) with h | h
      · rw [max_eq_right h, max_eq_right (hrs.le.trans h)]; linarith
      · rw [max_eq_left h]
        have := log_le_log hr (le_max_left r (1 / 2)); linarith
    let q : ℝ := (log (max s (1 / 2)) - log (max r (1 / 2))) / log 2
    have hq : χ r - χ s = q := by simp only [χ, q]; ring
    have q0 : 0 ≤ q := div_nonneg (sub_nonneg.2 d1) l2.le
    have q1 : q * log 2 ≤ log s - log r := by rw [div_mul_cancel₀ _ l2.ne']; exact d2
    have : q * m < log s - log r ∨ q * m ≤ 0 := by
      rcases q0.eq_or_lt with h | h
      · right; rw [← h, zero_mul]
      · left; exact (mul_lt_mul_of_pos_left hm h).trans_le q1
    have e2 : χ r * m - χ s * m = q * m := by rw [← sub_mul, hq]
    rcases this with h | h <;> linarith
  have g1 : ∀ m, g m 1 = 1 := fun m => by change 1 * rexp (χ 1 * m) = 1; rw [χ1, zero_mul, exp_zero, mul_one]
  have g0 : ∀ m, g m 0 = 0 := fun m => zero_mul _
  -- the map of the disc
  let S : ℂ → ℂ → ℂ := fun l z => z * Complex.exp (χ ‖z‖ * l)
  have cS : Continuous fun p : ℂ × ℂ => S p.1 p.2 := by
    refine continuous_snd.mul (Complex.continuous_exp.comp ((Complex.continuous_ofReal.comp (cχ.comp ?_)).mul continuous_fst))
    exact continuous_norm.comp continuous_snd
  have nS : ∀ l z, ‖S l z‖ = g l.re ‖z‖ := fun l z => by
    change ‖z * _‖ = _
    rw [norm_mul, Complex.norm_exp, Complex.re_ofReal_mul]
  have S0 : ∀ z, S 0 z = z := fun z => by change z * Complex.exp (_ * 0) = z; rw [mul_zero, Complex.exp_zero, mul_one]
  have Sb : ∀ l z, ‖z‖ = 1 → S l z = z := fun l z h => by
    change z * Complex.exp (χ ‖z‖ * l) = z
    rw [h, χ1, Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one]
  have Sh : ∀ l z, ‖z‖ = 1 / 2 → S l z = z * Complex.exp l := fun l z h => by
    change z * Complex.exp (χ ‖z‖ * l) = _
    rw [h, χh _ le_rfl, Complex.ofReal_one, one_mul]
  have Sd : ∀ l, l.re < log 2 → ∀ z, ‖z‖ ≤ 1 → ‖S l z‖ ≤ 1 := fun l hl z hz => by
    rw [nS]
    rcases hz.eq_or_lt with h | h
    · rw [h, g1]
    · exact (g1 l.re ▸ mg _ hl _ _ (norm_nonneg z) h).le
  have Si : ∀ l, l.re < log 2 → ∀ z z', S l z = S l z' → z = z' := fun l hl z z' h => by
    have hn : ‖z‖ = ‖z'‖ := by
      have := congrArg norm h
      rw [nS, nS] at this
      rcases lt_trichotomy ‖z‖ ‖z'‖ with h | h | h
      · exact absurd this (mg _ hl _ _ (norm_nonneg _) h).ne
      · exact h
      · exact absurd this (mg _ hl _ _ (norm_nonneg _) h).ne'
    change z * Complex.exp (χ ‖z‖ * l) = z' * Complex.exp (χ ‖z'‖ * l) at h
    rw [hn] at h
    exact mul_right_cancel₀ (Complex.exp_ne_zero _) h
  have Ss : ∀ l, ∀ y, ‖y‖ ≤ 1 → ∃ z, ‖z‖ ≤ 1 ∧ S l z = y := fun l y hy => by
    obtain ⟨r, hr, e⟩ := intermediate_value_Icc zero_le_one (cg l.re).continuousOn
      (show ‖y‖ ∈ Icc (g l.re 0) (g l.re 1) by rw [g0, g1]; exact ⟨norm_nonneg y, hy⟩)
    have : ‖y * Complex.exp (-(χ r * l))‖ = r := by
      rw [norm_mul, Complex.norm_exp, Complex.neg_re, Complex.re_ofReal_mul, ← e]
      change r * rexp _ * _ = r
      rw [mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one]
    refine ⟨y * Complex.exp (-(χ r * l)), this.trans_le hr.2, ?_⟩
    change y * _ * Complex.exp (χ ‖_‖ * l) = y
    rw [this, mul_assoc, ← Complex.exp_add, neg_add_cancel, Complex.exp_zero, mul_one]
  -- the map of the pillowcase
  let H : ℝ → Pillowcase ℝ → Pillowcase ℝ := fun t z => if capLevel z ≤ 0 then inv (P (S (ℓ t) (C (capChart z)))) else z
  have Hc : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z, capLevel z ≤ 0 → capLevel (H t z) ≤ 0 ∧ C (capChart (H t z)) = S (ℓ t) (C (capChart z)) := by
    intro t ht z hz
    have := hinv (P (S (ℓ t) (C (capChart z)))) ((disc _).1 (Sd _ (ℓ2 t ht) _ (nd z hz)))
    change capLevel (if _ then _ else _) ≤ 0 ∧ C (capChart (if _ then _ else _)) = _
    rw [if_pos hz]
    exact ⟨this.1, by rw [this.2, CP]⟩
  have He : ∀ t z, ¬capLevel z ≤ 0 → H t z = z := fun t z hz => if_neg hz
  -- the boundary of the cap
  have bd : ∀ z, capLevel z = 0 → ‖C (capChart z)‖ = 1 := by
    rintro ⟨x⟩ (hx : cos (π * x.2) = 0)
    have : ‖C (capChart (Pillowcase.mk x))‖ ^ 2 = 1 ^ 2 := by
      rw [nC]
      change (cos (π * x.1) * (1 + cos (π * x.2) / 2)) ^ 2 + (sin (π * x.1) * sin (π * x.2)) ^ 2 = 1 ^ 2
      have h1 := sin_sq_add_cos_sq (π * x.1)
      have h2 := sin_sq_add_cos_sq (π * x.2)
      rw [hx] at h2 ⊢
      linear_combination h1 + sin (π * x.1) ^ 2 * h2
    exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 this
  have Hb : ∀ t z, capLevel z = 0 → H t z = z := fun t z hz => by
    change (if _ then _ else _) = z
    rw [if_pos hz.le, Sb _ _ (bd z hz), PC, hinv' z hz.le]
  have H0 : ∀ t, ℓ t = 0 → ∀ z, H t z = z := fun t ht z => by
    by_cases hz : capLevel z ≤ 0
    · change (if _ then _ else _) = z
      rw [if_pos hz, ht, S0, PC, hinv' z hz]
    · exact He t z hz
  have Hi : ∀ t ∈ Icc (0 : ℝ) 1, Function.Injective (H t) := by
    intro t ht z z' h
    by_cases hz : capLevel z ≤ 0 <;> by_cases hz' : capLevel z' ≤ 0
    · have h1 := (Hc t ht z hz).2
      rw [h, (Hc t ht z' hz').2] at h1
      have h2 := congrArg P (Si _ (ℓ2 t ht) _ _ h1)
      rw [PC, PC] at h2
      rw [← hinv' z hz, ← hinv' z' hz', h2]
    · rw [He t z' hz'] at h
      exact absurd (h ▸ (Hc t ht z hz).1) hz'
    · rw [He t z hz] at h
      exact absurd (h ▸ (Hc t ht z' hz').1) hz
    · rwa [He t z hz, He t z' hz'] at h
  have Hs : ∀ t ∈ Icc (0 : ℝ) 1, Function.Surjective (H t) := by
    intro t ht y
    by_cases hy : capLevel y ≤ 0
    · obtain ⟨z, hz, e⟩ := Ss (ℓ t) _ (nd y hy)
      obtain ⟨h1, h2⟩ := hinv (P z) ((disc _).1 hz)
      refine ⟨inv (P z), ?_⟩
      change (if _ then _ else _) = y
      rw [if_pos h1, h2, CP, e, PC, hinv' y hy]
    · exact ⟨y, He t y hy⟩
  let I := Icc (0 : ℝ) 1
  let K : I × Pillowcase ℝ → I × Pillowcase ℝ := fun p => (p.1, H p.1 p.2)
  have cK : Continuous K := by
    have cl' : Continuous fun p : I × Pillowcase ℝ => capLevel p.2 := cl.comp continuous_snd
    refine continuous_fst.prodMk (continuous_if_le cl' continuous_const ?_ continuous_snd.continuousOn fun p hp => ?_)
    · have c1 : Continuous fun p : I × Pillowcase ℝ => P (S (ℓ p.1) (C (capChart p.2))) :=
        cP.comp (cS.comp (((continuousOn_iff_continuous_restrict.1 cℓ).comp continuous_fst).prodMk (cC.comp (cc.comp continuous_snd))))
      exact cinv.comp c1.continuousOn fun p hp => (disc _).1 (Sd _ (ℓ2 _ p.1.2) _ (nd _ hp))
    · have := Hb p.1 p.2 hp
      change (if _ then _ else _) = _ at this
      rwa [if_pos hp.le] at this
  have bK : Function.Bijective K := by
    constructor
    · rintro ⟨t, z⟩ ⟨t', z'⟩ h
      obtain ⟨h1, h2⟩ := Prod.mk.inj h
      obtain rfl : t = t' := h1
      exact Prod.ext rfl (Hi t t.2 h2 : z = z')
    · rintro ⟨t, y⟩
      obtain ⟨z, hz⟩ := Hs t t.2 y
      exact ⟨(t, z), Prod.ext rfl hz⟩
  haveI : CompactSpace I := isCompact_iff_compactSpace.1 isCompact_Icc
  let E : I × Pillowcase ℝ ≃ₜ I × Pillowcase ℝ := (cK.isClosedEmbedding bK.1).isEmbedding.toHomeomorphOfSurjective bK.2
  have E1 : ∀ p, (E.symm p).1 = p.1 := fun p => by
    have := congrArg Prod.fst (E.apply_symm_apply p); exact this
  let pr : ℝ → I := projIcc 0 1 zero_le_one
  have cpr : Continuous pr := continuous_projIcc
  let Θ : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ := fun t => Equiv.ofBijective (H (pr t)) ⟨Hi _ (pr t).2, Hs _ (pr t).2⟩
  have Θs : ∀ t z, (Θ t).symm z = (E.symm (pr t, z)).2 := fun t z => by
    rw [Equiv.symm_apply_eq]
    have h := E.apply_symm_apply (pr t, z)
    have h1 := E1 (pr t, z)
    have h2 : H (E.symm (pr t, z)).1 (E.symm (pr t, z)).2 = z := congrArg Prod.snd h
    rw [h1] at h2
    exact h2.symm
  refine ⟨Θ, ?_, ?_, fun t ht => Equiv.ext fun z => ?_, fun t z hz => ?_, fun t ht z hz => ?_⟩
  · exact continuous_snd.comp (cK.comp ((cpr.comp continuous_fst).prodMk continuous_snd))
  · have : (fun p : ℝ × Pillowcase ℝ => (Θ p.1).symm p.2) = fun p => (E.symm (pr p.1, p.2)).2 := funext fun p => Θs _ _
    rw [this]
    exact continuous_snd.comp (E.symm.continuous.comp ((cpr.comp continuous_fst).prodMk continuous_snd))
  · refine H0 _ ?_ z
    rcases ht with ht | ht
    · change ℓ (projIcc 0 1 zero_le_one t) = 0
      rw [projIcc_of_le_left _ ht]; exact ℓ0
    · change ℓ (projIcc 0 1 zero_le_one t) = 0
      rw [projIcc_of_right_le _ ht]; exact ℓ1
  · change H (pr t) z = z
    rcases hz.eq_or_lt with h | h
    · exact Hb _ z h.symm
    · exact He _ z (not_le.2 h)
  · have e : ((pr t : I) : ℝ) = t := by change ((projIcc 0 1 zero_le_one t : I) : ℝ) = t; rw [projIcc_of_mem _ ht]
    obtain ⟨h1, h2⟩ := Hc t ht z hz
    have hΘ : Θ t z = H t z := by change H (pr t) z = _; rw [e]
    rw [hΘ]
    constructor
    · intro h
      refine ⟨h1, ?_⟩
      have : C (capChart (H t z)) = C (v t) := by
        rw [h2, h, Sh _ _ (nu t)]; exact eℓ t ht
      exact congrArg P this
    · intro h
      refine ⟨h1, ?_⟩
      have h3 : C (-rotate t (1 / 2, 0)) = -u t := rfl
      have : C (capChart (H t z)) = C (-v t) := by
        rw [h2, h, h3, Sh _ _ (by rw [norm_neg, nu]), neg_mul, eℓ t ht]; rfl
      exact congrArg P this

end QOU.Core.SimplexGluing
