/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.OctonionCocycle
import Mathlib.Algebra.Module.ZMod
import Mathlib.Data.Fintype.Prod
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# Signs that lift a symmetry of the Fano plane to the octonions

The octonion units are `e_a`, `a ∈ V = (ℤ/2)³`, with `e_a e_b = (-1)^{F(a,b)} e_{a+b}`. A symmetry
`g` of the Fano plane is an additive bijection of `V`. A sign function `s : V → ℤ/2` *lifts* `g` if
`e_a ↦ (-1)^{s(a)} e_{g(a)}` respects this rule. This file is about the signs only; the algebra over
a commutative ring is in `FanoOctonionLift`.

* `exists_isSign`: every `g` has a lift. The defect `c(a,b) = F(a,b) + F(ga,gb)` is a symmetric
  `2`-cocycle with zero diagonal, because `F(a,a)`, `F(a,b) + F(b,a)` and the coboundary of `F`
  (the determinant) only see linear independence. Such a cocycle is the coboundary of a section of
  an elementary abelian extension.
* `isSign_iff`: two lifts of `g` differ by an additive function `V → ℤ/2`.
* `card_symm`, `card_lifts`: there are `168` symmetries and `1344 = 168 · 8` lifts.
* `quarter_sum`: if `a, g a, g² a` are independent and `(1+g)³ a = 0`, then the sum of the signs
  over the orbit is `1` for every lift.
* `no_section`: no choice of one lift for each symmetry respects composition.
* `eq_refl_of_fix_lines`, `card_stab`, `exists_symm_of_det`: the stabiliser of a point.

-- Ref: [baez2002] J. C. Baez, The octonions, Bull. Amer. Math. Soc. 39 (2002), 145-205
-/

namespace QOU.EightfoldWay.FanoSignedLifts

open QOU.BringsSurface.OctonionCocycle

/-- The sign exponent of the octonion product: `e_a e_b = (-1)^{F a b} e_{a+b}`. -/
def F (a b : V) : ZMod 2 :=
  a.1 * b.1 + a.2.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.1 + a.2.2 * b.2.1 + a.2.2 * b.2.2
    + a.1 * a.2.1 * b.2.2 + a.1 * a.2.2 * b.2.1 + a.2.1 * a.2.2 * b.1

/-- The determinant is the coboundary of the signs. -/
theorem F_coboundary : ∀ a b c : V, F b c + F (a + b) c + F a (b + c) + F a b = det3 a b c := by
  decide

theorem F_diag : ∀ a : V, F a a = if a = 0 then 0 else 1 := by decide

theorem F_comm : ∀ a b : V, F a b + F b a = if a = 0 ∨ b = 0 ∨ a = b then 0 else 1 := by decide

theorem F_zero_left : ∀ a : V, F 0 a = 0 := by decide

theorem F_zero_right : ∀ a : V, F a 0 = 0 := by decide

/-- The determinant is `1` exactly on independent triples. -/
theorem det3_eq : ∀ a b c : V, det3 a b c =
    if a = 0 ∨ b = 0 ∨ c = 0 ∨ a + b = 0 ∨ b + c = 0 ∨ a + c = 0 ∨ a + b + c = 0 then 0 else 1 := by
  decide

theorem add_self_V : ∀ a : V, a + a = 0 := by decide

theorem add_self_two : ∀ x : ZMod 2, x + x = 0 := by decide

theorem det3_map (g : V ≃+ V) (a b c : V) : det3 (g a) (g b) (g c) = det3 a b c := by
  simp only [det3_eq, ← map_add, EmbeddingLike.map_eq_zero_iff]

/-- `s` is a system of signs that lifts `g`: the map `e_a ↦ (-1)^{s a} e_{g a}` respects products. -/
def IsSign (g : V → V) (s : V → ZMod 2) : Prop :=
  ∀ a b, F a b + s (a + b) = s a + s b + F (g a) (g b)

/-! ## Symmetric cocycles with zero diagonal split -/

section Split

variable (c : V → V → ZMod 2)

/-- The extension of `V` by `ℤ/2` with cocycle `c`. -/
@[ext] structure Ext (c : V → V → ZMod 2) where
  sgn : ZMod 2
  pt : V

