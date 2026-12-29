import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Comp
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Lift
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.OfAut
import QOU.Transcendental.MathlibExt.EquivariantGermExtension
import QOU.Transcendental.MathlibExt.FiniteDeckGroup

/-!
# A local homothety from a homogeneous model makes the target a finite quotient of the model

Let `P` be a homogeneous nearly Kähler model `G/H` with `G` compact and `G/H` simply connected, and
let `X` be a nearly Kähler 6-manifold. Let `f₀` be a local homothety from an open set `U` around the
base point `o` to `X`. Assume that `f₀` is locally equivariant: each point of `U` is `n • o` for an
`n` such that `f₀ (n • y) = ψ (f₀ y)` near `o` for an automorphism `ψ` of `X`. Then `X` is a finite
quotient of the model, up to homothety (`isFiniteQuotientOf_of_local`).

The germ of `f₀` extends to a local homothety `p` on all of `G/H`, by `exists_equivariant_extension`
and unique continuation. As `G/H` is compact and simply connected, `p` is a covering map with a
finite group of deck transformations, and these are automorphisms.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Theorem 1.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_local`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

/-- **A local homothety from a homogeneous model makes the target a finite quotient of the
model.** -/
theorem isFiniteQuotientOf_of_local {G : Type} [Group G] [TopologicalSpace G] [CompactSpace G]
    {H : Subgroup G} (P : HomogeneousModel G H) [SimplyConnectedSpace P.X.M]
    (hact : Continuous fun q : G × P.X.M => P.act q.1 q.2) (X : NKManifold6) {c s : ℝ} (hc : 0 < c)
    (hs : s = 1 ∨ s = -1) {U : Set P.X.M} (hU : IsOpen U) (ho : P.o ∈ U) (f₀ : P.X.M → X.M)
    (hf₀ : ∀ y ∈ U, IsNKHomothetyNear P.X.nk X.nk c s f₀ y)
    (rec' : ∀ u ∈ U, ∃ n, P.act n P.o = u ∧ ∃ ψ : X.M ≃ₜ X.M, IsNKAut X.nk ψ ∧
      f₀ ∘ P.act n =ᶠ[𝓝 P.o] ψ ∘ f₀) : IsFiniteQuotientOf X P.X := by
  haveI : LocallyPathConnectedSpace P.X.M := ChartedSpace.locPathConnectedSpace E6 P.X.M
  haveI : CompactSpace P.X.M := by
    refine ⟨?_⟩
    have h : IsCompact (Set.range fun g => P.act g P.o) :=
      isCompact_range (hact.comp (Continuous.prodMk_left P.o))
    rwa [Set.range_eq_univ.mpr fun x => P.transitive x] at h
  have aut {Y : NKManifold6} {φ : Y.M ≃ₜ Y.M} (h : IsNKAut Y.nk φ) (y : Y.M) :
      IsNKHomothetyNear Y.nk Y.nk 1 1 φ y := isNKHomothetyNear_iff.mpr h.1 y
  let Γ : Set (X.M → X.M) := {ψ | ∃ φ : X.M ≃ₜ X.M, IsNKAut X.nk φ ∧ ⇑φ = ψ}
  have autComp {φ φ' : X.M ≃ₜ X.M} (h : IsNKAut X.nk φ) (h' : IsNKAut X.nk φ') :
      IsNKAut X.nk (φ'.trans φ) := by
    constructor
    · refine isNKHomothetyNear_iff.mp fun y => ?_
      have h1 := (aut h (φ' y)).comp (aut h' y)
      rwa [one_mul] at h1
    · refine isNKHomothetyNear_iff.mp fun y => ?_
      have h1 := (isNKHomothetyNear_iff.mpr h'.2 (φ.symm y)).comp
        (isNKHomothetyNear_iff.mpr h.2 y)
      rwa [one_mul] at h1
  have moved : ∀ ψ ∈ Γ, ∀ g y, P.act g y ∈ U →
      IsNKHomothetyNear P.X.nk X.nk c s (ψ ∘ f₀ ∘ P.act g) y := by
    rintro - ⟨φ, h, rfl⟩ g y hy
    have h1 := (aut h _).comp ((hf₀ _ hy).comp (aut (P.act_aut g) y))
    rwa [one_mul, mul_one, one_mul, mul_one] at h1
  obtain ⟨p, hp, -⟩ := exists_equivariant_extension (fun g => ⇑(P.act g)) hact P.act_one P.act_mul
    (Γ := Γ) ⟨Homeomorph.refl _, by
      have h : IsNKMap X.nk X.nk id := ⟨contMDiff_id, fun x v w => by rw [mfderiv_id]; rfl,
        fun x v => by rw [mfderiv_id]; rfl⟩
      exact ⟨h, h⟩, rfl⟩
    (by
      rintro - ⟨φ, h, rfl⟩ - ⟨φ', h', rfl⟩
      exact ⟨φ'.trans φ, autComp h h', rfl⟩)
    hU ho f₀
    (fun u hu => by
      obtain ⟨n, h1, ψ, h2, h3⟩ := rec' u hu
      exact ⟨n, h1, ψ, ⟨ψ, h2, rfl⟩, h3⟩)
    (P := fun y f => IsNKHomothetyNear P.X.nk X.nk c s f y) (fun y f f' h hf => hf.congr h)
    moved (fun y f f' h h' hff => h.eq_of_frequently hc h' hff)
  have hpn (y : P.X.M) : IsNKHomothetyNear P.X.nk X.nk c s p y := by
    obtain ⟨ψ, h1, g, h2, h3⟩ := hp y
    exact (moved ψ h1 g y h2).congr h3.symm
  have hloc : IsLocalHomeomorph p := IsLocalHomeomorph.mk p fun y => by
    obtain ⟨e, h1, h2, -⟩ := (hpn y).exists_localInverse hc
    exact ⟨e, h1, h2⟩
  obtain ⟨hsurj, F, hF, hF1, hF2⟩ := hloc.exists_finite_deck
  have deck (f : P.X.M → P.X.M) (h : Continuous f) (h' : ∀ y, p (f y) = p y) :
      IsNKMap P.X.nk P.X.nk f :=
    isNKHomothetyNear_iff.mp fun y => IsNKHomothetyNear.lift hc hpn h h' y
  refine ⟨c, hc, p, hsurj, ⟨fun y => (hpn y).self_of_nhds.1,
    fun y => (hpn y).self_of_nhds.2.1, ?_⟩, F, hF, fun f hf => ⟨⟨deck f f.continuous (hF1 f hf),
      deck f.symm f.symm.continuous fun y => ?_⟩, hF1 f hf⟩, hF2⟩
  · rcases hs with rfl | rfl
    · exact Or.inl fun y v => ((hpn y).self_of_nhds.2.2 v).trans (one_smul _ _)
    · exact Or.inr fun y v => ((hpn y).self_of_nhds.2.2 v).trans (neg_one_smul _ _)
  · rw [← hF1 f hf, f.apply_symm_apply]

end QOU.Eightfold.ButruilleNK
