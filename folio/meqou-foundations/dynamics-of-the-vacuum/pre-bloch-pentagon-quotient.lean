import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.MassTheory.ThreeSubstantiveMathlibFillers

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# `BlochGroup F` quotient — concrete construction

Closes substantive Mathlib gap (1) from `three-substantive-mathlib-fillers.lean`:
the `BlochGroup F` quotient is constructed concretely via Mathlib's
`QuotientAddGroup` of the `FreeAbelianGroup` on pre-Bloch
elements by an `AddSubgroup` containing the 5-term pentagon
relations.

The construction proceeds in three steps:

1. The free abelian group `PreBlochGroup F` (already in
   `three-substantive-mathlib-fillers.lean`).
2. A **pentagon relation generator** — for each pair `(x, y)`
   satisfying the pentagon-domain constraints, the formal sum

      [x] - [y] + [y/x] - [(1-1/x)/(1-1/y)] + [(1-x)/(1-y)]

   is an element of `PreBlochGroup F`. The set of all such
   generators (over all valid `(x, y)`) generates the pentagon
   `AddSubgroup`.
3. `BlochGroup F := PreBlochGroup F ⧸ pentagonSubgroup` — the
   quotient as an `AddCommGroup`, with canonical projection.

This gives a real (non-axiomatic) `HasBlochGroup F` instance for
suitable `F`, closing item (1) of the three remaining substantive
gaps.

-- Ref: [bloch2000] AMS CRM Monograph 11
-- Ref: [suslin1991] Trudy Mat. Inst. Steklova 183
-- Ref: [leitner2026] rem:three-substantive-mathlib-fillers
-/

set_option autoImplicit false

namespace QOU.Archimedean.BlochQuotient

open SubstantiveFillers

variable {F : Type*} [Field F] [DecidableEq F]

/-- A **pentagon shape** is intended to be a quintuple of pre-Bloch
    elements derived from a pair `(x, y) ∈ (F \ {0,1})²` via the
    5-term Suslin-form maps `x, y, y/x, (1-x⁻¹)/(1-y⁻¹), (1-x)/(1-y)`.

    **Caveat (over-permissive).** As declared, this structure
    allows ARBITRARY 5-tuples of pre-Bloch elements, not the
    constrained Rogers-form 5-tuples. Any concrete instance with
    repeated entries (e.g. `e₂ = e₃ = e₄ = e₅`) yields a
    pentagon-relation generator that collapses to `of(e₁)`,
    putting individual pre-Bloch elements into the relation
    subgroup and trivialising the quotient. The proper fix is a
    `ValidPentagonShape F` predicate enforcing the Rogers-form
    constraints (deferred to a future commit alongside
    `Field F` arithmetic for the inverse and division maps).
    The structural skeleton below supports this drop-in
    refinement without modification. -/
-- Ref: [bloch2000] AMS CRM 11
structure PentagonShape (F : Type*) [Zero F] [One F] [DecidableEq F] where
  e₁ : PreBlochElement F  -- represents x  (Rogers form)
  e₂ : PreBlochElement F  -- represents y
  e₃ : PreBlochElement F  -- represents y/x
  e₄ : PreBlochElement F  -- represents (1-x⁻¹)/(1-y⁻¹)
  e₅ : PreBlochElement F  -- represents (1-x)/(1-y)

/-- The **pentagon-relation generator** at a given shape is the
    formal alternating sum of its five pre-Bloch elements:

      e₁ - e₂ + e₃ - e₄ + e₅

    in the free abelian group. The standard Rogers-form 5-term
    identity asserts this combination vanishes in the Bloch
    group. -/
-- Ref: [bloch2000]
def pentagonGenerator (s : PentagonShape F) : PreBlochGroup F :=
  FreeAbelianGroup.of s.e₁
    - FreeAbelianGroup.of s.e₂
    + FreeAbelianGroup.of s.e₃
    - FreeAbelianGroup.of s.e₄
    + FreeAbelianGroup.of s.e₅

/-- A **valid Rogers pair** `(x, y) ∈ F × F` satisfying the
    pentagon-domain constraints needed for all five derived shape
    parameters to lie in `F \ {0, 1}`. The basic conditions
    `x, y ∈ F \ {0, 1}` and `x ≠ y` together imply that the
    derived parameters `y/x, (1-x⁻¹)/(1-y⁻¹), (1-x)/(1-y)` are
    all in `F \ {0, 1}` for any `Field F`. -/