/-- A symmetric normalised cocycle makes the extension an abelian group. -/
@[reducible] def extGroup (h0 : ∀ a, c 0 a = 0) (hd : ∀ a, c a a = 0) (hs : ∀ a b, c a b = c b a)
    (hc : ∀ x y z, c y z + c x (y + z) = c (x + y) z + c x y) : AddCommGroup (Ext c) where
  toAdd := ⟨fun x y => ⟨x.sgn + y.sgn + c x.pt y.pt, x.pt + y.pt⟩⟩
  toZero := ⟨⟨0, 0⟩⟩
  toNeg := ⟨fun x => x⟩
  nsmul := @nsmulRec _ ⟨⟨0, 0⟩⟩ ⟨fun x y => ⟨x.sgn + y.sgn + c x.pt y.pt, x.pt + y.pt⟩⟩
  zsmul := @zsmulRec _ ⟨⟨0, 0⟩⟩ ⟨fun x y => ⟨x.sgn + y.sgn + c x.pt y.pt, x.pt + y.pt⟩⟩ ⟨fun x => x⟩
    (@nsmulRec _ ⟨⟨0, 0⟩⟩ ⟨fun x y => ⟨x.sgn + y.sgn + c x.pt y.pt, x.pt + y.pt⟩⟩)
  add_assoc x y z := by
    refine Ext.ext ?_ (add_assoc _ _ _)
    change x.sgn + y.sgn + c x.pt y.pt + z.sgn + c (x.pt + y.pt) z.pt
      = x.sgn + (y.sgn + z.sgn + c y.pt z.pt) + c x.pt (y.pt + z.pt)
    linear_combination -hc x.pt y.pt z.pt
  zero_add x := Ext.ext (by change 0 + x.sgn + c 0 x.pt = x.sgn; rw [h0]; ring) (zero_add _)
  add_zero x := Ext.ext (by change x.sgn + 0 + c x.pt 0 = x.sgn; rw [hs, h0]; ring) (add_zero _)
  neg_add_cancel x := Ext.ext
    (by change x.sgn + x.sgn + c x.pt x.pt = 0; rw [hd, add_self_two]; rfl) (add_self_V _)
  add_comm x y := Ext.ext
    (by change x.sgn + y.sgn + c x.pt y.pt = y.sgn + x.sgn + c y.pt x.pt; rw [hs]; ring)
    (add_comm _ _)

/-- `t • e` for `t : ℤ/2`, in a group where `e + e = 0`. -/
theorem val_add_nsmul {E : Type*} [AddCommGroup E] (e : E) (he : e + e = 0) :
    ∀ s t : ZMod 2, (s + t).val • e = s.val • e + t.val • e := by
  intro s t
  fin_cases s <;> fin_cases t
  · change 0 • e = 0 • e + 0 • e; simp
  · change 1 • e = 0 • e + 1 • e; simp
  · change 1 • e = 1 • e + 0 • e; simp
  · change 0 • e = 1 • e + 1 • e; simp [he]

/-- A symmetric cocycle on `(ℤ/2)³` with zero diagonal is a coboundary. -/
theorem split (h0 : ∀ a, c 0 a = 0) (hd : ∀ a, c a a = 0) (hs : ∀ a b, c a b = c b a)
    (hc : ∀ x y z, c y z + c x (y + z) = c (x + y) z + c x y) :
    ∃ s : V → ZMod 2, ∀ a b, s (a + b) = s a + s b + c a b := by
  letI := extGroup c h0 hd hs hc
  have hE : ∀ e : Ext c, e + e = 0 := fun e => neg_add_cancel e
  let σ : V → Ext c := fun x =>
    x.1.val • (⟨0, (1, 0, 0)⟩ : Ext c) + x.2.1.val • (⟨0, (0, 1, 0)⟩ : Ext c)
      + x.2.2.val • (⟨0, (0, 0, 1)⟩ : Ext c)
  have hσ : ∀ x y, σ (x + y) = σ x + σ y := by
    intro x y
    change (x.1 + y.1).val • _ + (x.2.1 + y.2.1).val • _ + (x.2.2 + y.2.2).val • _ = _
    rw [val_add_nsmul _ (hE _), val_add_nsmul _ (hE _), val_add_nsmul _ (hE _)]
    simp only [σ]; abel
  let p : Ext c →+ V := { toFun := Ext.pt, map_zero' := rfl, map_add' := fun _ _ => rfl }
  have hp : ∀ x, (σ x).pt = x := by
    intro x
    change p (σ x) = x
    simp only [σ, map_add, map_nsmul]
    change x.1.val • ((1, 0, 0) : V) + x.2.1.val • ((0, 1, 0) : V) + x.2.2.val • ((0, 0, 1) : V) = x
    revert x; decide
  refine ⟨fun x => (σ x).sgn, fun a b => ?_⟩
  have := congrArg Ext.sgn (hσ a b)
  change (σ (a + b)).sgn = (σ a).sgn + (σ b).sgn + c (σ a).pt (σ b).pt at this
  rw [hp, hp] at this
  exact this

