/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# The homomorphism from A₅ given by Klein's relations

* `homOfRel`: three elements of a group that satisfy Klein's relations are the images of the
  standard three under a homomorphism from `A₅`.
* `homOfRel_injective`: it is injective when the image of the five-cycle is not the identity,
  because `A₅` is simple.
* `conj_class`: every element of `A₅` other than the identity is conjugate to a fifth-turn
  `s` or `s²`, to the third-turn `s² t`, or to the half-turn `u`.
-/
import MathlibExt.KleinIcosahedral.Words
import Mathlib.GroupTheory.Subgroup.Simple
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

namespace KleinIcosahedral

open Equiv

/-- The alternating group on five letters. -/
abbrev A5 := alternatingGroup (Fin 5)

/-- The five-cycle in `A₅`. -/
def aS : A5 := ⟨σ, Equiv.Perm.mem_alternatingGroup.mpr (by decide)⟩
/-- The half-turn `t` in `A₅`. -/
def aT : A5 := ⟨θ, Equiv.Perm.mem_alternatingGroup.mpr (by decide)⟩
/-- The half-turn `u` in `A₅`. -/
def aU : A5 := ⟨υ, Equiv.Perm.mem_alternatingGroup.mpr (by decide)⟩

/-- The label of an element of `A₅`. -/
noncomputable def lab (g : A5) : Label := (exists_label g.1 g.2).choose

theorem word_lab (g : A5) : word σ θ υ (lab g) = g.1 := (exists_label g.1 g.2).choose_spec

theorem lab_mul (g h : A5) : lab (g * h) = mulWord (lab g) (lab h) :=
  label_injective (by rw [word_mulWord perm_rel, word_lab, word_lab, word_lab]; rfl)

variable {G : Type*} [Group G] {s t u : G}

/-- The homomorphism from `A₅` given by a triple that satisfies Klein's relations. -/
noncomputable def homOfRel (h : KleinRel s t u) : A5 →* G :=
  MonoidHom.mk' (fun g => word s t u (lab g)) fun g k => by
    show word s t u (lab (g * k)) = _
    rw [lab_mul, word_mulWord h]

theorem homOfRel_eq (h : KleinRel s t u) {g : A5} {x : Label} (hx : word σ θ υ x = g.1) :
    homOfRel h g = word s t u x := by
  have : lab g = x := label_injective (by rw [word_lab, hx])
  show word s t u (lab g) = _
  rw [this]

theorem homOfRel_s (h : KleinRel s t u) : homOfRel h aS = s := by
  rw [homOfRel_eq h (g := aS) (x := (1, none, 0)) (by decide)]
  simp [word, pow5_one, pow2]

theorem homOfRel_t (h : KleinRel s t u) : homOfRel h aT = t := by
  rw [homOfRel_eq h (g := aT) (x := (0, some 0, 0)) (by decide)]
  simp [word, pow2]

theorem homOfRel_u (h : KleinRel s t u) : homOfRel h aU = u := by
  rw [homOfRel_eq h (g := aU) (x := (0, none, 1)) (by decide)]
  simp [word, pow2_one]

/-- Any subgroup that contains the three images contains the whole image of `A₅`. -/
theorem homOfRel_mem (h : KleinRel s t u) (H : Subgroup G) (hs : s ∈ H) (ht : t ∈ H) (hu : u ∈ H)
    (g : A5) : homOfRel h g ∈ H := by
  show word s t u (lab g) ∈ H
  rcases lab g with ⟨a, _ | b, e⟩
  · exact H.mul_mem (H.pow_mem hs _) (H.pow_mem hu _)
  · exact H.mul_mem (H.mul_mem (H.mul_mem (H.pow_mem hs _) ht) (H.pow_mem hs _)) (H.pow_mem hu _)

theorem homOfRel_injective (h : KleinRel s t u) (hs : s ≠ 1) :
    Function.Injective (homOfRel h) := by
  rw [← MonoidHom.ker_eq_bot_iff]
  haveI : IsSimpleGroup A5 := alternatingGroup.isSimpleGroup (by simp)
  rcases (homOfRel h).normal_ker.eq_bot_or_eq_top with e | e
  · exact e
  · refine absurd ?_ hs
    have : aS ∈ (homOfRel h).ker := by rw [e]; exact Subgroup.mem_top _
    rwa [MonoidHom.mem_ker, homOfRel_s h] at this

theorem conj_class : ∀ g : A5, g = 1 ∨ ∃ c : A5, c * g * c⁻¹ = aS ∨ c * g * c⁻¹ = aS ^ 2 ∨
    c * g * c⁻¹ = aS ^ 2 * aT ∨ c * g * c⁻¹ = aU := by
  decide +kernel

/-- The half-turns that commute with `u`. -/
theorem commute_u : ∀ g : A5, g * g = 1 → g * aU = aU * g → g = 1 ∨ g = aU ∨ g = aT ∨
    g = aU * aT := by
  decide +kernel

theorem orderOf_aS : orderOf aS = 5 :=
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  orderOf_eq_prime (by decide) (by decide)

theorem orderOf_aS2 : orderOf (aS ^ 2) = 5 :=
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  orderOf_eq_prime (by decide) (by decide)

theorem orderOf_aR : orderOf (aS ^ 2 * aT) = 3 :=
  haveI : Fact (Nat.Prime 3) := ⟨by decide⟩
  orderOf_eq_prime (by decide) (by decide)

theorem orderOf_aR' : orderOf (aU * aS * aT) = 3 :=
  haveI : Fact (Nat.Prime 3) := ⟨by decide⟩
  orderOf_eq_prime (by decide) (by decide)

theorem orderOf_aU : orderOf aU = 2 := orderOf_eq_prime (by decide) (by decide)
theorem orderOf_aT : orderOf aT = 2 := orderOf_eq_prime (by decide) (by decide)
theorem orderOf_aUT : orderOf (aU * aT) = 2 := orderOf_eq_prime (by decide) (by decide)

end KleinIcosahedral
