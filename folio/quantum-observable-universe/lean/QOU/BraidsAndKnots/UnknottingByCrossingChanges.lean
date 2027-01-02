/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import HeckeTemperleyLieb.BraidedTensorPowerAction
import HeckeTemperleyLieb.MarkovMoveInvariance
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# Every knot becomes the unknot after finitely many crossing changes

Links are taken as braids modulo the Markov moves (`Link`). By the theorems of Alexander and Markov
these classes are the links in the 3-sphere up to isotopy; those two theorems are not used here. A
link is a knot when its closure has one component, that is, when the permutation of the braid is one
cycle (`isKnot_close_iff`). A crossing change replaces one letter `σᵢ` of a braid by `σᵢ⁻¹`, or back.

`isKnot_iff_reachable`: a link is a knot exactly when it is reached from the unknot by a finite
sequence of crossing changes.

The proof uses no diagrams. Up to crossing changes a braid is its permutation, because the kernel of
`Bₙ → Sₙ` is the normal closure of the squares `σᵢ²` (`crossings_of_perm_eq`). Two permutations with
one cycle are conjugate, and conjugate braids have the same closure. So any knot on `n` strands
becomes the closure of `σ₁σ₂⋯σₙ₋₁`, and removing one strand at a time shows that this is the unknot.

-- Ref: [lickorish1997] Ch. 1: the unknotting number of a knot is finite.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.UnknottingByCrossingChanges

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction (factors_iff_sq)
open Relation

/-! ## Crossing changes of braids -/

/-- One letter `σᵢ` of a braid is replaced by its inverse, or an inverse by the letter. -/
inductive Crossing {n : ℕ} : BraidGroup n → BraidGroup n → Prop
  | neg (x y : BraidGroup n) (i : Fin n) : Crossing (x * σ i * y) (x * (σ i)⁻¹ * y)
  | pos (x y : BraidGroup n) (i : Fin n) : Crossing (x * (σ i)⁻¹ * y) (x * σ i * y)

theorem Crossing.symm {n : ℕ} {β γ : BraidGroup n} (h : Crossing β γ) : Crossing γ β := by
  cases h with
  | neg x y i => exact .pos x y i
  | pos x y i => exact .neg x y i

/-- A crossing change does not move the strands. -/
theorem Crossing.perm_eq {n : ℕ} {β γ : BraidGroup n} (h : Crossing β γ) :
    braidPerm n β = braidPerm n γ := by
  cases h <;> simp

theorem crossings_symm {n : ℕ} {β γ : BraidGroup n} (h : ReflTransGen Crossing β γ) :
    ReflTransGen Crossing γ β :=
  @Std.Symm.symm _ _ (@ReflTransGen.stdSymm _ Crossing ⟨fun _ _ => Crossing.symm⟩) _ _ h

/-- The squares of the generators. -/
def squares (n : ℕ) : Set (BraidGroup n) := Set.range fun i => σ i * σ i

theorem crossings_of_mem {n : ℕ} {k : BraidGroup n} (hk : k ∈ Subgroup.normalClosure (squares n)) :
    ∀ x : BraidGroup n, ReflTransGen Crossing (x * k) x := by
  refine Subgroup.closure_induction (p := fun k _ => ∀ x, ReflTransGen Crossing (x * k) x)
    ?_ ?_ ?_ ?_ hk
  · intro c hc x
    obtain ⟨_, ⟨i, rfl⟩, hc⟩ := Group.mem_conjugatesOfSet_iff.mp hc
    obtain ⟨g, rfl⟩ := isConj_iff.mp hc
    have h := Crossing.neg (x * g) (σ i * g⁻¹) i
    have e₁ : x * g * σ i * (σ i * g⁻¹) = x * (g * (σ i * σ i) * g⁻¹) := by group
    have e₂ : x * g * (σ i)⁻¹ * (σ i * g⁻¹) = x := by group
    rw [e₁, e₂] at h
    exact .single h
  · intro x; rw [mul_one]
  · intro a b _ _ ha hb x
    rw [← mul_assoc]
    exact (hb (x * a)).trans (ha x)
  · intro a _ ha x
    have h := ha (x * a⁻¹)
    rw [inv_mul_cancel_right] at h
    exact crossings_symm h