end Split

/-! ## Existence and number of lifts -/

/-- **Every symmetry of the Fano plane lifts.** -/
theorem exists_isSign (g : V ≃+ V) : ∃ s : V → ZMod 2, IsSign g s := by
  have key := split (fun a b => F a b + F (g a) (g b))
    (fun a => by simp [F_zero_left])
    (fun a => by
      simp only [F_diag, EmbeddingLike.map_eq_zero_iff]; exact add_self_two _)
    (fun a b => by
      have h1 := F_comm a b
      have h2 := F_comm (g a) (g b)
      simp only [EmbeddingLike.map_eq_zero_iff, EmbeddingLike.apply_eq_iff_eq] at h2
      rw [← h1] at h2
      linear_combination h2 + add_self_two (F a b) - add_self_two (F (g b) (g a)))
    (fun x y z => by
      have h1 := F_coboundary x y z
      have h2 := F_coboundary (g x) (g y) (g z)
      rw [det3_map, ← h1] at h2
      simp only [map_add]
      linear_combination h2 + add_self_two (F y z + F x (y + z))
        - add_self_two (F (g x + g y) (g z) + F (g x) (g y)))
  obtain ⟨s, hs⟩ := key
  refine ⟨s, fun a b => ?_⟩
  rw [hs]
  linear_combination add_self_two (F a b)

/-- **Two lifts differ by an additive function.** -/
theorem isSign_iff {g : V → V} {s : V → ZMod 2} (hs : IsSign g s) (t : V → ZMod 2) :
    IsSign g t ↔ ∀ a b, (t + s) (a + b) = (t + s) a + (t + s) b := by
  refine forall_congr' fun a => forall_congr' fun b => ?_
  have h := hs a b
  simp only [Pi.add_apply]
  constructor
  · intro ht
    linear_combination ht - h + add_self_two (s (a + b)) - add_self_two (s a) - add_self_two (s b)
  · intro ht
    linear_combination ht + h - add_self_two (s (a + b)) + add_self_two (s a) + add_self_two (s b)

/-- The additive functions `V → ℤ/2` are the eight dot products. -/
def dot (w x : V) : ZMod 2 := w.1 * x.1 + w.2.1 * x.2.1 + w.2.2 * x.2.2

theorem dot_add : ∀ w x y : V, dot w (x + y) = dot w x + dot w y := by decide

theorem dot_inj : ∀ w w' : V, (∀ x, dot w x = dot w' x) → w = w' := by decide

/-- The linear map with given images of the basis. -/
def lin (u : V × V × V) (x : V) : V :=
  (x.1 * u.1.1 + x.2.1 * u.2.1.1 + x.2.2 * u.2.2.1,
   x.1 * u.1.2.1 + x.2.1 * u.2.1.2.1 + x.2.2 * u.2.2.2.1,
   x.1 * u.1.2.2 + x.2.1 * u.2.1.2.2 + x.2.2 * u.2.2.2.2)

