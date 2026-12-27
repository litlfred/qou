import MathlibExt.ThreeSymmetricCompactSeven
import MathlibExt.ThreeSymmetricLeftInvariant
import MathlibExt.ThreeSymmetricSo3

/-!
# Isotropy `𝔲(1)` gives the space `S³ × S³`

Let `𝔤 = 𝔥 ⊕ 𝔪` be the pair of a homogeneous nearly Kähler space of dimension 6 with isotropy
algebra `𝔥` of dimension 1. If `𝔤` has an invariant scalar product and `𝔤 = 𝔥 + [𝔤, 𝔤]`, then
`[𝔤, 𝔤]` is another complement of `𝔥`. It is a Lie algebra, isomorphic to `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, and it
carries the standard structure (`IsHermitianPair.standard_of_circle`). So the space is locally the
group `S³ × S³` with its left-invariant structure.

The invariant scalar product states that the group is compact. The equation `𝔤 = 𝔥 + [𝔤, 𝔤]` holds
if the space has a finite fundamental group. Both are hypotheses here.

`ThreeSymmetricCompactSix` and `ThreeSymmetricCompactSeven` use inner product spaces. The first two
results below state what is needed for a vector space with a positive form.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3

section Form

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E]
  {B : LinearMap.BilinForm ℝ E} (hB : ∀ x y, B x y = B y x) (hpos : ∀ x, x ≠ 0 → 0 < B x x)
  {br : E →ₗ[ℝ] E →ₗ[ℝ] E} (anti : ∀ x y, br x y = -br y x)
  (jacobi : ∀ x y z, br x (br y z) = br (br x y) z + br y (br x z))
  (inv : ∀ x y z, B (br x y) z = -B y (br x z))

/-- The inner product of a positive form. -/
@[reducible] def coreOfForm (B : LinearMap.BilinForm ℝ E) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) : InnerProductSpace.Core ℝ E where
  inner x y := B x y
  conj_inner_symm x y := hB y x
  re_inner_nonneg x := by
    by_cases h : x = 0
    · simp [h]
    · exact (hpos x h).le
  add_left x y z := by simp
  smul_left x y r := by simp
  definite x h := by
    by_contra hx
    exact (hpos x hx).ne' h

include hB hpos anti jacobi inv in
/-- `commutator_complement` for a vector space with a positive form. -/
theorem commutator_of_form (h7 : finrank ℝ E = 7) {W : Submodule ℝ E} (hW : finrank ℝ W = 1)
    (hsup : W ⊔ Submodule.span ℝ (Set.range fun p : E × E => br p.1 p.2) = ⊤) :
    finrank ℝ (Submodule.span ℝ (Set.range fun p : E × E => br p.1 p.2)) = 6 ∧
      ∀ x ∈ Submodule.span ℝ (Set.range fun p : E × E => br p.1 p.2),
        (∀ y ∈ Submodule.span ℝ (Set.range fun p : E × E => br p.1 p.2), br x y = 0) → x = 0 := by
  obtain ⟨⟨a, ha⟩, -, ha1⟩ := finrank_eq_one_iff'.1 hW
  have hWa : W = Submodule.span ℝ {a} := le_antisymm (fun w hw => by
    obtain ⟨c, hc⟩ := ha1 ⟨w, hw⟩
    exact Submodule.mem_span_singleton.2 ⟨c, congrArg Subtype.val hc⟩)
    (Submodule.span_le.2 (Set.singleton_subset_iff.2 ha))
  rw [hWa] at hsup
  letI := (coreOfForm B hB hpos).toNormedAddCommGroup
  letI := InnerProductSpace.ofCore (coreOfForm B hB hpos)
  refine ⟨(commutator_complement (br := br) anti jacobi inv h7 hsup).1, fun x hx hxy => ?_⟩
  exact congrArg Subtype.val ((isCompactBracket_commutator (br := br) anti jacobi inv).center
    ⟨x, hx⟩ fun y => Subtype.ext (hxy y y.2))

include hB hpos anti jacobi inv in
/-- `IsCompactBracket.nearlyKahler_standard` for a vector space with a positive form. -/
theorem standard_of_form (center : ∀ x, (∀ y, br x y = 0) → x = 0) (h6 : finrank ℝ E = 6)
    {g : LinearMap.BilinForm ℝ E} {K : E →ₗ[ℝ] E} {Λ : E →ₗ[ℝ] E →ₗ[ℝ] E}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ φ : E ≃ₗ[ℝ] So3 ℝ × So3 ℝ, (∀ X Y, φ (br X Y) = prodLie ℝ (φ X) (φ Y)) ∧
      (∀ X, φ (K X) = ((φ X).1 - (2 : ℝ) • (φ X).2, (2 : ℝ) • (φ X).1 - (φ X).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ X Y, g X Y = m * (2 * dot ℝ (φ X).1 (φ Y).1 - dot ℝ (φ X).1 (φ Y).2 -
        dot ℝ (φ X).2 (φ Y).1 + 2 * dot ℝ (φ X).2 (φ Y).2) := by
  letI := (coreOfForm B hB hpos).toNormedAddCommGroup
  letI := InnerProductSpace.ofCore (coreOfForm B hB hpos)
  exact IsCompactBracket.nearlyKahler_standard (br := br) ⟨anti, jacobi, inv, center⟩ h6 hg hsymm
    hskew hK hΛ hnk

end Form

section Circle

variable {L M : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L] [AddCommGroup M]
  [Module ℝ M] [FiniteDimensional ℝ M] {g : LinearMap.BilinForm ℝ M} {J : Module.End ℝ M}
  {Λ : M →ₗ[ℝ] Module.End ℝ M} {ι : M →ₗ[ℝ] L} {π : L →ₗ[ℝ] M} {B : LinearMap.BilinForm ℝ L}

/-- The bracket of a Lie algebra as a bilinear map. -/
def lieBilin (L : Type*) [LieRing L] [LieAlgebra ℝ L] : L →ₗ[ℝ] L →ₗ[ℝ] L :=
  LinearMap.mk₂ ℝ (fun x y : L => ⁅x, y⁆) (fun _ _ _ => add_lie _ _ _) (fun _ _ _ => smul_lie _ _ _)
    (fun _ _ _ => lie_add _ _ _) fun _ _ _ => lie_smul _ _ _

/-- **Isotropy `𝔲(1)`.** Let `𝔤` have dimension 7, `𝔪` dimension 6, an invariant scalar product `B`
on `𝔤`, and `𝔤 = 𝔥 + [𝔤, 𝔤]` with `𝔥` the kernel of `π`. Then there is a complement `ι' 𝔪` that is a
Lie algebra, and `φ` identifies it with `𝔰𝔬(3) ⊕ 𝔰𝔬(3)` and the structure on `𝔪` with the standard
one. Here `s ^ 2 = 3`. -/
theorem IsHermitianPair.standard_of_circle (hp : IsHermitianPair g J Λ ι π)
    (h7 : finrank ℝ L = 7) (h6 : finrank ℝ M = 6) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) (inv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆)
    (hsup : LinearMap.ker π ⊔ Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) = ⊤)
    (hg : Function.Bijective g) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hnk : ∀ x, Λ x (J x) = J (Λ x x)) {s : ℝ} (hs : s ^ 2 = 3) :
    ∃ (ι' : M →ₗ[ℝ] L) (φ : M ≃ₗ[ℝ] So3 ℝ × So3 ℝ), (∀ x, π (ι' x) = x) ∧
      (∀ x y, ⁅ι' x, ι' y⁆ = ι' (π ⁅ι' x, ι' y⁆)) ∧
      (∀ x y, φ (π ⁅ι' x, ι' y⁆) = prodLie ℝ (φ x) (φ y)) ∧
      (∀ x, φ (s • J x) = ((φ x).1 - (2 : ℝ) • (φ x).2, (2 : ℝ) • (φ x).1 - (φ x).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ x y, g x y = m * (2 * dot ℝ (φ x).1 (φ y).1 - dot ℝ (φ x).1 (φ y).2 -
        dot ℝ (φ x).2 (φ y).1 + 2 * dot ℝ (φ x).2 (φ y).2) := by
  obtain ⟨D, hD⟩ : ∃ D, D = Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆) := ⟨_, rfl⟩
  have mem : ∀ x y : L, ⁅x, y⁆ ∈ D := fun x y => hD ▸ Submodule.subset_span ⟨(x, y), rfl⟩
  have surj : Function.Surjective π := fun x => ⟨ι x, hp.red.proj x⟩
  have k1 : finrank ℝ (LinearMap.ker π) = 1 := by
    have := π.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.2 surj, finrank_top] at this
    omega
  obtain ⟨d6, hcen⟩ := commutator_of_form (br := lieBilin L) hB hpos
    (fun x y => (lie_skew x y).symm) (fun x y z => leibniz_lie x y z) inv h7 k1 hsup
  change finrank ℝ (Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆)) = 6 at d6
  change ∀ x ∈ Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆),
    (∀ y ∈ Submodule.span ℝ (Set.range fun p : L × L => ⁅p.1, p.2⁆), ⁅x, y⁆ = 0) → x = 0 at hcen
  rw [← hD] at hsup d6 hcen
  -- the projection identifies the commutators with `𝔪`
  have hdis : LinearMap.ker π ⊓ D = ⊥ := by
    have := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.ker π) D
    rw [hsup, finrank_top, k1, d6, h7] at this
    exact Submodule.finrank_eq_zero.1 (by omega)
  let ρ : D →ₗ[ℝ] M := π.domRestrict D
  have hρ : Function.Injective ρ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have : (x : L) ∈ LinearMap.ker π ⊓ D := ⟨hx, x.2⟩
    rw [hdis] at this
    exact Subtype.ext this
  let E := LinearEquiv.ofInjectiveOfFinrankEq ρ hρ (by rw [d6, h6])
  let ι' : M →ₗ[ℝ] L := D.subtype ∘ₗ E.symm.toLinearMap
  have p1 : ∀ x, π (ι' x) = x := fun x => E.apply_symm_apply x
  have m1 : ∀ x, ι' x ∈ D := fun x => (E.symm x).2
  have p2 : ∀ d ∈ D, ι' (π d) = d := fun d hd => by
    have : (⟨ι' (π d), m1 _⟩ : D) = ⟨d, hd⟩ := hρ (p1 (π d))
    exact congrArg Subtype.val this
  -- the new complement carries the structure
  have hp' : IsHermitianPair g J (Λ - isotropyAction ι π ∘ₗ (ι - ι')) ι' π := by
    have := hp.change_complement (κ := ι - ι')
      (fun x => by rw [LinearMap.sub_apply, map_sub, hp.red.proj, p1, sub_self]) fun a x ha => by
        have e1 : π ⁅a, ι' x⁆ = π ⁅a, ι x⁆ := by
          have := hp.red.lie_mem a (ι x - ι' x) ha (by rw [map_sub, hp.red.proj, p1, sub_self])
          rw [lie_sub, map_sub, sub_eq_zero] at this
          exact this.symm
        rw [LinearMap.sub_apply, LinearMap.sub_apply, lie_sub, hp.red.lie_stable a x ha, ← e1,
          p2 _ (mem _ _)]
    rwa [sub_sub_cancel] at this
  obtain ⟨Λ', hΛ'⟩ : ∃ Λ', Λ' = Λ - isotropyAction ι π ∘ₗ (ι - ι') := ⟨_, rfl⟩
  have k0 : ∀ x, π (ι x - ι' x) = 0 := fun x => by rw [map_sub, hp.red.proj, p1, sub_self]
  have Λe : ∀ x y, Λ' x y = Λ x y - π ⁅ι x - ι' x, ι y⁆ := fun x y => by rw [hΛ']; rfl
  rw [← hΛ'] at hp'
  let br : M →ₗ[ℝ] M →ₗ[ℝ] M := ((lieBilin L).compl₁₂ ι' ι').compr₂ π
  have hbr : ∀ x y, br x y = π ⁅ι' x, ι' y⁆ := fun _ _ => rfl
  have bι : ∀ x y, ι' (br x y) = ⁅ι' x, ι' y⁆ := fun x y => p2 _ (mem _ _)
  have inj : ∀ x, ι' x = 0 → x = 0 := fun x hx => by rw [← p1 x, hx, map_zero]
  have hs0 : s ≠ 0 := fun e => by rw [e] at hs; norm_num at hs
  obtain ⟨φ, f1, f2, f3⟩ := standard_of_form (B := B.compl₁₂ ι' ι') (br := br) (g := g)
    (K := s • J) (Λ := Λ') (fun x y => hB _ _) (fun x hx => hpos _ fun e => hx (inj x e))
    (fun x y => by rw [hbr, hbr, ← map_neg, lie_skew])
    (fun x y z => by
      rw [hbr x (br y z), hbr (br x y) z, hbr y (br x z), bι, bι, bι, leibniz_lie, map_add])
    (fun x y z => by
      change B (ι' (br x y)) (ι' z) = -B (ι' y) (ι' (br x z))
      rw [bι, bι, inv])
    (fun x hx => inj x (hcen _ (m1 x) fun y hy => by
      rw [← p2 y hy, ← bι, hx, map_zero]))
    h6 hg hsymm
    (fun x y => by
      simp only [LinearMap.smul_apply, map_smul, hgJ, smul_eq_mul, mul_neg])
    (fun x => by
      simp only [LinearMap.smul_apply, map_smul, hJ, smul_neg, smul_smul, ← sq, hs])
    ⟨fun x y => hp'.torsion x y, fun x y z => by
      rw [Λe, Λe, map_sub, map_sub, LinearMap.sub_apply, hΛ, hp.form _ _ _ (k0 x)]; ring⟩
    (fun x => by
      change Λ' x (s • J x) = s • J (Λ' x x)
      rw [map_smul, Λe, Λe, hnk, hp.complex _ _ (k0 x), map_sub])
  exact ⟨ι', φ, p1, fun x y => (p2 _ (mem _ _)).symm, f1, f2, f3⟩

end Circle

end MathlibExt.ThreeSymmetric
