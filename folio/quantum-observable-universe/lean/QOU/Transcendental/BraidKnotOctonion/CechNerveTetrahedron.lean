import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegFaceCocycle
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.ValOne

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The degree of Čech `H²` on a four-set cover (nerve of the tetrahedron boundary)

Surface case of route R3 (C-5a), step C1a. Let `U : Fin 4 → Opens X` be a family
in which every intersection of at most three members is nonempty and
preconnected (`TetCover U`), and let `G` be a discrete commutative topological
group. Continuous `G`-valued functions on a preconnected set are constant, so a
2-cochain of the cover is a function on ordered triples of `Fin 4`.

## Results, all sorry-free

* `deg`: `c ↦ c₁₂₃ · c₀₂₃⁻¹ · c₀₁₃ · c₀₁₂⁻¹`, the alternating sum over the four
  faces.
* `deg_rel`: cohomologous cocycles have the same degree.
* `exists_coboundary_of_deg_eq_one`: a cocycle of degree `1` is the coboundary of
  the constant 1-cochain `w_ij = c₀ᵢⱼ`.
* `degH2_eq_one_iff`: hence `deg` detects the trivial class of `H²(U, G)`.
* `deg_map`: `deg` is natural in the coefficient group.
* `rel_of_deg_eq`, `degH2_injective`: equal degrees force cohomologous
  cocycles.
* `faceCocycle`, `degH2_surjective`: if no point lies in all four sets, the
  cocycle with value `g` on the oriented face `(1,2,3)` has degree `g`.
* `h2EquivOfEmptyQuad`, `cechH2EquivOfEmptyQuad`: hence `H²(U, G) ≃ G`, and the
  same for the cover-level Čech `H²`.
* `kummerSurfaceData_tet`: a `KummerSurfaceData` instance for the admissibility
  predicate `(· = tetCover U)`.

## What this does NOT do

The instance is **cover-level only**. Its colimit is over the single cover
`tetCover U`, not over all open covers, so it is not a statement about `Ȟ²` of
`X`. Comparing with the full colimit (Leray / survival, step C2) is open, as is
the concrete cover of the 2-sphere (step C1b). Bean `qou-skn4`.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C1

The index combinatorics (`AllDistinct`, `tet_coboundary`, `tri`, `tri_cocycle`,
`cover_of_allDistinct`) now lives in `QOU.Core.Cech.TetrahedronNerve` (same names;
strangler bean `qou-tnz4`).

preconnected set to a discrete group is constant: what turns cochains of the
continuous-function presheaf into values on the nerve).