theorem additive_ext {A : Type*} [AddCommMonoid A] {f h : V → A}
    (hf0 : f 0 = 0) (hh0 : h 0 = 0)
    (hf : ∀ a b, f (a + b) = f a + f b) (hh : ∀ a b, h (a + b) = h a + h b)
    (h1 : f (1, 0, 0) = h (1, 0, 0)) (h2 : f (0, 1, 0) = h (0, 1, 0))
    (h3 : f (0, 0, 1) = h (0, 0, 1)) (x : V) : f x = h x := by
  have two : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  obtain ⟨x1, x2, x3⟩ := x
  have e : ((x1, x2, x3) : V) = (x1, 0, 0) + ((0, x2, 0) + (0, 0, x3)) := by simp
  have z : ((0, 0, 0) : V) = 0 := rfl
  rw [e, hf, hf, hh, hh]
  rcases two x1 with rfl | rfl <;> rcases two x2 with rfl | rfl <;>
    rcases two x3 with rfl | rfl <;> simp only [z, hf0, hh0, h1, h2, h3]

theorem additive_eq_dot (f : V → ZMod 2) (hf : ∀ a b, f (a + b) = f a + f b) (x : V) :
    f x = dot (f (1, 0, 0), f (0, 1, 0), f (0, 0, 1)) x := by
  have f0 : f 0 = 0 := by simpa using hf 0 0
  exact additive_ext f0 (by simp [dot]) hf (dot_add _) (by simp [dot]) (by simp [dot])
    (by simp [dot]) x

theorem lin_add (u : V × V × V) (x y : V) : lin u (x + y) = lin u x + lin u y := by
  ext <;> simp [lin] <;> ring

theorem lin_ker : ∀ a b c : V, det3 a b c = 1 → ∀ x, lin (a, b, c) x = 0 → x = 0 := by decide

theorem lin_basis (u : V × V × V) :
    lin u (1, 0, 0) = u.1 ∧ lin u (0, 1, 0) = u.2.1 ∧ lin u (0, 0, 1) = u.2.2 := by
  simp [lin]

