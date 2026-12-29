import MathlibExt.SurrealNumbers.Cut
import CombinatorialGames.Surreal.Division
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The surreal numbers are a linearly ordered field

Conway's inverse of a positive number `x`. The options of `x⁻¹` are generated from `0` by the four
rules `y ↦ (1 + (x' - x) y) / x'`, where `x'` runs over the positive options of `x`; since `x'` is
older than `x`, its inverse is known. If `y` is too small (`x y < 1`) and `x'` is a right option,
or if `y` is too large and `x'` is a left option, then the new number is too small; in the other
two cases it is too large, because

  `1 - x · (1 + (x' - x) y) / x' = (x' - x) (1 - x y) / x'`.

The cut `y` of the small ones and the large ones satisfies `x y = 1` (`exists_mul_eq_one`).

-- Ref: [conway1976] Ch. 1, Theorem 10.
-/

set_option autoImplicit false

universe u

namespace MathlibExt.SurrealNumbers

/-- The options of the inverse: `Opt true` indexes those which are too small, `Opt false` those
which are too large. -/
inductive Opt (ι κ : Type u) : Bool → Type u
  | zero : Opt ι κ true
  | left : ∀ b, ι → Opt ι κ b → Opt ι κ (!b)
  | right : ∀ b, κ → Opt ι κ b → Opt ι κ b

namespace Opt

variable {ι κ : Type u} (x : Surreal.{u}) (L L' : ι → Surreal.{u}) (R R' : κ → Surreal.{u})

/-- The value of an option; `L' i` and `R' j` are the inverses of `L i` and `R j`. -/
noncomputable def val : ∀ {b : Bool}, Opt ι κ b → Surreal.{u}
  | _, zero => 0
  | _, left _ i t => (1 + (L i - x) * t.val) * L' i
  | _, right _ j t => (1 + (R j - x) * t.val) * R' j

variable {x L L' R R'}

theorem val_spec (hL : ∀ i, L i < x) (hR : ∀ j, x < R j) (hL' : ∀ i, 0 < L' i)
    (hR' : ∀ j, 0 < R' j) (hLL : ∀ i, L i * L' i = 1) (hRR : ∀ j, R j * R' j = 1) {b : Bool}
    (t : Opt ι κ b) :
    (b = true → 0 < 1 - x * t.val x L L' R R') ∧ (b = false → 1 - x * t.val x L L' R R' < 0) := by
  induction t with
  | zero => simp [val]
  | left b i t ih =>
    have e : 1 - x * (left b i t).val x L L' R R' =
        L' i * (L i - x) * (1 - x * t.val x L L' R R') := by
      simp only [val]
      linear_combination -(1 : Surreal.{u}) * hLL i
    have h : L' i * (L i - x) < 0 := mul_neg_of_pos_of_neg (hL' i) (sub_neg.2 (hL i))
    rw [e]
    cases b
    · exact ⟨fun _ => mul_pos_of_neg_of_neg h (ih.2 rfl), by simp⟩
    · exact ⟨by simp, fun _ => mul_neg_of_neg_of_pos h (ih.1 rfl)⟩
  | right b j t ih =>
    have e : 1 - x * (right b j t).val x L L' R R' =
        R' j * (R j - x) * (1 - x * t.val x L L' R R') := by
      simp only [val]
      linear_combination -(1 : Surreal.{u}) * hRR j
    have h : 0 < R' j * (R j - x) := mul_pos (hR' j) (sub_pos.2 (hR j))
    rw [e]
    exact ⟨fun hb => mul_pos h (ih.1 hb), fun hb => mul_neg_of_pos_of_neg h (ih.2 hb)⟩

end Opt

