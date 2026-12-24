import MathlibExt.DGBimodule.HomLeft
import MathlibExt.DGBimodule.Balanced

/-!
# Left linear maps from a torsion complex

`gammaHom h I`: the inclusion of the torsion part `Γ I` in `I`. If every element of `N` is torsion, a left linear map
from `N` to `I` has its values in `Γ I`, so `Hom_L(N, Γ I) → Hom_L(N, I)` is a quasi-isomorphism
(`homLeftPost_gammaHom_isQuasiIso`).
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The inclusion of the torsion part. -/
def gammaHom (h : IsGradedAlg 𝓛) (I : Bi 𝓛) : BiCpx.Hom (gammaLeft h I) I where
  f := (⨆ i, I.gr i ⊓ torsion 𝓛 I.X).subtype
  left _ _ := rfl
  right _ _ := rfl
  mem hx := hx.1
  comm _ := rfl

/-- **A left linear map from a torsion complex has its values in the torsion part.** -/
theorem exists_torsion_factor {h : IsGradedAlg 𝓛} {N I : Bi 𝓛} (hN : ∀ n : N.X, n ∈ torsion 𝓛 N.X) {φ : N.X →ₗ[R] I.X} {m g : ℤ}
    (hφ : IsMap N I φ m g) : ∃ φ' : N.X →ₗ[R] (gammaLeft h I).X, IsMap N (gammaLeft h I) φ' m g ∧
      ∀ x, (gammaHom h I).f (φ' x) = φ x := by
  have key : ∀ i, ∀ x ∈ N.gr i, φ x ∈ I.gr (i.1 + m, i.2 + g) ⊓ torsion 𝓛 I.X := fun i x hx => by
    refine ⟨hφ.deg i.1 i.2 x hx, ?_⟩
    obtain ⟨n, hn⟩ := hN x
    exact ⟨n, fun k hk a ha => by rw [← hφ.left, hn k hk a ha, map_zero]⟩
  have key2 : ∀ x, φ x ∈ ⨆ i, I.gr i ⊓ torsion 𝓛 I.X := fun x =>
    induction N.internal (p := fun x => φ x ∈ ⨆ i, I.gr i ⊓ torsion 𝓛 I.X) (by simp only [map_zero]; exact zero_mem _)
      (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
      (fun i x hx => Submodule.mem_iSup_of_mem (i.1 + m, i.2 + g) (key i x hx)) x
  exact ⟨φ.codRestrict _ key2, ⟨fun a x => Subtype.ext (hφ.left a x), fun p k x hx => key (p, k) x hx⟩, fun _ => rfl⟩

theorem homLeftPost_gammaHom_isQuasiIso (h : IsGradedAlg 𝓛) {N : Bi 𝓛} (I : Bi 𝓛) (hN : ∀ n : N.X, n ∈ torsion 𝓛 N.X) :
    (homLeftPost h.internal N (gammaHom h I)).IsQuasiIso := by
  have hinj : Function.Injective (homLeftPost h.internal N (gammaHom h I)).f := fun φ ψ e =>
    Subtype.ext (LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun (congrArg Subtype.val e) x))
  have hsurj : ∀ i, ∀ ψ ∈ (homLeft N I h.internal).gr i, ∃ φ, (homLeftPost h.internal N (gammaHom h I)).f φ = ψ := fun i ψ hψ => by
    obtain ⟨φ, a1, a2⟩ := exists_torsion_factor (h := h) hN (hl_isMap (m := i.1) (k := i.2) h.internal hψ)
    exact ⟨hlMk h.internal φ (mem_hlGr a1), Subtype.ext (LinearMap.ext a2)⟩
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i ψ hψ hd => ?_) fun i φ hφ hd ⟨z, hz⟩ => ?_
  · obtain ⟨φ, e⟩ := hsurj i ψ hψ
    exact ⟨φ, hinj (by rw [(homLeftPost h.internal N (gammaHom h I)).comm, e, hd, map_zero]), 0, by rw [e, map_zero, add_zero]⟩
  · obtain ⟨w, hw, e⟩ := BiCpx.exists_homogeneous (p := i.1) (g := i.2) ((homLeftPost h.internal N (gammaHom h I)).mem hφ) ⟨z, hz⟩
    obtain ⟨φ', e'⟩ := hsurj _ w hw
    exact ⟨φ', hinj (by rw [(homLeftPost h.internal N (gammaHom h I)).comm, e', e])⟩

end MathlibExt.DGBimodule
