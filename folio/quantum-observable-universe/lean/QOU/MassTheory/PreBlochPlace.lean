import QOU.MassTheory.PreBlochSymmetry
import Mathlib.Tactic.FinCases

/-!
# Additive maps on the pre-Bloch group from a place

A *place* of a commutative ring `F` with values in a ring `k` is a subring `O` with a ring map
`O → k` such that for `x·y = 1` one of `x, y` lies in `O`, and both do when `x` has a nonzero
residue. An element outside `O` has residue `∞`. A valuation ring with its residue field is the
standard example, and a place pulls back along every ring map into `F` (`Place.comap`).

A `FiveTermFunction k A` is a function `g : k → A` that satisfies Suslin's five-term relation, the
two symmetries `g(a⁻¹) = −g(a)` and `g(1 − a) = s − g(a)`, and `g(0) = s`, `g(1) = 0`, `3s = 0`.
With `g(∞) = −s` it is defined on the projective line over `k`.

**Theorem** (`exists_hom_of_place`). A place `(O, res)` and a five-term function `g` give an
additive map `P(F) → A` with `[x] ↦ g(res x)`, and `[x] ↦ −s` for `x ∉ O`. The five-term relation for `F`
has two, three or five distinct residues, and the first two cases follow from the symmetries.

So `[x] + [1 − x] ↦ s` (`exists_hom_reflSum`). Over `ℤ/2` and over `ℤ/5` there are five-term
functions with values in `ℤ/3` and `s = 1`, so for a place with one of these residue rings
`2([x] + [1 − x]) ≠ 0`: the three-torsion part of the constant survives.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [dupont-sah1982] Dupont, Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195.
-/

namespace QOU.Archimedean.PreBlochPlace

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.SubstantiveFillers

/-- A place of a commutative ring `F` with values in `k ∪ {∞}`. -/
structure Place (F k : Type*) [CommRing F] [CommRing k] where
  /-- The elements with a finite residue. -/
  O : Subring F
  /-- The residue. -/
  res : O →+* k
  total : ∀ {x y : F}, x * y = 1 → x ∈ O ∨ y ∈ O
  unit : ∀ {x y : F}, x * y = 1 → ∀ hx : x ∈ O, res ⟨x, hx⟩ ≠ 0 → y ∈ O

/-- A function on `k ∪ {∞}` with the five-term relation, `g(0) = s`, `g(1) = 0`, `g(∞) = −s`. -/
structure FiveTermFunction (k A : Type*) [CommRing k] [AddCommGroup A] where
  /-- The function on `k`. -/
  g : k → A
  /-- The value at `0`. -/
  s : A
  zero : g 0 = s
  one : g 1 = 0
  three : s + s + s = 0
  inv : ∀ {a b : k}, a * b = 1 → g b = -g a
  refl : ∀ a : k, g (1 - a) = s - g a
  five : ∀ {a b t u : k}, IsUnit a → IsUnit (1 - a) → IsUnit b → IsUnit (1 - b) →
    IsUnit (a - b) → t * a = b → u * (1 - b) = 1 - a → g a + g t + g u = g b + g (t * u)

section

variable {F k A : Type*} [CommRing F] [CommRing k] [AddCommGroup A]

/-- The pull-back of a place along a ring map. -/
def Place.comap {K : Type*} [CommRing K] (P : Place K k) (σ : F →+* K) : Place F k where
  O := P.O.comap σ
  res := P.res.comp ((σ.comp (P.O.comap σ).subtype).codRestrict P.O fun x => x.2)
  total h := P.total (by rw [← map_mul, h, map_one])
  unit h hx hr := P.unit (x := σ _) (by rw [← map_mul, h, map_one]) hx hr

namespace Place

variable (P : Place F k)

/-- `x` has the finite residue `a`. -/
def Fin (x : F) (a : k) : Prop := ∃ h : x ∈ P.O, P.res ⟨x, h⟩ = a

variable {P}

theorem Fin.of {x : F} (h : x ∈ P.O) : P.Fin x (P.res ⟨x, h⟩) := ⟨h, rfl⟩

