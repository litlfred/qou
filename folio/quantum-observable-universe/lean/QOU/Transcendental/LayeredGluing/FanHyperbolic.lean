import QOU.Core.LayeredGluing.Fan
import QOU.Transcendental.LayeredGluing.FanSolution
import QOU.Transcendental.LayeredGluing.HyperbolicStructure

/-!
# The layered triangulations of the words `RⁿL` are hyperbolic

For every `n ≥ 1` the space of the layered triangulation of the word `RⁿL` has a complete hyperbolic structure of finite volume. This covers the words `RL`,
`R²L` and `R⁴L`.

**Why.** Let `θ = α - i β` with `cos (m θ) = i sin θ` for `m = (n + 2) / 2` (`exists_fanAngle`). The numbers `y i = cos ((i - m) θ) / cos (m θ)` satisfy
`y i * y (i + 2) = 1 + y (i + 1) ^ 2`, because `cos (x - θ) cos (x + θ) = cos² x - sin² θ`, and they close up, because the cosine is even. The parameter of a
layer is `-(cos (j θ) / cos (m θ)) ^ 2` with `|j| < m`. The argument of `cos (j θ)` grows with `j` from `0` and stays below `π / 2`. So the quotient lies in
the fourth quadrant, and minus its square lies in the upper half plane.

