import MathlibExt.QuantumModularCocycle
import Mathlib.GroupTheory.SpecificGroups.Alternating

/-!
# Functional equations as Čech cocycles

A functional equation `f − f|γ = h_γ` is a patching rule. Cover a space by the translates
`U_α = α·U` of a fundamental domain, indexed by `α ∈ G`, and put the local section
`f_α = f|α` on `U_α`. On an overlap the sections differ by `g_{αβ} = f_β − f_α`, which is a
Čech 1-cocycle (`g_{αβ} + g_{βγ} = g_{αγ}`) and is `G`-equivariant
(`g_{αε, βε} = g_{αβ}|ε`). Equivariant Čech data on this cover are exactly descent data on
the quotient `G\X` (cusps, or roots of unity modulo Galois).

This file proves that dictionary algebraically, for any right slash action:

* `cechOfGroup h`, `groupOfCech g`: group 1-cocycles and equivariant Čech 1-cocycles on the
  `G`-indexed cover correspond, `g_{αβ} = h(βα⁻¹)|α` and `h(γ) = g_{1γ}`.
  `isCechCocycle_cechOfGroup`, `isGroupCocycle_groupOfCech`, `groupOfCech_cechOfGroup`,
  `cechOfGroup_groupOfCech`.
* Coboundaries correspond: an equivariant Čech coboundary `g_{αβ} = s_β − s_α` with
  equivariant `s` is `s_α = s_1|α`, and its group cocycle is minus the defect of `s_1`
  (`groupOfCech_coboundary`).
* `cechOfGroup_defect`: the Čech cocycle of a functional equation is the transition data of
  the local sections `f_α = f|α`.

So "functional equation modulo `V`" = "Čech 1-cocycle of local sections with values in `V`",
and `H¹(G, V)` is the equivariant Čech `H¹` of the `G`-indexed cover. Across the levels of a
tower, the patching obstruction is the `lim¹` term of `MathlibExt.QuantumModularTower`.