This file is split into a chain under `CechNerveTetrahedron/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 ev_apply
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]

omit [CommGroup G] [IsTopologicalGroup G] in
theorem sec_const_of_preconnected {W : Opens X} (hW : IsPreconnected (W : Set X))
    (f : C(W, G)) (x y : W) : f x = f y := by
  haveI := isPreconnected_iff_preconnectedSpace.1 hW
  exact PreconnectedSpace.constant inferInstance f.continuous
variable {U : Fin 4 → Opens X} (hU : TetCover U)

theorem ev_apply (c : TwoCochain U (contPresheaf X G)) (i j k : Fin 4) {T : Opens X}
    (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k) (x : T) :
    sec (c.ev i j k a b d) x = val hU c i j k := by
  have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d)
  have e := c.ev_precomp i j k (homOfLE hT)
    (homOfLE (inf_le_left.trans inf_le_left) : (U i ⊓ U j ⊓ U k : Opens X) ⟶ U i)
    (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)
  rw [Subsingleton.elim (homOfLE hT ≫ _) a, Subsingleton.elim (homOfLE hT ≫ _) b,
    Subsingleton.elim (homOfLE hT ≫ _) d] at e
  rw [← e]
  exact sec_const_of_preconnected (hU.pre3 i j k) _ _ _

theorem ev1_apply (α : PresheafOfGroups.OneCochain (contPresheaf X G) U) (i j : Fin 4)
    {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (x : T) :
    sec (α.ev i j a b) x = val1 hU α i j := by
  have hT : T ≤ U i ⊓ U j := le_inf (leOfHom a) (leOfHom b)
  have e := α.ev_precomp i j (homOfLE hT)
    (homOfLE inf_le_left : (U i ⊓ U j : Opens X) ⟶ U i) (homOfLE inf_le_right)
  rw [Subsingleton.elim (homOfLE hT ≫ _) a, Subsingleton.elim (homOfLE hT ≫ _) b] at e
  rw [← e]
  exact sec_const_of_preconnected (hU.pre2 i j) _ _ _

include hU in
theorem quad_nonempty (i j k l : Fin 4) (h : ¬ AllDistinct i j k l) :
    ((U i ⊓ U j ⊓ U k ⊓ U l : Opens X) : Set X).Nonempty := by
  simp only [AllDistinct, not_and_or, not_not] at h
  rcases h with h | h | h | h | h | h <;> subst h
  · obtain ⟨x, hx⟩ := hU.ne3 i k l; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.1⟩, hx.1.2⟩, hx.2⟩⟩
  · obtain ⟨x, hx⟩ := hU.ne3 i j l; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.2⟩, hx.1.1⟩, hx.2⟩⟩
  · obtain ⟨x, hx⟩ := hU.ne3 i j k; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.2⟩, hx.2⟩, hx.1.1⟩⟩
  · obtain ⟨x, hx⟩ := hU.ne3 i j l; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.2⟩, hx.1.2⟩, hx.2⟩⟩
  · obtain ⟨x, hx⟩ := hU.ne3 i j k; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.2⟩, hx.2⟩, hx.1.2⟩⟩
  · obtain ⟨x, hx⟩ := hU.ne3 i j k; exact ⟨x, ⟨⟨⟨hx.1.1, hx.1.2⟩, hx.2⟩, hx.2⟩⟩

/-- The cocycle identity on the values, wherever the quadruple intersection meets. -/
theorem val_cocycle (c : TwoCocycle U (contPresheaf X G)) (i j k l : Fin 4)
    (h : ¬ AllDistinct i j k l) :
    val hU c.toTwoCochain i j k * val hU c.toTwoCochain i k l =
      val hU c.toTwoCochain j k l * val hU c.toTwoCochain i j l := by
  obtain ⟨x, hx⟩ := quad_nonempty hU i j k l h
  set Q : Opens X := U i ⊓ U j ⊓ U k ⊓ U l
  have hi : Q ≤ U i := inf_le_left.trans (inf_le_left.trans inf_le_left)
  have hj : Q ≤ U j := inf_le_left.trans (inf_le_left.trans inf_le_right)
  have hk : Q ≤ U k := inf_le_left.trans inf_le_right
  have hl : Q ≤ U l := inf_le_right
  have e := congrArg (fun f : (contPresheaf X G).obj (op Q) => sec f ⟨x, hx⟩)
    (c.cocycle i j k l (homOfLE hi) (homOfLE hj) (homOfLE hk) (homOfLE hl))
  simp only at e
  have m : ∀ f g : (contPresheaf X G).obj (op Q), sec (f * g) ⟨x, hx⟩ =
      sec f ⟨x, hx⟩ * sec g ⟨x, hx⟩ := fun _ _ => rfl
  rwa [m, m, ev_apply hU, ev_apply hU, ev_apply hU, ev_apply hU] at e

theorem deg_one : deg hU (TwoCocycle.one : TwoCocycle U (contPresheaf X G)).toTwoCochain = 1 := by
  simp [deg, val_one]

/-- The degree is invariant under coboundaries. -/
theorem deg_rel {c₁ c₂ : TwoCocycle U (contPresheaf X G)} (h : TwoCocycle.Rel c₁ c₂) :
    deg hU c₂.toTwoCochain = deg hU c₁.toTwoCochain := by
  obtain ⟨α, hα⟩ := h
  have hv : ∀ i j k, val hU c₂.toTwoCochain i j k =
      val hU c₁.toTwoCochain i j k * (val1 hU α i j * val1 hU α j k * (val1 hU α i k)⁻¹) := by
    intro i j k
    have e := congrArg (fun f => sec f (tpt hU i j k)) (hα i j k
      (homOfLE (inf_le_left.trans inf_le_left) : (U i ⊓ U j ⊓ U k : Opens X) ⟶ U i)
      (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
    simp only at e
    have m : ∀ f g : (contPresheaf X G).obj (op (U i ⊓ U j ⊓ U k)), sec (f * g) (tpt hU i j k) =
        sec f (tpt hU i j k) * sec g (tpt hU i j k) := fun _ _ => rfl
    have n : ∀ f : (contPresheaf X G).obj (op (U i ⊓ U j ⊓ U k)), sec f⁻¹ (tpt hU i j k) =
        (sec f (tpt hU i j k))⁻¹ := fun _ => rfl
    rw [m, m, m, n, ev1_apply hU, ev1_apply hU, ev1_apply hU] at e
    exact e
  apply Additive.ofMul.injective
  simp only [deg, hv, ofMul_mul, ofMul_inv]
  abel

/-- **Degree one forces a coboundary.** A 2-cocycle of degree `1` is the
coboundary of the constant 1-cochain `(i,j) ↦ c(0,i,j)`. -/
theorem exists_coboundary_of_deg_eq_one (c : TwoCocycle U (contPresheaf X G))
    (hd : deg hU c.toTwoCochain = 1) :
    ∃ α : PresheafOfGroups.OneCochain (contPresheaf X G) U, ∀ (i j k : Fin 4) ⦃T : Opens X⦄
      (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      c.ev i j k a b d = α.ev i j a b * α.ev j k b d * (α.ev i k a d)⁻¹ := by
  set V : Fin 4 → Fin 4 → Fin 4 → Additive G :=
    fun i j k => Additive.ofMul (val hU c.toTwoCochain i j k)
  have hc : ∀ i j k l, ¬ AllDistinct i j k l → V i j k + V i k l = V j k l + V i j l :=
    fun i j k l h => by
      simp only [V, ← ofMul_mul, val_cocycle hU c i j k l h]
  have hd' : V 1 2 3 - V 0 2 3 + V 0 1 3 - V 0 1 2 = 0 := by
    have := congrArg Additive.ofMul hd
    simp only [deg, ofMul_mul, ofMul_inv, ofMul_one] at this
    simp only [V, sub_eq_add_neg]; exact this
  refine ⟨constOneCochain (fun i j => val hU c.toTwoCochain 0 i j), fun i j k T a b d => ?_⟩
  apply ContinuousMap.ext
  intro x
  change sec (c.ev i j k a b d) x = _
  rw [ev_apply hU]
  have e := tet_coboundary V hc hd' i j k
  change val hU c.toTwoCochain i j k = val hU c.toTwoCochain 0 i j * val hU c.toTwoCochain 0 j k *
    (val hU c.toTwoCochain 0 i k)⁻¹
  apply Additive.ofMul.injective
  change V i j k = _
  rw [e]; simp only [V, ofMul_mul, ofMul_inv, sub_eq_add_neg]
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

theorem tetCover_cof (𝒱 : Cover.{0} (⊤ : Opens X)) (h : 𝒱 = tetCover U) :
    Nonempty ((tetCover U).Refines 𝒱) := by
  subst h; exact ⟨Cover.Refines.id _⟩

/-- **Equal degrees force cohomologous cocycles.** -/
theorem rel_of_deg_eq (c₁ c₂ : TwoCocycle U (contPresheaf X G))
    (hd : deg hU c₁.toTwoCochain = deg hU c₂.toTwoCochain) : TwoCocycle.Rel c₁ c₂ := by
  set V : Fin 4 → Fin 4 → Fin 4 → Additive G := fun i j k =>
    Additive.ofMul (val hU c₂.toTwoCochain i j k) - Additive.ofMul (val hU c₁.toTwoCochain i j k)
  have hc : ∀ i j k l, ¬ AllDistinct i j k l → V i j k + V i k l = V j k l + V i j l :=
    fun i j k l h => by
      have e₁ := congrArg Additive.ofMul (val_cocycle hU c₁ i j k l h)
      have e₂ := congrArg Additive.ofMul (val_cocycle hU c₂ i j k l h)
      simp only [ofMul_mul] at e₁ e₂
      simp only [V]; linear_combination (norm := abel) e₂ - e₁
  have hd' : V 1 2 3 - V 0 2 3 + V 0 1 3 - V 0 1 2 = 0 := by
    have := congrArg Additive.ofMul hd
    simp only [deg, ofMul_mul, ofMul_inv] at this
    simp only [V]; linear_combination (norm := abel) -this
  refine ⟨constOneCochain (fun i j => val hU c₂.toTwoCochain 0 i j *
    (val hU c₁.toTwoCochain 0 i j)⁻¹), fun i j k T a b d => ?_⟩
  apply ContinuousMap.ext
  intro x
  change sec (c₂.ev i j k a b d) x = sec (c₁.ev i j k a b d) x * _
  rw [ev_apply hU, ev_apply hU]
  have e := tet_coboundary V hc hd' i j k
  apply Additive.ofMul.injective
  change Additive.ofMul (val hU c₂.toTwoCochain i j k) = Additive.ofMul
    (val hU c₁.toTwoCochain i j k * ((val hU c₂.toTwoCochain 0 i j *
    (val hU c₁.toTwoCochain 0 i j)⁻¹) * (val hU c₂.toTwoCochain 0 j k *
    (val hU c₁.toTwoCochain 0 j k)⁻¹) * (val hU c₂.toTwoCochain 0 i k *
    (val hU c₁.toTwoCochain 0 i k)⁻¹)⁻¹))
  simp only [V] at e
  simp only [ofMul_mul, ofMul_inv]
  linear_combination (norm := abel) e
end CentralExtension.Cech
