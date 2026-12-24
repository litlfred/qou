import Mathlib.GroupTheory.Perm.Sign
import MathlibExt.PermCycleCountSign

/-!
# Signs of oriented perfect matchings

A perfect matching of a finite set `S` is an involution `M`, and an orientation of it is a map
`o : S → ℤˣ` with `o (M x) = -o x`: it marks one end of every pair.

* `sign_eq_prod_of_comm`: a permutation `h` that commutes with `M` has sign `∏ o (h x)`, over the
  marked ends `x`. So it has sign `1` if it also preserves `o`.
* `exists_intertwiner`: two oriented matchings `(M, o)` and `(M', o')` are conjugate by a
  permutation, whose sign is computed on a half `Z` of `S` that both involutions exchange with its
  complement.
* `sign_eq_prod_fibers`: the sign of a permutation, as a product over its cycles.

These are the relative signs of the terms of a Pfaffian. For three oriented matchings the three
relative signs multiply to `1`.
-/

set_option autoImplicit false

namespace MathlibExt.SignedMatching

open Equiv Equiv.Perm

variable {S : Type*} [Fintype S] [DecidableEq S]

theorem units_int_ne {u : ℤˣ} (h : u ≠ 1) : u = -1 := (Int.units_eq_one_or u).resolve_left h

