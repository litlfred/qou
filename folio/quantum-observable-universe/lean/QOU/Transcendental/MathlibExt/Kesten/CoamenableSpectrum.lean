import QOU.Transcendental.MathlibExt.Kesten.CharacterVectors
import QOU.Transcendental.MathlibExt.Kesten.CounitSpectrum
import QOU.Transcendental.MathlibExt.Kesten.InvariantVectors
import QOU.Transcendental.MathlibExt.Kesten.ExtendFunctional

/-!
# Kyed, Theorem 4.4: coamenability and the spectra of all characters

A compact quantum group is coamenable if its counit extends to a continuous functional on the
reduced C*-algebra `A_red` (`GNS.IsCoamenable`). It is so exactly when the dimension of every
unitary corepresentation `u` is in the spectrum of `Re χ(u)` in `A_red`.

*Why.* If the counit is bounded, `n - Re χ(u)` has no inverse, since its counit is `0`
(`card_mem_spectrum`). Conversely let `T` be a finite set of coefficients. All its elements are
combinations of the coefficients of one corepresentation `u`, a direct sum (`exists_corep`). The
hypothesis for `u` gives almost invariant vectors for `u` (`exists_vector_of_mem_spectrum`), hence
for `T`. By `norm_le_norm_lam_of_invariant` every *-representation of `A` is bounded by the regular
one, in particular the counit.

The source uses states and the compactness of the state space in place of the vectors.

Archimedean step: T3 isCoamenable_iff_mem_spectrum

-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.4
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- The quantum group is coamenable: the counit extends continuously to the reduced C*-algebra. -/
def GNS.IsCoamenable (V : G.GNS) : Prop :=
  ∃ φ : V.Red →L[ℂ] ℂ, ∀ a, φ (V.toRed a) = counit (R := ℂ) a

/-- **Kyed, Theorem 4.4**, with the equivalent condition that the full and the reduced norm agree
(Theorem 4.3, (i) and (iii)). A compact quantum group is coamenable if and only if, for every
finite-dimensional unitary corepresentation `u`, its dimension is in the spectrum of `Re χ(u)` in
the reduced C*-algebra.

Cited result: arxiv-0704.1582v4#theorem:4.4 -/
theorem isCoamenable_iff_mem_spectrum (V : G.GNS) :
    (V.IsCoamenable ↔ ∀ (ι : Type w) [Fintype ι] [DecidableEq ι] (u : UnitaryCorep ℂ A ι),
      (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep))) ∧
    (V.IsCoamenable ↔ V.Amenable) := by
  have toSpec : V.IsCoamenable → ∀ (ι : Type w) [Fintype ι] [DecidableEq ι]
      (u : UnitaryCorep ℂ A ι),
      (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep)) := by
    rintro ⟨φ, hφ⟩ ι _ _ u
    exact card_mem_spectrum V (C := ‖φ‖) (fun a => hφ a ▸ φ.le_opNorm _) u
  have toAmen : (∀ (ι : Type w) [Fintype ι] [DecidableEq ι] (u : UnitaryCorep ℂ A ι),
      (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep))) → V.Amenable := by
    intro h H _ _ _ π a
    refine norm_le_norm_lam_of_invariant V (fun T η hη => ?_) π a
    obtain ⟨ι, _, _, u, hu⟩ := G.exists_corep T
    obtain ⟨δ, n, hδ, hn, h1⟩ :=
      G.exists_common_defect T (fun p hp => G.tame_of_mem_span (hu p hp)) η 1 hη one_pos
    obtain ⟨x, hx, hxδ⟩ := exists_vector_of_mem_spectrum V u (h ι u) (div_pos hδ hn)
    refine ⟨x, hx, fun p hp => ?_⟩
    rw [div_mul_eq_mul_div, le_div_iff₀ hn, mul_comm] at hxδ
    simpa only [one_mul] using h1 x hxδ p hp
  have toCoam : V.Amenable → V.IsCoamenable := by
    intro h
    haveI := G.nontrivial
    haveI : Nontrivial V.H := by
      refine ⟨V.vec 1, 0, fun h0 => ?_⟩
      have := V.inner_vec 1 1
      rw [h0, inner_zero_left, star_one, one_mul, G.haar_one] at this
      exact zero_ne_one this
    let π : A →⋆ₐ[ℂ] (V.H →L[ℂ] V.H) :=
      { (Algebra.ofId ℂ (V.H →L[ℂ] V.H)).comp (Bialgebra.counitAlgHom ℂ A) with
        map_star' := fun a => by
          show algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) (star a))
            = star (algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) a))
          rw [G.counit_star_all, algebraMap_star_comm] }
    have hb : ∀ a, ‖counit (R := ℂ) a‖ ≤ ‖V.lam a‖ := fun a => by
      have h1 := h V.H π a
      rwa [show π a = algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) a) from rfl, norm_algebraMap']
        at h1
    -- the counit on the image of `A`, extended by Hahn and Banach
    let L : A →ₗ[ℂ] V.Red :=
      { toFun := V.toRed
        map_add' := fun a b => Subtype.ext (map_add V.lam a b)
        map_smul' := fun c a => Subtype.ext (map_smul V.lam c a) }
    exact exists_functional_of_bound L (counit (R := ℂ)) 1 fun a => (one_mul ‖V.lam a‖).symm ▸ hb a
  exact ⟨⟨fun h ι _ _ u => toSpec h ι u, fun h => toCoam (toAmen h)⟩,
    ⟨fun h => toAmen (toSpec h), toCoam⟩⟩

end MathlibExt.CompactQuantumGroup
