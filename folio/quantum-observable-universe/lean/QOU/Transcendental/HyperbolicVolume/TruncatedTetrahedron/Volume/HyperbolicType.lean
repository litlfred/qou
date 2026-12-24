import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity

/-!
# Colours of hyperbolic type

Colours of hyperbolic type form a convex set that contains `(1/2, …, 1/2)`, and `|2π(θ - 1/2)|` are
the dihedral angles of a truncated tetrahedron.

Archimedean step: T3 isAngles_of_hyperbolic
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real

/-- The dihedral angles of the colours `θ`. -/
noncomputable def angle (θ : Fin 6 → ℝ) (e : Fin 6) : ℝ := |2 * π * (θ e - 1 / 2)|

theorem abs_add_three_lt {a b c r : ℝ} (h1 : a + b + c < r) (h2 : -r < a + b + c)
    (h3 : b + c - a < r) (h4 : -r < b + c - a) (h5 : a + c - b < r) (h6 : -r < a + c - b)
    (h7 : a + b - c < r) (h8 : -r < a + b - c) : |a| + |b| + |c| < r := by
  rcases abs_cases a with ⟨h, -⟩ | ⟨h, -⟩ <;> rcases abs_cases b with ⟨h', -⟩ | ⟨h', -⟩ <;>
    rcases abs_cases c with ⟨h'', -⟩ | ⟨h'', -⟩ <;> rw [h, h', h''] <;> linarith

/-- **The dihedral angles.** -/
theorem isAngles_of_hyperbolic {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) : IsAngles (angle θ) := by
  refine ⟨fun e => abs_nonneg _, fun i => ?_⟩
  obtain ⟨h1, h2, h3⟩ := h.2 i
  have k0 := h3 0
  have k1 := h3 1
  have k2 := h3 2
  rw [Fin.sum_univ_three] at h1 h2 k0 k1 k2 ⊢
  simp only [angle, abs_mul (2 * π), abs_of_pos two_pi_pos]
  have := abs_add_three_lt (a := θ (triple i 0) - 1 / 2) (b := θ (triple i 1) - 1 / 2)
    (c := θ (triple i 2) - 1 / 2) (r := 1 / 2) (by linarith) (by linarith) (by linarith [k0.2])
    (by linarith [k0.1]) (by linarith [k1.2]) (by linarith [k1.1]) (by linarith [k2.2])
    (by linarith [k2.1])
  nlinarith [pi_pos]

/-- **The set of colours of hyperbolic type is convex.** -/
theorem IsHyperbolicType.combine {θ η : Fin 6 → ℝ} (h : IsHyperbolicType θ)
    (h' : IsHyperbolicType η) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    IsHyperbolicType fun e => (1 - t) * θ e + t * η e := by
  have key : ∀ {a b l u : ℝ}, l < a → a < u → l < b → b < u →
      l < (1 - t) * a + t * b ∧ (1 - t) * a + t * b < u := by
    intro a b l u h2 h3 h4 h5
    rcases h0.eq_or_lt with rfl | h0
    · constructor <;> linarith
    · constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 h2).le,
        mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 h3).le, mul_pos h0 (sub_pos.2 h4),
        mul_pos h0 (sub_pos.2 h5)]
  refine ⟨fun e => ⟨add_nonneg (mul_nonneg (by linarith) (h.1 e).1) (mul_nonneg h0 (h'.1 e).1),
    ?_⟩, fun i => ?_⟩
  · have h2 := mul_le_mul_of_nonneg_left (h.1 e).2 (sub_nonneg.2 h1)
    have h3 := mul_le_mul_of_nonneg_left (h'.1 e).2 h0
    linarith
  obtain ⟨a1, a2, a3⟩ := h.2 i
  obtain ⟨b1, b2, b3⟩ := h'.2 i
  rw [Fin.sum_univ_three] at a1 a2 b1 b2 a3 b3 ⊢
  have k := key a1 a2 b1 b2
  refine ⟨by linarith [k.1], by linarith [k.2], fun j => ?_⟩
  have k' := key (a3 j).1 (a3 j).2 (b3 j).1 (b3 j).2
  exact ⟨by linarith [k'.1], by linarith [k'.2]⟩

/-- Six equal colours near `1/2` are of hyperbolic type. -/
theorem isHyperbolicType_const {c : ℝ} (h1 : 1 / 3 < c) (h2 : c < 2 / 3) :
    IsHyperbolicType fun _ => c :=
  ⟨fun _ => ⟨by linarith, by linarith⟩, fun i => by
    rw [Fin.sum_univ_three]
    exact ⟨by linarith, by linarith, fun _ => ⟨by linarith, by linarith⟩⟩⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
