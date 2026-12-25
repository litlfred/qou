import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.FreeResolution
import MathlibExt.DGBimodule.ReesAuslander

/-!
# A free cover of a complex of bimodules

`exists_cover`: every complex `Y` of graded bimodules is the image of a complex `P` whose underlying bimodule is free, with basis
elements only in degrees where `Y` is not zero. If `L` is graded in nonnegative degrees with parts projective over `R`, then the
parts of `P` are projective over `R`.
-/

set_option autoImplicit false

open DirectSum TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- A graded algebra with projective parts is projective. -/
theorem projective_of_parts (h : IsGradedAlg 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) : Module.Projective R L := by
  have : ∀ i, Module.Projective R ((reg h).gr i) := fun i => by
    by_cases hi : i.1 = 0
    · have e : (reg h).gr i = 𝓛 i.2 := by
        obtain ⟨p, g⟩ := i
        obtain rfl : p = 0 := hi
        exact inZero_zero 𝓛 g
      rw [e]; exact hp i.2
    · have e : (reg h).gr i = ⊥ := by
        rw [eq_bot_iff]; intro x hx
        obtain ⟨h0, -⟩ | h0 := mem_inZero (p := i.1) (g := i.2) hx
        · exact (hi h0).elim
        · exact (Submodule.mem_bot R).2 h0
      rw [e]; infer_instance
  obtain ⟨E, r, h1, -⟩ := exists_coordinates this
  exact Module.Projective.of_split (R := R) (P := L) E r (LinearMap.ext h1)

/-- A direct sum of copies of a projective module is projective. -/
theorem projective_finsupp (I M : Type*) [AddCommGroup M] [Module R M] [Module.Projective R M] : Module.Projective R (I →₀ M) := by
  refine Module.Projective.of_lifting_property'' fun f hf => ?_
  choose g hg using fun i : I => Module.projective_lifting_property f (Finsupp.lsingle i : M →ₗ[R] I →₀ M) hf
  exact ⟨Finsupp.lsum R g, Finsupp.lhom_ext' fun i => LinearMap.ext fun m => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Finsupp.lsingle_apply, Finsupp.lsum_single]
    exact LinearMap.congr_fun (hg i) m⟩

/-- Homogeneous parts of a projective graded module are projective. -/
theorem projective_part {ι M : Type*} [DecidableEq ι] [AddCommGroup M] [Module R M] [Module.Projective R M] {gr : ι → Submodule R M}
    (h : IsInternal gr) (i : ι) : Module.Projective R (gr i) :=
  Module.Projective.of_split (R := R) (gr i).subtype ((proj h i).codRestrict (gr i) (proj_mem h i))
    (LinearMap.ext fun x => Subtype.ext (proj_same h x.2))

/-- The tensor product of two algebras graded in nonnegative degrees is zero in negative degrees. -/
theorem frGr_neg (hn : ∀ n < 0, 𝓛 n = ⊥) {n : ℤ} (hlt : n < 0) {x : Fr R L Lᵐᵒᵖ} (hx : x ∈ frGr 𝓛 (opGr 𝓛) n) : x = 0 := by
  have := frGr_induction (f := LinearMap.id) (K := ⊥) (fun i j hij a ha b hb => ?_) hx
  · exact (Submodule.mem_bot R).1 this
  · refine (Submodule.mem_bot R).2 ?_
    change fr R a b = 0
    obtain h | h : i < 0 ∨ j < 0 := by omega
    · rw [hn i h, Submodule.mem_bot] at ha; rw [ha]; exact zero_tmul _ _
    · rw [mem_opGr, hn j h, Submodule.mem_bot] at hb; rw [show b = 0 from unop_injective hb]; exact tmul_zero _ _