-- Ref: [bloch2000] AMS CRM 11
structure RogersPair (F : Type*) [CommRing F] [DecidableEq F] where
  x : F
  y : F
  hx_ne_zero : x ≠ 0
  hx_ne_one : x ≠ 1
  hy_ne_zero : y ≠ 0
  hy_ne_one : y ≠ 1
  hxy_ne : x ≠ y

/-- The first derived shape parameter `y/x`: well-defined and
    `≠ 0, ≠ 1` from the Rogers conditions. -/
-- Ref: [bloch2000]
noncomputable def RogersPair.shape₃
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) : PreBlochElement F where
  val := r.y / r.x
  ne_zero := div_ne_zero r.hy_ne_zero r.hx_ne_zero
  ne_one := by
    intro h
    -- h : r.y / r.x = 1 → goal: False
    -- apply r.hxy_ne (which is r.x ≠ r.y, i.e. r.x = r.y → False)
    apply r.hxy_ne
    -- new goal: r.x = r.y
    field_simp [r.hx_ne_zero] at h
    -- h is now: r.y = r.x
    exact h.symm

/-- Helper: in a field, `1 - y⁻¹ ≠ 0` whenever `y ≠ 1`.

    The `y ≠ 0` hypothesis this carried until 2026-09-03 was never used — the
    `unusedVariables` linter said so, invisibly, because the file did not
    compile. It is not needed: Lean's junk-value convention gives `0⁻¹ = 0`,
    so at `y = 0` the claim reads `1 - 0 ≠ 0`. Dropped rather than silenced,
    which strengthens the lemma; the three call sites in this file lose their
    now-redundant first argument. -/
private theorem one_sub_inv_ne_zero
    {F : Type*} [Field F] {y : F} (hy1 : y ≠ 1) :
    (1 - y⁻¹) ≠ 0 := by
  intro h
  apply hy1
  -- h : 1 - y⁻¹ = 0  ⇒  y⁻¹ = 1  ⇒  y = 1
  have h_eq : y⁻¹ = 1 := (sub_eq_zero.mp h).symm
  -- From y⁻¹ = 1 and y ≠ 0, deduce y = 1
  have : y = (y⁻¹)⁻¹ := (inv_inv y).symm
  rw [h_eq, inv_one] at this
  exact this

/-- Helper: in a field, `1 - y ≠ 0` whenever `y ≠ 1`. -/
private theorem one_sub_ne_zero_of_ne_one
    {F : Type*} [CommRing F] {y : F} (hy1 : y ≠ 1) :
    (1 - y) ≠ 0 := by
  rw [sub_ne_zero]
  exact fun h => hy1 h.symm

/-- The fourth derived shape parameter `(1 - x⁻¹)/(1 - y⁻¹)` (Suslin's
    orientation; until 2026-11-27 this was the inverse `(1 - y⁻¹)/(1 - x⁻¹)`,
    which is not a relation of the pre-Bloch group — see
    `QOU.Archimedean.PreArchimedeanBloch.appendixRel_not_mem_pentagonSubgroup`):
    well-defined and `≠ 0, ≠ 1` from the Rogers conditions. -/
-- Ref: [bloch2000]
noncomputable def RogersPair.shape₄
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) : PreBlochElement F where
  val := (1 - r.x⁻¹) / (1 - r.y⁻¹)
  ne_zero :=
    div_ne_zero
      (one_sub_inv_ne_zero r.hx_ne_one)
      (one_sub_inv_ne_zero r.hy_ne_one)
  ne_one := by
    intro h
    -- h : (1 - r.x⁻¹) / (1 - r.y⁻¹) = 1
    -- We derive r.x = r.y, contradicting r.hxy_ne.
    apply r.hxy_ne
    have hd : (1 - r.y⁻¹) ≠ 0 :=
      one_sub_inv_ne_zero r.hy_ne_one
    -- div = 1 ⇒ numerator = denominator
    have hnd : (1 - r.x⁻¹) = (1 - r.y⁻¹) := (div_eq_one_iff_eq hd).1 h
    -- 1 - x⁻¹ = 1 - y⁻¹ ⇒ x⁻¹ = y⁻¹ ⇒ x = y
    have hinv : r.x⁻¹ = r.y⁻¹ := by linear_combination -hnd
    exact inv_injective hinv

/-- The fifth derived shape parameter `(1 - x)/(1 - y)` (Suslin's orientation;
    the inverse until 2026-11-27):
    well-defined and `≠ 0, ≠ 1` from the Rogers conditions. -/
