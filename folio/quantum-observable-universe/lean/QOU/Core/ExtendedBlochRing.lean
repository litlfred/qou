import QOU.Core.AlternatingSquare
import QOU.Core.RingInverse
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# The extended Bloch group over a commutative ring

Neumann's extended Bloch group is made of complex numbers `z` with a choice of `log z` and of
`log (1 − z)`. Zickert saw that only the homomorphism `exp : ℂ → ℂ^×` enters, and defined the group
for a field `F` and an extension of `F^×` by `ℤ`. Here `R` is any commutative ring, and the
logarithms are data.

* `LogData R E`: an additive group `E` of logarithms, a homomorphism `ex : E → R^×`, and a subgroup
  `sgn` of `R^×` up to which a logarithm is read. `sgn = 1` is Zickert's case, and `sgn = {±1}` is
  Neumann's.
* `Flat D`: a flattening `[z; e, f]`, where `e` is a logarithm of `z` and `f` is a logarithm of
  `1 − z`. In particular `z` and `1 − z` are units.
* `Coherent D x y`: logarithms of `x`, `1 − x`, `y`, `1 − y`, `x − y`. They give logarithms of the five
  arguments of the five-term relation and of their complements (`Coherent.flat`).
* `ExtPre D`: the extended pre-Bloch group, with the lifted five-term relation `five_term`.
* `dehn`: `[z; e, f] ↦ β(e, f)` for an antisymmetric form `β` on `E`, and `ExtBloch D`, the kernel
  for `β(e, f) = e ∧ f`.
* `Hom`, `map`: functoriality in `(R, E)`, with `map_id` and `map_comp`.
* `Neu D`: the quotient by the transfer relation, which is Neumann's group for `sgn = {±1}`.

There is no order, limit or field. The logarithm of a complex number enters only when `R = E = ℂ`.

-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, Definitions 3.1, 3.2, 3.4, 3.17.
-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace QOU.Core.ExtendedBlochRing

open QOU.Core.AlternatingSquare (wedge wedge_self antisymm_of_alternating lift_wedge)

noncomputable section

/-- **Logarithms for a commutative ring**: a homomorphism from an additive group `E` to the units of
`R`, and a subgroup of units up to which a logarithm is read. -/
structure LogData (R E : Type*) [CommRing R] [AddCommGroup E] where
  /-- The exponential. -/
  ex : E →+ Additive Rˣ
  /-- The units that a logarithm does not see. -/
  sgn : Subgroup Rˣ

variable {R E : Type*} [CommRing R] [AddCommGroup E] (D : LogData R E)

/-- `e` is a logarithm of `z`, up to `sgn`. -/
def LogData.IsLog (e : E) (z : R) : Prop :=
  ∃ s ∈ D.sgn, ((s * (D.ex e).toMul : Rˣ) : R) = z

variable {D}

namespace LogData.IsLog

variable {a b : E} {z w : R}

theorem isUnit (h : D.IsLog a z) : IsUnit z := by
  obtain ⟨s, -, rfl⟩ := h
  exact Units.isUnit _

theorem congr (h : D.IsLog a z) (e : z = w) : D.IsLog a w := e ▸ h

