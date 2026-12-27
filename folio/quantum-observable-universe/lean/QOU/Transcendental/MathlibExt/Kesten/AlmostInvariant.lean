import QOU.Transcendental.MathlibExt.Kesten.InvariantVectors
import MathlibExt.CompactQuantum.DirectSum

/-!
# Almost invariant vectors make a compact quantum group amenable

Let the coefficients of a unitary corepresentation `u` of dimension `n` generate `A`. If `L²` of the
Haar state has vectors `x` with `n ‖x‖² - Re ⟨x, χ(u) x⟩ ≤ δ ‖x‖²` for every `δ > 0`, then `‖π(a)‖ ≤
‖λ(a)‖` for every *-representation `π` of `A`: the reduced norm is the full norm.

The defect of `x` bounds `‖p x - ε(p) x‖` for finitely many `p` at once (`exists_common_defect`), so
this is `norm_le_norm_lam_of_invariant`.

Archimedean step: T3 norm_le_norm_lam

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1.
-/

set_option autoImplicit false

open Finset TensorProduct Coalgebra MathlibExt.CompactQuantum

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- If `L²` has almost invariant vectors for a corepresentation that generates `A`, every
*-representation of `A` is bounded by the regular one. -/
theorem norm_le_norm_lam (V : G.GNS) {ι : Type w} [Fintype ι] [DecidableEq ι]
    {u : UnitaryCorep ℂ A ι} (hu : Generates u) (h : ∀ δ > 0, ∃ x : A, x ≠ 0 ∧
      Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x)
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (π : A →⋆ₐ[ℂ] (H →L[ℂ] H)) (a : A) : ‖π a‖ ≤ ‖V.lam a‖ := by
  refine norm_le_norm_lam_of_invariant V (fun T η hη => ?_) π a
  obtain ⟨δ, n, hδ, hn, h1⟩ :=
    G.exists_common_defect T (fun p _ => G.tame hu p) η 1 hη one_pos
  obtain ⟨x, hx, hxδ⟩ := h (δ / n) (div_pos hδ hn)
  refine ⟨x, hx, fun p hp => ?_⟩
  rw [div_mul_eq_mul_div, le_div_iff₀ hn, mul_comm] at hxδ
  simpa only [one_mul] using h1 x hxδ p hp

end MathlibExt.CompactQuantumGroup
