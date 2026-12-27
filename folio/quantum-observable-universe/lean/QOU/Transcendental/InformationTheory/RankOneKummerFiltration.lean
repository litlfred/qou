import BraidKnotOctonion.q_gl_kummer_filtration
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.Periodic
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The Kummer filtration on `q`-local systems of rank one

Content block: [`conj:q-gl-kummer-filtration`](../../../../../speculative-open-problems/q-geometric-langlands/q-gl-kummer-filtration.md).

A `q`-local system of rank one is a holomorphic function `f` on `ℂ ∖ {0}` without zeros, read as
the equation `s (q z) = f z * s z`. A gauge transformation `g`, a function of the same kind,
sends `f` to `g (q z) * f z * (g z)⁻¹`. The level-`n` sublocus consists of the systems that are
gauge equivalent to an `n`-th power. This file computes it.

* `exists_hasDegree`: `f z = z ^ k * exp (h z)` with `k` an integer and `h` holomorphic on
  `ℂ ∖ {0}`. The integer `k`, the *degree* of the system, is unique (`HasDegree.unique`).
* `isLevel_iff_dvd`: for `n ≥ 1`, the system `f` is in the level-`n` sublocus exactly when `n`
  divides its degree. The degree is the only obstruction, and `q` plays no role.
* `isLevel_mono_iff`: the level-`n` sublocus is contained in the level-`m` sublocus exactly when
  `m ∣ n`. So the filtration is indexed by divisibility, and not by the order of the integers.
* `nonempty_q_gl_kummer_filtration`: the class `q_gl_kummer_filtration` has an instance on types
  with one point, for every value of `χ(A)`. So the class does not carry the conjecture.

The third part of the conjecture says that a system lifts to level `n` exactly when `n` divides
the Euler number `χ(A)`. In rank one the number that decides this is the degree of the system.
The second part, on the Langlands equivalence, is not addressed.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex Function

/-- A `q`-local system of rank one: a holomorphic function on `ℂ ∖ {0}` without zeros. The value
at `0` is ignored. -/
structure IsSystem (f : ℂ → ℂ) : Prop where
  differentiableOn : DifferentiableOn ℂ f {0}ᶜ
  ne_zero : ∀ z, z ≠ 0 → f z ≠ 0

/-- The system `f` has degree `k`: `f z = z ^ k * exp (h z)` with `h` holomorphic on `ℂ ∖ {0}`. -/
def HasDegree (f : ℂ → ℂ) (k : ℤ) : Prop :=
  ∃ h : ℂ → ℂ, DifferentiableOn ℂ h {0}ᶜ ∧ ∀ z, z ≠ 0 → f z = z ^ k * exp (h z)

/-- The system `f` is gauge equivalent to an `n`-th power. -/
def IsLevel (q : ℂ) (n : ℕ) (f : ℂ → ℂ) : Prop :=
  ∃ b g : ℂ → ℂ, IsSystem b ∧ IsSystem g ∧ ∀ z, z ≠ 0 → g (q * z) * f z * (g z)⁻¹ = b z ^ n

/-! ## Entire functions -/

/-- An entire function has a primitive. -/
theorem exists_primitive {f : ℂ → ℂ} (hf : Differentiable ℂ f) :
    ∃ P : ℂ → ℂ, ∀ w, HasDerivAt P (f w) w := by
  refine ⟨fun w => wedgeIntegral 0 w f, fun w => ?_⟩
  exact hf.differentiableOn.isConservativeOn.hasDerivAt_wedgeIntegral
    (r := ‖w‖ + 1) hf.continuous.continuousOn (by simp)

