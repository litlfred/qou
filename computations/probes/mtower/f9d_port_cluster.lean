import Mathlib.Algebra.Algebra.Hom
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# F9d (a): the per-port fidelity obeys cluster decomposition

`ι : A →ₐ B` is the slot embedding, `τ : B →ₗ 𝕜` the trace on the whole word, `τ₃ : A →ₗ 𝕜` the slot trace,
and `dag : A →ₗ A` the def's word reversal. A *conditional expectation* of `W` onto the slot is any `X : A` with
`τ (ι X * ι a) = τ (W * ι a)` for all `a : A`.

* `condExp_unique`: if the slot pairing is nondegenerate, the conditional expectation is unique.
* `condExp_of_factor`: if the trace factorises across the slot (the split word `W = ⊗ W_j`:
  `τ (W * ι a) = c * τ (ι Y * ι a)` with `c = ∏_{j ≠ i} τ(W_j)`), then `c • Y` is the conditional expectation.
* `rhat_smul`: the paired fidelity `R̂(X) = τ₃(X† X)/τ₃(X)²` is invariant under nonzero scaling.
* `port_cluster`: hence the port fidelity of a split word equals the fidelity of the piece, exactly.
-/

namespace F9d

variable {𝕜 A B : Type*} [Field 𝕜] [Ring A] [Ring B] [Algebra 𝕜 A] [Algebra 𝕜 B]

def IsCondExp (ι : A →ₐ[𝕜] B) (τ : B →ₗ[𝕜] 𝕜) (W : B) (X : A) : Prop :=
  ∀ a : A, τ (ι X * ι a) = τ (W * ι a)

def rhat (τ₃ : A →ₗ[𝕜] 𝕜) (dag : A →ₗ[𝕜] A) (X : A) : 𝕜 :=
  τ₃ (dag X * X) / τ₃ X ^ 2

theorem condExp_unique (ι : A →ₐ[𝕜] B) (τ : B →ₗ[𝕜] 𝕜)
    (hnd : ∀ X : A, (∀ a : A, τ (ι X * ι a) = 0) → X = 0)
    {W : B} {X X' : A} (hX : IsCondExp ι τ W X) (hX' : IsCondExp ι τ W X') : X = X' := by
  have : X - X' = 0 := hnd _ (fun a => by
    rw [map_sub, sub_mul, map_sub, hX a, hX' a, sub_self])
  exact sub_eq_zero.mp this

theorem condExp_of_factor (ι : A →ₐ[𝕜] B) (τ : B →ₗ[𝕜] 𝕜) {W : B} {Y : A} (c : 𝕜)
    (hfac : ∀ a : A, τ (W * ι a) = c * τ (ι Y * ι a)) : IsCondExp ι τ W (c • Y) := by
  intro a
  rw [hfac a, map_smul, smul_mul_assoc, map_smul, smul_eq_mul]

theorem rhat_smul (τ₃ : A →ₗ[𝕜] 𝕜) (dag : A →ₗ[𝕜] A) (Y : A) {c : 𝕜} (hc : c ≠ 0) :
    rhat τ₃ dag (c • Y) = rhat τ₃ dag Y := by
  unfold rhat
  simp only [map_smul, smul_mul_smul_comm, smul_eq_mul]
  by_cases h : τ₃ Y = 0
  · simp [h]
  · field_simp

/-- Cluster decomposition for the port fidelity: on a split word the port sees exactly its own piece. -/
theorem port_cluster (ι : A →ₐ[𝕜] B) (τ : B →ₗ[𝕜] 𝕜) (τ₃ : A →ₗ[𝕜] 𝕜) (dag : A →ₗ[𝕜] A)
    (hnd : ∀ X : A, (∀ a : A, τ (ι X * ι a) = 0) → X = 0)
    {W : B} {Y X : A} {c : 𝕜} (hc : c ≠ 0)
    (hfac : ∀ a : A, τ (W * ι a) = c * τ (ι Y * ι a)) (hX : IsCondExp ι τ W X) :
    rhat τ₃ dag X = rhat τ₃ dag Y := by
  rw [condExp_unique ι τ hnd hX (condExp_of_factor ι τ c hfac), rhat_smul τ₃ dag Y hc]

/-- Per-strand ports are degenerate: when the slot algebra is the scalars (a single strand carries no braid
letter), the conditional expectation is a scalar `c • 1`, and its paired fidelity is `1` whatever the word. -/
theorem rhat_scalar (τ₃ : A →ₗ[𝕜] 𝕜) (dag : A →ₗ[𝕜] A) (h1 : τ₃ 1 = 1) (hd : dag 1 = 1)
    {c : 𝕜} (hc : c ≠ 0) : rhat τ₃ dag (c • (1 : A)) = 1 := by
  rw [rhat_smul τ₃ dag 1 hc]
  unfold rhat
  rw [hd, one_mul, h1]
  norm_num

end F9d

#print axioms F9d.port_cluster
#print axioms F9d.rhat_scalar
