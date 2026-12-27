import MathlibExt.SingularSet
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.Index

/-!
# The quotient of the regular locus and the branch points

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

For a group `G` acting on `M`, the branch points of `M / G` are the images of the singular set
(`branchSet`); the images of the regular locus are exactly the other points
(`image_regular_eq_compl`). The quotient of the regular locus maps into `M / G`
(`regularInclusion`), injectively (`regularInclusion_injective`), onto the complement of the
branch points (`range_regularInclusion`). `G` acts freely on the regular locus
(`regular_free`), and the fibre of the orbit map of any free action has `|G|` points
(`card_fibre_orbit_mk`). Over any point, the fibre size times the order of the stabilizer is
`|G|` (`card_fibre_mul_card_stabilizer`).

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.SingularSet

open Set

/-- **The fibre of a free orbit map has `|G|` points.** -/
theorem card_fibre_orbit_mk {G E : Type*} [Group G] [MulAction G E]
    (hfree : ∀ (g : G) (x : E), g • x = x → g = 1) (x : E) :
    Nat.card (Quotient.mk (MulAction.orbitRel G E) ⁻¹' {Quotient.mk _ x}) = Nat.card G := by
  have hset : Quotient.mk (MulAction.orbitRel G E) ⁻¹' {Quotient.mk _ x} = MulAction.orbit G x := by
    ext y
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
    exact ⟨fun h => MulAction.orbitRel_apply.1 h, fun h => MulAction.orbitRel_apply.2 h⟩
  rw [hset, Nat.card_congr (MulAction.orbitEquivQuotientStabilizer G x)]
  have : MulAction.stabilizer G x = ⊥ := by
    ext g; simp only [MulAction.mem_stabilizer_iff, Subgroup.mem_bot]
    exact ⟨hfree g x, fun h => h ▸ one_smul G x⟩
  rw [this, Nat.card_congr (QuotientGroup.quotientBot).toEquiv]

/-- **The fibre over the image of `x` has `|G| / |G_x|` points**: its size times the order of
the stabilizer of `x` is `|G|`. Over a branch point this is the vertex count of the
Riemann–Hurwitz formula. -/
theorem card_fibre_mul_card_stabilizer {G E : Type*} [Group G] [MulAction G E] (x : E) :
    Nat.card (Quotient.mk (MulAction.orbitRel G E) ⁻¹' {Quotient.mk _ x}) *
      Nat.card (MulAction.stabilizer G x) = Nat.card G := by
  have hset : Quotient.mk (MulAction.orbitRel G E) ⁻¹' {Quotient.mk _ x} = MulAction.orbit G x := by
    ext y
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
    exact ⟨fun h => MulAction.orbitRel_apply.1 h, fun h => MulAction.orbitRel_apply.2 h⟩
  rw [hset, Nat.card_congr (MulAction.orbitEquivQuotientStabilizer G x)]
  exact (MulAction.stabilizer G x).index_mul_card

variable (G M : Type*) [Group G] [MulAction G M]

/-- The orbit map of `M`. -/
abbrev qmk : M → Quotient (MulAction.orbitRel G M) := Quotient.mk _

/-- The branch points: images of the singular set. -/
def branchSet : Set (Quotient (MulAction.orbitRel G M)) := qmk G M '' singularSet G M

theorem image_regular_eq_compl : qmk G M '' (singularSet G M)ᶜ = (branchSet G M)ᶜ := by
  ext q
  obtain ⟨x, rfl⟩ := Quotient.exists_rep q
  constructor
  · rintro ⟨y, hy, hyx⟩ ⟨z, hz, hzx⟩
    have h : qmk G M y = qmk G M z := hyx.trans hzx.symm
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 (Quotient.exact h)
    exact hy (hg ▸ (smul_mem_singularSet_iff G M g z).2 hz)
  · intro hx
    exact ⟨x, fun hs => hx ⟨x, hs, rfl⟩, rfl⟩

/-- `G` acts freely on the regular locus. -/
theorem regular_free :
    letI := regularAction G M
    ∀ (g : G) (x : ↥(singularSet G M)ᶜ), g • x = x → g = 1 := by
  letI := regularAction G M
  intro g x h
  by_contra hg
  exact x.2 ⟨g, hg, congrArg Subtype.val h⟩

/-- The inclusion of the quotient of the regular locus into `M / G`. -/
def regularInclusion :
    letI := regularAction G M
    Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ) → Quotient (MulAction.orbitRel G M) :=
  letI := regularAction G M
  Quotient.lift (fun x => qmk G M x.1) fun x y h => by
    obtain ⟨g, rfl⟩ := MulAction.orbitRel_apply.1 h
    exact Quotient.sound (MulAction.orbitRel_apply.2 ⟨g, rfl⟩)

theorem regularInclusion_injective : Function.Injective (regularInclusion G M) := by
  letI := regularAction G M
  intro r s h
  obtain ⟨x, rfl⟩ := Quotient.exists_rep r
  obtain ⟨y, rfl⟩ := Quotient.exists_rep s
  obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 (Quotient.exact h)
  exact Quotient.sound (MulAction.orbitRel_apply.2 ⟨g, Subtype.ext hg⟩)

theorem range_regularInclusion : range (regularInclusion G M) = (branchSet G M)ᶜ := by
  letI := regularAction G M
  rw [← image_regular_eq_compl]
  ext q; constructor
  · rintro ⟨r, rfl⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep r
    exact ⟨x.1, x.2, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨Quotient.mk _ ⟨x, hx⟩, rfl⟩

theorem image_regularInclusion (U : Set (letI := regularAction G M
      Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ))) :
    regularInclusion G M '' U =
      qmk G M '' (Subtype.val '' ((letI := regularAction G M
        Quotient.mk (MulAction.orbitRel G ↥(singularSet G M)ᶜ)) ⁻¹' U)) := by
  letI := regularAction G M
  ext q; constructor
  · rintro ⟨r, hr, rfl⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep r
    exact ⟨x.1, ⟨x, hr, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨_, hx, rfl⟩

end MathlibExt.SingularSet