theorem add (h : D.IsLog a z) (h' : D.IsLog b w) : D.IsLog (a + b) (z * w) := by
  obtain ⟨s, hs, rfl⟩ := h
  obtain ⟨t, ht, rfl⟩ := h'
  refine ⟨s * t, mul_mem hs ht, ?_⟩
  rw [map_add, toMul_add, ← Units.val_mul, mul_mul_mul_comm]

theorem neg (h : D.IsLog a z) : D.IsLog (-a) (Ring.inverse z) := by
  obtain ⟨s, hs, rfl⟩ := h
  refine ⟨s⁻¹, inv_mem hs, ?_⟩
  rw [Ring.inverse_unit, map_neg, toMul_neg, mul_inv]

theorem sub (h : D.IsLog a z) (h' : D.IsLog b w) : D.IsLog (a - b) (z * Ring.inverse w) :=
  sub_eq_add_neg a b ▸ h.add h'.neg

end LogData.IsLog

variable (D)

/-- **A flattening** `[z; e, f]`: a logarithm `e` of `z` and a logarithm `f` of `1 − z`. -/
@[ext] structure Flat where
  /-- The shape. -/
  z : R
  /-- The logarithm of the shape. -/
  e : E
  /-- The logarithm of the complement. -/
  f : E
  he : D.IsLog e z
  hf : D.IsLog f (1 - z)

/-- **Coherent logarithms** for the five-term relation at `(x, y)`. -/
structure Coherent (x y : R) where
  /-- A logarithm of `x`. -/
  a : E
  /-- A logarithm of `1 − x`. -/
  b : E
  /-- A logarithm of `y`. -/
  c : E
  /-- A logarithm of `1 − y`. -/
  d : E
  /-- A logarithm of `x − y`. -/
  g : E
  ha : D.IsLog a x
  hb : D.IsLog b (1 - x)
  hc : D.IsLog c y
  hd : D.IsLog d (1 - y)
  hg : D.IsLog g (x - y)

/-- `(1 − x⁻¹)/(1 − y⁻¹) = y (1 − x) / (x (1 − y))`. -/
theorem fourth_eq {x y : R} (hx : IsUnit x) (hy : IsUnit y) (hy1 : IsUnit (1 - y)) :
    (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) =
      y * (1 - x) * Ring.inverse x * Ring.inverse (1 - y) := by
  have eX := Ring.mul_inverse_cancel x hx
  have eY := Ring.mul_inverse_cancel y hy
  have eB := Ring.mul_inverse_cancel _ hy1
  have h : Ring.inverse (1 - Ring.inverse y) = -y * Ring.inverse (1 - y) :=
    RingInverse.inverse_eq_of_mul_eq_one (by
      linear_combination Ring.inverse (1 - y) * eY + eB)
  rw [h]
  linear_combination (y * Ring.inverse (1 - y)) * eX

variable {D}

/-- The five flattenings of the lifted five-term relation. -/
def Coherent.flat {x y : R} (L : Coherent D x y) : Fin 5 → Flat D :=
  have hx := L.ha.isUnit
  have hy := L.hc.isUnit
  have hy1 := L.hd.isUnit
  have eX := Ring.mul_inverse_cancel x hx
  have eB := Ring.mul_inverse_cancel _ hy1
  ![⟨x, L.a, L.b, L.ha, L.hb⟩,
    ⟨y, L.c, L.d, L.hc, L.hd⟩,
    ⟨y * Ring.inverse x, L.c - L.a, L.g - L.a, L.hc.sub L.ha,
      (L.hg.sub L.ha).congr (by linear_combination eX)⟩,
    ⟨(1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y), L.c + L.b - L.a - L.d,
      L.g - L.a - L.d, (((L.hc.add L.hb).sub L.ha).sub L.hd).congr (fourth_eq hx hy hy1).symm,
      ((L.hg.sub L.ha).sub L.hd).congr (by
        rw [fourth_eq hx hy hy1]
        linear_combination eX + x * Ring.inverse x * eB)⟩,
    ⟨(1 - x) * Ring.inverse (1 - y), L.b - L.d, L.g - L.d, L.hb.sub L.hd,
      (L.hg.sub L.hd).congr (by linear_combination eB)⟩]

/-- The combination `[x₀] − [x₁] + [x₂] − [x₃] + [x₄]` of five flattenings. -/
def alt {A : Type*} [AddCommGroup A] (v : Fin 5 → A) : A := v 0 - v 1 + v 2 - v 3 + v 4

theorem map_alt {A B : Type*} [AddCommGroup A] [AddCommGroup B] (φ : A →+ B) (v : Fin 5 → A) :
    φ (alt v) = alt fun i => φ (v i) := by
  simp only [alt, map_add, map_sub]

variable (D)

/-- The relators of the lifted five-term relation. -/
def fiveRelators : Set (FreeAbelianGroup (Flat D)) :=
  {r | ∃ (x y : R) (L : Coherent D x y), r = alt fun i => FreeAbelianGroup.of (L.flat i)}

/-- **The extended pre-Bloch group** of `(R, E)`. -/
abbrev ExtPre : Type _ := FreeAbelianGroup (Flat D) ⧸ AddSubgroup.closure (fiveRelators D)

variable {D}

/-- The class `[z; e, f]`. -/
def ExtPre.of (t : Flat D) : ExtPre D := QuotientAddGroup.mk (FreeAbelianGroup.of t)

/-- **The lifted five-term relation.** -/
theorem five_term {x y : R} (L : Coherent D x y) : (alt fun i => ExtPre.of (L.flat i)) = 0 := by
  have h : (QuotientAddGroup.mk (alt fun i => FreeAbelianGroup.of (L.flat i)) : ExtPre D) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨x, y, L, rfl⟩)
  rw [← h]
  exact (map_alt (QuotientAddGroup.mk' (AddSubgroup.closure (fiveRelators D))) _).symm

/-- **Universal property**: a function of flattenings that satisfies the lifted five-term relation is a
homomorphism on the extended pre-Bloch group. -/
def ExtPre.lift {A : Type*} [AddCommGroup A] (ρ : Flat D → A)
    (h : ∀ {x y : R} (L : Coherent D x y), (alt fun i => ρ (L.flat i)) = 0) : ExtPre D →+ A :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift ρ) <| by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro r ⟨x, y, L, rfl⟩
    change FreeAbelianGroup.lift ρ _ = 0
    rw [map_alt]
    simpa only [FreeAbelianGroup.lift_apply_of] using h L

@[simp] theorem ExtPre.lift_of {A : Type*} [AddCommGroup A] (ρ : Flat D → A)
    (h : ∀ {x y : R} (L : Coherent D x y), (alt fun i => ρ (L.flat i)) = 0) (t : Flat D) :
    ExtPre.lift ρ h (ExtPre.of t) = ρ t :=
  FreeAbelianGroup.lift_apply_of _ _

/-- Two homomorphisms on the extended pre-Bloch group agree if they agree on the classes. -/
theorem ExtPre.hom_ext {A : Type*} [AddCommGroup A] {φ ψ : ExtPre D →+ A}
    (h : ∀ t, φ (ExtPre.of t) = ψ (ExtPre.of t)) : φ = ψ :=
  by
  ext t
  exact h t

/-! ### The extended Dehn invariant -/

/-- **The extended Dehn invariant** `[z; e, f] ↦ β(e, f)` of an antisymmetric form. -/
def dehn {A : Type*} [AddCommGroup A] (β : E →+ E →+ A) (hβ : ∀ a b, β b a = -β a b) :
    ExtPre D →+ A :=
  ExtPre.lift (fun t => β t.e t.f) fun {x y} L => by
    change β L.a L.b - β L.c L.d + β (L.c - L.a) (L.g - L.a) -
      β (L.c + L.b - L.a - L.d) (L.g - L.a - L.d) + β (L.b - L.d) (L.g - L.d) = 0
    simp only [map_add, map_sub, AddMonoidHom.add_apply, AddMonoidHom.sub_apply]
    simp only [hβ L.a L.b, hβ L.a L.c, hβ L.a L.d]
    abel

@[simp] theorem dehn_of {A : Type*} [AddCommGroup A] (β : E →+ E →+ A)
    (hβ : ∀ a b, β b a = -β a b) (t : Flat D) : dehn β hβ (ExtPre.of t) = β t.e t.f :=
  FreeAbelianGroup.lift_apply_of _ _

variable (D)

/-- **The extended Bloch group**: the kernel of `[z; e, f] ↦ e ∧ f`, with values in the
alternating square of the group `E`. -/
def ExtBloch : AddSubgroup (ExtPre D) :=
  (dehn (D := D) wedge (antisymm_of_alternating wedge_self)).ker

variable {D}

/-- On the extended Bloch group the Dehn invariant of every alternating pairing is zero. -/
theorem dehn_eq_zero {A : Type*} [AddCommGroup A] (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0)
    {p : ExtPre D} (hp : p ∈ ExtBloch D) : dehn β (antisymm_of_alternating hβ) p = 0 := by
  have h : dehn (D := D) β (antisymm_of_alternating hβ) =
      (AlternatingSquare.lift β hβ).comp (dehn wedge (antisymm_of_alternating wedge_self)) :=
    ExtPre.hom_ext fun t => by simp only [AddMonoidHom.comp_apply, dehn_of, lift_wedge]
  rw [h, AddMonoidHom.comp_apply, (AddMonoidHom.mem_ker).1 hp, map_zero]

/-! ### Functoriality -/

variable {R' E' R'' E'' : Type*} [CommRing R'] [AddCommGroup E'] [CommRing R''] [AddCommGroup E'']
variable {D' : LogData R' E'} {D'' : LogData R'' E''}

/-- A map of rings with logarithms. -/
structure Hom (D : LogData R E) (D' : LogData R' E') where
  /-- The map of rings. -/
  ring : R →+* R'
  /-- The map of logarithms. -/
  log : E →+ E'
  ex_log : ∀ e, D'.IsLog (log e) (ring ((D.ex e).toMul : Rˣ))
  sgn_le : ∀ s ∈ D.sgn, Units.map (ring : R →* R') s ∈ D'.sgn

/-- The identity. -/
def Hom.id (D : LogData R E) : Hom D D where
  ring := RingHom.id R
  log := AddMonoidHom.id E
  ex_log _ := ⟨1, one_mem _, by rw [one_mul]; rfl⟩
  sgn_le s hs := by
    convert hs
    ext; rfl

theorem Hom.isLog (φ : Hom D D') {e : E} {z : R} (h : D.IsLog e z) :
    D'.IsLog (φ.log e) (φ.ring z) := by
  obtain ⟨s, hs, rfl⟩ := h
  have h0 : D'.IsLog 0 (φ.ring (s : R)) :=
    ⟨_, φ.sgn_le s hs, by rw [map_zero, toMul_zero, mul_one]; rfl⟩
  have h := h0.add (φ.ex_log e)
  rwa [zero_add, ← map_mul, ← Units.val_mul] at h

/-- The composite. -/
def Hom.comp (ψ : Hom D' D'') (φ : Hom D D') : Hom D D'' where
  ring := ψ.ring.comp φ.ring
  log := ψ.log.comp φ.log
  ex_log e := ψ.isLog (φ.ex_log e)
  sgn_le s hs := by
    have := ψ.sgn_le _ (φ.sgn_le s hs)
    convert this
    ext; rfl

/-- The image of a flattening. -/
def Hom.flat (φ : Hom D D') (t : Flat D) : Flat D' where
  z := φ.ring t.z
  e := φ.log t.e
  f := φ.log t.f
  he := φ.isLog t.he
  hf := (φ.isLog t.hf).congr (by rw [map_sub, map_one])

/-- The image of coherent logarithms. -/
def Hom.coherent (φ : Hom D D') {x y : R} (L : Coherent D x y) :
    Coherent D' (φ.ring x) (φ.ring y) where
  a := φ.log L.a
  b := φ.log L.b
  c := φ.log L.c
  d := φ.log L.d
  g := φ.log L.g
  ha := φ.isLog L.ha
  hb := (φ.isLog L.hb).congr (by rw [map_sub, map_one])
  hc := φ.isLog L.hc
  hd := (φ.isLog L.hd).congr (by rw [map_sub, map_one])
  hg := (φ.isLog L.hg).congr (by rw [map_sub])

theorem map_ringInverse (φ : R →+* R') {z : R} (h : IsUnit z) :
    φ (Ring.inverse z) = Ring.inverse (φ z) :=
  (RingInverse.inverse_eq_of_mul_eq_one (by
    rw [← map_mul, Ring.mul_inverse_cancel z h, map_one])).symm

theorem Hom.coherent_flat (φ : Hom D D') {x y : R} (L : Coherent D x y) (i : Fin 5) :
    (φ.coherent L).flat i = φ.flat (L.flat i) := by
  have hx := L.ha.isUnit
  have hy1 := L.hd.isUnit
  have hy := L.hc.isUnit
  have eY := Ring.mul_inverse_cancel y hy
  have hyi : IsUnit (1 - Ring.inverse y) := by
    rw [show 1 - Ring.inverse y = -(1 - y) * Ring.inverse y by linear_combination -eY]
    exact hy1.neg.mul hy.ringInverse
  fin_cases i <;>
    (refine Flat.ext ?_ ?_ ?_ <;>
      simp [Coherent.flat, Hom.flat, Hom.coherent, map_ringInverse φ.ring hx,
        map_ringInverse φ.ring hy1, map_ringInverse φ.ring hyi, map_ringInverse φ.ring hy])

/-- **The induced map** of extended pre-Bloch groups. -/
def map (φ : Hom D D') : ExtPre D →+ ExtPre D' :=
  ExtPre.lift (fun t => ExtPre.of (φ.flat t)) fun L => by
    simp only [← φ.coherent_flat L]
    exact five_term _

@[simp] theorem map_of (φ : Hom D D') (t : Flat D) : map φ (ExtPre.of t) = ExtPre.of (φ.flat t) :=
  FreeAbelianGroup.lift_apply_of _ _

theorem map_id : map (Hom.id D) = AddMonoidHom.id (ExtPre D) :=
  ExtPre.hom_ext fun t => by rw [map_of]; rfl

theorem map_comp (ψ : Hom D' D'') (φ : Hom D D') : map (ψ.comp φ) = (map ψ).comp (map φ) :=
  ExtPre.hom_ext fun t => by simp only [map_of, AddMonoidHom.comp_apply]; rfl

/-- **The induced map takes the extended Bloch group to the extended Bloch group.** -/
theorem map_mem_extBloch (φ : Hom D D') {p : ExtPre D} (hp : p ∈ ExtBloch D) :
    map φ p ∈ ExtBloch D' := by
  have h : (dehn (D := D') wedge (antisymm_of_alternating wedge_self)).comp (map φ) =
      (AlternatingSquare.map φ.log).comp
        (dehn (D := D) wedge (antisymm_of_alternating wedge_self)) :=
    ExtPre.hom_ext fun t => by
      simp only [AddMonoidHom.comp_apply, map_of, dehn_of, AlternatingSquare.map_wedge]
      rfl
  have h' := DFunLike.congr_fun h p
  rw [ExtBloch, AddMonoidHom.mem_ker] at hp ⊢
  rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, hp, map_zero] at h'
  exact h'

/-! ### The transfer relation -/

variable (D)

/-- The transfer relation `[z; e, f] + [z; e', f'] = [z; e, f'] + [z; e', f]`. -/
def transferRelators : Set (ExtPre D) :=
  {r | ∃ (z : R) (e e' f f' : E) (he : D.IsLog e z) (he' : D.IsLog e' z) (hf : D.IsLog f (1 - z))
    (hf' : D.IsLog f' (1 - z)), r = ExtPre.of ⟨z, e, f, he, hf⟩ + ExtPre.of ⟨z, e', f', he', hf'⟩ -
      (ExtPre.of ⟨z, e, f', he, hf'⟩ + ExtPre.of ⟨z, e', f, he', hf⟩)}

/-- The extended pre-Bloch group modulo the transfer relation. For `sgn = {±1}` and `R = E = ℂ` this is
Neumann's group. -/
abbrev Neu : Type _ := ExtPre D ⧸ AddSubgroup.closure (transferRelators D)

/-- **Where the transfer relation lives.** Its extended Dehn invariant is `β(e − e', f − f')`. It is zero
for every alternating form when the logarithms of `1` up to `sgn` are the multiples of one of them. -/
theorem dehn_transfer {A : Type*} [AddCommGroup A] (β : E →+ E →+ A) (hβ : ∀ a b, β b a = -β a b)
    {z : R} {e e' f f' : E} (he : D.IsLog e z) (he' : D.IsLog e' z) (hf : D.IsLog f (1 - z))
    (hf' : D.IsLog f' (1 - z)) :
    dehn β hβ (ExtPre.of (D := D) ⟨z, e, f, he, hf⟩ + ExtPre.of ⟨z, e', f', he', hf'⟩ -
      (ExtPre.of ⟨z, e, f', he, hf'⟩ + ExtPre.of ⟨z, e', f, he', hf⟩)) = β (e - e') (f - f') := by
  simp only [map_add, map_sub, dehn_of, AddMonoidHom.sub_apply]
  abel

end

end QOU.Core.ExtendedBlochRing
