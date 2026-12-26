import QOU.Transcendental.QCalculus.ExtendedBloch.DevOfIsPoint

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `isPreconnected_ftplus`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The point of the split plane over `z ≠ 0, 1`, with principal logarithms. -/
noncomputable def principal (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) : SplitPlane :=
  ⟨(z, log z, log (1 - z)), exp_log h0, exp_log (sub_ne_zero.mpr (Ne.symm h1)),
    (log_im _).symm ▸ abs_arg_le_pi _, (log_im _).symm ▸ abs_arg_le_pi _⟩

theorem isPreconnected_ftplus : IsPreconnected {e : ℂ × ℂ | FTplus e.1 e.2} := by
  let K : Set (ℝ × ℝ × ℂ) := {k | 0 < k.1 ∧ 0 < k.2.1 ∧ k.1 + k.2.1 < 1 ∧ 0 < k.2.2.im}
  have hK : Convex ℝ K := by
    rintro ⟨a, b, y⟩ ⟨h1, h2, h3, h4⟩ ⟨a', b', y'⟩ ⟨h1', h2', h3', h4'⟩ s t hs ht hst
    have key : ∀ u v : ℝ, 0 < u → 0 < v → 0 < s * u + t * v := fun u v hu hv => by
      rcases hs.eq_or_lt with rfl | hs
      · have : t = 1 := by linarith
        subst this
        linarith
      · nlinarith [mul_pos hs hu, mul_nonneg ht hv.le]
    simp only at h1 h2 h3 h4 h1' h2' h3' h4'
    refine ⟨key _ _ h1 h1', key _ _ h2 h2', ?_, ?_⟩
    · have := key (1 - a - b) (1 - a' - b') (by linarith) (by linarith)
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
      nlinarith
    · have := key _ _ h4 h4'
      simpa using this
  have hc : Continuous fun k : ℝ × ℝ × ℂ => ((k.1 : ℂ) + k.2.1 * k.2.2, k.2.2) := by
    fun_prop
  convert hK.isPreconnected.image _ hc.continuousOn using 1
  ext ⟨x, y⟩
  constructor
  · intro h
    obtain ⟨hy, α, β, hα, hβ, hab, hx⟩ := FTplus.triangle h
    exact ⟨(α, β, y), ⟨hα, hβ, hab, hy⟩, Prod.ext hx.symm rfl⟩
  · rintro ⟨⟨α, β, y'⟩, ⟨hα, hβ, hab, hy⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ftplus_of_triangle hα hβ hab hy

end ExtendedBloch