**Bring / `A₅`.** `alternating_five_H1_vanishes_over_ℚ`: for `A₅` (the icosahedral group of
Bring's curve) acting on any `ℚ`-vector space, every functional-equation cocycle is a
coboundary. Over `ℤ`, the averaging proof needs `|A₅| = 60` invertible, so the only primes
where `A₅` can carry a nontrivial functional equation are `2, 3, 5`.

Sorry-free, axiom-free, no analysis.
-/

namespace QOU.Infra.QuantumModular.Cech

open QOU.Infra.QuantumModular

variable {G : Type*} [Group G] {M : Type*} [AddCommGroup M] (S : RightSlash G M)

/-- A Čech 1-cochain on the `G`-indexed cover is a Čech cocycle:
`g_{αβ} + g_{βγ} = g_{αγ}`. -/
def IsCechCocycle (g : G → G → M) : Prop := ∀ α β γ, g α β + g β γ = g α γ

/-- `G`-equivariance of a Čech cochain: `g_{αε, βε} = g_{αβ}|ε`. -/
def IsEquivariant (g : G → G → M) : Prop := ∀ α β ε, g (α * ε) (β * ε) = S.slash ε (g α β)

/-- From a group cocycle to Čech data: `g_{αβ} = h(β α⁻¹)|α`. -/
def cechOfGroup (h : G → M) : G → G → M := fun α β => S.slash α (h (β * α⁻¹))

/-- From Čech data to a group cochain: `h(γ) = g_{1γ}`. -/
def groupOfCech (g : G → G → M) : G → M := fun γ => g 1 γ

theorem isCechCocycle_cechOfGroup (h : G → M) (hc : IsCocycle S h) :
    IsCechCocycle (cechOfGroup S h) := by
  intro α β γ
  simp only [cechOfGroup]
  have e := hc (γ * β⁻¹) (β * α⁻¹)
  have hm : γ * β⁻¹ * (β * α⁻¹) = γ * α⁻¹ := by group
  rw [hm] at e
  rw [e, map_add, ← S.slash_mul]
  have : β * α⁻¹ * α = β := by group
  rw [this]
  abel

theorem isEquivariant_cechOfGroup (h : G → M) : IsEquivariant S (cechOfGroup S h) := by
  intro α β ε
  simp only [cechOfGroup, S.slash_mul]
  have : β * ε * (α * ε)⁻¹ = β * α⁻¹ := by group
  rw [this]

theorem isGroupCocycle_groupOfCech (g : G → G → M) (hc : IsCechCocycle g)
    (he : IsEquivariant S g) : IsCocycle S (groupOfCech g) := by
  intro γ δ
  simp only [groupOfCech]
  have e1 := hc 1 δ (γ * δ)
  have e2 := he 1 γ δ
  rw [one_mul] at e2
  rw [← e1, e2]
  abel

theorem groupOfCech_cechOfGroup (h : G → M) : groupOfCech (cechOfGroup S h) = h := by
  funext γ
  simp [groupOfCech, cechOfGroup, S.slash_one]

theorem cechOfGroup_groupOfCech (g : G → G → M) (he : IsEquivariant S g) :
    cechOfGroup S (groupOfCech g) = g := by
  funext α β
  simp only [cechOfGroup, groupOfCech]
  have := he 1 (β * α⁻¹) α
  rw [one_mul, show β * α⁻¹ * α = β by group] at this
  exact this.symm

/-- **Coboundaries match.** An equivariant section `s_α = s_1|α` gives the Čech coboundary
`g_{αβ} = s_β − s_α`, whose group cocycle is `γ ↦ s_1|γ − s_1`, minus the defect of `s_1`. -/
theorem groupOfCech_coboundary (s₁ : M) :
    groupOfCech (fun α β => S.slash β s₁ - S.slash α s₁) = fun γ => -defect S s₁ γ := by
  funext γ
  simp [groupOfCech, defect, S.slash_one]

/-- **A functional equation is patching data.** With local sections `f_α = f|α`, the
transition functions `f_β − f_α` are the Čech cocycle of the group cocycle `−h`, where
`h_γ = f − f|γ` is the functional-equation defect. -/
theorem cechOfGroup_defect (f : M) :
    (fun α β => S.slash β f - S.slash α f) = cechOfGroup S (fun γ => -defect S f γ) := by
  funext α β
  simp only [cechOfGroup, defect, map_neg, map_sub, ← S.slash_mul]
  rw [show β * α⁻¹ * α = β by group]
  abel

/-! ## Where a functional equation is defined: a chain of ideals -/

/-- The levels of a decreasing chain `V 0 ≥ V 1 ≥ ⋯` (e.g. Habiro ideals `((q;q)_n)`) at
which `f` satisfies its functional equation modulo `V n`. -/
def definedLevels (V : ℕ → AddSubgroup M) (f : M) : Set ℕ :=
  {n | IsQuantumModular S (V n) f}

/-- **The levels where a functional equation holds form an initial segment.** If it holds
modulo `V n` it holds modulo every coarser `V m`, `m ≤ n`. So each `f` has a well-defined
depth: either every level, or a first level where the equation fails, which marks the
boundary of the region where it is defined. -/
theorem definedLevels_downward (V : ℕ → AddSubgroup M) (hV : Antitone V) (f : M)
    {m n : ℕ} (hmn : m ≤ n) (hn : n ∈ definedLevels S V f) : m ∈ definedLevels S V f :=
  quantumModular_mono S (hV hmn) hn

/-! ## Bring's curve: the icosahedral group `A₅` -/

/-- **`A₅` carries no rational functional equation.** For the alternating group `A₅`
(automorphisms of Bring's curve) acting by any right slash action on a `ℚ`-vector space, every
cocycle with values in a subspace `V` is the defect of an element of `V`. -/
theorem alternating_five_H1_vanishes_over_ℚ {M : Type*} [AddCommGroup M] [Module ℚ M]
    (S : RightSlash (alternatingGroup (Fin 5)) M) (V : Submodule ℚ M)
    (h : alternatingGroup (Fin 5) → M) (hc : IsCocycle S h) (hV : ∀ γ, h γ ∈ V) :
    IsCoboundaryIn S V.toAddSubgroup h :=
  isCoboundary_of_finite S V h hc hV

end QOU.Infra.QuantumModular.Cech
