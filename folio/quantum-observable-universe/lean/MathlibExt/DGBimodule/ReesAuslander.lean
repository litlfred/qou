import MathlibExt.DGBimodule.AuslanderDescent
import MathlibExt.DGBimodule.DualUnique

/-!
# The Auslander condition for the filtered algebra
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

theorem IsGradedAlg.op {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
    {𝓛 : G → Submodule R L} (h : IsGradedAlg 𝓛) : IsGradedAlg (opGr 𝓛) where
  internal := opGr_internal h.internal
  one_mem := h.one_mem
  mul_mem {g k a b} ha hb := by
    rw [mem_opGr] at ha hb ⊢; rw [add_comm]; exact h.mul_mem hb ha

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯}

/-- **An Auslander dualizing complex on whose cohomology `s` and `t` act in the same way is Auslander at `s = 1`, `t = 1`.** -/
theorem BiCpx.IsAuslander.dehom [IsNoetherianRing S] [IsNoetherianRing T] (h𝒜 : IsGradedAlg 𝒜) (hℬ : IsGradedAlg ℬ)
    (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ()) (h : X.IsAuslander) (hX : X.IsDualizing) (hst : Same X s t) :
    (DGBimodule.dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT).IsAuslander := by
  obtain ⟨f1, f2, J, hJ, hl, hr⟩ := hX
  obtain ⟨I, hI, a1, a2⟩ := h
  have hJI : BiCpx.QIso J I := hJ.qiso.symm.trans hI.qiso
  have dl := hl.of_qiso hS hJ.left hJ.bounded hI.left hI.bounded hJI
  have dr := BiCpx.DualLeft.of_qiso (I := J.swap) (J := I.swap) hT hJ.right hJ.bounded hI.right hI.bounded hJI.swap hr
  have hsI : Same I s t := (Same.iff hI.qiso s t).1 hst
  have hI' := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT I
  exact ⟨_, ⟨QIso.dehom hS hT hI.qiso, hI'.bounded hI.bounded, hI'.injectiveLeft hA hI.left,
    hI'.swap.injectiveLeft hB hI.right⟩, hI'.auslanderLeft h𝒜 hA hB hI.left hI.bounded (FGLeft.of_qiso hI.qiso.swap f2)
      hsI dl a1, hI'.swap.auslanderLeft hℬ hB hA hI.right hI.bounded (FGLeft.of_qiso hI.qiso f1) hsI.swap dr a2⟩

end MathlibExt.DGBimodule

namespace MathlibExt.RigidDual.RingFiltration

open DGBimodule

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {Φ : RingFiltration R A}

/-- **The complex `(X at t = 1)[-1]` is Auslander** if `X` is an Auslander rigid dualizing complex over the Rees algebra. -/
theorem specialize_isAuslander [IsNoetherianRing Φ.Rees] [IsNoetherianRing Φ.Reesᵐᵒᵖ] (hΦ : ∀ a : A, ∃ n, a ∈ Φ.F n)
    {X : Bi Φ.reesGr} (hX : IsRigidDualizing rees_graded X) (hA : X.IsAuslander) : (specialize hΦ X).IsAuslander :=
  (BiCpx.IsAuslander.dehom triv_graded triv_graded.op
    (fun _ => Submodule.mem_top) (fun _ => Submodule.mem_top) hA hX.1 (same_T hX)).shift (-1)

end MathlibExt.RigidDual.RingFiltration
