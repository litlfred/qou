/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspWalkHolonomy
import QOU.Core.IdealGluingCycles


/-!
# QOU.Core.CuspLinkCycle — walking round a vertex of the cusp link

A vertex of the developed cusp link of the corner `(i, m)` is an edge `{m, x}` of the
tetrahedron `i`. The tiles round it are met by walking round that edge: take the flag
`φ = (i, k, l)` with `{k, l}` the other two vertices, and cross faces as `Gluing.next`
does. The cusp vertex is carried along by the vertex maps:

* `edgeCorner φ m s`: the corner after `s` steps; its tetrahedron is that of
  `G.next^[s] φ` (`edgeCorner_fst`), and its vertex stays off the flag's two labels
  (`edgeCorner_ne`), so every step is a legal cusp-walk step.
* `cuspReach_edgeCorner`: the walk round the edge is a cusp walk, with holonomy the edge
  holonomy `cycleHol`.
* `edgeCorner_closed`: when the edge cycle closes with trivial holonomy (the edge condition
  of Poincaré's theorem) and the four vertex lines of each tetrahedron are distinct, the
  walk comes back to the starting corner: the tiles round the link vertex close up.

Ring arithmetic and the combinatorics of the gluing.

-- Ref: [thurston1978] Ch. 4 (the edge condition; developing round an edge)
-/

namespace QOU.Core.CuspLinkCycle

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.CuspWalk
open QOU.Core.CuspWalkHolonomy QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.EdgeCycleDevelop

variable {n : ℕ} (G : Gluing n)

/-- The corner reached after `s` steps round the edge of the flag `φ`, starting from the
vertex `m` of `φ.1`. -/
def edgeCorner (φ : Flag n) (m : Fin 4) : ℕ → Fin n × Fin 4
  | 0 => (φ.1, m)
  | s + 1 => ((G.partner (G.next^[s] φ).1 (G.next^[s] φ).2.1).1,
      G.perm (G.next^[s] φ).1 (G.next^[s] φ).2.1 (edgeCorner φ m s).2)

theorem edgeCorner_fst (φ : Flag n) (m : Fin 4) (s : ℕ) :
    (edgeCorner G φ m s).1 = (G.next^[s] φ).1 := by
  cases s with
  | zero => rfl
  | succ s =>
    rw [Function.iterate_succ_apply']
    rfl

variable {G}

/-- The carried vertex stays off the two labels of the flag. -/
theorem edgeCorner_ne (hwf : G.WellFormed) (φ : Flag n) (m : Fin 4) (hk : m ≠ φ.2.1)
    (hl : m ≠ φ.2.2) (s : ℕ) :
    (edgeCorner G φ m s).2 ≠ (G.next^[s] φ).2.1 ∧ (edgeCorner G φ m s).2 ≠ (G.next^[s] φ).2.2 := by
  obtain ⟨-, -, -, hinv, -⟩ := hwf
  induction s with
  | zero => exact ⟨hk, hl⟩
  | succ s ih =>
    set ψ := G.next^[s] φ with hψ
    have hinj : ∀ a b, G.perm ψ.1 ψ.2.1 a = G.perm ψ.1 ψ.2.1 b → a = b := by
      intro a b h
      rw [← hinv ψ.1 ψ.2.1 a, ← hinv ψ.1 ψ.2.1 b, h]
    rw [Function.iterate_succ_apply']
    change G.perm ψ.1 ψ.2.1 (edgeCorner G φ m s).2 ≠ G.perm ψ.1 ψ.2.1 ψ.2.2 ∧
      G.perm ψ.1 ψ.2.1 (edgeCorner G φ m s).2 ≠ G.perm ψ.1 ψ.2.1 ψ.2.1
    exact ⟨fun h => ih.2 (hinj _ _ h), fun h => ih.1 (hinj _ _ h)⟩

/-- **The walk round an edge is a cusp walk**, with the edge holonomy. -/
theorem cuspReach_edgeCorner (hwf : G.WellFormed) {pair : Fin n → Fin 4 → SL2C}
    {c₀ : Fin n × Fin 4} (φ : Flag n) (m : Fin 4) (hk : m ≠ φ.2.1) (hl : m ≠ φ.2.2) {h : SL2C}
    (hr : CuspReach G pair c₀ (φ.1, m) h) (s : ℕ) :
    CuspReach G pair c₀ (edgeCorner G φ m s)
      (h * cycleHol G (fun x => pair x.1 x.2) φ s) := by
  induction s with
  | zero => simpa [cycleHol_zero, edgeCorner] using hr
  | succ s ih =>
    have hne := (edgeCorner_ne hwf φ m hk hl s).1
    have hst := CuspReach.step (G := G) (pair := pair) (G.next^[s] φ).2.1 hne.symm ih
    rw [edgeCorner_fst] at hst
    rw [cycleHol_succ, ← mul_assoc]
    exact hst

/-- **Round a closed edge cycle the walk comes back to its corner.** If the edge cycle of
`φ` closes after `N` steps with trivial holonomy, and no two vertex vectors of one
tetrahedron are proportional, the walk round the edge ends at the corner it started from. -/
theorem edgeCorner_closed (hwf : G.WellFormed) {pair : Fin n → Fin 4 → SL2C}
    (W : Fin n × Fin 4 → ℂ × ℂ) (ψ : Fin n × Fin 4 → ℂ) (hψ : ∀ c, ψ c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m) ∧
        d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
    (hnd : ∀ i a b (κ : ℂ), W (i, a) = κ • W (i, b) → a = b)
    {c₀ : Fin n × Fin 4} (φ : Flag n) (m : Fin 4) (hk : m ≠ φ.2.1) (hl : m ≠ φ.2.2) {h : SL2C}
    (hr : CuspReach G pair c₀ (φ.1, m) h) {N : ℕ} (hN : G.next^[N] φ = φ)
    (hhol : cycleHol G (fun x => pair x.1 x.2) φ N = 1) :
    edgeCorner G φ m N = (φ.1, m) := by
  have hrN := cuspReach_edgeCorner hwf φ m hk hl hr N
  rw [hhol, mul_one] at hrN
  have hfst : (edgeCorner G φ m N).1 = φ.1 := by rw [edgeCorner_fst, hN]
  obtain ⟨κ₁, h₁, -⟩ := cuspReach_vertex W ψ hψ hpv hrN
  obtain ⟨κ₂, h₂, hψ₂⟩ := cuspReach_vertex W ψ hψ hpv hr
  have hκ₂ : κ₂ ≠ 0 := by
    rintro rfl
    rw [zero_pow two_ne_zero, zero_mul] at hψ₂
    exact hψ _ hψ₂
  have hW : W (φ.1, (edgeCorner G φ m N).2) = (κ₁ * κ₂⁻¹) • W (φ.1, m) := by
    have e1 : linSL h (W (φ.1, (edgeCorner G φ m N).2)) = (κ₁ * κ₂⁻¹) • linSL h (W (φ.1, m)) := by
      have hc : edgeCorner G φ m N = (φ.1, (edgeCorner G φ m N).2) := Prod.ext hfst rfl
      rw [← hc, h₁, h₂, smul_smul, mul_assoc, inv_mul_cancel₀ hκ₂, mul_one]
    have := congrArg (linSL h⁻¹) e1
    rwa [linSL_inv_linSL, linSL_smul, linSL_inv_linSL] at this
  exact Prod.ext hfst (hnd _ _ _ _ hW)

end QOU.Core.CuspLinkCycle
