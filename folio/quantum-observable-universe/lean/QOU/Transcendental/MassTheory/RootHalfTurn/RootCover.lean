import QOU.Transcendental.MassTheory.RootHalfTurn.IsClosedMapRoot

/-!
# The roots of the colour cubic form a covering off the discriminant

`Curve` is the set of pairs `(x, z)` with `P(x, z) = 0`. The projection to `z` is a closed map with
finite fibres, and by the inverse function theorem it is a local homeomorphism where no two roots
meet. So it is a covering of the complement of the zero set of the discriminant `Δ`.

Archimedean step: T3 isCoveringMapOn_root
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set

/-- The linear map `(u, w) ↦ (a u + b w, w)` for `a ≠ 0`. -/
noncomputable def shear {a : ℂ} (b : ℂ) (ha : a ≠ 0) : (ℂ × ℂ) ≃L[ℂ] ℂ × ℂ :=
  LinearEquiv.toContinuousLinearEquiv
    { toFun := fun p => (a * p.1 + b * p.2, p.2)
      map_add' := fun p q => by ext <;> simp; ring
      map_smul' := fun s p => by ext <;> simp; ring
      invFun := fun p => (a⁻¹ * (p.1 - b * p.2), p.2)
      left_inv := fun p => by ext <;> simp [ha]
      right_inv := fun p => by ext <;> simp [ha] }

/-- **The roots are a covering** where the discriminant is not zero. -/
theorem isCoveringMapOn_root : IsCoveringMapOn rootProj {z | Δ z ≠ 0} := by
  have hfin : ∀ z, (rootProj ⁻¹' {z}).Finite := fun z => by
    refine Set.Finite.of_finite_image (f := fun e : Curve => e.1.1) ((finite_roots z).subset ?_) ?_
    · rintro _ ⟨e, he, rfl⟩
      have h2 : e.1.2 = z := he
      have := e.2
      rw [h2] at this
      exact this
    · intro e he e' he' h1
      exact Subtype.ext (Prod.ext h1
        ((show e.1.2 = z from he).trans (show e'.1.2 = z from he').symm))
  refine isClosedMap_root.isCoveringMapOn_of_isLocalHomeomorphOn (fun z _ => hfin z)
    fun e₀ he₀ => ?_
  have ha : PX e₀.1.1 e₀.1.2 ≠ 0 := fun h => he₀ (disc_of_critical _ _ e₀.2 h)
  let F : ℂ × ℂ → ℂ × ℂ := fun e => (P e.1 e.2, e.2)
  have hF : ContDiff ℂ 1 F := by unfold F P; fun_prop
  have hd : HasFDerivAt F (shear (Pz e₀.1.1 e₀.1.2) ha : ℂ × ℂ →L[ℂ] ℂ × ℂ) e₀.1 := by
    have h1 : HasFDerivAt (fun e : ℂ × ℂ => e.1) (ContinuousLinearMap.fst ℂ ℂ ℂ) e₀.1 :=
      hasFDerivAt_fst
    have h2 : HasFDerivAt (fun e : ℂ × ℂ => e.2) (ContinuousLinearMap.snd ℂ ℂ ℂ) e₀.1 :=
      hasFDerivAt_snd
    have hP := (((h1.pow 3).add ((h2.add_const 1).mul (h1.pow 2))).add
      ((((h2.pow 2).add h2).add_const 1).mul h1)).add
      ((((h2.pow 3).add (h2.pow 2)).add h2).add_const 1)
    refine ((hP.prodMk h2).congr_fderiv ?_).congr_of_eventuallyEq ?_
    · ext <;> simp [shear, PX, Pz] <;> ring
    · exact Filter.Eventually.of_forall fun e => rfl
  let Φ := hF.contDiffAt.toOpenPartialHomeomorph F hd one_ne_zero
  have hΦ : (Φ : ℂ × ℂ → ℂ × ℂ) = F := rfl
  have hmem : e₀.1 ∈ Φ.source := hF.contDiffAt.mem_toOpenPartialHomeomorph_source hd one_ne_zero
  have hinv : ∀ z, ((0 : ℂ), z) ∈ Φ.target → F (Φ.symm (0, z)) = (0, z) := fun z hz =>
    Φ.right_inv hz
  have hex : ∀ z, ∃ e : Curve, ((0 : ℂ), z) ∈ Φ.target → e.1 = Φ.symm (0, z) := fun z => by
    by_cases h : ((0 : ℂ), z) ∈ Φ.target
    · exact ⟨⟨Φ.symm (0, z), congrArg Prod.fst (hinv z h)⟩, fun _ => rfl⟩
    · exact ⟨e₀, fun h' => absurd h' h⟩
  choose inv hinv' using hex
  have hFe : ∀ e : Curve, F e.1 = (0, e.1.2) := fun e => Prod.ext e.2 rfl
  refine ⟨{ toFun := fun e => e.1.2
            invFun := inv
            source := Subtype.val ⁻¹' Φ.source
            target := (fun z => ((0 : ℂ), z)) ⁻¹' Φ.target
            map_source' := fun e he => by
              have := Φ.map_source he
              rwa [hΦ, hFe] at this
            map_target' := fun z hz => by
              change (inv z).1 ∈ Φ.source
              rw [hinv' z hz]; exact Φ.map_target hz
            left_inv' := fun e he => by
              have h1 := Φ.map_source he
              rw [hΦ, hFe] at h1
              refine Subtype.ext ?_
              rw [hinv' _ h1, ← hFe, ← hΦ]
              exact Φ.left_inv he
            right_inv' := fun z hz => by
              rw [hinv' z hz]
              exact congrArg Prod.snd (hinv z hz)
            open_source := Φ.open_source.preimage continuous_subtype_val
            open_target := Φ.open_target.preimage (by fun_prop)
            continuousOn_toFun := by fun_prop
            continuousOn_invFun := ?_ }, hmem, rfl⟩
  have hi : IsInducing (Subtype.val : Curve → ℂ × ℂ) := .subtypeVal
  exact hi.continuousOn_iff.mpr <| (Φ.continuousOn_symm.comp (f := fun z => ((0 : ℂ), z))
    (by fun_prop) fun z hz => hz).congr fun z hz => hinv' z hz

end QOU.Mass.RootHalfTurn