/-- Two braids with the same permutation differ by finitely many crossing changes. -/
theorem crossings_of_perm_eq {n : ℕ} {β γ : BraidGroup n} (h : braidPerm n β = braidPerm n γ) :
    ReflTransGen Crossing β γ := by
  obtain ⟨φ, hφ⟩ := (factors_iff_sq (QuotientGroup.mk' (Subgroup.normalClosure (squares n)))).mpr
    fun i => (QuotientGroup.eq_one_iff _).mpr (Subgroup.subset_normalClosure ⟨i, rfl⟩)
  have hq : (QuotientGroup.mk' (Subgroup.normalClosure (squares n))) γ =
      QuotientGroup.mk' (Subgroup.normalClosure (squares n)) β := by
    rw [hφ, MonoidHom.comp_apply, MonoidHom.comp_apply, h]
  have := crossings_of_mem (QuotientGroup.eq.mp hq) γ
  rwa [mul_inv_cancel_left] at this

/-- Every permutation of the strands is the permutation of a braid. -/
theorem braidPerm_surjective (n : ℕ) : Function.Surjective (braidPerm n) := by
  intro π
  have hπ : π ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hπ using Submonoid.closure_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact ⟨σ i, braidPerm_σ i⟩
  | one => exact ⟨1, map_one _⟩
  | mul x y _ _ hx hy =>
    obtain ⟨β, rfl⟩ := hx
    obtain ⟨γ, rfl⟩ := hy
    exact ⟨β * γ, map_mul _ _ _⟩

/-! ## Braids whose closure has one component -/

/-- The closure of `β` has one component: a labelling of the strands that agrees along the closure
is constant. -/
def OneComponent {n : ℕ} (β : BraidGroup n) : Prop :=
  ∀ f : Fin (n + 1) → Prop, (∀ x, f (braidPerm n β x) = f x) → ∀ x y, f x = f y

theorem oneComponent_iff_sameCycle {n : ℕ} (β : BraidGroup n) :
    OneComponent β ↔ ∀ x y, (braidPerm n β).SameCycle x y := by
  constructor
  · intro h x y
    have := h (fun z => (braidPerm n β).SameCycle x z)
      (fun z => propext Equiv.Perm.sameCycle_apply_right) x y
    exact this ▸ Equiv.Perm.SameCycle.refl _ _
  · intro h f hf x y
    obtain ⟨k, rfl⟩ := h x y
    have hz : ∀ (k : ℤ) x, f ((braidPerm n β ^ k) x) = f x := by
      intro k
      induction k using Int.induction_on with
      | zero => intro x; rfl
      | succ k ih => intro x; rw [zpow_add_one, Equiv.Perm.mul_apply, ih, hf]
      | pred k ih =>
        intro x
        rw [zpow_sub_one, Equiv.Perm.mul_apply, ih, ← hf, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
    exact (hz k x).symm

theorem oneComponent_conj {n : ℕ} (β γ : BraidGroup n) :
    OneComponent (γ * β * γ⁻¹) ↔ OneComponent β := by
  have key : ∀ β γ : BraidGroup n, OneComponent β → OneComponent (γ * β * γ⁻¹) := by
    intro β γ h f hf x y
    have := h (fun z => f (braidPerm n γ z)) (fun z => by
      have := hf (braidPerm n γ z)
      simpa using this) ((braidPerm n γ)⁻¹ x) ((braidPerm n γ)⁻¹ y)
    simpa using this
  refine ⟨fun h => ?_, key β γ⟩
  have := key _ γ⁻¹ h
  simpa [mul_assoc] using this

/-- The added strand does not move, and the others move as before. -/
theorem braidPerm_incl {n : ℕ} (β : BraidGroup n) :
    (∀ x : Fin (n + 1), braidPerm (n + 1) (incl n β) x.castSucc = (braidPerm n β x).castSucc) ∧
      braidPerm (n + 1) (incl n β) (Fin.last (n + 1)) = Fin.last (n + 1) := by
  let S : Subgroup (BraidGroup n) :=
    { carrier := {β | (∀ x : Fin (n + 1),
          braidPerm (n + 1) (incl n β) x.castSucc = (braidPerm n β x).castSucc) ∧
        braidPerm (n + 1) (incl n β) (Fin.last (n + 1)) = Fin.last (n + 1)}
      one_mem' := by simp
      mul_mem' := fun {a b} ha hb => by
        refine ⟨fun x => ?_, ?_⟩
        · simp only [map_mul, Equiv.Perm.mul_apply, hb.1, ha.1]
        · simp only [map_mul, Equiv.Perm.mul_apply, hb.2, ha.2]
      inv_mem' := fun {a} ha => by
        refine ⟨fun x => ?_, ?_⟩
        · rw [map_inv, map_inv, map_inv, Equiv.Perm.inv_eq_iff_eq, ha.1, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
        · rw [map_inv, map_inv, Equiv.Perm.inv_eq_iff_eq, ha.2] }
  have hgen : ∀ i : Fin n, σ i ∈ S := by
    intro i
    refine ⟨fun x => ?_, ?_⟩
    · rw [incl_σ, braidPerm_σ, braidPerm_σ, Fin.succ_castSucc]
      exact (Fin.castSucc_injective _).swap_apply _ _ _
    · rw [incl_σ, braidPerm_σ, Fin.succ_castSucc]
      exact Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne' (Fin.castSucc_lt_last _).ne'
  have htop : S = ⊤ := by
    refine eq_top_iff.mpr (le_trans (PresentedGroup.closure_range_of (braidRelators n)).ge ?_)
    refine (Subgroup.closure_le _).mpr ?_
    rintro _ ⟨i, rfl⟩
    exact hgen i
  have hβ : β ∈ S := by rw [htop]; trivial
  exact hβ

/-- Stabilisation, with either sign, keeps the number of components equal to one or not. -/
theorem oneComponent_stab {n : ℕ} (β : BraidGroup n) :
    OneComponent (incl n β * σ (Fin.last n)) ↔ OneComponent β := by
  obtain ⟨h₁, h₂⟩ := braidPerm_incl β
  set L : Fin (n + 1) := Fin.last n
  have hs : ∀ x, braidPerm (n + 1) (incl n β * σ L) x =
      braidPerm (n + 1) (incl n β) (Equiv.swap L.castSucc (Fin.last (n + 1)) x) := by
    intro x; rw [map_mul, braidPerm_σ, Equiv.Perm.mul_apply]; rfl
  have e₁ : braidPerm (n + 1) (incl n β * σ L) L.castSucc = Fin.last (n + 1) := by
    rw [hs, Equiv.swap_apply_left, h₂]
  have e₂ : braidPerm (n + 1) (incl n β * σ L) (Fin.last (n + 1)) =
      (braidPerm n β L).castSucc := by
    rw [hs, Equiv.swap_apply_right, h₁]
  have e₃ : ∀ x : Fin (n + 1), x ≠ L →
      braidPerm (n + 1) (incl n β * σ L) x.castSucc = (braidPerm n β x).castSucc := by
    intro x hx
    rw [hs, Equiv.swap_apply_of_ne_of_ne (fun h => hx (Fin.castSucc_injective _ h))
      (Fin.castSucc_lt_last _).ne, h₁]
  constructor
  · intro h f hf x y
    have := h (Fin.lastCases (f L) f) (fun z => ?_) x.castSucc y.castSucc
    · simpa using this
    · refine Fin.lastCases ?_ (fun z => ?_) z
      · rw [e₂]; simp [hf]
      · by_cases hz : z = L
        · subst hz; rw [e₁]; simp
        · rw [e₃ z hz]; simp [hf]
  · intro h f hf
    have a₁ : f (Fin.last (n + 1)) = f L.castSucc := by rw [← hf L.castSucc, e₁]
    have a₂ : ∀ x, f (braidPerm n β x).castSucc = f x.castSucc := by
      intro x
      by_cases hx : x = L
      · subst hx; rw [← e₂, hf, a₁]
      · rw [← e₃ x hx, hf]
    have hc := h (fun x => f x.castSucc) a₂
    have hl : ∀ x, f x = f L.castSucc := fun x =>
      Fin.lastCases a₁ (fun x => hc x L) x
    intro x y
    rw [hl x, hl y]

theorem oneComponent_of_crossings {n : ℕ} {β γ : BraidGroup n} (h : ReflTransGen Crossing β γ)
    (hβ : OneComponent β) : OneComponent γ := by
  induction h with
  | refl => exact hβ
  | tail _ hc ih => rwa [OneComponent, ← hc.perm_eq]

theorem oneComponent_stabInv {n : ℕ} (β : BraidGroup n) :
    OneComponent (incl n β * (σ (Fin.last n))⁻¹) ↔ OneComponent β := by
  have h : braidPerm (n + 1) (incl n β * (σ (Fin.last n))⁻¹) =
      braidPerm (n + 1) (incl n β * σ (Fin.last n)) := by simp
  rw [← oneComponent_stab β, OneComponent, h, OneComponent]

/-- The permutation of a braid on at least two strands whose closure has one component is a cycle
that moves every strand. -/
theorem OneComponent.isCycle {n : ℕ} {β : BraidGroup (n + 1)} (h : OneComponent β) :
    (braidPerm (n + 1) β).IsCycle ∧ (braidPerm (n + 1) β).support = Finset.univ := by
  rw [oneComponent_iff_sameCycle] at h
  have hm : ∀ x, braidPerm (n + 1) β x ≠ x := by
    intro x hx
    have he : ∀ y, y = x := fun y =>
      ((Equiv.Perm.SameCycle.eq_of_left (h x y) hx)).symm
    exact absurd ((he 0).trans (he 1).symm) (by simp)
  exact ⟨⟨0, hm 0, fun y _ => h 0 y⟩, Finset.eq_univ_iff_forall.mpr fun x =>
    Equiv.Perm.mem_support.mpr (hm x)⟩

/-- Two braids on the same strands with one-component closures: after finitely many crossing changes
the first is conjugate to the second. -/
theorem OneComponent.crossings_conj {n : ℕ} {β γ : BraidGroup n} (hβ : OneComponent β)
    (hγ : OneComponent γ) : ∃ δ, ReflTransGen Crossing β (δ * γ * δ⁻¹) := by
  cases n with
  | zero =>
    exact ⟨1, crossings_of_perm_eq (Equiv.ext fun x => (Fin.eq_zero _).trans (Fin.eq_zero _).symm)⟩
  | succ n =>
    obtain ⟨c₁, s₁⟩ := hβ.isCycle
    obtain ⟨c₂, s₂⟩ := hγ.isCycle
    obtain ⟨τ, hτ⟩ := isConj_iff.mp (c₂.isConj c₁ (by rw [s₁, s₂]))
    obtain ⟨δ, rfl⟩ := braidPerm_surjective (n + 1) τ
    exact ⟨δ, crossings_of_perm_eq (by rw [map_mul, map_mul, map_inv, hτ])⟩

/-! ## Links, knots and the unknot -/

/-- Links: braids on any number of strands, modulo the Markov moves. -/
def Link : Type := Quot MarkovStep

/-- The closure of a braid. -/
def close {n : ℕ} (β : BraidGroup n) : Link := Quot.mk _ ⟨n, β⟩

/-- The unknot: the closure of one strand. -/
def unknot : Link := close (1 : BraidGroup 0)

/-- A link is a knot when its closure has one component. -/
def IsKnot : Link → Prop :=
  Quot.lift (fun b => OneComponent b.2) fun a b h => propext <| by
    cases h with
    | conj n β γ => exact (oneComponent_conj β γ).symm
    | stab n β => exact (oneComponent_stab β).symm
    | stabInv n β => exact (oneComponent_stabInv β).symm

/-- The closure of a braid is a knot exactly when its permutation is one cycle on the strands. -/
theorem isKnot_close_iff {n : ℕ} (β : BraidGroup n) :
    IsKnot (close β) ↔ ∀ x y, (braidPerm n β).SameCycle x y :=
  oneComponent_iff_sameCycle β

/-- A crossing change of links: a crossing change of braids with these closures. -/
def LinkCrossing (K L : Link) : Prop :=
  ∃ (n : ℕ) (β γ : BraidGroup n), Crossing β γ ∧ close β = K ∧ close γ = L

theorem LinkCrossing.symm {K L : Link} : LinkCrossing K L → LinkCrossing L K :=
  fun ⟨n, β, γ, h, hK, hL⟩ => ⟨n, γ, β, h.symm, hL, hK⟩

theorem close_crossings {n : ℕ} {β γ : BraidGroup n} (h : ReflTransGen Crossing β γ) :
    ReflTransGen LinkCrossing (close β) (close γ) :=
  h.lift close fun _ _ h => ⟨n, _, _, h, rfl, rfl⟩

theorem close_conj {n : ℕ} (β γ : BraidGroup n) : close (γ * β * γ⁻¹) = close β :=
  (Quot.sound (.conj n β γ)).symm

/-- The braid `σ₁σ₂⋯σₙ` on `n + 1` strands. -/
def staircase : (n : ℕ) → BraidGroup n
  | 0 => 1
  | n + 1 => incl n (staircase n) * σ (Fin.last n)

theorem close_staircase : ∀ n, close (staircase n) = unknot
  | 0 => rfl
  | n + 1 => (Quot.sound (.stab n (staircase n))).symm.trans (close_staircase n)

theorem oneComponent_staircase : ∀ n, OneComponent (staircase n)
  | 0 => fun f _ x y => by rw [Fin.eq_zero x, Fin.eq_zero y]
  | n + 1 => (oneComponent_stab _).mpr (oneComponent_staircase n)

/-- **Every knot becomes the unknot after finitely many crossing changes.** -/
theorem IsKnot.unknots {K : Link} (hK : IsKnot K) : ReflTransGen LinkCrossing K unknot := by
  obtain ⟨n, β⟩ := K
  obtain ⟨δ, hδ⟩ := OneComponent.crossings_conj (β := β) hK (oneComponent_staircase n)
  have := close_crossings hδ
  rwa [close_conj, close_staircase] at this

/-- **Knots are the links reached from the unknot by crossing changes.** A link has one component
exactly when a finite sequence of crossing changes leads to it from the unknot. -/
theorem isKnot_iff_reachable (K : Link) :
    IsKnot K ↔ ReflTransGen LinkCrossing unknot K := by
  constructor
  · exact fun h => @Std.Symm.symm _ _ (@ReflTransGen.stdSymm _ LinkCrossing ⟨fun _ _ => LinkCrossing.symm⟩) _ _ h.unknots
  · intro h
    induction h with
    | refl => exact oneComponent_staircase 0
    | tail _ hc ih =>
      obtain ⟨n, β, γ, hβγ, rfl, rfl⟩ := hc
      exact oneComponent_of_crossings (.single hβγ) ih

end QOU.BraidsAndKnots.UnknottingByCrossingChanges
