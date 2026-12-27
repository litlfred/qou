import QOU.Transcendental.QCalculus.ExtendedBloch.DifferentiableAtFive

/-!
# Analytic continuation of the lifted five-term sum: `exists_local_comp`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- `exists_local`, pulled back along an analytic function on the parameter plane. -/
theorem exists_local_comp {f : ℂ × ℂ → ℂ} {e₀ : ℂ × ℂ} {a₀ b₀ : ℂ}
    (h : IsLift (f e₀, a₀, b₀)) (hf : ∀ᶠ e in 𝓝 e₀, DifferentiableAt ℂ f e) :
    ∃ a b r : ℂ × ℂ → ℂ, a e₀ = a₀ ∧ b e₀ = b₀ ∧ ∀ᶠ e in 𝓝 e₀,
      IsLift (f e, a e, b e) ∧ rog (f e, a e, b e) = cls (r e) ∧
      ∃ α β : ℂ × ℂ →L[ℂ] ℂ, HasFDerivAt a α e ∧ HasFDerivAt b β e ∧
        HasFDerivAt r ((1 / 2 : ℂ) • (b e • α - a e • β)) e := by
  obtain ⟨a, b, r, ha, hb, hev⟩ := exists_local h
  refine ⟨a ∘ f, b ∘ f, r ∘ f, ha, hb, ?_⟩
  have hc : Tendsto f (𝓝 e₀) (𝓝 (f e₀)) := hf.self_of_nhds.continuousAt
  filter_upwards [hc.eventually hev, hf] with e he hfe
  obtain ⟨h1, h2, h3, h4, h5⟩ := he
  refine ⟨h4, h5, _, _, h1.comp_hasFDerivAt e hfe.hasFDerivAt,
    h2.comp_hasFDerivAt e hfe.hasFDerivAt, ?_⟩
  convert h3.comp_hasFDerivAt e hfe.hasFDerivAt using 1
  ext <;> simp <;> ring

end ExtendedBloch