theorem Fin.congr {x y : F} {a b : k} (h : P.Fin x a) (e : x = y) (e' : a = b) : P.Fin y b := by
  subst e e'; exact h

theorem Fin.one : P.Fin 1 1 := ⟨P.O.one_mem, map_one P.res⟩

theorem Fin.mul {x y : F} {a b : k} (hx : P.Fin x a) (hy : P.Fin y b) :
    P.Fin (x * y) (a * b) := by
  obtain ⟨h, rfl⟩ := hx
  obtain ⟨h', rfl⟩ := hy
  exact ⟨P.O.mul_mem h h', map_mul P.res ⟨x, h⟩ ⟨y, h'⟩⟩

theorem Fin.sub {x y : F} {a b : k} (hx : P.Fin x a) (hy : P.Fin y b) :
    P.Fin (x - y) (a - b) := by
  obtain ⟨h, rfl⟩ := hx
  obtain ⟨h', rfl⟩ := hy
  exact ⟨P.O.sub_mem h h', map_sub P.res ⟨x, h⟩ ⟨y, h'⟩⟩

theorem Fin.unique {x : F} {a b : k} (h : P.Fin x a) (h' : P.Fin x b) : a = b := by
  obtain ⟨_, rfl⟩ := h
  obtain ⟨_, rfl⟩ := h'
  rfl

theorem Fin.inv {x y : F} {a : k} (h : x * y = 1) (hx : P.Fin x a) (ha : a ≠ 0) :
    ∃ b, P.Fin y b ∧ a * b = 1 := by
  obtain ⟨h1, rfl⟩ := id hx
  have hy := Fin.of (P.unit h h1 ha)
  exact ⟨_, hy, (hx.mul hy).unique (Fin.one.congr h.symm rfl)⟩

theorem Fin.inv_zero [Nontrivial k] {x y : F} (h : x * y = 1) (hx : P.Fin x 0) : y ∉ P.O :=
  fun hy => zero_ne_one (α := k)
    (((hx.mul (Fin.of hy)).congr h (zero_mul _)).unique Fin.one)

theorem inv_of_not_mem {x y : F} (h : x * y = 1) (hx : x ∉ P.O) : P.Fin y 0 := by
  have hy := (P.total h).resolve_left hx
  refine ⟨hy, ?_⟩
  by_contra h0
  exact hx (P.unit ((mul_comm _ _).trans h) hy h0)

theorem one_sub_not_mem {x : F} (hx : x ∉ P.O) : 1 - x ∉ P.O := fun h =>
  hx (by simpa using P.O.sub_mem P.O.one_mem h)

end Place

/-- `V` is the function on `F` given by the place and the five-term function. -/
structure IsValue (P : Place F k) (G : FiveTermFunction k A) (V : F → A) : Prop where
  fin : ∀ {x a}, P.Fin x a → V x = G.g a
  inf : ∀ {x}, x ∉ P.O → V x = -G.s

theorem exists_isValue (P : Place F k) (G : FiveTermFunction k A) :
    ∃ V : F → A, IsValue P G V := by
  have h : ∀ x : F, ∃ v : A, (∀ a, P.Fin x a → v = G.g a) ∧ (x ∉ P.O → v = -G.s) := by
    intro x
    by_cases hx : x ∈ P.O
    · exact ⟨G.g (P.res ⟨x, hx⟩), fun a ha => by rw [(Place.Fin.of hx).unique ha],
        fun h => absurd hx h⟩
    · exact ⟨-G.s, fun a ha => absurd ha.1 hx, fun _ => rfl⟩
  choose V h1 h2 using h
  exact ⟨V, fun h => h1 _ _ h, fun h => h2 _ h⟩

namespace IsValue

variable {P : Place F k} {G : FiveTermFunction k A} {V : F → A} (hV : IsValue P G V)
include hV

theorem inv [Nontrivial k] {x y : F} (h : x * y = 1) : V y = -V x := by
  by_cases hx : x ∈ P.O
  · by_cases h0 : P.res ⟨x, hx⟩ = 0
    · rw [hV.fin ⟨hx, h0⟩, hV.inf (Place.Fin.inv_zero h ⟨hx, h0⟩), G.zero]
    · obtain ⟨b, hb, e⟩ := (Place.Fin.of hx).inv h h0
      rw [hV.fin hb, hV.fin (Place.Fin.of hx), G.inv e]
  · rw [hV.inf hx, hV.fin (Place.inv_of_not_mem h hx), G.zero, neg_neg]

theorem refl (x : F) : V (1 - x) = G.s - V x := by
  by_cases hx : x ∈ P.O
  · rw [hV.fin (Place.Fin.one.sub (Place.Fin.of hx)), hV.fin (Place.Fin.of hx), G.refl]
  · rw [hV.inf hx, hV.inf (Place.one_sub_not_mem hx)]
    linear_combination (norm := module) -G.three

theorem one_mul [Nontrivial k] {t t' : F} (h : t * t' = 1) (ht : P.Fin t 1) (w : F) :
    V (t * w) = V w := by
  by_cases hw : w ∈ P.O
  · rw [hV.fin (ht.mul (Place.Fin.of hw)), hV.fin (Place.Fin.of hw), _root_.one_mul]
  · obtain ⟨_, ⟨ht', -⟩, -⟩ := ht.inv h one_ne_zero
    rw [hV.inf hw, hV.inf fun hm => hw (by
      have := P.O.mul_mem ht' hm
      rwa [show t' * (t * w) = w by linear_combination w * h] at this)]

/-- **The five-term relation for `V`.** -/
theorem five [Nontrivial k] {x y t u : F} (h : Admissible x y) (ht : t * x = y)
    (hu : u * (1 - y) = 1 - x) : V x + V t + V u = V y + V (t * u) := by
  obtain ⟨hx, hx1, hy, hy1, he⟩ := h
  obtain ⟨X, hX⟩ := hx.exists_right_inv
  obtain ⟨Y, hY⟩ := hy.exists_right_inv
  obtain ⟨p, hp⟩ := hx1.exists_right_inv
  obtain ⟨q, hq⟩ := hy1.exists_right_inv
  obtain ⟨d, hd⟩ := he.exists_right_inv
  have e3 := G.three
  have et : t = y * X := by linear_combination X * ht - t * hX
  have eu : u = (1 - x) * q := by linear_combination q * hu - u * hq
  have et' : t * (x * Y) = 1 := by linear_combination Y * ht + hY
  have eu' : u * ((1 - y) * p) = 1 := by linear_combination p * hu + hp
  have etu' : t * u * (x * Y * ((1 - y) * p)) = 1 := by
    linear_combination (u * ((1 - y) * p)) * et' + eu'
  have etu : t * u = (1 - q) * (1 - X) := by
    rw [et, eu]
    linear_combination (-y * q) * hX + (1 - X) * hq
  have o1 := Place.Fin.one (P := P)
  by_cases mx : x ∈ P.O <;> by_cases my : y ∈ P.O
  · obtain ⟨a, fx⟩ : ∃ a, P.Fin x a := ⟨_, Place.Fin.of mx⟩
    obtain ⟨b, fy⟩ : ∃ b, P.Fin y b := ⟨_, Place.Fin.of my⟩
    by_cases hab : a = b
    · subst hab
      rw [hV.fin fx, hV.fin fy]
      by_cases h1 : a = 1
      · subst h1
        obtain ⟨c, fX, hc⟩ := fx.inv hX one_ne_zero
        have ft : P.Fin t 1 := (fy.mul fX).congr et.symm hc
        rw [hV.one_mul et' ft, hV.fin ft, G.one]
        abel
      · obtain ⟨c, fq, hc⟩ := (o1.sub fy).inv hq (sub_ne_zero.2 (Ne.symm h1))
        have fu : P.Fin u 1 := ((o1.sub fx).mul fq).congr eu.symm hc
        rw [mul_comm t, hV.one_mul eu' fu, hV.fin fu, G.one]
        abel
    by_cases ha : a = 0
    · subst ha
      obtain ⟨b', fY, hb'⟩ := fy.inv hY (Ne.symm hab)
      obtain ⟨c, fp, hc⟩ := (o1.sub fx).inv hp (by simp)
      have ft : t ∉ P.O := ((fx.mul fY).congr rfl (zero_mul _)).inv_zero
        ((mul_comm _ _).trans et')
      have ftu : t * u ∉ P.O := (((fx.mul fY).mul ((o1.sub fy).mul fp)).congr rfl
        (by simp)).inv_zero ((mul_comm _ _).trans etu')
      rw [hV.fin fx, hV.fin fy, hV.inf ft, hV.inf ftu, G.zero]
      have hu1 := hV.inv eu'
      have hu2 : V ((1 - y) * p) = G.g (1 - b) :=
        hV.fin (((o1.sub fy).mul fp).congr rfl (by linear_combination (1 - b) * hc))
      rw [hu2, G.refl] at hu1
      linear_combination (norm := module) hu1
    by_cases hb : b = 0
    · subst hb
      obtain ⟨a', fX, ha'⟩ := fx.inv hX ha
      obtain ⟨c, fq, hc⟩ := (o1.sub fy).inv hq (by simp)
      have ft : P.Fin t 0 := (fy.mul fX).congr et.symm (zero_mul _)
      have fu : P.Fin u (1 - a) :=
        ((o1.sub fx).mul fq).congr eu.symm (by linear_combination (1 - a) * hc)
      rw [hV.fin (ft.mul fu), hV.fin fx, hV.fin fy, hV.fin ft, hV.fin fu, zero_mul, G.zero, G.refl]
      abel
    obtain ⟨a', fX, ha'⟩ := fx.inv hX ha
    obtain ⟨b', fY, hb'⟩ := fy.inv hY hb
    have ft := (fy.mul fX).congr et.symm rfl
    by_cases h1 : a = 1
    · subst h1
      obtain ⟨c, fq, hc⟩ := (o1.sub fy).inv hq (sub_ne_zero.2 hab)
      have fu : P.Fin u 0 := ((o1.sub fx).mul fq).congr eu.symm (by simp)
      rw [hV.fin (ft.mul fu), hV.fin fx, hV.fin fy, hV.fin ft, hV.fin fu, mul_zero, G.zero, G.one,
        show b * a' = b by linear_combination b * ha']
      abel
    by_cases h1' : b = 1
    · subst h1'
      obtain ⟨c, fp, hc⟩ := (o1.sub fx).inv hp (sub_ne_zero.2 (Ne.symm h1))
      have fu : u ∉ P.O := (((o1.sub fy).mul fp).congr rfl (by simp)).inv_zero
        ((mul_comm _ _).trans eu')
      have ftu : t * u ∉ P.O := (((fx.mul fY).mul ((o1.sub fy).mul fp)).congr rfl
        (by simp)).inv_zero ((mul_comm _ _).trans etu')
      rw [hV.fin fx, hV.fin fy, hV.fin ft, hV.inf fu, hV.inf ftu, G.one, _root_.one_mul, G.inv ha']
      abel
    obtain ⟨c, fq, hc⟩ := (o1.sub fy).inv hq (sub_ne_zero.2 (Ne.symm h1'))
    obtain ⟨c', fp, hc'⟩ := (o1.sub fx).inv hp (sub_ne_zero.2 (Ne.symm h1))
    obtain ⟨d', fd, hd'⟩ := (fx.sub fy).inv hd (sub_ne_zero.2 hab)
    have fu := ((o1.sub fx).mul fq).congr eu.symm rfl
    rw [hV.fin (ft.mul fu), hV.fin fx, hV.fin fy, hV.fin ft, hV.fin fu]
    exact G.five (IsUnit.of_mul_eq_one (a := _) _ ha') (IsUnit.of_mul_eq_one (a := _) _ hc')
      (IsUnit.of_mul_eq_one (a := _) _ hb') (IsUnit.of_mul_eq_one (a := _) _ hc) (IsUnit.of_mul_eq_one (a := _) _ hd')
      (by linear_combination b * ha') (by linear_combination (1 - a) * hc)
  · obtain ⟨a, fx⟩ : ∃ a, P.Fin x a := ⟨_, Place.Fin.of mx⟩
    have fY := Place.inv_of_not_mem hY my
    have fq := Place.inv_of_not_mem hq (Place.one_sub_not_mem my)
    have ft : t ∉ P.O := ((fx.mul fY).congr rfl (mul_zero _)).inv_zero ((mul_comm _ _).trans et')
    have fu : P.Fin u 0 := ((o1.sub fx).mul fq).congr eu.symm (mul_zero _)
    rw [hV.fin fx, hV.inf my, hV.inf ft, hV.fin fu, G.zero]
    by_cases ha : a = 0
    · subst ha
      obtain ⟨c, fp, hc⟩ := (o1.sub fx).inv hp (by simp)
      have ftu : t * u ∉ P.O := ((fx.mul ((fY.sub o1).mul fp)).congr
        (show x * ((Y - 1) * p) = x * Y * ((1 - y) * p) by linear_combination (x * p) * hY)
        (zero_mul _)).inv_zero ((mul_comm _ _).trans etu')
      rw [hV.inf ftu, G.zero]
      linear_combination (norm := module) e3
    · obtain ⟨a', fX, ha'⟩ := fx.inv hX ha
      rw [hV.fin (((o1.sub fq).mul (o1.sub fX)).congr etu.symm rfl), sub_zero, _root_.one_mul,
        G.refl, G.inv ha']
      abel
  · obtain ⟨b, fy⟩ : ∃ b, P.Fin y b := ⟨_, Place.Fin.of my⟩
    have fX := Place.inv_of_not_mem hX mx
    have fp := Place.inv_of_not_mem hp (Place.one_sub_not_mem mx)
    have ft : P.Fin t 0 := (fy.mul fX).congr et.symm (mul_zero _)
    have fu : u ∉ P.O := (((o1.sub fy).mul fp).congr rfl (mul_zero _)).inv_zero
      ((mul_comm _ _).trans eu')
    rw [hV.inf mx, hV.fin fy, hV.fin ft, hV.inf fu, G.zero]
    by_cases hb : b = 0
    · subst hb
      obtain ⟨c, fq, hc⟩ := (o1.sub fy).inv hq (by simp)
      have ftu : P.Fin (t * u) 0 := (fy.mul ((fX.sub o1).mul fq)).congr
        (show y * ((X - 1) * q) = t * u by rw [et, eu]; linear_combination (y * q) * hX)
        (zero_mul _)
      rw [hV.fin ftu, G.zero]
      linear_combination (norm := module) -e3
    · obtain ⟨b', fY, hb'⟩ := fy.inv hY hb
      have fw : P.Fin (x * Y * ((1 - y) * p)) (1 - b') :=
        ((o1.sub fY).mul (o1.sub fp)).congr
          (by linear_combination (x * p) * hY - (1 - Y) * hp) (by ring)
      have h2 := hV.inv etu'
      rw [hV.fin fw, G.refl, G.inv hb'] at h2
      linear_combination (norm := module) -h2
  · have fX := Place.inv_of_not_mem hX mx
    have fq := Place.inv_of_not_mem hq (Place.one_sub_not_mem my)
    have ftu : P.Fin (t * u) 1 := ((o1.sub fq).mul (o1.sub fX)).congr etu.symm (by ring)
    have h1 := hV.one_mul etu' ftu (x * Y)
    rw [show t * u * (x * Y) = u by linear_combination u * et', hV.inv et'] at h1
    rw [hV.inf mx, hV.inf my, hV.fin ftu, G.one, h1]
    abel

end IsValue

end

section Hom

variable {F k A : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [CommRing k] [Nontrivial k]
  [AddCommGroup A]

/-- **A place and a five-term function give an additive map on the pre-Bloch group.** -/
theorem exists_hom_of_place (P : Place F k) (G : FiveTermFunction k A) :
    ∃ f : PreBloch F →+ A, ∀ x : F, IsUnit x → IsUnit (1 - x) →
      (∀ hx : x ∈ P.O, f (cls x) = G.g (P.res ⟨x, hx⟩)) ∧ (x ∉ P.O → f (cls x) = -G.s) := by
  obtain ⟨V, hV⟩ := exists_isValue P G
  let L : PreBlochGroup F →+ A := FreeAbelianGroup.lift fun e => V e.val
  have hL : ∀ x : F, IsUnit x → IsUnit (1 - x) → L (gen x) = V x := fun x h h' => by
    simp [L, gen, h, h', FreeAbelianGroup.lift_apply_of]
  have hle : pentagonSubgroup F ≤ L.ker := by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro _ ⟨x, y, h, rfl⟩
    obtain ⟨h3, h4, h5⟩ := fiveArgs_admissible h
    obtain ⟨hx, hx1, hy, hy1, -⟩ := id h
    have eX := Ring.mul_inverse_cancel x hx
    have eB := Ring.mul_inverse_cancel _ hy1
    have r := hV.five h (t := y * Ring.inverse x) (u := (1 - x) * Ring.inverse (1 - y))
      (by linear_combination y * eX) (by linear_combination (1 - x) * eB)
    have e4 : (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) =
        y * Ring.inverse x * ((1 - x) * Ring.inverse (1 - y)) := by
      rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (show (1 - Ring.inverse y) * (-(y * Ring.inverse (1 - y))) = 1 by
        linear_combination Ring.inverse (1 - y) * Ring.mul_inverse_cancel y hy + eB)]
      linear_combination (y * Ring.inverse (1 - y)) * eX
    rw [SetLike.mem_coe, AddMonoidHom.mem_ker, fiveRel, map_add, map_sub, map_add, map_sub,
      hL _ hx hx1, hL _ hy hy1, hL _ h3.1 h3.2, hL _ h4.1 h4.2, hL _ h5.1 h5.2, e4]
    linear_combination (norm := module) r
  refine ⟨QuotientAddGroup.lift _ L hle, fun x h h' => ⟨fun hx => ?_, fun hx => ?_⟩⟩
  · exact (hL x h h').trans (hV.fin (Place.Fin.of hx))
  · exact (hL x h h').trans (hV.inf hx)

/-- **The constant `[x] + [1 − x]` goes to `s`.** -/
theorem exists_hom_reflSum (P : Place F k) (G : FiveTermFunction k A) :
    ∃ f : PreBloch F →+ A, ∀ x : F, IsUnit x → IsUnit (1 - x) → f (reflSum x) = G.s := by
  obtain ⟨f, hf⟩ := exists_hom_of_place P G
  refine ⟨f, fun x h h' => ?_⟩
  have h2 := hf (1 - x) h' (by simpa using h)
  rw [reflSum, map_add]
  by_cases hx : x ∈ P.O
  · have e := (Place.Fin.one (P := P)).sub (Place.Fin.of hx)
    rw [(hf x h h').1 hx, h2.1 e.1, e.2, G.refl]
    abel
  · rw [(hf x h h').2 hx, h2.2 (Place.one_sub_not_mem hx)]
    linear_combination (norm := module) -G.three

/-- **`2([x] + [1 − x]) ≠ 0`** when a place carries a five-term function with `2s ≠ 0`. -/
theorem two_smul_reflSum_ne (P : Place F k) (G : FiveTermFunction k A) (hs : G.s + G.s ≠ 0)
    {x : F} (h : IsUnit x) (h' : IsUnit (1 - x)) : (2 : ℕ) • reflSum x ≠ 0 := by
  obtain ⟨f, hf⟩ := exists_hom_reflSum P G
  intro e
  have := congrArg f e
  rw [map_nsmul, hf x h h', map_zero, two_nsmul] at this
  exact hs this

end Hom

/-- The five-term function on `ℤ/2`: `0 ↦ 1`, `1 ↦ 0`, `∞ ↦ −1` in `ℤ/3`. For a valuation with
residue field `ℤ/2` the map on `P(F)` is `[x] ↦ sign of the valuation of x`. -/
def modTwo : FiveTermFunction (ZMod 2) (ZMod 3) where
  g := ![1, 0]
  s := 1
  zero := rfl
  one := rfl
  three := by decide
  inv {a b} h := by
    fin_cases a <;> fin_cases b <;> first | (exfalso; revert h; decide) | decide
  refl := by decide
  five {a b t u} h1 h2 _ _ _ _ _ :=
    ((by decide : ∀ a : ZMod 2, a ≠ 0 → 1 - a ≠ 0 → False) a h1.ne_zero h2.ne_zero).elim

/-- The five-term function on `ℤ/5`: `0, 1, 2, 3, 4 ↦ 1, 0, 1, −1, 0` and `∞ ↦ −1` in `ℤ/3`. -/
def modFive : FiveTermFunction (ZMod 5) (ZMod 3) where
  g := ![1, 0, 1, -1, 0]
  s := 1
  zero := rfl
  one := rfl
  three := by decide
  inv {a b} h := by
    fin_cases a <;> fin_cases b <;> first | (exfalso; revert h; decide) | decide
  refl := by decide
  five {a b t u} h1 h2 h3 h4 h5 := by
    have : Fact (1 < 5) := ⟨by decide⟩
    have h1' := h1.ne_zero
    have h2' := h2.ne_zero
    have h3' := h3.ne_zero
    have h4' := h4.ne_zero
    have h5' := h5.ne_zero
    clear h1 h2 h3 h4 h5 this
    revert a b t u; decide

end QOU.Archimedean.PreBlochPlace