Archimedean step: T3 `fan_hyperbolic`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284. There the structure is found as a maximum of the volume, for every word.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.SimplexGluing QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **The word `RⁿL`** has a solution of Ptolemy's relations in the upper half plane, so its layered triangulation has a complete hyperbolic structure of
finite volume. -/
theorem fan_hyperbolic {n : ℕ} (hn : 1 ≤ n) :
    ∃ (p : Ptolemy (finRotate (n + 1)) (fanWord n) ℂ) (A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing
        (layered (finRotate (n + 1)) (fanWord n))) ℝ 2) H3)) (φ : Fin ((n + 1) * 2) → Point (Fin 4) ℝ 2 → H3),
      (∀ t, 0 < (p.shape (t, 0) : ℂ).im) ∧ IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet (fun j => Complex.arg (p.shape (t, j))) (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      ∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 0))) +
        BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 1))) + BlochWignerLobachevsky.Lob (Complex.arg (p.shape (t, 2)))) := by
  set m : ℝ := (n + 2) / 2 with hm
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  obtain ⟨α, β, hα, hmα, hβ, e1, e2⟩ := exists_fanAngle (m := m) (by linarith)
  have hm0 : 0 < m := by linarith
  let θ : ℂ := α - β * Complex.I
  have hcos : ∀ j : ℝ, Complex.cos (j * θ) = ⟨Real.cos (j * α) * Real.cosh (j * β), Real.sin (j * α) * Real.sinh (j * β)⟩ := fun j => by
    have : (j : ℂ) * θ = ((j * α : ℝ) : ℂ) + ((-(j * β) : ℝ) : ℂ) * Complex.I := by simp only [θ]; push_cast; ring
    rw [this, Complex.cos_add_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_cosh, ← Complex.ofReal_sin, ← Complex.ofReal_sinh]
    apply Complex.ext <;> simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Real.cosh_neg, Real.sinh_neg] <;> ring
  have hsin : Complex.sin θ = ⟨Real.sin α * Real.cosh β, -(Real.cos α * Real.sinh β)⟩ := by
    have : θ = (α : ℂ) + ((-β : ℝ) : ℂ) * Complex.I := by simp only [θ]; push_cast; ring
    rw [this, Complex.sin_add_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_cosh, ← Complex.ofReal_sin, ← Complex.ofReal_sinh]
    apply Complex.ext <;> simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, Real.cosh_neg, Real.sinh_neg] <;> ring
  have hmθ : Complex.cos (m * θ) = Complex.I * Complex.sin θ := by
    rw [hcos, hsin, e1, e2]
    apply Complex.ext <;> simp
  have hne : ∀ j : ℝ, Complex.cos (j * θ) ≠ 0 := by
    intro j h
    rw [hcos] at h
    have h1 : Real.cos (j * α) = 0 := (mul_eq_zero.1 (congrArg Complex.re h)).resolve_right (Real.cosh_pos _).ne'
    have h2 : Real.sin (j * α) ≠ 0 := fun h' => by have := Real.sin_sq_add_cos_sq (j * α); rw [h', h1] at this; norm_num at this
    have h3 := Real.sinh_eq_zero.1 ((mul_eq_zero.1 (congrArg Complex.im h)).resolve_left h2)
    have h4 := (mul_eq_zero.1 h3).resolve_right hβ.ne'
    rw [h4, zero_mul, Real.cos_zero] at h1
    exact one_ne_zero h1
  let C : ℕ → ℂˣ := fun i => Units.mk0 _ (hne (i - m))
  let y : ℕ → ℂˣ := fun i => C i / C 0
  have hC : ∀ i, (C i : ℂ) = Complex.cos (((i - m : ℝ) : ℂ) * θ) := fun _ => rfl
  have hC0 : (C 0 : ℂ) = Complex.cos (m * θ) := by
    rw [hC, ← Complex.cos_neg]; congr 1; push_cast; ring
  have even : ∀ i j : ℕ, (i : ℝ) + j = 2 * m → C i = C j := fun i j h => Units.ext (by
    rw [hC, hC, ← Complex.cos_neg]; congr 1
    have : (i : ℂ) + j = 2 * m := by exact_mod_cast h
    push_cast; linear_combination -θ * this)
  have y0 : y 0 = 1 := div_self' _
  have y1 : y (n + 1) = y 1 := congrArg (· / C 0) (even _ _ (by rw [hm]; push_cast; ring))
  have y2 : y (n + 2) = 1 := (congrArg (· / C 0) (even _ 0 (by rw [hm]; push_cast; ring))).trans (div_self' _)
  have hy : ∀ i, (y i : ℂ) = C i / C 0 := fun i => Units.val_div_eq_div_val _ _
  have hrel : ∀ i, i ≤ n → (y i * y (i + 2) : ℂ) = 1 + (y (i + 1) : ℂ) ^ 2 := fun i _ => by
    have h0 : (C 0 : ℂ) ≠ 0 := Units.ne_zero _
    have h1 : (C 0 : ℂ) ^ 2 = -Complex.sin θ ^ 2 := by rw [hC0, hmθ, mul_pow, Complex.I_sq, neg_one_mul]
    have h2 : (C i : ℂ) * C (i + 2) = (C (i + 1) : ℂ) ^ 2 - Complex.sin θ ^ 2 := by
      have a1 : (((i : ℕ) - m : ℝ) : ℂ) * θ = (((i + 1 : ℕ) - m : ℝ) : ℂ) * θ - θ := by push_cast; ring
      have a2 : (((i + 2 : ℕ) - m : ℝ) : ℂ) * θ = (((i + 1 : ℕ) - m : ℝ) : ℂ) * θ + θ := by push_cast; ring
      rw [hC, hC, hC, a1, a2, Complex.cos_sub, Complex.cos_add]
      linear_combination (-Complex.sin θ ^ 2) * Complex.sin_sq_add_cos_sq ((((i + 1 : ℕ) - m : ℝ) : ℂ) * θ) +
        Complex.cos ((((i + 1 : ℕ) - m : ℝ) : ℂ) * θ) ^ 2 * Complex.sin_sq_add_cos_sq θ
    have h3 := pow_ne_zero 2 h0
    rw [hy, hy, hy, div_mul_div_comm, h2, div_pow, ← sq, div_eq_iff h3, add_mul, div_mul_cancel₀ _ h3, h1]
    ring
  let p := fan y y0 y1 y2 hrel
  -- the parameters lie in the upper half plane
  have him : ∀ t, 0 < (p.shape (t, 0) : ℂ).im := by
    intro t
    obtain ⟨i, c, rfl⟩ := exists_cell t
    rw [show p.shape (cell i c, 0) = -y (i + 1) ^ 2 from fan_shape i c, Units.val_neg, Units.val_pow_eq_pow_val, hy, hC0]
    -- the cosine at a smaller angle `j ≥ 0`
    obtain ⟨j, j0, jm, hj⟩ : ∃ j : ℝ, 0 ≤ j ∧ j < m ∧ (C (i + 1) : ℂ) = Complex.cos (j * θ) := by
      have hi : (i.1 : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 i.2
      have hi0 : (0 : ℝ) ≤ i.1 := Nat.cast_nonneg _
      rcases le_total 0 ((i.1 : ℝ) + 1 - m) with h | h
      · exact ⟨_, h, by linarith, by rw [hC]; push_cast; rfl⟩
      · exact ⟨_, neg_nonneg.2 h, by linarith, by rw [hC, ← Complex.cos_neg]; congr 1; push_cast; ring⟩
    rw [hj, hcos, hcos]
    have q : ∀ {x y : ℝ}, x < y → 0 < y - x := fun h => sub_pos.2 h
    have hjα := mul_lt_mul_of_pos_right jm hα
    have hjα0 := mul_nonneg j0 hα.le
    have hjβ0 := mul_nonneg j0 hβ.le
    have cj : 0 < Real.cos (j * α) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have cm : 0 < Real.cos (m * α) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have sj : 0 ≤ Real.sin (j * α) := Real.sin_nonneg_of_nonneg_of_le_pi hjα0 (by linarith)
    have sm : 0 < Real.sin (m * α) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    have Sj : 0 ≤ Real.sinh (j * β) := Real.sinh_nonneg_iff.2 hjβ0
    have Sm : 0 < Real.sinh (m * β) := Real.sinh_pos_iff.2 (mul_pos hm0 hβ)
    have Cj := Real.cosh_pos (j * β)
    have Cm := Real.cosh_pos (m * β)
    have k1 : Real.sin (j * α) * Real.cos (m * α) < Real.cos (j * α) * Real.sin (m * α) := by
      have := Real.sin_pos_of_pos_of_lt_pi (q hjα) (by linarith)
      rw [Real.sin_sub] at this; linarith
    have k2 : Real.sinh (j * β) * Real.cosh (m * β) < Real.cosh (j * β) * Real.sinh (m * β) := by
      have := Real.sinh_pos_iff.2 (q (mul_lt_mul_of_pos_right jm hβ))
      rw [Real.sinh_sub] at this; linarith
    have k3 := mul_lt_mul'' k1 k2 (mul_nonneg sj cm.le) (mul_nonneg Sj Cm.le)
    generalize Real.cos (j * α) = a₁ at *
    generalize Real.cos (m * α) = a₂ at *
    generalize Real.sin (j * α) = b₁ at *
    generalize Real.sin (m * α) = b₂ at *
    generalize Real.cosh (j * β) = A₁ at *
    generalize Real.cosh (m * β) = A₂ at *
    generalize Real.sinh (j * β) = B₁ at *
    generalize Real.sinh (m * β) = B₂ at *
    have d : 0 < (a₂ * A₂) ^ 2 + (b₂ * B₂) ^ 2 := by positivity
    have re : 0 < a₁ * A₁ * (a₂ * A₂) + b₁ * B₁ * (b₂ * B₂) := by positivity
    have im : 0 < a₁ * A₁ * (b₂ * B₂) - b₁ * B₁ * (a₂ * A₂) := by linarith
    have e : (-((⟨a₁ * A₁, b₁ * B₁⟩ : ℂ) / (⟨a₂ * A₂, b₂ * B₂⟩ : ℂ)) ^ 2).im =
        2 * ((a₁ * A₁ * (a₂ * A₂) + b₁ * B₁ * (b₂ * B₂)) / ((a₂ * A₂) ^ 2 + (b₂ * B₂) ^ 2)) *
          ((a₁ * A₁ * (b₂ * B₂) - b₁ * B₁ * (a₂ * A₂)) / ((a₂ * A₂) ^ 2 + (b₂ * B₂) ^ 2)) := by
      rw [sq ((⟨a₁ * A₁, b₁ * B₁⟩ : ℂ) / _)]
      simp only [Complex.neg_im, Complex.mul_im, Complex.div_re, Complex.div_im, Complex.normSq_mk]
      rw [show a₂ * A₂ * (a₂ * A₂) + b₂ * B₂ * (b₂ * B₂) = (a₂ * A₂) ^ 2 + (b₂ * B₂) ^ 2 by ring]
      ring
    rw [e]
    exact mul_pos (mul_pos two_pos (div_pos re d)) (div_pos im d)
  obtain ⟨A, φ, h⟩ := layered_hyperbolic (finRotate_connected n) p him
  exact ⟨p, A, φ, him, h⟩

end QOU.Core.LayeredGluing
