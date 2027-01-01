import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination

/-!
# The trace of a cup after a cap

Let `cap : M → M'` and `cup : M' → M` be maps of finite free modules with `cap ∘ cup = d`. The
trace is cyclic, so `cup ∘ cap` has trace `d · rank M'`.

* `trace_cup_cap`: that trace.
* `trace_conj`: conjugating by an automorphism of `M` (carrying the pair by a braid) keeps it.
* `share_eq_rank_ratio`: the share `s`, defined by `trace (cup ∘ cap) = s · trace (d · 1)`, is the
  ratio of the ranks: `rank M' = s · rank M`.
* `four_strands`: on four closed two-state strands (`rank M = catalan 2`, `rank M' = catalan 1`) the
  share is `1/2`, for an explicit cup and cap and every loop value `d ≠ 0`.

Use: `QOU/Nuclear/BondShareClosedStrands.lean`. The cup-cap factorisation of a Temperley-Lieb
generator is standard [temperley-lieb1971], [jones1983], [kauffman1987].
-/

set_option autoImplicit false

namespace BraidKnotOctonion.CupCapTrace

variable {R M M' : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [AddCommGroup M'] [Module R M']

/-- **The trace of one bond** is the loop value times the rank of the module of the other strands. -/
theorem trace_cup_cap [Module.Free R M] [Module.Finite R M] [Module.Free R M'] [Module.Finite R M']
    [StrongRankCondition R] (cup : M' →ₗ[R] M) (cap : M →ₗ[R] M') (d : R)
    (h : cap ∘ₗ cup = d • LinearMap.id) :
    LinearMap.trace R M (cup ∘ₗ cap) = d * (Module.finrank R M' : R) := by
  rw [LinearMap.trace_comp_comm', h, map_smul, LinearMap.trace_id, smul_eq_mul]

/-- **Carrying the bond by a braid** keeps its trace. -/
theorem trace_conj (b : M ≃ₗ[R] M) (e : M →ₗ[R] M) :
    LinearMap.trace R M (b.conj e) = LinearMap.trace R M e :=
  LinearMap.trace_conj' e b

/-- **The share of a bond is the ratio of the two ranks.** -/
theorem share_eq_rank_ratio [IsDomain R] [Module.Free R M] [Module.Finite R M] [Module.Free R M']
    [Module.Finite R M'] (cup : M' →ₗ[R] M) (cap : M →ₗ[R] M') {d s : R} (hd : d ≠ 0)
    (h : cap ∘ₗ cup = d • LinearMap.id)
    (hs : LinearMap.trace R M (cup ∘ₗ cap) = s * LinearMap.trace R M (d • LinearMap.id)) :
    (Module.finrank R M' : R) = s * Module.finrank R M := by
  rw [trace_cup_cap cup cap d h, map_smul, LinearMap.trace_id, smul_eq_mul] at hs
  exact mul_left_cancel₀ hd (by linear_combination hs)

/-- Four strands: the cup `1 ↦ (1, 0)` and the cap `(x, y) ↦ d x + y` give a bond of share `1/2`. -/
theorem four_strands [IsDomain R] {d s : R} (hd : d ≠ 0)
    (hs : LinearMap.trace R (R × R) (LinearMap.inl R R R ∘ₗ
        (d • LinearMap.fst R R R + LinearMap.snd R R R))
      = s * LinearMap.trace R (R × R) (d • LinearMap.id)) :
    Module.finrank R (R × R) = catalan 2 ∧ Module.finrank R R = catalan 1 ∧ s * 2 = 1 := by
  have h := share_eq_rank_ratio (LinearMap.inl R R R) (d • LinearMap.fst R R R + LinearMap.snd R R R)
    hd (by ext; simp) hs
  have h2 : Module.finrank R (R × R) = 2 := by rw [Module.finrank_prod, Module.finrank_self]
  rw [h2, Module.finrank_self] at h
  exact ⟨by rw [h2, catalan_two], by simp, by push_cast at h; exact h.symm⟩

end BraidKnotOctonion.CupCapTrace
