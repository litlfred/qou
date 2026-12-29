import Mathlib.GroupTheory.NoncommPiCoprod
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic.Group

set_option autoImplicit false

/-!
# Homomorphisms into a group with permuted tubes, equivariant under conjugation

Let `K` be a normal subgroup of `D`. A homomorphism `f : K → W` is *equivariant*
(`IsEquivariant`) if every `d : D` has some `b : W` with `f (d k d⁻¹) = b f(k) b⁻¹` for all `k`.

Suppose `W` contains commuting copies of a group `B`, one for each `i : I` (the *tubes*), and
elements that permute the copies in every way. `exists_equivariant` turns an action of `D` on the
copies, known only modulo a normal subgroup `Z` of `B`, into an equivariant homomorphism `K → W`:
if `K` fixes every copy and acts on it by classes of elements of a normal subgroup `C` with
`Z ∩ C = 1`, the unique lifts to `C` form such a homomorphism.

The elements of `D` themselves need not lift to `W`. This is what allows an element of finite order
of `D` to act on a tube of a torsion-free group `W`, such as a braid group.

It is used for the braid labellings of Bring's surface, in
`QOU.BringsSurface.BringBraidLabellings`.
-/

namespace MathlibExt.EquivariantTubeHom

variable {D W B I : Type*} [Group D] [Group W] [Group B]

/-- A homomorphism `f` from a normal subgroup `K` of `D` is equivariant if every element of `D`
acts on the values of `f` as conjugation by some element of `W`. -/
def IsEquivariant (K : Subgroup D) [K.Normal] (f : K →* W) : Prop :=
  ∀ d : D, ∃ b : W, ∀ k : K,
    f ⟨d * k * d⁻¹, (inferInstance : K.Normal).conj_mem k k.2 d⟩ = b * f k * b⁻¹

/-- The functions `I → Q`, extended by the permutations of `I`. -/
abbrev Wr (Q I : Type*) [Group Q] : Type _ :=
  (I → Q) ⋊[mulAutArrow (G := Equiv.Perm I) (A := I) (M := Q)] Equiv.Perm I

theorem mulAutArrow_apply {Q : Type*} [Group Q] (s : Equiv.Perm I) (u : I → Q) (i : I) :
    mulAutArrow s u i = u (s⁻¹ i) := rfl

section

variable (Z C : Subgroup B) [Z.Normal] [C.Normal] (hZC : Z ⊓ C = ⊥)