/-- A permutation that commutes with a matching. -/
theorem sign_eq_prod_of_comm {M : S → S} (hM : ∀ x, M (M x) = x) {o : S → ℤˣ}
    (ho : ∀ x, o (M x) = -o x) (h : Perm S) (hc : ∀ x, h (M x) = M (h x)) :
    sign h = ∏ x with o x = 1, o (h x) := by
  have hneg : ∀ x, o (M x) = 1 ↔ o x ≠ 1 := fun x => by
    rw [ho]
    rcases Int.units_eq_one_or (o x) with e | e <;> rw [e] <;> decide
  -- the marked end of the pair of `x`
  let r : S → {x // o x = 1} := fun x =>
    if e : o x = 1 then ⟨x, e⟩ else ⟨M x, (hneg x).2 e⟩
  have r1 : ∀ x (e : o x = 1), r x = ⟨x, e⟩ := fun x e => dif_pos e
  have r2 : ∀ x, r (M x) = r x := fun x => by
    by_cases e : o x = 1
    · have e' : ¬o (M x) = 1 := fun e'' => (hneg x).1 e'' e
      simp only [r, dif_pos e, dif_neg e', hM]
    · simp only [r, dif_neg e, dif_pos ((hneg x).2 e)]
  let E : S ≃ {x // o x = 1} × Bool :=
    { toFun := fun x => (r x, decide (o x = 1))
      invFun := fun p => if p.2 then p.1.1 else M p.1.1
      left_inv := fun x => by
        by_cases e : o x = 1
        · simp [r, e]
        · simp [r, e, hM]
      right_inv := fun ⟨⟨x, e⟩, b⟩ => by
        have e' : ¬o (M x) = 1 := fun e'' => (hneg x).1 e'' e
        cases b
        · simp [r2, r1 x e, e']
        · simp [r1 x e, e] }
  let k : Perm {x // o x = 1} :=
    { toFun := fun x => r (h x)
      invFun := fun x => r (h.symm x)
      left_inv := fun x => by
        have hc' : ∀ x, h.symm (M x) = M (h.symm x) := fun x => by
          rw [Equiv.symm_apply_eq, hc, Equiv.apply_symm_apply]
        by_cases e : o (h x) = 1
        · simp [r1 _ e, r1 _ x.2]
        · have : r (h x) = ⟨M (h x), (hneg _).2 e⟩ := dif_neg e
          simp [this, hc', r2, r1 _ x.2]
      right_inv := fun x => by
        by_cases e : o (h.symm x) = 1
        · simp [r1 _ e, r1 _ x.2]
        · have : r (h.symm x) = ⟨M (h.symm x), (hneg _).2 e⟩ := dif_neg e
          simp [this, hc, r2, r1 _ x.2] }
  let c : {x // o x = 1} → Perm Bool := fun x => if o (h x) = 1 then 1 else swap true false
  have key : E.permCongr h =
      (prodCongrRight c).trans (prodCongrLeft fun _ : Bool => k) := by
    ext ⟨x, b⟩ : 1
    have h1 : E.symm (x, b) = if b then x.1 else M x.1 := rfl
    have h2 : ∀ y, E y = (r y, decide (o y = 1)) := fun _ => rfl
    rw [Equiv.permCongr_apply, h1, h2]
    have hk : ∀ b, ((prodCongrRight c).trans (prodCongrLeft fun _ : Bool => k)) (x, b) =
        (r (h x), c x b) := fun b => rfl
    rw [hk]
    have hn := hneg (h x)
    by_cases e : o (h x) = 1 <;> cases b <;> simp [c, e, hc, r2, hn]
  rw [← sign_permCongr E h, key, sign_trans, sign_prodCongrLeft, sign_prodCongrRight,
    Fintype.prod_bool, Int.units_mul_self, one_mul, ← Finset.prod_subtype_eq_prod_filter]
  refine Finset.prod_congr ?_ fun x _ => ?_
  · ext x
    simp
  · by_cases e : o (h x) = 1
    · simp [c, e]
    · rw [units_int_ne e]
      simp only [c, if_neg e]
      decide

/-- **Two oriented matchings are conjugate**, by a permutation of known sign. The set `Z` contains
one end of every pair of either matching. -/
theorem exists_intertwiner {M M' : S → S} (hM : ∀ x, M (M x) = x) (hM' : ∀ x, M' (M' x) = x)
    {o o' : S → ℤˣ} (ho : ∀ x, o (M x) = -o x) (ho' : ∀ x, o' (M' x) = -o' x)
    {Z : S → Prop} [DecidablePred Z] (hZ : ∀ x, Z (M x) ↔ ¬Z x) (hZ' : ∀ x, Z (M' x) ↔ ¬Z x)
    (ν : Perm {x // Z x}) (hν : ∀ x, (ν x).1 = M' (M x.1)) :
    ∃ g : Perm S, (∀ x, g (M x) = M' (g x)) ∧ (∀ x, o' (g x) = o x) ∧
      sign g = sign ν * ∏ x : {x // Z x}, o x.1 * o' x.1 := by
  -- the orientation by `Z`
  let z : S → ℤˣ := fun x => if Z x then -1 else 1
  have hz1 : ∀ x, z x = 1 ↔ ¬Z x := fun x => by by_cases e : Z x <;> simp [z, e]
  have flip : ∀ {M : S → S} (_ : ∀ x, M (M x) = x) {o : S → ℤˣ} (_ : ∀ x, o (M x) = -o x)
      (_ : ∀ x, Z (M x) ↔ ¬Z x), ∃ f : Perm S, (∀ x, f (M x) = M (f x)) ∧
        (∀ x, z (f x) = o x) ∧ sign f = ∏ x : {x // Z x}, -o x.1 := by
    intro M hM o ho hZ
    have hz : ∀ x, z (M x) = -z x := fun x => by
      by_cases e : Z x <;> simp [z, hZ, e]
    let f : S → S := fun x => if z x = o x then x else M x
    have ff : ∀ x, f (f x) = x := fun x => by
      by_cases e : z x = o x
      · simp only [f, if_pos e]
      · have : ¬z (M x) = o (M x) := by rwa [hz, ho, neg_inj]
        simp only [f, if_neg e, if_neg this, hM]
    have fM : ∀ x, f (M x) = M (f x) := fun x => by
      by_cases e : z x = o x
      · have : z (M x) = o (M x) := by rw [hz, ho, e]
        simp only [f, if_pos e, if_pos this]
      · have : ¬z (M x) = o (M x) := by rwa [hz, ho, neg_inj]
        simp only [f, if_neg e, if_neg this]
    have fz : ∀ x, z (f x) = o x := fun x => by
      by_cases e : z x = o x
      · simp only [f, if_pos e, e]
      · simp only [f, if_neg e, hz]
        rcases Int.units_eq_one_or (z x) with a | a <;> rcases Int.units_eq_one_or (o x) with b | b
          <;> simp_all
    refine ⟨⟨f, f, ff, ff⟩, fM, fz, ?_⟩
    rw [sign_eq_prod_of_comm hM hz _ fM]
    refine Finset.prod_bij'
      (i := fun x hx => ⟨M x, (hZ x).2 ((hz1 x).1 (Finset.mem_filter.1 hx).2)⟩)
      (j := fun x _ => M x.1) (fun _ _ => Finset.mem_univ _) (fun x _ => ?_) (fun x _ => hM x)
      (fun x _ => Subtype.ext (hM x.1)) fun x _ => ?_
    · rw [Finset.mem_filter, hz1, hZ, not_not]
      exact ⟨Finset.mem_univ _, x.2⟩
    · change z (f x) = -o (M x)
      rw [fz, ho, neg_neg]
  obtain ⟨f, f1, f2, f3⟩ := flip hM ho hZ
  obtain ⟨f', f1', f2', f3'⟩ := flip hM' ho' hZ'
  let g : Perm S := ofSubtype ν
  have g1 : ∀ x, g (M x) = M' (g x) := fun x => by
    by_cases e : Z x
    · have e' : ¬Z (M x) := fun a => (hZ x).1 a e
      simp only [g]
      rw [ofSubtype_apply_of_not_mem ν e', ofSubtype_apply_of_mem ν e, hν, hM']
    · simp only [g]
      rw [ofSubtype_apply_of_mem ν ((hZ x).2 e), ofSubtype_apply_of_not_mem ν e, hν, hM]
  have g2 : ∀ x, z (g x) = z x := fun x => by
    by_cases e : Z x
    · simp only [g]
      rw [ofSubtype_apply_of_mem ν e]
      simp [z, e, (ν ⟨x, e⟩).2]
    · simp only [g]
      rw [ofSubtype_apply_of_not_mem ν e]
  refine ⟨(f.trans g).trans f'.symm, fun x => ?_, fun x => ?_, ?_⟩
  · simp only [Equiv.trans_apply]
    rw [f1, g1, Equiv.symm_apply_eq, f1', Equiv.apply_symm_apply]
  · simp only [Equiv.trans_apply]
    rw [← f2', Equiv.apply_symm_apply, g2, f2]
  · rw [sign_trans, sign_trans, sign_symm, f3, f3', sign_ofSubtype, mul_comm, mul_assoc,
      ← Finset.prod_mul_distrib]
    exact congrArg _ (Finset.prod_congr rfl fun x _ => neg_mul_neg _ _)

/-- **Three oriented matchings**: the relative signs multiply to `1`. -/
theorem sign_mul_sign_mul_sign {M₁ M₂ M₃ : S → S} (hM : ∀ x, M₁ (M₁ x) = x)
    {o₁ o₂ o₃ : S → ℤˣ} (ho : ∀ x, o₁ (M₁ x) = -o₁ x) {a b c : Perm S}
    (a1 : ∀ x, a (M₁ x) = M₂ (a x)) (a2 : ∀ x, o₂ (a x) = o₁ x)
    (b1 : ∀ x, b (M₂ x) = M₃ (b x)) (b2 : ∀ x, o₃ (b x) = o₂ x)
    (c1 : ∀ x, c (M₁ x) = M₃ (c x)) (c2 : ∀ x, o₃ (c x) = o₁ x) : sign a * sign b = sign c := by
  have h := sign_eq_prod_of_comm hM ho ((a.trans b).trans c.symm) fun x => by
    simp only [Equiv.trans_apply]
    rw [a1, b1, Equiv.symm_apply_eq, c1, Equiv.apply_symm_apply]
  rw [Finset.prod_eq_one fun x hx => ?_, sign_trans, sign_trans, sign_symm] at h
  · rw [mul_comm (sign a), ← mul_one (sign c), ← h, ← mul_assoc, Int.units_mul_self, one_mul]
  · simp only [Equiv.trans_apply]
    rw [← c2, Equiv.apply_symm_apply, b2, a2]
    exact (Finset.mem_filter.1 hx).2

/-- **The sign of a permutation as a product over its cycles**, which are the fibres of `q`. -/
theorem sign_eq_prod_fibers {Q : Type*} [DecidableEq Q] (σ : Perm S) (q : S → Q)
    (hq : ∀ x y, q x = q y ↔ σ.SameCycle x y) (w : S → ℤˣ) :
    sign σ * ∏ x, w x = ∏ c ∈ Finset.univ.image q, -∏ x with q x = c, -w x := by
  have h1 : cycleCount σ = (Finset.univ.image q).card := by
    unfold cycleCount
    let F : Quotient (SameCycle.setoid σ) → Finset.univ.image q :=
      Quotient.lift (fun x => ⟨q x, Finset.mem_image_of_mem _ (Finset.mem_univ x)⟩)
        fun x y h => Subtype.ext ((hq x y).2 h)
    have hF : Function.Bijective F := by
      constructor
      · intro a b
        induction a using Quotient.ind
        induction b using Quotient.ind
        exact fun h => Quotient.sound ((hq _ _).1 (congrArg Subtype.val h))
      · rintro ⟨c, hc⟩
        obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hc
        exact ⟨⟦x⟧, rfl⟩
    rw [Nat.card_eq_of_bijective F hF, Nat.card_eq_fintype_card, Fintype.card_coe]
  have h2 : sign σ * (-1) ^ (Finset.univ.image q).card = (-1) ^ Fintype.card S := by
    have := sign_mul_neg_one_pow_cycleCount σ
    rw [h1] at this
    exact Units.ext (by push_cast; exact this)
  have h3 : ∏ x, -w x = (-1) ^ Fintype.card S * ∏ x, w x := by
    rw [Finset.prod_neg, Finset.card_univ]
  rw [Finset.prod_neg, Finset.prod_fiberwise_of_maps_to
    (fun x _ => Finset.mem_image_of_mem q (Finset.mem_univ x)), h3, ← h2]
  rw [mul_assoc, mul_left_comm (sign σ),
    ← mul_assoc _ _ (sign σ * _), ← mul_pow, Int.units_mul_self, one_pow, one_mul]

/-- `exists_intertwiner` with the sign as a product over the cycles of `M' ∘ M` in `Z`, which are
the fibres of `q`. -/
theorem exists_intertwiner_fibers {M M' : S → S} (hM : ∀ x, M (M x) = x)
    (hM' : ∀ x, M' (M' x) = x) {o o' : S → ℤˣ} (ho : ∀ x, o (M x) = -o x)
    (ho' : ∀ x, o' (M' x) = -o' x) {Z : S → Prop} [DecidablePred Z] (hZ : ∀ x, Z (M x) ↔ ¬Z x)
    (hZ' : ∀ x, Z (M' x) ↔ ¬Z x) {Q : Type*} [DecidableEq Q] (q : S → Q)
    (hq : ∀ x y, Z x → Z y → (q x = q y ↔ ∃ k : ℕ, (M' ∘ M)^[k] x = y)) :
    ∃ g : Perm S, (∀ x, g (M x) = M' (g x)) ∧ (∀ x, o' (g x) = o x) ∧
      sign g = ∏ c ∈ (Finset.univ.filter Z).image q, -∏ x with Z x ∧ q x = c, -(o x * o' x) := by
  let ν : Perm {x // Z x} :=
    { toFun := fun x => ⟨M' (M x.1), by rw [hZ', hZ, not_not]; exact x.2⟩
      invFun := fun x => ⟨M (M' x.1), by rw [hZ, hZ', not_not]; exact x.2⟩
      left_inv := fun x => Subtype.ext (by simp only [hM', hM])
      right_inv := fun x => Subtype.ext (by simp only [hM', hM]) }
  obtain ⟨g, g1, g2, g3⟩ := exists_intertwiner hM hM' ho ho' hZ hZ' ν fun _ => rfl
  refine ⟨g, g1, g2, ?_⟩
  have it : ∀ (k : ℕ) (x : {x // Z x}), ((ν ^ k) x).1 = (M' ∘ M)^[k] x.1 := fun k x => by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ', Perm.mul_apply, Function.iterate_succ_apply', ← ih]
      rfl
  rw [g3, sign_eq_prod_fibers ν (fun x => q x.1) fun x y => ?_]
  · refine Finset.prod_congr ?_ fun c _ => congrArg _ ?_
    · ext c
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_filter, Subtype.exists,
        exists_prop]
    · refine Finset.prod_bij (fun x _ => x.1) (fun x hx => ?_) (fun _ _ _ _ => Subtype.ext)
        (fun x hx => ?_) fun _ _ => rfl
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, x.2, (Finset.mem_filter.1 hx).2⟩
      · obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
        exact ⟨⟨x, h1⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, h2⟩, rfl⟩
  · rw [hq _ _ x.2 y.2]
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨k, Subtype.ext (by rw [zpow_natCast, it, hk])⟩
    · intro h
      obtain ⟨k, -, hk⟩ := h.exists_pow_eq'
      exact ⟨k, by rw [← it, hk]⟩

end MathlibExt.SignedMatching