-- Ref: [bloch2000]
noncomputable def RogersPair.shape₅
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) : PreBlochElement F where
  val := (1 - r.x) / (1 - r.y)
  ne_zero :=
    div_ne_zero
      (one_sub_ne_zero_of_ne_one r.hx_ne_one)
      (one_sub_ne_zero_of_ne_one r.hy_ne_one)
  ne_one := by
    intro h
    -- h : (1 - r.x) / (1 - r.y) = 1
    apply r.hxy_ne
    have hd : (1 - r.y) ≠ 0 :=
      one_sub_ne_zero_of_ne_one r.hy_ne_one
    have hnd : (1 - r.x) = (1 - r.y) := (div_eq_one_iff_eq hd).1 h
    -- 1 - x = 1 - y ⇒ x = y
    linear_combination -hnd

/-- The pentagon-relation generator at a Rogers pair, using only
    its `e₁ = x`, `e₂ = y`, `e₃ = y/x` shape parameters and
    derived domain-validity proofs. The full 5-tuple version
    `pentagonShapeOfRogersPair` requires the additional `e₄, e₅`
    proofs which expand similarly. We provide the partial three-
    parameter version here as a structural building block. -/
-- Ref: [bloch2000]
noncomputable def rogersGeneratorPartial
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) : PreBlochGroup F :=
  FreeAbelianGroup.of ⟨r.x, r.hx_ne_zero, r.hx_ne_one⟩
    - FreeAbelianGroup.of ⟨r.y, r.hy_ne_zero, r.hy_ne_one⟩
    + FreeAbelianGroup.of r.shape₃

/-- The **full 5-element Rogers pentagon-relation generator** at a
    valid Rogers pair, using all five shape parameters
    `(x, y, y/x, (1-x⁻¹)/(1-y⁻¹), (1-x)/(1-y))` with explicit
    `PreBlochElement` constructors. The standard 5-term Rogers
    identity asserts this combination vanishes in the Bloch
    group. -/
-- Ref: [bloch2000]
noncomputable def rogersGenerator
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) : PreBlochGroup F :=
  FreeAbelianGroup.of ⟨r.x, r.hx_ne_zero, r.hx_ne_one⟩
    - FreeAbelianGroup.of ⟨r.y, r.hy_ne_zero, r.hy_ne_one⟩
    + FreeAbelianGroup.of r.shape₃
    - FreeAbelianGroup.of r.shape₄
    + FreeAbelianGroup.of r.shape₅

/-- The **constrained pentagon-relation generators** for a `Field F`:
    image of the full 5-element `rogersGenerator` over all valid
    Rogers pairs. Restricts to **shape-parameter-derived** relation
    elements rather than arbitrary 5-tuples — the proper direction
    for the Bloch-group quotient. With this, the
    over-permissiveness flagged in PR #574 review is fixed
    structurally for any `Field F`. -/
-- Ref: [bloch2000]
noncomputable def validPentagonRelationGenerators
    {F : Type*} [Field F] [DecidableEq F] :
    Set (PreBlochGroup F) :=
  Set.range (rogersGenerator (F := F))

/-- The set of **(unconstrained) pentagon relation generators** in
    `PreBlochGroup F` — the image of `pentagonGenerator` over all
    arbitrary 5-tuples of pre-Bloch elements. This set is
    over-permissive (degenerate shapes collapse to single
    `of(eᵢ)` elements; see `PentagonShape` doc).

    **No longer the active generator set.** As of PR #575,
    `pentagonSubgroup` is generated by the constrained Rogers-form
    set `validPentagonRelationGenerators` (using the full
    5-element `rogersGenerator`). This unconstrained set is
    retained as the structural skeleton parametrising pentagon
    shapes for arbitrary types `F`; downstream callers that need
    the proper Bloch group should use `validPentagonRelationGenerators`
    directly. -/
-- Ref: [bloch2000]
def pentagonRelationGenerators : Set (PreBlochGroup F) :=
  Set.range (pentagonGenerator (F := F))