/-- **A free cover.** -/
theorem exists_cover (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (hp : ∀ n, Module.Projective R (𝓛 n)) (Y : Bi 𝓛) :
    ∃ (P : Bi 𝓛) (π : BiCpx.Hom P Y), Function.Surjective π.f ∧ (∀ i, Module.Projective R (P.gr i)) ∧
      (∀ p, (∀ g, Y.gr (p, g) = ⊥) → ∀ g, P.gr (p, g) = ⊥) ∧
      ∀ e, (∀ p g, g < e → Y.gr (p, g) = ⊥) → ∀ p g, g < e → P.gr (p, g) = ⊥ := by
  let I : Type u := {t : (ℤ × ℤ) × Y.X // t.2 ∈ Y.gr t.1 ∧ t.2 ≠ 0}
  let c : I → ℤ := fun i => i.1.1.1
  let γ : I → ℤ := fun i => i.1.1.2
  have hd : ∀ i : I, Y.d i.1.2 ∈ Y.gr (c i + 1, γ i) := fun i => Y.d_mem i.2.1
  have hw : ∀ i : I, ∃ w : FrI R L Lᵐᵒᵖ I, (Y.d i.1.2 = 0 ∧ w = 0) ∨
      ∃ h0 : Y.d i.1.2 ≠ 0, w = bas R L Lᵐᵒᵖ (⟨((c i + 1, γ i), Y.d i.1.2), hd i, h0⟩ : I) := fun i => by
    by_cases h0 : Y.d i.1.2 = 0
    · exact ⟨0, Or.inl ⟨h0, rfl⟩⟩
    · exact ⟨_, Or.inr ⟨h0, rfl⟩⟩
  choose w hw using hw
  have hop : (1 : Lᵐᵒᵖ) ∈ opGr 𝓛 0 := h.one_mem
  have h1 : ∀ i, w i ∈ freeGr 𝓛 (opGr 𝓛) c γ (c i + 1, γ i) := fun i => by
    obtain ⟨-, e⟩ | ⟨h0, e⟩ := hw i
    · rw [e]; exact zero_mem _
    · rw [e]; exact bas_mem c γ h.one_mem hop (⟨((c i + 1, γ i), Y.d i.1.2), hd i, h0⟩ : I)
  have h2 : ∀ i, ext w (w i) = 0 := fun i => by
    obtain ⟨-, e⟩ | ⟨h0, e⟩ := hw i
    · rw [e, map_zero]
    · rw [e, ext_bas]
      obtain ⟨-, e'⟩ | ⟨h0', -⟩ := hw ⟨((c i + 1, γ i), Y.d i.1.2), hd i, h0⟩
      · exact e'
      · exact (h0' (Y.d_d _)).elim
  let y : I → Y.X := fun i => i.1.2
  have h3 : ∀ i, ext y (w i) = Y.d (y i) := fun i => by
    obtain ⟨h0, e⟩ | ⟨h0, e⟩ := hw i
    · rw [e, map_zero]; exact h0.symm
    · rw [e, ext_bas]
  let P : Bi 𝓛 := freeCpx' c γ h.internal (opGr_internal h.internal) h.mul_mem h.op.mul_mem w h1 h2
  let π : BiCpx.Hom P Y :=
    { f := ext y
      left := ext_left y
      right := ext_right y
      mem := fun {i x} hx => by
        have := ext_mem (N := Y.gr) c γ Y.left_mem Y.right_mem (m := y) (k := 0) (l := 0)
          (fun i => by rw [add_zero, add_zero]; exact i.2.1) (p := i.1) (g := i.2) hx
        rwa [add_zero, add_zero] at this
      comm := fun x => LinearMap.congr_fun (frI_ext (f := ext y ∘ₗ ext w) (g := Y.d ∘ₗ ext y) fun i a b => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, ext_left, ext_right, ext_bas, ext_left, ext_right, h3, ext_left, ext_right,
          ext_bas, Y.d_left, Y.d_right]) x }
  haveI := projective_of_parts h hp
  haveI : Module.Projective R Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R)
  haveI : Module.Projective R (Fr R L Lᵐᵒᵖ) := inferInstanceAs (Module.Projective R (L ⊗[R] Lᵐᵒᵖ))
  haveI : Module.Projective R P.X := projective_finsupp I (Fr R L Lᵐᵒᵖ)
  have hbot : ∀ j : ℤ × ℤ, (∀ i : I, c i = j.1 → j.2 < γ i) → P.gr j = ⊥ := fun j hj => by
    rw [eq_bot_iff]
    intro x hx
    let x' : FrI R L Lᵐᵒᵖ I := x
    suffices h0 : x' = 0 from (Submodule.mem_bot R).2 h0
    refine Finsupp.ext fun i => ?_
    have hxi : x' i ∈ cellGr 𝓛 (opGr 𝓛) c γ i j := hx i
    by_cases hc : c i = j.1
    · rw [cellGr, if_pos hc] at hxi
      exact frGr_neg hn (sub_neg.2 (hj i hc)) hxi
    · rw [cellGr, if_neg hc] at hxi
      exact (Submodule.mem_bot R).1 hxi
  refine ⟨P, π, fun z => ?_, fun i => projective_part P.internal i, fun p hY g => hbot _ fun i hi => ?_,
    fun e hY p g hg => hbot _ fun i _ => ?_⟩
  · refine induction Y.internal (p := fun z => ∃ x, π.f x = z) ⟨0, map_zero _⟩ (fun a b ⟨x, hx⟩ ⟨x', hx'⟩ =>
      ⟨x + x', by rw [map_add, hx, hx']⟩) (fun i z hz => ?_) z
    by_cases h0 : z = 0
    · exact ⟨0, by rw [h0, map_zero]⟩
    · exact ⟨bas R L Lᵐᵒᵖ (⟨(i, z), hz, h0⟩ : I), ext_bas y _⟩
  · have h4 := i.2.1
    rw [show i.1.1 = (p, i.1.1.2) from Prod.ext hi rfl, hY, Submodule.mem_bot] at h4
    exact (i.2.2 h4).elim
  · by_contra hlt
    have h4 := i.2.1
    rw [show i.1.1 = (i.1.1.1, i.1.1.2) from rfl, hY _ _ (lt_of_le_of_lt (not_lt.1 hlt) hg), Submodule.mem_bot] at h4
    exact (i.2.2 h4).elim

end MathlibExt.DGBimodule
