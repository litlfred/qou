import QOU.Core.HermitianRay
import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.LorentzVectors

/-!
# A Lorentz map that keeps three edges of an ideal triangle

A linear map of Hermitian matrices that preserves the Lorentz form, and maps each edge of the face
`k` of an ideal tetrahedron into itself, is the identity on the three vertices of the face. So it is
the identity or the reflection in the plane of the face.

Archimedean step: T1 fix_or_reflect
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.HyperbolicVolume QOU.HyperbolicVolume.TruncatedTetrahedron QOU.Core.HermitianCone

open QOU.Core.HermitianCone.Frame (ray)

/-- **The identity or a reflection.** -/
theorem fix_or_reflect (T : Frame) (k : Fin 4) (A : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ)
    (hA : ∀ X Y, Bf (A X) (A Y) = Bf X Y)
    (hedge : ∀ a b, a ≠ k → b ≠ k → a ≠ b → ∀ t : ℝ, 0 < t →
      (∀ c, c ≠ a → c ≠ b → T.l c (A (ray T a + t • ray T b)) = 0) ∧
        0 < T.l a (A (ray T a + t • ray T b))) :
    (∀ m, m ≠ k → A (ray T m) = ray T m) ∧
      ((∀ X, A X = X) ∨ T.l k (A (ray T k)) = -1) := by
  have hdual : ∀ a b, T.l a (ray T b) = if a = b then 1 else 0 := T.dual
  have ladd : ∀ a X Y, T.l a (X + Y) = T.l a X + T.l a Y := fun a => (T.l_linear a).map_add
  have hbas : ∀ X, X = ∑ m, T.l m X • ray T m := fun X => (T.mat_l X).symm
  have hzero : ∀ X, (∀ m, T.l m X = 0) → X = 0 := fun X h => by
    rw [hbas X]; exact Finset.sum_eq_zero fun m _ => by rw [h, zero_smul]
  have three : ∀ k a : Fin 4, a ≠ k → ∃ b c, b ≠ k ∧ c ≠ k ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      ∀ d, d ≠ a → d = b ∨ d ≠ b := by decide
  have h1 : ∀ a b, a ≠ k → b ≠ k → a ≠ b →
      (∀ c, c ≠ a → c ≠ b → T.l c (A (ray T a)) = 0) := fun a b ha hb hab c hca hcb => by
    have e1 := (hedge a b ha hb hab 1 one_pos).1 c hca hcb
    have e2 := (hedge a b ha hb hab 2 two_pos).1 c hca hcb
    rw [map_add, map_smul, ladd, T.l_smul] at e1 e2
    linarith
  have h2 : ∀ a, a ≠ k → ∀ c, c ≠ a → T.l c (A (ray T a)) = 0 := fun a ha c hc => by
    obtain ⟨b, d, hb, hd, hab, had, hbd, -⟩ := three k a ha
    by_cases hcb : c = b
    · exact h1 a d ha hd had c hc (hcb ▸ hbd)
    · exact h1 a b ha hb hab c hc hcb
  have h3 : ∀ a, a ≠ k → A (ray T a) = T.l a (A (ray T a)) • ray T a := fun a ha => by
    conv_lhs => rw [hbas (A (ray T a))]
    exact Finset.sum_eq_single a (fun c _ hc => by rw [h2 a ha c hc, zero_smul]) (by simp)
  have h4 : ∀ a, a ≠ k → 0 < T.l a (A (ray T a)) := fun a ha => by
    obtain ⟨b, -, hb, -, hab, -⟩ := three k a ha
    have e := (hedge a b ha hb hab 1 one_pos).2
    rwa [map_add, map_smul, ladd, T.l_smul, h2 b hb a hab, mul_zero, add_zero] at e
  have hB : ∀ a b, a ≠ b → Bf (ray T a) (ray T b) ≠ 0 := fun a b hab => by
    let t : Fin 4 → ℝ := fun m => if m = a ∨ m = b then 1 else 0
    have ht : T.mat t = ray T a + ray T b := by
      have : ∀ m, t m = (if a = m then 1 else 0) + if b = m then 1 else 0 := fun m => by
        by_cases h : m = a
        · subst h; simp [t, hab.symm]
        · by_cases h' : m = b
          · subst h'; simp [t, hab]
          · simp [t, h, h', Ne.symm h, Ne.symm h']
      simp only [Frame.mat, this, add_smul, Finset.sum_add_distrib, ite_smul, one_smul, zero_smul,
        Finset.sum_ite_eq, Finset.mem_univ, if_true, ray]
    have hQ := (T.Q_mat_pos_iff (t := t) (fun m => by simp only [t]; split_ifs <;> norm_num)).2 (by
      refine (Finset.card_pair hab).symm.le.trans (Finset.card_le_card fun m hm => ?_)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      simpa [t] using or_iff_not_imp_left.1 hm)
    have h0 : ∀ m, Q (ray T m) = 0 := fun m => by
      rw [ray, Q_smul]
      simp only [Q, rk, Complex.normSq_mul, Complex.normSq_conj, sub_self, mul_zero]
    rw [ht, Q_add, h0, h0] at hQ
    intro h; rw [h] at hQ; simp at hQ
  have h5 : ∀ a b, a ≠ k → b ≠ k → a ≠ b →
      T.l a (A (ray T a)) * T.l b (A (ray T b)) = 1 := fun a b ha hb hab => by
    have e := hA (ray T a) (ray T b)
    rw [h3 a ha, h3 b hb, Bf_smul] at e
    exact mul_right_cancel₀ (hB a b hab) (e.trans (one_mul _).symm)
  have h6 : ∀ a, a ≠ k → A (ray T a) = ray T a := fun a ha => by
    obtain ⟨b, c, hb, hc, hab, hac, hbc, -⟩ := three k a ha
    have e1 := h5 a b ha hb hab
    have e2 := h5 a c ha hc hac
    have e3 := h5 b c hb hc hbc
    have e4 := h4 a ha
    have e5 : (T.l a (A (ray T a)) - 1) * (T.l a (A (ray T a)) + 1) = 0 := by
      linear_combination T.l a (A (ray T a)) * T.l c (A (ray T c)) * e1 + e2 -
        T.l a (A (ray T a)) ^ 2 * e3
    have e6 := (mul_eq_zero.1 e5).resolve_right (by linarith)
    rw [h3 a ha, sub_eq_zero.1 e6, one_smul]
  refine ⟨h6, or_iff_not_imp_right.2 fun hk => ?_⟩
  -- the difference of `A` and the identity at the fourth vertex
  let Z := A (ray T k) - ray T k
  have hZ : ∀ a, a ≠ k → Bf (ray T a) Z = 0 := fun a ha => by
    have e := hA (ray T a) (ray T k)
    rw [h6 a ha] at e
    have : A (ray T k) = Z + ray T k := (sub_add_cancel _ _).symm
    rw [this, Bf_comm, Bf_add_left, Bf_comm _ (ray T a), Bf_comm (ray T k)] at e
    linarith
  have hZZ : Bf Z Z = (T.l k (A (ray T k)) - 1) * Bf (ray T k) Z := by
    have e : T.l k Z = T.l k (A (ray T k)) - 1 := by
      have := ladd k Z (ray T k)
      rw [sub_add_cancel, hdual, if_pos rfl] at this
      linarith
    conv_lhs => rw [show Bf Z Z = Bf (∑ m, T.l m Z • ray T m) Z from by rw [← hbas]]
    rw [Bf_comm, Bf_sum, Finset.sum_eq_single k, e, Bf_comm]
    · intro m _ hm; rw [Bf_comm, hZ m hm, mul_zero]
    · simp
  have hQ : 2 * Bf (ray T k) Z + Bf Z Z = 0 := by
    have e := hA (ray T k) (ray T k)
    have : A (ray T k) = Z + ray T k := (sub_add_cancel _ _).symm
    rw [this, Bf_add_left, Bf_comm Z, Bf_comm (ray T k) (Z + _), Bf_add_left, Bf_add_left,
      Bf_comm Z (ray T k)] at e
    linarith
  have hk0 : Bf (ray T k) Z = 0 := by
    have : (T.l k (A (ray T k)) + 1) * Bf (ray T k) Z = 0 := by linear_combination hQ - hZZ
    exact (mul_eq_zero.1 this).resolve_left fun h => hk (by linarith)
  have hall : ∀ X, Bf X Z = 0 := fun X => by
    rw [hbas X, Bf_comm, Bf_sum]
    refine Finset.sum_eq_zero fun m _ => ?_
    rw [Bf_comm]
    by_cases hm : m = k
    · rw [hm, hk0, mul_zero]
    · rw [hZ m hm, mul_zero]
  have hZ0 : Z = 0 := by
    have e1 := hall (1, 0, 0)
    have e2 := hall (0, 0, 1)
    have e3 := hall (0, 1, 0)
    have e4 := hall (0, Complex.I, 0)
    simp only [Bf] at e1 e2 e3 e4
    refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp at e1 e2 e3 e4 ⊢ <;> assumption
  intro X
  conv_rhs => rw [hbas X]
  conv_lhs => rw [hbas X]
  rw [map_sum]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [map_smul]
  by_cases hm : m = k
  · rw [hm, sub_eq_zero.1 hZ0]
  · rw [h6 m hm]

end QOU.HyperbolicVolume.Angled
