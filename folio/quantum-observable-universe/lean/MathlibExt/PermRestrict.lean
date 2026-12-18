import MathlibExt.HypermapEuler

/-!
# `MathlibExt.PermRestrict` — restricting a hypermap to a union of components

Thread "Close the Bring surface gaps", bean `qou-gu23`, torus input (owner card 2026-12-04
00:57Z, "A. Prove it in Lean").

For a set `C` of darts invariant under a permutation `p`, `restr p C` is `p` on `C` and the
identity off `C`. Cycles of the restriction are the cycles of `p` inside `C` together with one
fixed point for each dart outside `C`, so

  `c (restr p C) + c (restr p Cᶜ) = c p + |α|`,

and the same holds for the components of a pair. With the Euler relation this makes the genus
additive over a split of the darts into two invariant parts (`genus_restr_add`).

No `sorry`, no axiom, no `native_decide`.
-/

namespace Hypermap

open Equiv Function

variable {α : Type*}

/-! ## A counting lemma -/

section Count

variable [Finite α] (C : α → Prop) (r : Setoid α) (hC : ∀ x y, r x y → (C x ↔ C y))

/-- The relation `r` on `C` and equality off `C`. -/
def restrSetoid : Setoid α where
  r x y := (C x ∧ r x y) ∨ (¬ C x ∧ x = y)
  iseqv := by
    refine ⟨fun x => ?_, fun {x y} h => ?_, fun {x y z} h1 h2 => ?_⟩
    · by_cases h : C x
      · exact Or.inl ⟨h, r.iseqv.refl x⟩
      · exact Or.inr ⟨h, rfl⟩
    · rcases h with ⟨hx, h⟩ | ⟨hx, rfl⟩
      · exact Or.inl ⟨(hC x y h).1 hx, r.iseqv.symm h⟩
      · exact Or.inr ⟨hx, rfl⟩
    · rcases h1 with ⟨hx, h1⟩ | ⟨hx, rfl⟩
      · rcases h2 with ⟨_, h2⟩ | ⟨hy, rfl⟩
        · exact Or.inl ⟨hx, r.iseqv.trans h1 h2⟩
        · exact Or.inl ⟨hx, h1⟩
      · exact h2

