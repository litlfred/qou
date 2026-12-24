import QOU.Transcendental.MathlibExt.Kesten.Mean
import QOU.Transcendental.MathlibExt.Kesten.Norm

/-!
# Kesten's theorem for groups

Let `w` be a finitely supported, non-negative, symmetric weight on a group `Γ` whose support generates `Γ`. The operator
`∑ₛ w(s) ρ(s)` on `ℓ²(Γ)`, with `ρ` the right regular representation, is the operator of the Cayley graph of `w`. It has norm at most
`∑ₛ w(s)`.

`kesten_group`: the norm equals `∑ₛ w(s)` exactly when `Γ` is amenable, that is, when it has a left-invariant mean.

Archimedean step: T3 kesten_group

-- Ref: [kesten1959] Full Banach mean values on countable groups, Math. Scand. 7 (1959).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

/-- **Kesten's theorem.** Let `w` be a symmetric, non-negative, finitely supported weight whose support generates `Γ`. The operator of
the Cayley graph is `∑ₛ w(s) ρ(s)`, with `(ρ(s) x)(g) = x(g s)`. Its norm on `ℓ²(Γ)` is `∑ₛ w(s)` exactly when `Γ` is amenable. -/
theorem kesten_group {Γ : Type*} [Group Γ] [DecidableEq Γ] {𝕜 : Type*} [RCLike 𝕜] {w : Γ →₀ ℝ} {h0 : ∀ s, 0 ≤ w s}
    {hs : ∀ s, w s⁻¹ = w s} (hgen : Subgroup.closure (w.support : Set Γ) = ⊤) :
    (∀ (x : lp (fun _ : Γ => 𝕜) 2) (g : Γ), (cayley w h0 hs).l2op 𝕜 x g = ∑ s ∈ w.support, (w s : 𝕜) * x (g * s)) ∧
      (‖(cayley w h0 hs).l2op 𝕜‖ = (w.sum fun _ n => n) ↔ GroupAmenable Γ) := by
  constructor
  · intro x g
    change (w.equivMapDomain (Equiv.mulLeft g)).sum (fun b n => (n : 𝕜) * x b) = _
    rw [Finsupp.sum_equivMapDomain]
    rfl
  · rw [groupAmenable_iff_right]
    refine (cayley w h0 hs).kesten_norm.2.trans (amenable_iff_mean.trans ?_)
    exact exists_congr fun μ => cayley_reversible_iff hgen μ

end MathlibExt.WeightedGraph
