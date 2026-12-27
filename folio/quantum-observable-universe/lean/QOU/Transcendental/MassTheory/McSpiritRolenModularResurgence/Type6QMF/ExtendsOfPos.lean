import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.Type6AddInt

/-!
# The Type-6 function is a holomorphic quantum modular form: `extends_of_pos`

A step of `Type6QMF`.

Archimedean step: T2 extends_of_pos
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- The obstruction extends, for `c > 0`: induction along the Farey path to `-d/c`. -/
theorem extends_of_pos (n : ℕ) : ∀ a b c d : ℤ, 0 < c → c ≤ n → a * d - b * c = 1 →
    ∃ H : ℂ → ℂ, (∀ z : ℂ, (¬ ∃ r : ℝ, r ≤ 0 ∧ (c * z + d : ℂ) = r) → DifferentiableAt ℂ H z) ∧
      ∀ z : ℂ, 0 < z.im → H z = type6 z - (c * z + d)⁻¹ * type6 ((a * z + b) / (c * z + d)) := by
  have im_pos : ∀ {a b c d : ℤ}, a * d - b * c = 1 → ∀ {z : ℂ}, 0 < z.im →
      (c * z + d : ℂ) ≠ 0 ∧ 0 < ((a * z + b) / (c * z + d) : ℂ).im := fun {a b c d} h {z} hz => by
    have h0 : (c * z + d : ℂ) ≠ 0 := fun h0 => by
      have h1 := congrArg im h0
      have h2 := congrArg re h0
      simp at h1 h2
      rcases h1 with h1 | h1
      · rw [h1] at h2; simp at h2
        rw [h1, h2] at h; simp at h
      · linarith
    refine ⟨h0, ?_⟩
    have hn := normSq_pos.2 h0
    have h1 : ((a * z + b) / (c * z + d) : ℂ).im = z.im / normSq (c * z + d) := by
      have : ((a : ℝ) * d - b * c) = 1 := by exact_mod_cast h
      rw [div_im, ← sub_div]
      congr 1
      simp
      linear_combination z.im * this
    rw [h1]; exact div_pos hz hn
  induction n with
  | zero => intro a b c d h1 h2; exact absurd (h1.trans_le h2) (lt_irrefl _)
  | succ n ih =>
    intro a b c d hc hcn hdet
    rcases (Int.add_one_le_iff.2 hc).eq_or_lt with h1 | h1
    · obtain rfl : c = 1 := by linarith
      refine ⟨fun z => psi (z + d), fun z hz => ?_, fun z hz => ?_⟩
      · exact (differentiableAt_psi (by simpa using hz)).comp z (by fun_prop)
      · have hz' : 0 < (z + d).im := by simpa using hz
        have h0 := (im_pos hdet hz).1
        push_cast at h0 ⊢
        rw [one_mul] at h0 ⊢
        have h2 : (a * z + b) / (z + d) = -1 / (z + d) + a := by
          have : (a : ℂ) * d - b * 1 = 1 := by exact_mod_cast hdet
          field_simp; linear_combination -this
        rw [← type6_period hz', type6_add_int, h2, type6_add_int]
    -- the parent
    set c' := (-a) % c with hc'
    have hc'0 : 0 ≤ c' := Int.emod_nonneg _ hc.ne'
    have hc'1 : c' < c := Int.emod_lt_of_pos _ hc
    set k := (-a) / c with hk
    have ha : a = -c' - k * c := by have := Int.emod_add_mul_ediv (-a) c; rw [hc', hk]; linarith
    set d' := -(b + k * d) with hd'
    have hdet' : c * d' - d * c' = 1 := by rw [hd']; rw [ha] at hdet; linear_combination hdet
    have hc'2 : 0 < c' := by
      refine lt_of_le_of_ne hc'0 fun h => ?_
      rw [← h, mul_zero, sub_zero] at hdet'
      have := Int.eq_one_or_neg_one_of_mul_eq_one hdet'
      omega
    obtain ⟨H, hH, hHe⟩ := ih c d c' d' hc'2 (by omega) hdet'
    have hR : (c : ℝ) * d' - d * c' = 1 := by exact_mod_cast hdet'
    have hcR : (0 : ℝ) < c := by exact_mod_cast hc
    have hc'R : (0 : ℝ) < c' := by exact_mod_cast hc'2
    refine ⟨fun z => H z + (c' * z + d')⁻¹ * psi ((c * z + d) / (c' * z + d')),
      fun z hz => ?_, fun z hz => ?_⟩
    · have hz1 : ¬ ∃ r : ℝ, r ≤ 0 ∧ (c' * z + d' : ℂ) = r := by
        rintro ⟨r, hr, h⟩
        refine hz ⟨(c * r - 1) / c', ?_, ?_⟩
        · exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) hc'R.le
        · have : (c' : ℂ) ≠ 0 := by exact_mod_cast hc'2.ne'
          have hRC : (c : ℂ) * d' - d * c' = 1 := by exact_mod_cast hdet'
          push_cast; field_simp
          linear_combination (c : ℂ) * h - hRC
      have h0 : (c' * z + d' : ℂ) ≠ 0 := fun h => hz1 ⟨0, le_rfl, by simpa using h⟩
      have hz2 : ¬ ∃ r : ℝ, r ≤ 0 ∧ (c * z + d : ℂ) / (c' * z + d') = r := by
        rintro ⟨r, hr, h⟩
        rw [div_eq_iff h0] at h
        have h3 : (0 : ℝ) < c - r * c' := by nlinarith
        have h3' : (c : ℂ) - r * c' ≠ 0 := by exact_mod_cast h3.ne'
        have hRC : (c : ℂ) * d' - d * c' = 1 := by exact_mod_cast hdet'
        refine hz ⟨r / (c - r * c'), div_nonpos_of_nonpos_of_nonneg hr h3.le, ?_⟩
        push_cast
        rw [eq_div_iff h3']
        linear_combination (c : ℂ) * h + r * hRC
      refine (hH z hz1).add (((by fun_prop : DifferentiableAt ℂ (fun z : ℂ => c' * z + d') z).inv
        h0).mul (DifferentiableAt.comp (g := psi)
          (f := fun z : ℂ => (c * z + d) / (c' * z + d')) z (differentiableAt_psi hz2) ?_))
      exact (by fun_prop : DifferentiableAt ℂ (fun z : ℂ => c * z + d) z).div (by fun_prop) h0
    · obtain ⟨h0, h2⟩ := im_pos hdet' hz
      have h3 := (im_pos hdet hz).1
      beta_reduce
      rw [hHe z hz, ← type6_period h2]
      have h4 : (a * z + b) / (c * z + d) = -1 / ((c * z + d) / (c' * z + d')) + (-k : ℤ) := by
        have e1 : (a : ℂ) = -c' - k * c := by rw [ha]; push_cast; ring
        have e2 : (b : ℂ) = -d' - k * d := by rw [hd']; push_cast; ring
        rw [e1, e2]; push_cast; field_simp; ring
      rw [h4, type6_add_int]
      field_simp
      ring

end QOU.MassTheory.McSpiritRolenModularResurgence