open Classical in
/-- Classes of the restricted relation: classes of `r` inside `C`, and the darts outside `C`. -/
noncomputable def restrEquiv :
    Quotient (restrSetoid C r hC) ≃ {q : Quotient r // C q.out} ⊕ {x // ¬ C x} where
  toFun := Quotient.lift (fun x => if h : C x then
      Sum.inl ⟨⟦x⟧, (hC _ _ (Quotient.mk_out (s := r) x)).2 h⟩ else Sum.inr ⟨x, h⟩)
    (by
      rintro x y (⟨hx, h⟩ | ⟨hx, rfl⟩)
      · have hy := (hC x y h).1 hx
        simp only [dif_pos hx, dif_pos hy]
        exact congrArg Sum.inl (Subtype.ext (Quotient.sound h))
      · rfl)
  invFun := fun z => match z with
    | Sum.inl q => Quotient.mk (restrSetoid C r hC) q.1.out
    | Sum.inr x => Quotient.mk (restrSetoid C r hC) x.1
  left_inv := by
    intro q
    induction q using Quotient.inductionOn with
    | h x =>
    by_cases hx : C x
    · simp only [Quotient.lift_mk, dif_pos hx]
      apply Quotient.sound
      have h := Quotient.mk_out (s := r) x
      exact Or.inl ⟨(hC _ _ h).2 hx, h⟩
    · simp only [Quotient.lift_mk, dif_neg hx]
  right_inv := by
    rintro (⟨q, hq⟩ | ⟨x, hx⟩)
    · simp only [Quotient.lift_mk, dif_pos hq, Quotient.out_eq]
    · simp only [Quotient.lift_mk, dif_neg hx]

theorem card_restr :
    Nat.card (Quotient (restrSetoid C r hC)) =
      Nat.card {q : Quotient r // C q.out} + Nat.card {x // ¬ C x} := by
  rw [Nat.card_congr (restrEquiv C r hC), Nat.card_sum]

/-- **Counting.** Restricting to `C` and to its complement counts each class of `r` once and
each dart once more. -/
theorem card_restr_add :
    Nat.card (Quotient (restrSetoid C r hC)) +
      Nat.card (Quotient (restrSetoid (fun x => ¬ C x) r
        (fun x y h => not_congr (hC x y h)))) =
      Nat.card (Quotient r) + Nat.card α := by
  classical
  rw [card_restr, card_restr]
  have h1 : Nat.card {q : Quotient r // C q.out} + Nat.card {q : Quotient r // ¬ C q.out} =
      Nat.card (Quotient r) := by
    rw [← Nat.card_sum]; exact Nat.card_congr (Equiv.sumCompl _)
  have h2 : Nat.card {x // ¬ C x} + Nat.card {x // ¬ ¬ C x} = Nat.card α := by
    simp only [not_not]
    rw [add_comm, ← Nat.card_sum]; exact Nat.card_congr (Equiv.sumCompl _)
  omega

end Count

/-! ## Restricting a permutation -/

section Restr

open Classical in
/-- `p` on the invariant set `C`, the identity off it. -/
noncomputable def restr (p : Perm α) (C : α → Prop) (hC : ∀ x, C (p x) ↔ C x) : Perm α where
  toFun x := if C x then p x else x
  invFun x := if C x then p⁻¹ x else x
  left_inv x := by
    by_cases h : C x
    · have h' : C (p x) := (hC x).2 h
      simp only [if_pos h, if_pos h', Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
    · simp only [if_neg h]
  right_inv x := by
    by_cases h : C x
    · have h' : C (p⁻¹ x) := by
        have := hC (p⁻¹ x); rw [Equiv.Perm.coe_inv, Equiv.apply_symm_apply] at this; exact this.1 h
      dsimp only; rw [if_pos h, if_pos h']; simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
    · simp only [if_neg h]

variable {p q : Perm α} {C : α → Prop} {hC : ∀ x, C (p x) ↔ C x}

theorem restr_apply_of {x : α} (h : C x) : restr p C hC x = p x := by
  classical
  change (if C x then p x else x) = p x
  rw [if_pos h]

theorem restr_apply_of_not {x : α} (h : ¬ C x) : restr p C hC x = x := by
  classical
  change (if C x then p x else x) = x
  rw [if_neg h]

theorem pow_inv_iff (hC : ∀ x, C (p x) ↔ C x) (n : ℕ) (x : α) : C ((p ^ n) x) ↔ C x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, hC, ih]

theorem restr_pow_of {x : α} (h : C x) (n : ℕ) : (restr p C hC ^ n) x = (p ^ n) x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply, ih, pow_succ', Perm.mul_apply,
      restr_apply_of ((pow_inv_iff hC n x).2 h)]

theorem restr_pow_of_not {x : α} (h : ¬ C x) (n : ℕ) : (restr p C hC ^ n) x = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, ih, restr_apply_of_not h]

theorem sameCycle_inv (hC : ∀ x, C (p x) ↔ C x) {x y : α} (h : p.SameCycle x y) :
    C x ↔ C y := by
  obtain ⟨i, rfl⟩ := h
  induction i using Int.induction_on with
  | zero => rfl
  | succ i ih => rw [add_comm, zpow_add, zpow_one, Perm.mul_apply, hC, ih]
  | pred i ih =>
    rw [sub_eq_add_neg, add_comm, zpow_add, zpow_neg, zpow_one, Perm.mul_apply, ih]
    have := hC (p⁻¹ ((p ^ (-(i : ℤ))) x))
    rw [Equiv.Perm.coe_inv, Equiv.apply_symm_apply] at this
    exact this

variable [Finite α]

theorem sameCycle_restr_iff (x y : α) :
    (restr p C hC).SameCycle x y ↔ (C x ∧ p.SameCycle x y) ∨ (¬ C x ∧ x = y) := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    by_cases hx : C x
    · rw [restr_pow_of hx] at hn
      exact Or.inl ⟨hx, ⟨n, by rw [zpow_natCast]; exact hn⟩⟩
    · rw [restr_pow_of_not hx] at hn
      exact Or.inr ⟨hx, hn⟩
  · rintro (⟨hx, h⟩ | ⟨-, rfl⟩)
    · obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
      exact ⟨n, by rw [zpow_natCast, restr_pow_of hx]; exact hn⟩
    · exact Perm.SameCycle.refl _ _

theorem numCycles_restr (hC : ∀ x, C (p x) ↔ C x) :
    numCycles (restr p C hC) = Nat.card (Quotient (restrSetoid C (Perm.SameCycle.setoid p)
      (fun _ _ h => sameCycle_inv hC h))) :=
  Nat.card_congr (Quotient.congrRight (fun x y => sameCycle_restr_iff x y))

/-- **Cycle counts add.** -/
theorem numCycles_restr_add (hC : ∀ x, C (p x) ↔ C x) :
    numCycles (restr p C hC) + numCycles (restr p (fun x => ¬ C x) (fun x => not_congr (hC x))) =
      numCycles p + Nat.card α := by
  rw [numCycles_restr, numCycles_restr]
  exact card_restr_add C _ _

end Restr

theorem restr_mul {p q : Perm α} {C : α → Prop} (hp : ∀ x, C (p x) ↔ C x)
    (hq : ∀ x, C (q x) ↔ C x) :
    restr p C hp * restr q C hq = restr (p * q) C (fun x => by rw [Perm.mul_apply, hp, hq]) := by
  ext x
  by_cases h : C x
  · rw [Perm.mul_apply, restr_apply_of h, restr_apply_of ((hq x).2 h), restr_apply_of h,
      Perm.mul_apply]
  · rw [Perm.mul_apply, restr_apply_of_not h, restr_apply_of_not h, restr_apply_of_not h]

/-! ## Components of a restricted pair -/

section Comp

variable [Fintype α] [DecidableEq α] {σ τ : Perm α} {C : α → Prop}

theorem compRel_inv (hσ : ∀ x, C (σ x) ↔ C x) (hτ : ∀ x, C (τ x) ↔ C x) {x y : α}
    (h : compRel σ τ x y) : C x ↔ C y := by
  have := compRel_of_stab (k := fun x => C x) (fun u => propext (hσ u))
    (fun u => propext (hτ u)) h
  exact Iff.of_eq this

theorem compRel_restr_iff (hσ : ∀ x, C (σ x) ↔ C x) (hτ : ∀ x, C (τ x) ↔ C x) (x y : α) :
    compRel (restr σ C hσ) (restr τ C hτ) x y ↔ (C x ∧ compRel σ τ x y) ∨ (¬ C x ∧ x = y) := by
  classical
  have hσm : σ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  have hτm : τ ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) := Subgroup.subset_closure (by simp)
  constructor
  · intro h
    let k : α → Quotient (compRel σ τ) ⊕ α := fun u =>
      if C u then Sum.inl (Quotient.mk _ u) else Sum.inr u
    have hk : ∀ (p : Perm α) (hp : ∀ x, C (p x) ↔ C x),
        p ∈ Subgroup.closure ({σ, τ} : Set (Perm α)) → restr p C hp ∈ stab k := by
      intro p hp hpm u
      by_cases hu : C u
      · have hu' : C (p u) := (hp u).2 hu
        simp only [k, restr_apply_of hu, if_pos hu, if_pos hu']
        exact congrArg Sum.inl (Quotient.sound (rs (compRel_of_mem hpm u)))
      · simp only [restr_apply_of_not hu]
    have hxy := compRel_of_stab (hk σ hσ hσm) (hk τ hτ hτm) h
    by_cases hx : C x
    · by_cases hy : C y
      · simp only [k, if_pos hx, if_pos hy, Sum.inl.injEq] at hxy
        exact Or.inl ⟨hx, Quotient.exact hxy⟩
      · simp only [k, if_pos hx, if_neg hy, reduceCtorEq] at hxy
    · by_cases hy : C y
      · simp only [k, if_neg hx, if_pos hy, reduceCtorEq] at hxy
      · simp only [k, if_neg hx, if_neg hy, Sum.inr.injEq] at hxy
        exact Or.inr ⟨hx, hxy⟩
  · rintro (⟨hx, h⟩ | ⟨-, rfl⟩)
    · have hy : C y := (compRel_inv hσ hτ h).1 hx
      let k : α → Option (Quotient (compRel (restr σ C hσ) (restr τ C hτ))) := fun u =>
        if C u then some (Quotient.mk _ u) else none
      have hk : ∀ (p : Perm α) (hp : ∀ x, C (p x) ↔ C x),
          restr p C hp ∈ Subgroup.closure ({restr σ C hσ, restr τ C hτ} : Set (Perm α)) →
          p ∈ stab k := by
        intro p hp hpm u
        by_cases hu : C u
        · have hu' : C (p u) := (hp u).2 hu
          simp only [k, if_pos hu, if_pos hu', Option.some.injEq]
          have := compRel_of_mem hpm u
          rw [restr_apply_of hu] at this
          exact Quotient.sound (rs this)
        · have hu' : ¬ C (p u) := fun h => hu ((hp u).1 h)
          simp only [k, if_neg hu, if_neg hu']
      have hxy := compRel_of_stab (hk σ hσ (Subgroup.subset_closure (by simp)))
        (hk τ hτ (Subgroup.subset_closure (by simp))) h
      simp only [k, if_pos hx, if_pos hy, Option.some.injEq] at hxy
      exact Quotient.exact hxy
    · exact rr _ x

/-- **Component counts add.** -/
theorem numComp_restr_add (hσ : ∀ x, C (σ x) ↔ C x) (hτ : ∀ x, C (τ x) ↔ C x) :
    numComp (restr σ C hσ) (restr τ C hτ) +
      numComp (restr σ (fun x => ¬ C x) (fun x => not_congr (hσ x)))
        (restr τ (fun x => ¬ C x) (fun x => not_congr (hτ x))) =
      numComp σ τ + Nat.card α := by
  have e1 : numComp (restr σ C hσ) (restr τ C hτ) =
      Nat.card (Quotient (restrSetoid C (compRel σ τ) (fun _ _ h => compRel_inv hσ hτ h))) :=
    Nat.card_congr (Quotient.congrRight (fun x y => compRel_restr_iff hσ hτ x y))
  have e2 : numComp (restr σ (fun x => ¬ C x) (fun x => not_congr (hσ x)))
        (restr τ (fun x => ¬ C x) (fun x => not_congr (hτ x))) =
      Nat.card (Quotient (restrSetoid (fun x => ¬ C x) (compRel σ τ)
        (fun _ _ h => not_congr (compRel_inv hσ hτ h)))) :=
    Nat.card_congr (Quotient.congrRight (fun x y =>
      compRel_restr_iff (C := fun x => ¬ C x) (fun u => not_congr (hσ u))
        (fun u => not_congr (hτ u)) x y))
  rw [e1, e2]
  exact card_restr_add C (compRel σ τ) _

/-- **The genus is additive** over a split of the darts into two invariant parts. -/
theorem genus_restr_add (hσ : ∀ x, C (σ x) ↔ C x) (hτ : ∀ x, C (τ x) ↔ C x) {g g₁ g₂ : ℕ}
    (h : numCycles σ + numCycles τ + numCycles (σ * τ) + 2 * g = Nat.card α + 2 * numComp σ τ)
    (h₁ : numCycles (restr σ C hσ) + numCycles (restr τ C hτ) +
      numCycles (restr σ C hσ * restr τ C hτ) + 2 * g₁ =
        Nat.card α + 2 * numComp (restr σ C hσ) (restr τ C hτ))
    (h₂ : numCycles (restr σ (fun x => ¬ C x) (fun x => not_congr (hσ x))) +
      numCycles (restr τ (fun x => ¬ C x) (fun x => not_congr (hτ x))) +
      numCycles (restr σ (fun x => ¬ C x) (fun x => not_congr (hσ x)) *
        restr τ (fun x => ¬ C x) (fun x => not_congr (hτ x))) + 2 * g₂ =
        Nat.card α + 2 * numComp (restr σ (fun x => ¬ C x) (fun x => not_congr (hσ x)))
          (restr τ (fun x => ¬ C x) (fun x => not_congr (hτ x)))) :
    g₁ + g₂ = g := by
  rw [restr_mul] at h₁ h₂
  have a1 := numCycles_restr_add hσ
  have a2 := numCycles_restr_add hτ
  have a3 := numCycles_restr_add (p := σ * τ) (C := C) (fun x => by rw [Perm.mul_apply, hσ, hτ])
  have a4 := numComp_restr_add hσ hτ
  omega

end Comp

end Hypermap