/-- The symmetry with given independent images of the basis. -/
noncomputable def symmOf (u : V × V × V) (hu : det3 u.1 u.2.1 u.2.2 = 1) : V ≃+ V :=
  AddEquiv.ofBijective (AddMonoidHom.mk' (lin u) (lin_add u))
    (Finite.injective_iff_bijective.1
      ((injective_iff_map_eq_zero _).2 fun x hx => lin_ker _ _ _ hu x hx))

/-- **A symmetry is the same as an independent triple.** -/
noncomputable def symmEquiv : (V ≃+ V) ≃ {u : V × V × V // det3 u.1 u.2.1 u.2.2 = 1} where
  toFun g := ⟨(g (1, 0, 0), g (0, 1, 0), g (0, 0, 1)), by
    rw [det3_map]; decide⟩
  invFun u := symmOf u.1 u.2
  left_inv g := by
    ext1 x
    exact additive_ext (map_zero _) (map_zero g) (map_add _) (map_add g)
      (lin_basis _).1 (lin_basis _).2.1 (lin_basis _).2.2 x
  right_inv u := Subtype.ext (Prod.ext (lin_basis _).1 (Prod.ext (lin_basis _).2.1 (lin_basis _).2.2))

theorem card_triples : Fintype.card {u : V × V × V // det3 u.1 u.2.1 u.2.2 = 1} = 168 := by
  decide +kernel

/-- The Fano plane has `168` symmetries. -/
theorem card_symm : Nat.card (V ≃+ V) = 168 := by
  rw [Nat.card_congr symmEquiv, Nat.card_eq_fintype_card, card_triples]

/-- A lift is a symmetry together with one of eight additive functions. -/
noncomputable def liftEquiv (g : V ≃+ V) (s : V → ZMod 2) (hs : IsSign g s) :
    {t : V → ZMod 2 // IsSign g t} ≃ V where
  toFun t := ((t.1 + s) (1, 0, 0), (t.1 + s) (0, 1, 0), (t.1 + s) (0, 0, 1))
  invFun w := ⟨fun x => dot w x + s x, (isSign_iff hs _).2 fun a b => by
    have h : ∀ x, ((fun x => dot w x + s x) + s) x = dot w x := fun x => by
      simp only [Pi.add_apply]; linear_combination add_self_two (s x)
    rw [h, h, h, dot_add]⟩
  left_inv t := by
    refine Subtype.ext (funext fun x => ?_)
    change dot _ x + s x = t.1 x
    rw [← additive_eq_dot _ ((isSign_iff hs _).1 t.2) x, Pi.add_apply]
    linear_combination add_self_two (s x)
  right_inv w := by
    have h : ∀ x, ((fun x => dot w x + s x) + s) x = dot w x := fun x => by
      simp only [Pi.add_apply]; linear_combination add_self_two (s x)
    simp only [h]
    simp [dot]

/-- Each symmetry has exactly eight lifts. -/
theorem card_signs (g : V ≃+ V) : Nat.card {t : V → ZMod 2 // IsSign g t} = 8 := by
  obtain ⟨s, hs⟩ := exists_isSign g
  rw [Nat.card_congr (liftEquiv g s hs), Nat.card_eq_fintype_card]
  decide

/-- **There are `1344` lifts in all.** -/
theorem card_lifts : Nat.card (Σ g : V ≃+ V, {t : V → ZMod 2 // IsSign g t}) = 1344 := by
  haveI : Finite (V ≃+ V) := Finite.of_equiv _ symmEquiv.symm
  letI := Fintype.ofFinite (V ≃+ V)
  rw [Nat.card_sigma, Finset.sum_congr rfl fun g _ => card_signs g, Finset.sum_const,
    Finset.card_univ, ← Nat.card_eq_fintype_card, card_symm]
  rfl

/-! ## The extension does not split -/

/-- The signs around an orbit `a, g a, g² a, a + g a + g² a` with sum `0`: the total does not
depend on the lift. -/
theorem orbit_sum {g : V → V} {s : V → ZMod 2} (hs : IsSign g s) (a : V) :
    s a + s (g a) + s (g (g a)) + s (a + g a + g (g a))
      = F a (g a) + F (g a) (g (g a)) + F (a + g a) (g (g a)) + F (g (a + g a)) (g (g (g a))) := by
  have h1 := hs a (g a)
  have h2 := hs (a + g a) (g (g a))
  linear_combination h1 + h2 + add_self_two (s a + s (g a) + s (g (g a)))
    - add_self_two (F a (g a) + F (a + g a) (g (g a)))

theorem orbit_value : ∀ a b c : V, det3 a b c = 1 →
    F a b + F b c + F (a + b) c + F (b + c) (a + b + c) = 1 := by decide

/-- If `a, g a, g² a` are independent and `g³ a` is their sum, then every lift of `g` has sign
sum `1` over the orbit of `a`, so its fourth power moves `e_a` to `-e_a`. -/
theorem quarter_sum (g : V ≃+ V) {s : V → ZMod 2} (hs : IsSign g s) (a : V)
    (hd : det3 a (g a) (g (g a)) = 1) (h3 : g (g (g a)) = a + g a + g (g a)) :
    s a + s (g a) + s (g (g a)) + s (g (g (g a))) = 1 := by
  rw [h3, orbit_sum hs a, h3, map_add]
  exact orbit_value a (g a) (g (g a)) hd

/-- **There is no lift of the whole group.** No choice of one lift for each symmetry respects
composition. -/
theorem no_section (S : (V ≃+ V) → V → ZMod 2) (hS : ∀ g : V ≃+ V, IsSign g (S g))
    (hmul : ∀ g h : V ≃+ V, ∀ a, S (h.trans g) a = S h a + S g (h a)) : False := by
  let u : V × V × V := ((0, 1, 0), (0, 0, 1), (1, 1, 1))
  let g : V ≃+ V := symmOf u (by decide)
  have g1 : g (1, 0, 0) = (0, 1, 0) := by change lin u _ = _; decide
  have g2 : g (0, 1, 0) = (0, 0, 1) := by change lin u _ = _; decide
  have g3 : g (0, 0, 1) = (1, 1, 1) := by change lin u _ = _; decide
  have g4 : g (1, 1, 1) = (1, 0, 0) := by change lin u _ = _; decide
  have e : (((g.trans g).trans g).trans g) = AddEquiv.refl V := by
    ext1 x
    exact additive_ext (map_zero _) rfl (map_add _) (fun _ _ => rfl)
      (by simp only [AddEquiv.trans_apply, g1, g2, g3, g4]; rfl)
      (by simp only [AddEquiv.trans_apply, g1, g2, g3, g4]; rfl)
      (by simp only [AddEquiv.trans_apply, g1, g2, g3, g4]; rfl) x
  have q := quarter_sum g (hS g) (1, 0, 0) (by rw [g1, g2]; decide) (by rw [g1, g2, g3]; decide)
  have r0 := hmul (AddEquiv.refl V) (AddEquiv.refl V) (1, 0, 0)
  have r : S (((g.trans g).trans g).trans g) (1, 0, 0) = 0 := by
    rw [e]
    change S (AddEquiv.refl V) _ = S (AddEquiv.refl V) _ + S (AddEquiv.refl V) _ at r0
    change S (AddEquiv.refl V) _ = S (AddEquiv.refl V) _ + S (AddEquiv.refl V) (1, 0, 0) at r0
    linear_combination -r0
  rw [hmul, hmul, hmul] at r
  simp only [AddEquiv.trans_apply, g1, g2, g3] at r q
  exact absurd (r.symm.trans q) (by decide)

/-! ## The stabiliser of a point -/

/-- **Simple transitivity on independent triples**: this contains every transitivity statement on
points, pairs of points, lines and flags. -/
theorem exists_symm_of_det (a b c a' b' c' : V) (h : det3 a b c = 1) (h' : det3 a' b' c' = 1) :
    ∃! g : V ≃+ V, g a = a' ∧ g b = b' ∧ g c = c' := by
  let p := symmOf (a, b, c) h
  let p' := symmOf (a', b', c') h'
  have hp : p (1, 0, 0) = a ∧ p (0, 1, 0) = b ∧ p (0, 0, 1) = c := lin_basis (a, b, c)
  have hp' : p' (1, 0, 0) = a' ∧ p' (0, 1, 0) = b' ∧ p' (0, 0, 1) = c' := lin_basis (a', b', c')
  refine ⟨p.symm.trans p', ?_, ?_⟩
  · simp only [AddEquiv.trans_apply]
    refine ⟨?_, ?_, ?_⟩
    · rw [← hp.1, p.symm_apply_apply, hp'.1]
    · rw [← hp.2.1, p.symm_apply_apply, hp'.2.1]
    · rw [← hp.2.2, p.symm_apply_apply, hp'.2.2]
  · rintro g ⟨h1, h2, h3⟩
    have : p.trans g = p' := by
      ext1 x
      refine additive_ext (map_zero _) (map_zero _) (map_add _) (map_add _) ?_ ?_ ?_ x
      · rw [AddEquiv.trans_apply, hp.1, h1, hp'.1]
      · rw [AddEquiv.trans_apply, hp.2.1, h2, hp'.2.1]
      · rw [AddEquiv.trans_apply, hp.2.2, h3, hp'.2.2]
    ext1 y
    rw [AddEquiv.trans_apply, ← this, AddEquiv.trans_apply, p.apply_symm_apply]

/-- Two different points extend to an independent triple. -/
theorem exists_third : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∃ c, det3 a b c = 1 := by decide

/-- The stabiliser of `p` moves any other point to any other point. -/
theorem stab_transitive (p b b' : V) (hp : p ≠ 0) (hb : b ≠ 0) (hb' : b' ≠ 0) (h : p ≠ b)
    (h' : p ≠ b') : ∃ g : V ≃+ V, g p = p ∧ g b = b' := by
  obtain ⟨c, hc⟩ := exists_third p b hp hb h
  obtain ⟨c', hc'⟩ := exists_third p b' hp hb' h'
  obtain ⟨g, hg, -⟩ := exists_symm_of_det p b c p b' c' hc hc'
  exact ⟨g, hg.1, hg.2.1⟩

/-- A line that misses `p` is the kernel of an additive function `x ↦ w · x` with `w · p = 1`.
There are four of them, and the stabiliser of `p` permutes them transitively. -/
theorem card_lines_off : ∀ p : V, p ≠ 0 →
    (Finset.univ.filter fun w : V => dot w p = 1).card = 4 := by decide

theorem exists_basis_of_line : ∀ p w : V, dot w p = 1 →
    ∃ b c, dot w b = 0 ∧ dot w c = 0 ∧ det3 p b c = 1 := by decide

theorem stab_transitive_lines (p w w' : V) (h : dot w p = 1) (h' : dot w' p = 1) :
    ∃ g : V ≃+ V, g p = p ∧ ∀ x, dot w' (g x) = dot w x := by
  obtain ⟨b, c, hb, hc, hd⟩ := exists_basis_of_line p w h
  obtain ⟨b', c', hb', hc', hd'⟩ := exists_basis_of_line p w' h'
  obtain ⟨g, ⟨g1, g2, g3⟩, -⟩ := exists_symm_of_det p b c p b' c' hd hd'
  refine ⟨g, g1, fun x => ?_⟩
  let q := symmOf (p, b, c) hd
  have hq : q (1, 0, 0) = p ∧ q (0, 1, 0) = b ∧ q (0, 0, 1) = c := lin_basis (p, b, c)
  have := additive_ext (f := fun y => dot w' (g (q y))) (h := fun y => dot w (q y))
    (by simp [dot]) (by simp [dot]) (fun a b => by simp only [map_add, dot_add])
    (fun a b => by simp only [map_add, dot_add]) (by simp only [hq.1, g1, h, h'])
    (by simp only [hq.2.1, g2, hb, hb']) (by simp only [hq.2.2, g3, hc, hc']) (q.symm x)
  simpa using this

/-- **The stabiliser of `p` acts faithfully on the four lines that miss `p`.** -/
theorem eq_refl_of_fix_lines (p : V) (hp : p ≠ 0) (g : V ≃+ V)
    (hg : ∀ w, dot w p = 1 → ∀ x, dot w (g x) = dot w x) : g = AddEquiv.refl V := by
  ext1 x
  have sep : ∀ p : V, p ≠ 0 → ∀ x y : V, (∀ w, dot w p = 1 → dot w x = dot w y) → x = y := by
    decide +kernel
  exact sep p hp _ _ fun w hw => hg w hw x

/-- The stabiliser of a point has order `24`, so with `eq_refl_of_fix_lines` it is the full
symmetric group of the four lines. -/
theorem card_stab (p : V) (hp : p ≠ 0) : Nat.card {g : V ≃+ V // g p = p} = 24 := by
  obtain ⟨b, c, hd⟩ : ∃ b c, det3 p b c = 1 := by revert p; decide
  let q := symmOf (p, b, c) hd
  have hq : q (1, 0, 0) = p ∧ q (0, 1, 0) = b ∧ q (0, 0, 1) = c := lin_basis (p, b, c)
  have qp : q.symm p = (1, 0, 0) := (q.symm_apply_eq).2 hq.1.symm
  have qb : q.symm b = (0, 1, 0) := (q.symm_apply_eq).2 hq.2.1.symm
  have qc : q.symm c = (0, 0, 1) := (q.symm_apply_eq).2 hq.2.2.symm
  let e : {g : V ≃+ V // g p = p} ≃ {u : V × V // det3 p u.1 u.2 = 1} :=
    { toFun := fun g => ⟨(g.1 b, g.1 c), by
        have := det3_map g.1 p b c; rw [g.2] at this; exact this.trans hd⟩
      invFun := fun u => ⟨q.symm.trans (symmOf (p, u.1.1, u.1.2) u.2), by
        rw [AddEquiv.trans_apply, qp]; exact (lin_basis (p, u.1.1, u.1.2)).1⟩
      left_inv := fun g => by
        refine Subtype.ext ((exists_symm_of_det p b c p (g.1 b) (g.1 c) hd ?_).unique ?_
          ⟨g.2, rfl, rfl⟩)
        · have := det3_map g.1 p b c; rw [g.2] at this; exact this.trans hd
        · simp only [AddEquiv.trans_apply, qp, qb, qc]
          exact lin_basis (p, g.1 b, g.1 c)
      right_inv := fun u => by
        refine Subtype.ext (Prod.ext ?_ ?_)
        · change symmOf (p, u.1.1, u.1.2) u.2 (q.symm b) = _
          rw [qb]; exact (lin_basis (p, u.1.1, u.1.2)).2.1
        · change symmOf (p, u.1.1, u.1.2) u.2 (q.symm c) = _
          rw [qc]; exact (lin_basis (p, u.1.1, u.1.2)).2.2 }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  clear * - hp
  revert p; decide +kernel

end QOU.EightfoldWay.FanoSignedLifts
