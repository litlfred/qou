import QOU.Transcendental.MathlibExt.CompactExtends

/-!
# Sections of local homology

Let `X` be a Hausdorff space locally homeomorphic to a real inner product space of dimension `n + 1`
and `k` a commutative ring. A section is a choice of `μ x ∈ H_{n+1}(X, X ∖ x; k)` for every `x` that is
locally consistent: every point has an open neighbourhood `B` and a class of `H_{n+1}(X, X ∖ B; k)`
restricting to `μ y` for all `y ∈ B`. The sections form a `k`-module (`sections`).

The set where a section vanishes is open and closed (`isClopen_zero`), so on a connected `X` a section
is determined by its value at one point (`eq_of_eq_at`).

**Why.** Around any point take a cell `C` of a chart on which `μ` comes from one class `β`. Restriction
from `C` to each of its points is an isomorphism, so `μ` vanishes at one point of `C` exactly when `β = 0`,
that is, exactly when it vanishes at all of them.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LocalSections

open Set CategoryTheory Module MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CompactVanishing MathlibExt.ChartCellNhds

variable (k : Type) [CommRing k] (X : Type) [TopologicalSpace X] (n : ℕ)

/-- **Sections of local homology**: locally consistent choices of a class at each point. -/
def sections : Submodule k (∀ x : X, relHS k X {x}ᶜ (n + 1)) where
  carrier := {μ | ∀ x, ∃ B : Set X, IsOpen B ∧ x ∈ B ∧ Extends μ B}
  zero_mem' x := ⟨univ, isOpen_univ, mem_univ x, 0, fun _ _ => map_zero _⟩
  add_mem' {μ ν} hμ hν x := by
    obtain ⟨B, hB, hx, h⟩ := hμ x
    obtain ⟨C, hC, hx', h'⟩ := hν x
    obtain ⟨α, hα⟩ := h.mono (inter_subset_left : B ∩ C ⊆ B)
    obtain ⟨β, hβ⟩ := h'.mono (inter_subset_right : B ∩ C ⊆ C)
    exact ⟨B ∩ C, hB.inter hC, ⟨hx, hx'⟩, α + β, fun y hy => by rw [map_add, hα y hy, hβ y hy]; rfl⟩
  smul_mem' r μ hμ x := by
    obtain ⟨B, hB, hx, α, hα⟩ := hμ x
    exact ⟨B, hB, hx, r • α, fun y hy => by rw [map_smul, hα y hy]; rfl⟩

variable {k X n}

/-- A set is open and closed if around each point there is a neighbourhood lying inside it or
missing it. -/
theorem isClopen_of_local {Q : Set X}
    (h : ∀ x, ∃ C : Set X, x ∈ interior C ∧ ∀ y ∈ C, (y ∈ Q ↔ x ∈ Q)) : IsClopen Q := by
  constructor
  · refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun x hx => ?_)
    obtain ⟨C, hxC, hC⟩ := h x
    exact ⟨interior C, fun y hy hQ => hx ((hC y (interior_subset hy)).1 hQ), isOpen_interior, hxC⟩
  · refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨C, hxC, hC⟩ := h x
    exact ⟨interior C, fun y hy => (hC y (interior_subset hy)).2 hx, isOpen_interior, hxC⟩

variable [T2Space X] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))

include hloc in
/-- Around each point there is a neighbourhood on which a section vanishes everywhere or nowhere. -/
theorem exists_nhds_iff {μ : ∀ x : X, relHS k X {x}ᶜ (n + 1)} (hμ : μ ∈ sections k X n) (x : X) :
    ∃ C : Set X, x ∈ interior C ∧ ∀ y ∈ C, (μ y = 0 ↔ μ x = 0) := by
  obtain ⟨U, hU, hxU, ⟨h⟩⟩ := hloc x
  obtain ⟨B, hB, hxB, he⟩ := hμ x
  obtain ⟨C, hC, hCB, hxC⟩ := exists_cell_nhds hU h hxU hB hxB
  obtain ⟨β, hβ⟩ := he.mono hCB
  have key : ∀ y ∈ C, (μ y = 0 ↔ β = 0) := fun y hy => by
    haveI := ChartCellGood.isIso_restrict_cell k hU h hC hy (n + 1)
    rw [← hβ y hy]
    exact map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso
      (restrictHS k (singleton_subset_iff.2 hy) (n + 1))).1
  exact ⟨C, hxC, fun y hy => (key y hy).trans (key x (interior_subset hxC)).symm⟩

include hloc in
/-- **The zero set of a section is open and closed.** -/
theorem isClopen_zero {μ : ∀ x : X, relHS k X {x}ᶜ (n + 1)} (hμ : μ ∈ sections k X n) :
    IsClopen {x | μ x = 0} :=
  isClopen_of_local fun x => exists_nhds_iff hloc hμ x

include hloc in
/-- **On a connected space a section is determined by its value at one point.** -/
theorem eq_of_eq_at [PreconnectedSpace X] {μ ν : ∀ x : X, relHS k X {x}ᶜ (n + 1)}
    (hμ : μ ∈ sections k X n) (hν : ν ∈ sections k X n) {x : X} (h : μ x = ν x) : μ = ν := by
  have hz := (isClopen_zero hloc ((sections k X n).sub_mem hμ hν)).eq_univ
    ⟨x, sub_eq_zero.2 h⟩
  exact funext fun y => sub_eq_zero.1 (hz.ge (mem_univ y) : (μ - ν) y = 0)

end MathlibExt.LocalSections

end