omit [C.Normal] in
include hZC in
/-- `C` embeds into the quotient by `Z`. -/
theorem mk_injective : Function.Injective ((QuotientGroup.mk' Z).comp C.subtype) := by
  rw [injective_iff_map_eq_one]
  intro c hc
  have h : (c : B) ∈ Z ⊓ C := ⟨(QuotientGroup.eq_one_iff _).1 hc, c.2⟩
  rw [hZC] at h
  exact Subtype.ext h

variable {Z C} [Fintype I] [DecidableEq I]
  (ι : I → B →* W) (hι : Pairwise fun i j => ∀ a b, Commute (ι i a) (ι j b))
  (hc : ∀ s : Equiv.Perm I, ∃ c : W, ∀ i b, c * ι i b * c⁻¹ = ι (s i) b)

include hZC hc in
/-- **Tubes.** Let `B` act in `W` through commuting copies indexed by `I`, which `W` permutes
arbitrarily. Let `Φ` map `D` to the functions `I → B ⧸ Z` with permutations, `Z` normal. If `Φ`
sends the normal subgroup `K` to functions with values in the image of `C`, and `C` meets `Z`
trivially, then the lifts to `C` define an equivariant homomorphism `K → W`. -/
theorem exists_equivariant (K : Subgroup D) [K.Normal] (Φ : D →* Wr (B ⧸ Z) I)
    (h1 : ∀ k ∈ K, (Φ k).right = 1)
    (h2 : ∀ k ∈ K, ∀ i, ∃ c ∈ C, (QuotientGroup.mk c : B ⧸ Z) = (Φ k).left i) :
    ∃ f : K →* W, IsEquivariant K f ∧ ∀ k : K, ∃ a : I → B, (∀ i, a i ∈ C) ∧
      (∀ i, (QuotientGroup.mk (a i) : B ⧸ Z) = (Φ k).left i) ∧
      f k = MonoidHom.noncommPiCoprod ι hι a := by
  choose a haC ha using fun (k : K) i => h2 k k.2 i
  have inj : ∀ x ∈ C, ∀ y ∈ C, (QuotientGroup.mk x : B ⧸ Z) = QuotientGroup.mk y → x = y :=
    fun x hx y hy h => congrArg Subtype.val
      (mk_injective Z C hZC (a₁ := ⟨x, hx⟩) (a₂ := ⟨y, hy⟩) h)
  let A : K →* (I → B) := MonoidHom.mk' a fun k l => funext fun i =>
    inj _ (haC _ i) _ (C.mul_mem (haC k i) (haC l i)) <| by
      show (QuotientGroup.mk (a (k * l) i) : B ⧸ Z) = QuotientGroup.mk (a k i * a l i)
      rw [QuotientGroup.mk_mul, ha, ha, ha, Subgroup.coe_mul, map_mul, SemidirectProduct.mul_left,
        h1 k k.2, map_one]
      rfl
  refine ⟨(MonoidHom.noncommPiCoprod ι hι).comp A, fun d => ?_, fun k => ⟨a k, haC k, ha k, rfl⟩⟩
  obtain ⟨c, hc⟩ := hc (Φ d).right
  choose u hu using fun i => QuotientGroup.mk_surjective ((Φ d).left i)
  refine ⟨MonoidHom.noncommPiCoprod ι hι u * c, fun k => ?_⟩
  have key : A ⟨d * k * d⁻¹, (inferInstance : K.Normal).conj_mem k k.2 d⟩ =
      u * (fun i => a k ((Φ d).right⁻¹ i)) * u⁻¹ := by
    funext i
    refine inj _ (haC _ i) _ ((inferInstance : C.Normal).conj_mem _ (haC k _) _) ?_
    show _ = QuotientGroup.mk (u i * a k ((Φ d).right⁻¹ i) * (u i)⁻¹)
    rw [QuotientGroup.mk_mul, QuotientGroup.mk_mul, QuotientGroup.mk_inv, hu, ha, ha]
    simp only [map_mul, map_inv, SemidirectProduct.mul_left, SemidirectProduct.mul_right,
      SemidirectProduct.inv_left, h1 k k.2, mul_one, Pi.mul_apply, mulAutArrow_apply]
    simp
  have conj : ∀ v : I → B, c * MonoidHom.noncommPiCoprod ι hι v * c⁻¹ =
      MonoidHom.noncommPiCoprod ι hι fun i => v ((Φ d).right⁻¹ i) := by
    intro v
    let F : (I → B) →* W := (MulAut.conj c).toMonoidHom.comp (MonoidHom.noncommPiCoprod ι hι)
    let G : (I → B) →* W := (MonoidHom.noncommPiCoprod ι hι).comp
      (mulAutArrow (Φ d).right).toMonoidHom
    suffices F = G from DFunLike.congr_fun this v
    refine MonoidHom.pi_ext fun i x => ?_
    have e : mulAutArrow (Φ d).right (Pi.mulSingle i x) =
        (Pi.mulSingle ((Φ d).right i) x : I → B) := by
      funext j
      rw [mulAutArrow_apply]
      by_cases h : j = (Φ d).right i
      · subst h; rw [Equiv.Perm.inv_def, Equiv.symm_apply_apply]; simp
      · rw [Pi.mulSingle_eq_of_ne h, Pi.mulSingle_eq_of_ne]
        rintro rfl; exact h (by simp)
    show c * _ * c⁻¹ = MonoidHom.noncommPiCoprod ι hι (mulAutArrow (Φ d).right (Pi.mulSingle i x))
    rw [e, MonoidHom.noncommPiCoprod_mulSingle, MonoidHom.noncommPiCoprod_mulSingle, hc]
  show MonoidHom.noncommPiCoprod ι hι (A _) = _ * MonoidHom.noncommPiCoprod ι hι (a k) * _
  rw [key, map_mul, map_mul, map_inv, ← conj]
  group

end

end MathlibExt.EquivariantTubeHom
