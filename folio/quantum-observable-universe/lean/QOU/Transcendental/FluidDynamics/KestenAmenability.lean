import QOU.Transcendental.MathlibExt.Kesten.Banica
import QOU.Transcendental.MathlibExt.Kesten.Group
import QOU.Transcendental.MathlibExt.Kesten.HalfLine
import QOU.Transcendental.MathlibExt.Kesten.SUq2

/-!
# Kesten's theorem for fusion graphs, groups and compact quantum groups

`kesten_amenability`: `prop:kesten-amenability`. The proofs are in `MathlibExt.WeightedGraph.Cheeger`
and `QOU.Transcendental.MathlibExt.Kesten`.

-- Ref: [kesten1959]; [popa1994]; [banica1998-quantum-subfactors] Theorem 6.1, Corollary 6.2.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics

open MathlibExt MathlibExt.WeightedGraph MathlibExt.PositiveHaarAlgebra
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.AlgebraicSubstrate.OqSU2.CompactQuantumGroup

universe u v w

/-- **`prop:kesten-amenability`.** Norms are operator norms on `ℓ²`, over `ℝ` or `ℂ`.

1. The norm of a weighted graph is the supremum of the Rayleigh quotients of the finitely supported
   vectors, and it is at most `D`.
2. It equals `D` exactly when there are finite sets with arbitrarily small boundary.
3. This holds exactly when there is a reversible mean.
4. For a symmetric weight with generating support on a group, the norm of `∑ w(s) ρ(s)` is `∑ w(s)`
   exactly when the group has a left-invariant mean.
5. The half-line has norm `2` for every `q > 0`; with the weights `[n + 1]_q` it is amenable
   exactly when `q = 1`.
6. A compact quantum group is coamenable exactly when the fusion graph of a generating unitary
   corepresentation with self-adjoint character has norm its dimension. If the dimension is `2` and
   the graph is the half-line, it is coamenable.
7. For real `q ≠ 0, ±1`, `SU_q(2)` is a compact quantum group. Its irreducible corepresentations
   `U^n` have dimension `n + 1`, the coefficients of `U^1` generate, the fusion graph of `U^1` is the
   half-line with norm `2`, and `SU_q(2)` is coamenable. -/
theorem kesten_amenability (𝕜 : Type*) [RCLike 𝕜] :
    (∀ (I : Type u) [DecidableEq I] [Nonempty I] (G : WeightedGraph I ℝ),
      (IsLUB {t : ℝ | ∃ x : I →₀ ℝ, x ≠ 0 ∧ t = ip x (G.op x) / ip x x} ‖G.l2op 𝕜‖ ∧
        ‖G.l2op 𝕜‖ ≤ G.D) ∧
      (‖G.l2op 𝕜‖ = G.D ↔
        ∀ ε : ℝ, 0 < ε → ∃ S : Finset I, S.Nonempty ∧ G.boundary S ≤ ε * G.mass S) ∧
      (‖G.l2op 𝕜‖ = G.D ↔ ∃ μ : Mean I, G.Reversible μ)) ∧
    (∀ (Γ : Type u) [Group Γ] [DecidableEq Γ] (w : Γ →₀ ℝ) (h0 : ∀ s, 0 ≤ w s)
        (hs : ∀ s, w s⁻¹ = w s), Subgroup.closure (w.support : Set Γ) = ⊤ →
      (∀ (x : lp (fun _ : Γ => 𝕜) 2) (g : Γ),
        (cayley w h0 hs).l2op 𝕜 x g = ∑ s ∈ w.support, (w s : 𝕜) * x (g * s)) ∧
      (‖(cayley w h0 hs).l2op 𝕜‖ = (w.sum fun _ n => n) ↔
        ∃ μ : Mean Γ, ∀ (s : Γ) (f : Γ → ℝ), Bdd f → μ.toFun (fun g => f (s * g)) = μ.toFun f)) ∧
    (∀ (q : ℝˣ) (hq : 0 < (q : ℝ)), ‖(halfLine q hq).l2op 𝕜‖ = 2 ∧ ((halfLine q hq).Amenable ↔ q = 1)) ∧
    (∀ (A : Type u) [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
        (G : CompactQuantumGroup.{u, v, w} A) (ι : Type w) [Fintype ι] [DecidableEq ι]
        (U : UnitaryCorep ℂ A ι) (hχ : star U.character = U.character), Generates U →
      (G.Coamenable ↔ ‖(G.fusionGraph hχ).l2op 𝕜‖ = Fintype.card ι) ∧
      (Fintype.card ι = 2 → ∀ e : G.Irr ≃ ℕ, (∀ a b, (G.fusionGraph hχ).N a b =
        if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) → G.Coamenable)) ∧
    (∀ Q : GenericReal, ∃ (G : CompactQuantumGroup.{0, 0, 0} (OqSU2 ℂ (SUq2.param Q).q))
        (U : UnitaryCorep ℂ (OqSU2 ℂ (SUq2.param Q).q) (Fin 2)) (hχ : star U.character = U.character)
        (e : G.Irr ≃ ℕ), G.haar = QOU.AlgebraicSubstrate.OqSU2.haarState (SUq2.param Q).q ∧
      (∀ a, Fintype.card (G.J a) = e a + 1) ∧ (∀ a, e a = 1 → G.chi a = U.character) ∧
      Generates U ∧
      (∀ a b, (G.fusionGraph hχ).N a b = if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) ∧
      ‖(G.fusionGraph hχ).l2op 𝕜‖ = 2 ∧ G.Coamenable) :=
  ⟨fun _ _ _ G => ⟨G.kesten_norm.1, G.kesten_norm.2.trans
        ⟨fun h ε hε => by simpa only [one_mul] using h ε 1 hε one_pos, fun h ε m hε hm => by
          obtain ⟨S, hne, hS⟩ := h (ε / m) (div_pos hε hm)
          rw [div_mul_eq_mul_div, le_div_iff₀ hm, mul_comm] at hS
          exact ⟨S, hne, hS⟩⟩,
      G.kesten_norm.2.trans amenable_iff_mean⟩,
    fun _ _ _ _ _ _ hgen => kesten_group hgen,
    fun _ hq => ⟨halfLine_norm 𝕜 hq, halfLine_amenable_iff hq⟩,
    fun _ _ _ _ _ G _ _ _ _ hχ hU => ⟨G.banica 𝕜 hU hχ,
      fun h2 e he => G.coamenable_of_halfLine hU hχ h2 e he⟩,
    fun Q => ⟨SUq2.suq2 Q, spin (SUq2.param Q) 1, star_character _, Equiv.refl ℕ, rfl,
      fun a => Fintype.card_fin _, fun a ha => by
        change (a : ℕ) = (1 : ℕ) at ha; subst ha; rfl,
      generates _, fusion _ _ _ _, SUq2.suq2_norm Q 𝕜, coamenable _ _ _ _⟩⟩

end QOU.FluidDynamics