/-- An entire function without zeros is an exponential. -/
theorem exists_exp_eq {F : ℂ → ℂ} (hF : Differentiable ℂ F) (h0 : ∀ w, F w ≠ 0) :
    ∃ H : ℂ → ℂ, Differentiable ℂ H ∧ ∀ w, exp (H w) = F w := by
  have hd : Differentiable ℂ (deriv F) :=
    (hF.contDiff (n := 2)).differentiable_deriv_two
  obtain ⟨P, hP⟩ := exists_primitive (hd.div hF h0)
  have hG : ∀ w, HasDerivAt (fun w => F w * exp (-P w)) 0 w := fun w => by
    have h1 := (hF w).hasDerivAt.mul ((hP w).neg.cexp)
    refine h1.congr_deriv ?_
    have := h0 w
    simp only [Pi.div_apply]
    field_simp
    ring
  have hc : ∀ w, F w * exp (-P w) = F 0 * exp (-P 0) := fun w =>
    is_const_of_deriv_eq_zero (fun w => (hG w).differentiableAt) (fun w => (hG w).deriv) w 0
  refine ⟨fun w => P w + (-P 0 + log (F 0)), fun w => ((hP w).differentiableAt.add_const _),
    fun w => ?_⟩
  rw [exp_add, exp_add, exp_log (h0 0)]
  have h2 := hc w
  rw [exp_neg] at h2
  have := exp_ne_zero (P w)
  field_simp at h2
  linear_combination -h2

/-- If `exp ∘ D = 1` and `D` is entire, then `D` is constant, with value in `2πi ℤ`. -/
theorem exists_int_of_exp_eq_one {D : ℂ → ℂ} (hD : Differentiable ℂ D)
    (h : ∀ w, exp (D w) = 1) : ∃ k : ℤ, ∀ w, D w = k * (2 * Real.pi * I) := by
  have hder : ∀ w, deriv D w = 0 := fun w => by
    have h1 : HasDerivAt (fun w => exp (D w)) (exp (D w) * deriv D w) w :=
      (hD w).hasDerivAt.cexp
    have h2 : (fun w => exp (D w)) = fun _ => 1 := funext h
    rw [h2] at h1
    have := h1.unique (hasDerivAt_const w (1 : ℂ))
    rwa [h w, one_mul] at this
  obtain ⟨k, hk⟩ := exp_eq_one_iff.mp (h 0)
  exact ⟨k, fun w => (is_const_of_deriv_eq_zero hD hder w 0).trans hk⟩

/-! ## The degree -/

local notation "𝕢" => Periodic.qParam 1

theorem qParam_one (w : ℂ) : 𝕢 w = exp (2 * Real.pi * I * w) := by
  simp [Periodic.qParam]

theorem qParam_add_one (w : ℂ) : 𝕢 (w + 1) = 𝕢 w := by
  rw [qParam_one, qParam_one, mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]

theorem exists_qParam_eq {z : ℂ} (hz : z ≠ 0) : ∃ w, 𝕢 w = z :=
  ⟨_, Periodic.qParam_right_inv one_ne_zero hz⟩

theorem qParam_ne_zero (w : ℂ) : 𝕢 w ≠ 0 := Periodic.qParam_ne_zero w

theorem comp_qParam_differentiable {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f {0}ᶜ) :
    Differentiable ℂ fun w => f (𝕢 w) := fun w =>
  (hf.differentiableAt (isOpen_compl_singleton.mem_nhds (qParam_ne_zero w))).comp w
    (Periodic.differentiable_qParam w)

/-- **Every system of rank one has a degree.** -/
theorem exists_hasDegree {f : ℂ → ℂ} (hf : IsSystem f) : ∃ k, HasDegree f k := by
  obtain ⟨H, hH, hexp⟩ := exists_exp_eq (comp_qParam_differentiable hf.differentiableOn)
    fun w => hf.ne_zero _ (qParam_ne_zero w)
  obtain ⟨k, hk⟩ := exists_int_of_exp_eq_one (D := fun w => H (w + 1) - H w)
    ((hH.comp (differentiable_id.add_const 1)).sub hH) fun w => by
      rw [exp_sub, hexp, hexp, qParam_add_one]
      exact div_self (hf.ne_zero _ (qParam_ne_zero w))
  set G : ℂ → ℂ := fun w => H w - k * (2 * Real.pi * I * w) with hGdef
  have hG : Differentiable ℂ G :=
    hH.sub ((differentiable_id.const_mul _).const_mul _)
  have hper : Periodic G ((1 : ℝ) : ℂ) := fun w => by
    have := hk w
    simp only [hGdef, ofReal_one]
    linear_combination this
  refine ⟨k, Periodic.cuspFunction 1 G, fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨w, rfl⟩ := exists_qParam_eq hz
    exact (Periodic.differentiableAt_cuspFunction one_ne_zero hper (hG w)).differentiableWithinAt
  · obtain ⟨w, rfl⟩ := exists_qParam_eq hz
    rw [Periodic.eq_cuspFunction one_ne_zero hper, ← hexp w, qParam_one, ← exp_int_mul,
      ← exp_add]
    congr 1
    simp only [hGdef]
    ring