theorem isCut_one : IsCut (1 : Surreal.{u}) (fun _ : PUnit.{u + 1} => 0)
    (PEmpty.elim : PEmpty.{u + 1} → _) :=
  by
  have e : cutGame (fun _ : PUnit.{u + 1} => (0 : IGame.{u}))
      (PEmpty.elim : PEmpty.{u + 1} → IGame.{u}) = 1 := by
    refine IGame.ext fun p => ?_
    cases p <;> simp [cutGame] <;> infer_instance
  have hn : IGame.Numeric (cutGame (fun _ : PUnit.{u + 1} => (0 : IGame.{u}))
      (PEmpty.elim : PEmpty.{u + 1} → IGame.{u})) := by
    rw [e]; infer_instance
  refine ⟨_, PEmpty.elim, fun _ => inferInstance, fun i => i.elim, hn, ?_, fun _ => rfl,
    fun i => i.elim⟩
  change _ = Surreal.mk 1
  exact Surreal.mk_eq_mk'.2 (by rw [e])

/-- **Every positive surreal number has an inverse.** -/
theorem exists_mul_eq_one (x : Surreal.{u}) : 0 < x → ∃ y, x * y = 1 := by
  induction x using birthday_induction with
  | h x ih =>
  intro hx
  obtain ⟨ι, κ, L, R, hc, hLb, hRb⟩ := exists_isCut_older x
  -- keep the positive left options, and `0`
  let P : {i // 0 < L i} → Surreal.{u} := fun i => L i.1
  let Q : Option {i // 0 < L i} → Surreal.{u} := fun o => o.elim 0 P
  have hc' : IsCut x Q R := by
    refine hc.of_cofinal ?_ hc.lt_right (fun i => ?_) fun j => ⟨j, le_rfl⟩
    · rintro (_ | i)
      · exact hx
      · exact hc.left_lt i.1
    · by_cases hi : 0 < L i
      · exact ⟨some ⟨i, hi⟩, le_rfl⟩
      · exact ⟨none, not_lt.1 hi⟩
  have hRpos : ∀ j, 0 < R j := fun j => hx.trans (hc.lt_right j)
  choose P' hP' using fun i : {i // 0 < L i} => ih (P i) (hLb i.1) i.2
  choose R' hR' using fun j => ih (R j) (hRb j) (hRpos j)
  have pos : ∀ a b : Surreal.{u}, 0 < a → a * b = 1 → 0 < b := fun a b ha hab =>
    (pos_iff_pos_of_mul_pos (hab ▸ one_pos)).1 ha
  have spec := fun {b : Bool} (t : Opt {i // 0 < L i} κ b) =>
    t.val_spec (x := x) (L := P) (L' := P') (R := R) (R' := R') (fun i => hc.left_lt i.1)
      hc.lt_right (fun i => pos _ _ i.2 (hP' i)) (fun j => pos _ _ (hRpos j) (hR' j)) hP' hR'
  let v : ∀ {b : Bool}, Opt {i // 0 < L i} κ b → Surreal.{u} := fun t => t.val x P P' R R'
  have hl : ∀ t : Opt {i // 0 < L i} κ true, x * v t < 1 := fun t => sub_pos.1 ((spec t).1 rfl)
  have hr : ∀ t : Opt {i // 0 < L i} κ false, 1 < x * v t := fun t => sub_neg.1 ((spec t).2 rfl)
  obtain ⟨y, hy⟩ := exists_isCut (fun t : Opt {i // 0 < L i} κ true => v t)
    (fun t : Opt {i // 0 < L i} κ false => v t) fun s t =>
      lt_of_mul_lt_mul_left ((hl s).trans (hr t)) hx.le
  -- an option of `x y` differs from `1` by a positive multiple of `y` minus an option of `y`
  have eP : ∀ (b) (i) (t : Opt {i // 0 < L i} κ b),
      P i * y + x * v t - P i * v t = 1 + P i * (y - v (.left b i t)) := fun b i t => by
    simp only [v, Opt.val]
    linear_combination -(-1 - (P i - x) * t.val x P P' R R') * hP' i
  have eR : ∀ (b) (j) (t : Opt {i // 0 < L i} κ b),
      R j * y + x * v t - R j * v t = 1 + R j * (y - v (.right b j t)) := fun b j t => by
    simp only [v, Opt.val]
    linear_combination -(-1 - (R j - x) * t.val x P P' R R') * hR' j
  refine ⟨y, (hc'.mul hy).eq_of isCut_one ?_ ?_ (fun _ => ?_) fun i => i.elim⟩
  · rintro (⟨_ | i, t⟩ | ⟨j, t⟩)
    · simpa [Q] using hl t
    · change P i * y + x * v t - P i * v t < 1
      have := mul_neg_of_pos_of_neg i.2 (sub_neg.2 (hy.lt_right (.left true i t)))
      rw [eP]; linarith
    · change R j * y + x * v t - R j * v t < 1
      have := mul_neg_of_pos_of_neg (hRpos j) (sub_neg.2 (hy.lt_right (.right false j t)))
      rw [eR]; linarith
  · rintro (⟨_ | i, t⟩ | ⟨j, t⟩)
    · simpa [Q] using hr t
    · change 1 < P i * y + x * v t - P i * v t
      have := mul_pos i.2 (sub_pos.2 (hy.left_lt (.left false i t)))
      rw [eP]; linarith
    · change 1 < R j * y + x * v t - R j * v t
      have := mul_pos (hRpos j) (sub_pos.2 (hy.left_lt (.right true j t)))
      rw [eR]; linarith
  · exact mul_pos hx (hy.left_lt .zero)

theorem exists_inv (x : Surreal.{u}) : ∃ y, (x ≠ 0 → x * y = 1) ∧ (x = 0 → y = 0) := by
  rcases lt_trichotomy x 0 with h | h | h
  · obtain ⟨y, hy⟩ := exists_mul_eq_one (-x) (neg_pos.2 h)
    exact ⟨-y, fun _ => by rw [mul_neg, ← neg_mul, hy], fun h' => absurd h' h.ne⟩
  · exact ⟨0, fun h' => absurd h h', fun _ => rfl⟩
  · obtain ⟨y, hy⟩ := exists_mul_eq_one x h
    exact ⟨y, fun _ => hy, fun h' => absurd h' h.ne'⟩

/-- **The surreal numbers are a field**, with Conway's inverse built from cuts above.
`CombinatorialGames` already registers a `Field` instance on `Surreal`; this one is kept as a
definition (not an instance) so the two do not form a diamond. Inverses are unique in a field, so
the two inverses agree (`fieldOfCuts_inv`). -/
noncomputable def fieldOfCuts : Field Surreal.{u} :=
  let inv' : Surreal.{u} → Surreal.{u} := fun x => (exists_inv x).choose
  { (inferInstance : CommRing Surreal.{u}), (inferInstance : Nontrivial Surreal.{u}) with
    inv := inv'
    div := fun a b => a * inv' b
    div_eq_mul_inv := fun _ _ => rfl
    zpow := fun n a => match n with
      | Int.ofNat k => a ^ k
      | Int.negSucc k => inv' (a ^ (k + 1))
    zpow_zero' := fun a => pow_zero a
    zpow_succ' := fun n a => pow_succ a n
    zpow_neg' := fun _ _ => rfl
    mul_inv_cancel := fun x hx => (exists_inv x).choose_spec.1 hx
    inv_zero := (exists_inv 0).choose_spec.2 rfl
    nnratCast := fun q => (q.num : Surreal.{u}) * inv' q.den
    nnratCast_def := fun _ => rfl
    ratCast := fun q => (q.num : Surreal.{u}) * inv' q.den
    ratCast_def := fun _ => rfl
    nnqsmul := fun q x => ((q.num : Surreal.{u}) * inv' q.den) * x
    nnqsmul_def := fun _ _ => rfl
    qsmul := fun q x => ((q.num : Surreal.{u}) * inv' q.den) * x
    qsmul_def := fun _ _ => rfl }

/-- The inverse of `fieldOfCuts` is the inverse of the registered field structure. -/
theorem fieldOfCuts_inv (x : Surreal.{u}) :
    (fieldOfCuts.{u}.inv x : Surreal.{u}) = x⁻¹ := by
  show (exists_inv x).choose = x⁻¹
  rcases eq_or_ne x 0 with rfl | hx
  · rw [inv_zero]; exact (exists_inv 0).choose_spec.2 rfl
  · exact eq_inv_of_mul_eq_one_right ((exists_inv x).choose_spec.1 hx)

end MathlibExt.SurrealNumbers