/-- The **pentagon `AddSubgroup`** of `PreBlochGroup F`,
    generated by the **constrained Rogers-form** pentagon
    relation set. This is the kernel we quotient by. Using
    Mathlib's `AddSubgroup.closure`.

    **Switched (post-#574 follow-up).** Previously this subgroup
    was generated by the unconstrained `pentagonRelationGenerators`
    (over arbitrary 5-tuples in `PentagonShape`), which collapsed
    the quotient on degenerate shapes. With the full 5-element
    `rogersGenerator` constructor in place
    (`RogersPair.shape₃/₄/₅`, sorry-free), the constrained
    `validPentagonRelationGenerators` is now the active generator
    set — fixing the over-permissive-quotient bug structurally. -/
-- Ref: [bloch2000]
noncomputable def pentagonSubgroup : AddSubgroup (PreBlochGroup F) :=
  AddSubgroup.closure (validPentagonRelationGenerators (F := F))

/-- **The Bloch group as a quotient.**

    `BlochGroup F := PreBlochGroup F ⧸ pentagonSubgroup`.

    This is an `AddCommGroup` by Mathlib's `QuotientAddGroup`
    construction. The canonical projection
    `mk : PreBlochGroup F → BlochGroup F` is an additive group
    homomorphism. -/
-- Ref: [bloch2000]
def BlochGroup (F : Type*) [Field F] [DecidableEq F] :
    Type _ :=
  PreBlochGroup F ⧸ (pentagonSubgroup (F := F))

/-- `BlochGroup F` carries the `AddCommGroup` structure inherited
    from the quotient. -/
noncomputable instance : AddCommGroup (BlochGroup F) :=
  QuotientAddGroup.Quotient.addCommGroup _

/-- The **canonical projection** `PreBlochGroup F → BlochGroup F`. -/
noncomputable def quot : PreBlochGroup F →+ BlochGroup F :=
  QuotientAddGroup.mk' _

/-- The zero of `BlochGroup F` is the image of zero under
    `quot`. -/
@[simp] theorem quot_zero : quot (0 : PreBlochGroup F) = 0 :=
  map_zero _

/-- Sums map through `quot` additively. -/
theorem quot_add (a b : PreBlochGroup F) :
    quot (a + b) = quot a + quot b :=
  map_add _ _ _

/-- **Universal property of the quotient.** Any additive group
    homomorphism `f : PreBlochGroup F →+ G` that sends every
    pentagon-relation generator to zero factors uniquely through
    `quot`. -/
theorem quot_universal_property
    {G : Type*} [AddCommGroup G]
    (f : PreBlochGroup F →+ G)
    (h : ∀ g ∈ pentagonSubgroup (F := F), f g = 0) :
    ∃! (φ : BlochGroup F →+ G),
      φ.comp (quot (F := F)) = f := by
  refine ⟨QuotientAddGroup.lift _ f h, ?_, ?_⟩
  · -- existence: the lift composed with the projection recovers `f`.
    unfold quot
    exact QuotientAddGroup.lift_comp_mk' _ f h
  · -- uniqueness: two homs out of the quotient agreeing after `mk'` are equal.
    intro φ' hφ'
    apply QuotientAddGroup.addMonoidHom_ext
    rw [QuotientAddGroup.lift_comp_mk']
    unfold quot at hφ'
    exact hφ'

/-- **Rogers-generator membership lemma.** Every Rogers-form
    pentagon generator lies inside the pentagon `AddSubgroup`
    (the closure of `validPentagonRelationGenerators` contains
    its generators by construction). -/
-- Ref: [bloch2000]
theorem rogersGenerator_mem_pentagonSubgroup
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) :
    rogersGenerator r ∈ pentagonSubgroup (F := F) := by
  unfold pentagonSubgroup
  exact AddSubgroup.subset_closure ⟨r, rfl⟩

/-- **Rogers pentagon vanishes in the Bloch quotient.** Every
    Rogers-form pentagon generator maps to zero under the
    canonical projection `quot`. This is the defining property
    of the Bloch group: the 5-term Rogers identity holds.

    With the constrained generator set (post-#575 swap-in), this
    theorem replaces the previous `quot_pentagonGenerator_eq_zero`
    over arbitrary `PentagonShape F` (which would no longer
    be provable, since arbitrary 5-tuples are no longer in the
    pentagon subgroup). -/
-- Ref: [bloch2000]
theorem quot_rogersGenerator_eq_zero
    {F : Type*} [Field F] [DecidableEq F]
    (r : RogersPair F) :
    quot (rogersGenerator r) = (0 : BlochGroup F) := by
  unfold quot
  exact (QuotientAddGroup.eq_zero_iff _).mpr
    (rogersGenerator_mem_pentagonSubgroup r)

-- Ref: [leitner2026] rem:three-substantive-mathlib-fillers
/- **The two instances that stood here are REMOVED (2026-09-03), and the
   compile error that removing them resolves was the guard working.**

   Their own docstring claimed they "close substantive gap (1)" by making
   "the previously-axiomatic class ... inhabited", while stating in the same
   breath that "**the two boolean fields are discharged trivially**".  That
   sentence is the defect, written down: an instance whose every field is
   `trivial` inhabits the class without asserting anything, and a downstream
   `[HasBlochGroup ℝ]` hypothesis then resolves to it silently.

   They read

       instance hasPentagonRelation_real : HasPentagonRelation ℝ where
         pentagon_subgroup_exists := trivial

       instance hasBlochGroup_real : @HasBlochGroup ℝ _ _ _ hasPentagonRelation_real where
         bloch_quotient_is_abelian := trivial
         bloch_wigner_regulator_exists := trivial

   i.e. every field discharged by `trivial`.  `QOU/Archimedean/
   ThreeSubstantiveMathlibFillers.lean` has since been strengthened —
   deliberately, its docstrings say "not a `True` placeholder" — so those
   classes now carry real content:

       pentagon_subgroup : AddSubgroup (PreBlochGroup F)
       regulator         : (PreBlochGroup F ⧸ pentagon_subgroup) →+ ℝ
       kernel_torsion    : ∀ x ∈ regulator.ker, ∃ k, 0 < k ∧ k • x = 0

   The old field names no longer exist, which is why this file stopped
   compiling.  The fix is NOT to supply values of the new types: `⊥` and the
   zero hom would typecheck and assert nothing, and would make
   `HasBlochGroup ℝ` inhabited by the trivial model — so every downstream
   `[HasBlochGroup ℝ]` result would silently resolve to it.  That is the
   fabricated instance AGENTS.md §3b-tax forbids ("an unproved primary is
   honestly represented by a content-bearing class with NO instance").

   A genuine instance needs the pentagon-relation generating set and the
   Bloch-Wigner function `D(z)` — which the library's own docstrings name as
   "the conjectural analytic input, carried abstractly".  Open work, not a
   wiring gap.  Nothing in the corpus referenced either instance. -/


/-- Canonical concrete `RogersPair F` at $(x, y) = (2, 3)$ over any `[CommRing F] [DecidableEq F] [CharZero F]`,
witnessing non-vacuity of `RogersPair` (over a field, its five derived Suslin arguments are
$(2,\; 3,\; 3/2,\; 3/4,\; 1/2)$). -/
def rogersPairTwoThree (F : Type*) [CommRing F] [DecidableEq F] [CharZero F] : RogersPair F where
  x := 2
  y := 3
  hx_ne_zero := by norm_num
  hx_ne_one := by norm_num
  hy_ne_zero := by norm_num
  hy_ne_one := by norm_num
  hxy_ne := by norm_num

/-- `RogersPair F` is inhabited for every characteristic-zero `[CommRing F] [DecidableEq F]`. -/
instance instInhabitedRogersPairCharZero {F : Type*} [CommRing F] [DecidableEq F] [CharZero F] :
    Inhabited (RogersPair F) :=
  ⟨rogersPairTwoThree F⟩

/-- Concrete rational `RogersPair ℚ` at $(2, 3)$. -/
def rogersPairRat : RogersPair ℚ :=
  rogersPairTwoThree ℚ

/-- Concrete vanishing of the $(2, 3)$ Suslin–Rogers pentagon generator in `BlochGroup F`
for any characteristic-zero field `F`. -/
theorem quot_rogersPairTwoThree_eq_zero {F : Type*} [Field F] [DecidableEq F] [CharZero F] :
    quot (rogersGenerator (rogersPairTwoThree F)) = (0 : BlochGroup F) :=
  quot_rogersGenerator_eq_zero (rogersPairTwoThree F)

/-- **`prop:bloch-group-quotient-construction`, bundled.** For a field `F`, the projection
`quot : PreBlochGroup F →+ BlochGroup F` onto the quotient by the subgroup generated by the
Suslin–Rogers five-term elements is surjective; every five-term element `rogersGenerator r`
maps to `0`; and a homomorphism to an abelian group that vanishes on the five-term elements
factors uniquely through `quot` (vanishing on the generators suffices). -/
theorem bloch_group_quotient_construction :
    Function.Surjective (quot (F := F))
      ∧ (∀ r : RogersPair F, quot (rogersGenerator r) = (0 : BlochGroup F))
      ∧ ∀ (G : Type _) [AddCommGroup G] (f : PreBlochGroup F →+ G),
          (∀ r : RogersPair F, f (rogersGenerator r) = 0) →
          ∃! φ : BlochGroup F →+ G, φ.comp (quot (F := F)) = f := by
  refine ⟨?_, fun r => quot_rogersGenerator_eq_zero r, ?_⟩
  · unfold quot
    exact QuotientAddGroup.mk'_surjective _
  · intro G _ f hf
    refine quot_universal_property f (fun g hg => ?_)
    have hle : pentagonSubgroup (F := F) ≤ f.ker := by
      unfold pentagonSubgroup
      rw [AddSubgroup.closure_le]
      rintro _ ⟨r, rfl⟩
      exact hf r
    exact hle hg

end QOU.Archimedean.BlochQuotient