/-- **The degree is unique.** -/
theorem HasDegree.unique {f : ℂ → ℂ} {k l : ℤ} (hk : HasDegree f k) (hl : HasDegree f l) :
    k = l := by
  obtain ⟨h, hh, e⟩ := hk
  obtain ⟨h', hh', e'⟩ := hl
  have hD : Differentiable ℂ fun w =>
      (k - l : ℂ) * (2 * Real.pi * I * w) + (h (𝕢 w) - h' (𝕢 w)) :=
    ((differentiable_id.const_mul _).const_mul _).add
      ((comp_qParam_differentiable hh).sub (comp_qParam_differentiable hh'))
  obtain ⟨m, hm⟩ := exists_int_of_exp_eq_one hD fun w => by
    have h1 := (e _ (qParam_ne_zero w)).symm.trans (e' _ (qParam_ne_zero w))
    rw [qParam_one, ← exp_int_mul, ← exp_int_mul, ← exp_add, ← exp_add, ← qParam_one] at h1
    have h2 := exp_ne_zero (l * (2 * Real.pi * I * w) + h' (𝕢 w))
    rw [← div_eq_one_iff_eq h2, ← exp_sub] at h1
    rw [← h1]
    congr 1
    ring
  have h0 := hm 0
  have h1 := hm (0 + 1)
  simp only [qParam_add_one] at h1
  have h3 : (k - l : ℂ) * (2 * Real.pi * I) = 0 := by linear_combination h1 - h0
  rcases mul_eq_zero.mp h3 with h4 | h4
  · exact_mod_cast sub_eq_zero.mp h4
  · exact absurd h4 two_pi_I_ne_zero

theorem HasDegree.isSystem {f : ℂ → ℂ} {k : ℤ} (hf : HasDegree f k) : IsSystem f := by
  obtain ⟨h, hh, e⟩ := hf
  refine ⟨?_, fun z hz => ?_⟩
  · refine DifferentiableOn.congr (f := fun z => z ^ k * exp (h z)) ?_ fun z hz => e z hz
    have h1 : DifferentiableOn ℂ (fun z : ℂ => z ^ k) {0}ᶜ := fun z hz =>
      (differentiableAt_zpow.mpr (Or.inl hz)).differentiableWithinAt
    exact h1.mul hh.cexp
  · rw [e z hz]
    exact mul_ne_zero (zpow_ne_zero k hz) (exp_ne_zero _)

theorem HasDegree.mul {f g : ℂ → ℂ} {k l : ℤ} (hf : HasDegree f k) (hg : HasDegree g l) :
    HasDegree (fun z => f z * g z) (k + l) := by
  obtain ⟨h, hh, e⟩ := hf
  obtain ⟨h', hh', e'⟩ := hg
  refine ⟨fun z => h z + h' z, hh.add hh', fun z hz => ?_⟩
  simp only [e z hz, e' z hz, zpow_add₀ hz, exp_add]
  ring

theorem HasDegree.pow {f : ℂ → ℂ} {k : ℤ} (hf : HasDegree f k) (n : ℕ) :
    HasDegree (fun z => f z ^ n) (n * k) := by
  obtain ⟨h, hh, e⟩ := hf
  refine ⟨fun z => n * h z, hh.const_mul _, fun z hz => ?_⟩
  simp only [e z hz]
  rw [mul_pow, ← exp_nat_mul, mul_comm (n : ℤ), zpow_mul, zpow_natCast]

/-- The shift `z ↦ q z` keeps the degree. -/
theorem HasDegree.shift {f : ℂ → ℂ} {k : ℤ} (hf : HasDegree f k) {q : ℂ} (hq : q ≠ 0) :
    HasDegree (fun z => f (q * z)) k := by
  obtain ⟨h, hh, e⟩ := hf
  refine ⟨fun z => log (q ^ k) + h (q * z), ?_, fun z hz => ?_⟩
  · refine (differentiableOn_const _).add (hh.comp (differentiableOn_id.const_mul q) ?_)
    exact fun z hz => mul_ne_zero hq hz
  · simp only [e _ (mul_ne_zero hq hz), exp_add, exp_log (zpow_ne_zero k hq), mul_zpow]
    ring

/-- The system `z ^ k` has degree `k`. -/
theorem hasDegree_zpow (k : ℤ) : HasDegree (fun z => z ^ k) k :=
  ⟨fun _ => 0, differentiableOn_const _, fun z _ => by simp⟩

/-! ## The level-`n` sublocus -/

variable {q : ℂ}

-- Ref: [yekutieli2010] (the moduli of `q`-difference equations)
/-- **The level-`n` sublocus in rank one.** A system is gauge equivalent to an `n`-th power
exactly when `n` divides its degree. -/
theorem isLevel_iff_dvd (hq : q ≠ 0) {n : ℕ} (hn : n ≠ 0) {f : ℂ → ℂ} {k : ℤ}
    (hf : HasDegree f k) : IsLevel q n f ↔ (n : ℤ) ∣ k := by
  constructor
  · rintro ⟨b, g, hb, hg, e⟩
    obtain ⟨j, hj⟩ := exists_hasDegree hb
    obtain ⟨l, hl⟩ := exists_hasDegree hg
    obtain ⟨h, hh, e'⟩ := (hj.pow n).mul hl
    have h1 : HasDegree (fun z => g (q * z) * f z) (n * j + l) := ⟨h, hh, fun z hz => by
      rw [← e' z hz]
      simp only [← e z hz]
      rw [inv_mul_cancel_right₀ (hg.ne_zero z hz)]⟩
    have h2 := ((hl.shift hq).mul hf).unique h1
    exact ⟨j, by linarith⟩
  · rintro ⟨j, rfl⟩
    obtain ⟨h, hh, e⟩ := hf
    have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    refine ⟨fun z => z ^ j * exp (h z / n), fun _ => 1,
      HasDegree.isSystem ⟨fun z => h z / n, hh.div_const _, fun z _ => rfl⟩,
      ⟨differentiableOn_const _, fun _ _ => one_ne_zero⟩, fun z hz => ?_⟩
    rw [e z hz, mul_pow, ← exp_nat_mul, mul_div_cancel₀ _ hn', mul_comm (n : ℤ), zpow_mul,
      zpow_natCast]
    ring

/-- **The filtration is indexed by divisibility.** -/
theorem isLevel_mono_iff (hq : q ≠ 0) {m n : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) :
    (∀ f, IsSystem f → IsLevel q n f → IsLevel q m f) ↔ m ∣ n := by
  constructor
  · intro h
    have hz := hasDegree_zpow (n : ℤ)
    exact_mod_cast (isLevel_iff_dvd hq hm hz).mp
      (h _ hz.isSystem ((isLevel_iff_dvd hq hn hz).mpr dvd_rfl))
  · intro hmn f hf h
    obtain ⟨k, hk⟩ := exists_hasDegree hf
    exact (isLevel_iff_dvd hq hm hk).mpr
      ((Int.natCast_dvd_natCast.mpr hmn).trans ((isLevel_iff_dvd hq hn hk).mp h))

/-- Every system of rank one has level `1`. -/
theorem isLevel_one (hq : q ≠ 0) {f : ℂ → ℂ} (hf : IsSystem f) : IsLevel q 1 f := by
  obtain ⟨k, hk⟩ := exists_hasDegree hf
  exact (isLevel_iff_dvd hq one_ne_zero hk).mpr (by simp)

/-- The class `q_gl_kummer_filtration` has an instance on one-point types, for every value of
`χ(A)`. -/
theorem nonempty_q_gl_kummer_filtration (χ : ℤ) :
    ∃ c : q_gl_kummer_filtration, c.chiA = χ :=
  ⟨{ LocSys := Unit
     DMod := Unit
     inLevel := fun _ _ => True
     dmodInLevel := fun _ _ => True
     langlandsMap := id
     liftsThroughTower := fun n => (n : ℤ) ∣ χ
     chiA := χ
     level1_all := fun _ => trivial
     inLevel_antitone_dvd := fun _ _ _ _ => trivial
     langlands_preserves_level := fun _ _ _ => Iff.rfl
     lifts_iff_divides := fun _ _ => Iff.rfl }, rfl⟩

end QOU.QGeometricLanglands.RankOne
