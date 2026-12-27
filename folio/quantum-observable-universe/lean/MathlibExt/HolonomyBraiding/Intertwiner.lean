import MathlibExt.HolonomyBraiding.Operators

/-!
# The `R`-matrix intertwines the automorphism of the Weyl algebra

`IsIntertwiner` is the condition on a linear map to intertwine the automorphism `R^W` at a crossing,
for the generators `y₁⁻¹`, `y₂`, `x₁`, `x₁ x₂` and for the preimages of `y₁⁻¹`, `y₂`.

-- Ref: [mcphail-snyder-reshetikhin2025] C. McPhail-Snyder, N. Reshetikhin, *The holonomy
-- braiding for `U_ξ(sl₂)` in terms of geometric quantum dilogarithms*, arXiv:2509.02354v2,
-- Proposition 2.3, §3.5 and §4.1.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} [NeZero N] {ψ : AddChar (ZMod N) Rˣ}

/-- A linear map which intertwines the automorphism of the Weyl algebra at the crossing. -/
structure IsIntertwiner (ψ : AddChar (ZMod N) Rˣ) (C : LogCrossing R)
    (T : Sq R N →ₗ[R] Sq R N) : Prop where
  y₁ : T ∘ₗ diag (fun n => ((C.b₁ * ψ n.1)⁻¹ : Rˣ)) =
    (diag (fun n => ((C.b₂' * ψ n.2)⁻¹ : Rˣ)) +
      (diag (fun n => ((C.b₁' * ψ n.1)⁻¹ : Rˣ)) -
        ((C.m₂⁻¹ : Rˣ) : R) • diag (fun n => ((C.b₂' * ψ n.2)⁻¹ : Rˣ))) ∘ₗ
          shift ((C.a₂'⁻¹ : Rˣ) : R) (0, -1)) ∘ₗ T
  y₂ : T ∘ₗ diag (fun n => (C.b₂ * ψ n.2 : Rˣ)) =
    (((C.m₁ / C.m₂ : Rˣ) : R) • diag (fun n => (C.b₁' * ψ n.1 : Rˣ)) +
      (diag (fun n => (C.b₂' * ψ n.2 : Rˣ)) -
        ((C.m₂⁻¹ : Rˣ) : R) • diag (fun n => (C.b₁' * ψ n.1 : Rˣ))) ∘ₗ
          shift (C.a₁' : R) (1, 0)) ∘ₗ T
  x₁ : T ∘ₗ shift (C.a₁ : R) (1, 0) =
    (shift (C.a₁' : R) (1, 0) ∘ₗ (LinearMap.id -
      shift ((C.a₁'⁻¹ : Rˣ) : R) (-1, 0) ∘ₗ diag (fun n => (C.b₁' * ψ n.1 : Rˣ)) ∘ₗ
        ((C.m₁ : R) • LinearMap.id - shift (C.a₁' : R) (1, 0)) ∘ₗ
          diag (fun n => ((C.b₂' * ψ n.2)⁻¹ : Rˣ)) ∘ₗ
            (shift (C.a₂' : R) (0, 1) - ((C.m₂⁻¹ : Rˣ) : R) • LinearMap.id))) ∘ₗ T
  x₂ : T ∘ₗ shift (C.a₁ : R) (1, 0) ∘ₗ shift (C.a₂ : R) (0, 1) =
    shift (C.a₁' : R) (1, 0) ∘ₗ shift (C.a₂' : R) (0, 1) ∘ₗ T
  y₁' : diag (fun n => ((C.b₁' * ψ n.1)⁻¹ : Rˣ)) ∘ₗ T =
    T ∘ₗ (((C.m₁ / C.m₂ : Rˣ) : R) • diag (fun n => ((C.b₂ * ψ n.2)⁻¹ : Rˣ)) +
      (diag (fun n => ((C.b₁ * ψ n.1)⁻¹ : Rˣ)) -
        (C.m₁ : R) • diag (fun n => ((C.b₂ * ψ n.2)⁻¹ : Rˣ))) ∘ₗ shift (C.a₂ : R) (0, 1))
  y₂' : diag (fun n => (C.b₂' * ψ n.2 : Rˣ)) ∘ₗ T =
    T ∘ₗ (diag (fun n => (C.b₁ * ψ n.1 : Rˣ)) +
      (diag (fun n => (C.b₂ * ψ n.2 : Rˣ)) - (C.m₁ : R) • diag (fun n => (C.b₁ * ψ n.1 : Rˣ))) ∘ₗ
        shift ((C.a₁⁻¹ : Rˣ) : R) (-1, 0))

/-- The `R`-matrix of a positive crossing. -/
def Coloring.rOp (C : Coloring ψ) (ν : Rˣ) : Sq R N →ₗ[R] Sq R N :=
  op fun n p => C.rmat ν n.1 n.2 p.1 p.2

omit [NeZero N] in
theorem Coloring.rmat_shift (C : Coloring ψ) (ν : Rˣ) (n₁ n₂ p₁ p₂ d : ZMod N) :
    C.rmat ν (n₁ - d) (n₂ - d) p₁ p₂ = C.rmat ν n₁ n₂ (p₁ + d) (p₂ + d) := by
  simp only [Coloring.rmat]
  rw [show n₂ - d - (n₁ - d) = n₂ - n₁ by ring, show p₂ - (n₁ - d) = p₂ + d - n₁ by ring,
    show n₂ - d - p₁ = n₂ - (p₁ + d) by ring, show p₂ + d - (p₁ + d) = p₂ - p₁ by ring]

omit [NeZero N] in
theorem diag_apply (d : ZMod N × ZMod N → Rˣ) (f : Sq R N) (q) : diag d f q = (d q : R) * f q := rfl

omit [NeZero N] in
theorem shift_apply (x : R) (d : ZMod N × ZMod N) (f : Sq R N) (q) :
    shift x d f q = x * f (q + d) := rfl

theorem Coloring.isIntertwiner (C : Coloring ψ) (ν : Rˣ) :
    IsIntertwiner ψ C.toLogCrossing (C.rOp ν) := by
  have hR : ∀ p, C.rOp ν (bas p) = fun q => (C.rmat ν p.1 p.2 q.1 q.2 : R) := fun p => op_single _ p
  constructor <;> refine ext_bas fun p q => ?_ <;>
    simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, LinearMap.id_apply, diag_bas, shift_bas, map_smul, map_add, map_sub, hR,
      Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, diag_apply, shift_apply,
      Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, add_zero, sub_zero, sub_neg_eq_add,
      ← sub_eq_add_neg, add_sub_cancel_right]
  · linear_combination C.rel_y₁ ν p.1 p.2 q.1 q.2
  · linear_combination C.rel_y₂ ν p.1 p.2 q.1 q.2
  · have h := C.a₁'.mul_inv
    have h' := C.rel_x₁ ν p.1 p.2 q.1 q.2
    linear_combination h' + (C.b₁' * ψ q.1 : Rˣ) * ((C.b₂' * ψ q.2)⁻¹ : Rˣ) *
      (C.m₁ * (C.rmat ν p.1 p.2 q.1 (q.2 + 1) * C.a₂' - C.rmat ν p.1 p.2 q.1 q.2 * (C.m₂⁻¹ : Rˣ)) -
        C.a₁' * (C.rmat ν p.1 p.2 (q.1 + 1) (q.2 + 1) * C.a₂' -
          C.rmat ν p.1 p.2 (q.1 + 1) q.2 * (C.m₂⁻¹ : Rˣ))) * h
  · rw [Coloring.rmat_shift]
    have : (C.a₁ : R) * C.a₂ = C.a₁' * C.a₂' := by
      rw [← Units.val_mul, ← Units.val_mul]; congr 1
      simp only [LogCrossing.a₁, LogCrossing.a₂, LogCrossing.a₁', LogCrossing.a₂']
      rw [mul_comm, div_mul_div_cancel, div_mul_div_cancel]
    linear_combination (C.rmat ν p.1 p.2 (q.1 + 1) (q.2 + 1) : R) * this
  · linear_combination C.rel_y₁' ν p.1 p.2 q.1 q.2
  · linear_combination C.rel_y₂' ν p.1 p.2 q.1 q.2

end MathlibExt.HolonomyBraiding
