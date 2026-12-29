/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.PreTranscription.T2Sl2Casimir
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# Super time: the Dirac operator whose square is the exponent of the twist

A particle is an `sl₂`-triple `e, f, h` in a ring. A spin strand is a triple `E, F, H` of the same
ring, commuting with the particle and multiplying as the raising, lowering and weight operators of
the two-dimensional representation (`SpinStrand`; `spinStrand_prod` realises it on `M × M`).

* `dirac_sq`: `D = hH + 2fE + 2eF + 1` has square `K + 1`, `K` the doubled Casimir.
* `family_forced`: among the operators with a weight on the horizontal part and a free constant,
  only `D` (up to the sign of the horizontal part) has a square that commutes with the spin strand.
* `meeting_generator`, `frame_anticomm`: for two particles the anticommutator of the Dirac symbols
  is what the Casimir of the pair adds to the two Casimirs.
* `two_mul_symbol`: the case where the second particle is the spin strand itself.
* `twist_eq_dirac_sq`, `meeting_up`, `meeting_down`: the twist and the meeting with one spin strand
  as powers read from `D²` and `D`.

LaTeX labels: `def:super-time`, `prop:super-time-square`, `prop:super-time-meeting`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.SuperTime

open QOU.PreTranscription.T2Sl2Casimir

/-! ### Any frame: the meeting generator is an anticommutator -/

section Frame
variable {A ι : Type*} [Ring A] [Fintype ι]

/-- Two commuting particles `x`, `y` coupled to the same Clifford frame `c`: the anticommutator of
the two Dirac symbols is the sum over the frame, with no Clifford element left. -/
theorem frame_anticomm (c x y : ι → A) (g : ι → ι → A)
    (hc : ∀ a b, c a * c b + c b * c a = g a b)
    (hxc : ∀ a b, x a * c b = c b * x a) (hyc : ∀ a b, y a * c b = c b * y a)
    (hxy : ∀ a b, x a * y b = y b * x a) :
    (∑ a, c a * x a) * (∑ b, c b * y b) + (∑ b, c b * y b) * (∑ a, c a * x a)
      = ∑ a, ∑ b, g a b * (x a * y b) := by
  rw [Finset.sum_mul_sum, Finset.sum_mul_sum]
  rw [Finset.sum_comm (f := fun i j => c i * y i * (c j * x j)), ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  have h1 : c a * x a * (c b * y b) = c a * c b * (x a * y b) := by
    rw [mul_assoc, ← mul_assoc (x a), hxc a b]; simp only [mul_assoc]
  have h2 : c b * y b * (c a * x a) = c b * c a * (x a * y b) := by
    rw [mul_assoc, ← mul_assoc (y b), hyc b a, hxy a b]; simp only [mul_assoc]
  rw [h1, h2, ← add_mul, hc]

end Frame

/-! ### One spin strand -/

section Spin
variable {A : Type*} [Ring A]

/-- The products of the raising, lowering and weight operators of the two-dimensional
representation. -/
structure SpinStrand (E F H : A) : Prop where
  EE : E * E = 0
  FF : F * F = 0
  HH : H * H = 1
  HE : H * E = E
  EH : E * H = -E
  HF : H * F = -F
  FH : F * H = F
  anti : E * F + F * E = 1
  comm : E * F - F * E = H

/-- `x` commutes with the spin strand. -/
structure Apart (E F H x : A) : Prop where
  E : E * x = x * E
  F : F * x = x * F
  H : H * x = x * H

-- Lean v4.35 port: `M × M →+ M × M` and `AddMonoid.End (M × M)` agree only past instance transparency.
set_option backward.isDefEq.respectTransparency false in
/-- Two copies of an additive group (in particular of a module) carry a spin strand, and every
additive operator applied to both copies commutes with it. -/
theorem spinStrand_prod (M : Type*) [AddCommGroup M] :
    let E : AddMonoid.End (M × M) := (AddMonoidHom.inl M M).comp (AddMonoidHom.snd M M)
    let F : AddMonoid.End (M × M) := (AddMonoidHom.inr M M).comp (AddMonoidHom.fst M M)
    SpinStrand E F (E * F - F * E) ∧
      ∀ x : AddMonoid.End M, Apart E F (E * F - F * E) (AddMonoidHom.prodMap x x) := by
  intro E F
  have mul (x y : AddMonoid.End (M × M)) (v : M × M) : (x * y) v = x (y v) := rfl
  have one (v : M × M) : (1 : AddMonoid.End (M × M)) v = v := rfl
  have zero (v : M × M) : (0 : AddMonoid.End (M × M)) v = 0 := rfl
  have add (x y : AddMonoid.End (M × M)) (v : M × M) : (x + y) v = x v + y v := rfl
  have sub (x y : AddMonoid.End (M × M)) (v : M × M) : (x - y) v = x v - y v := rfl
  have neg (x : AddMonoid.End (M × M)) (v : M × M) : (-x) v = -x v := rfl
  have eE (v : M × M) : E v = (v.2, 0) := rfl
  have eF (v : M × M) : F v = (0, v.1) := rfl
  have two (x : AddMonoid.End M) (v : M × M) :
      (AddMonoidHom.prodMap x x : AddMonoid.End (M × M)) v = (x v.1, x v.2) := rfl
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, rfl⟩, fun x => ⟨?_, ?_, ?_⟩⟩ <;>
    refine DFunLike.ext _ _ fun v => Prod.ext ?_ ?_ <;>
    simp [mul, one, zero, add, sub, neg, eE, eF, two]

/-- Moving a particle operator past a spin operator. -/
theorem shuffle {x y S T : A} (h : S * y = y * S) : x * S * (y * T) = x * y * (S * T) := by
  rw [mul_assoc, ← mul_assoc S, h]; simp only [mul_assoc]

/-- The Dirac symbol: an `sl₂`-triple coupled to one spin strand, horizontal part weighted by
`w`. -/
def symbol (E F H e f h w : A) : A := h * H + w * (2 * f) * E + w * (2 * e) * F

/-- **Super time**: the Dirac operator `hH + 2fE + 2eF + 1`. -/
def dirac (E F H e f h : A) : A := symbol E F H e f h 1 + 1

variable {E F H : A}

/-- Product of two symbols, spin part multiplied out. -/
theorem symbol_mul (S : SpinStrand E F H) {e₁ f₁ h₁ e₂ f₂ h₂ : A}
    (ce : Apart E F H e₂) (cf : Apart E F H f₂) (ch : Apart E F H h₂) :
    symbol E F H e₁ f₁ h₁ 1 * symbol E F H e₂ f₂ h₂ 1
      = h₁ * h₂ + 4 * (f₁ * e₂) * (E * F) + 4 * (e₁ * f₂) * (F * E)
        + 2 * (h₁ * f₂ - f₁ * h₂) * E + 2 * (e₁ * h₂ - h₁ * e₂) * F := by
  have a1 := shuffle (x := h₁) (T := H) ch.H
  have a2 := shuffle (x := h₁) (T := E) cf.H
  have a3 := shuffle (x := h₁) (T := F) ce.H
  have b1 := shuffle (x := f₁) (T := H) ch.E
  have b2 := shuffle (x := f₁) (T := E) cf.E
  have b3 := shuffle (x := f₁) (T := F) ce.E
  have c1 := shuffle (x := e₁) (T := H) ch.F
  have c2 := shuffle (x := e₁) (T := E) cf.F
  have c3 := shuffle (x := e₁) (T := F) ce.F
  rw [S.HH, mul_one] at a1; rw [S.HE] at a2; rw [S.HF] at a3
  rw [S.EH] at b1; rw [S.EE, mul_zero] at b2
  rw [S.FH] at c1; rw [S.FF, mul_zero] at c3
  have x : symbol E F H e₁ f₁ h₁ 1 * symbol E F H e₂ f₂ h₂ 1
      = h₁ * H * (h₂ * H) + 2 * (h₁ * H * (f₂ * E)) + 2 * (h₁ * H * (e₂ * F))
        + 2 * (f₁ * E * (h₂ * H)) + 4 * (f₁ * E * (f₂ * E)) + 4 * (f₁ * E * (e₂ * F))
        + 2 * (e₁ * F * (h₂ * H)) + 4 * (e₁ * F * (f₂ * E)) + 4 * (e₁ * F * (e₂ * F)) := by
    unfold symbol; noncomm_ring
  rw [x, a1, a2, a3, b1, b2, b3, c1, c2, c3]; noncomm_ring

/-- **The square of super time is the Casimir plus one**: no spin operator is left. -/
theorem dirac_sq (S : SpinStrand E F H) {e f h : A} (r : Sl2Rel e f h)
    (ce : Apart E F H e) (cf : Apart E F H f) (ch : Apart E F H h) :
    dirac E F H e f h * dirac E F H e f h = K e f h + 1 := by
  have p := symbol_mul S (e₁ := e) (f₁ := f) (h₁ := h) ce cf ch
  have s : symbol E F H e f h 1 = h * (E * F - F * E) + 2 * (f * E) + 2 * (e * F) := by
    rw [S.comm]; unfold symbol; noncomm_ring
  have q : dirac E F H e f h * dirac E F H e f h
      = symbol E F H e f h 1 * symbol E F H e f h 1 + 2 * symbol E F H e f h 1 + 1 := by
    unfold dirac; noncomm_ring
  rw [q, p, s, r.he, r.hf]
  have t : K e f h = (2 * (e * f) + 2 * (f * e) + h * h) * (E * F + F * E) := by
    rw [S.anti, mul_one, K]
  have u : h * h = h * h * (E * F + F * E) := by rw [S.anti, mul_one]
  rw [t, r.ef]
  linear_combination (norm := noncomm_ring) u

/-- Two particles: the Dirac symbols add. -/
theorem symbol_add (e₁ f₁ h₁ e₂ f₂ h₂ : A) :
    symbol E F H (e₁ + e₂) (f₁ + f₂) (h₁ + h₂) 1
      = symbol E F H e₁ f₁ h₁ 1 + symbol E F H e₂ f₂ h₂ 1 := by
  unfold symbol; noncomm_ring

/-- **The meeting generator is the anticommutator of the two Dirac symbols.** -/
theorem meeting_generator (S : SpinStrand E F H) {e₁ f₁ h₁ e₂ f₂ h₂ : A}
    (ce₁ : Apart E F H e₁) (cf₁ : Apart E F H f₁) (ch₁ : Apart E F H h₁)
    (ce₂ : Apart E F H e₂) (cf₂ : Apart E F H f₂) (ch₂ : Apart E F H h₂)
    (ef : e₂ * f₁ = f₁ * e₂) (eh : e₂ * h₁ = h₁ * e₂)
    (fe : f₂ * e₁ = e₁ * f₂) (fh : f₂ * h₁ = h₁ * f₂)
    (he : h₂ * e₁ = e₁ * h₂) (hf : h₂ * f₁ = f₁ * h₂) (hh : h₂ * h₁ = h₁ * h₂) :
    symbol E F H e₁ f₁ h₁ 1 * symbol E F H e₂ f₂ h₂ 1
        + symbol E F H e₂ f₂ h₂ 1 * symbol E F H e₁ f₁ h₁ 1
      = K (e₁ + e₂) (f₁ + f₂) (h₁ + h₂) - K e₁ f₁ h₁ - K e₂ f₂ h₂ := by
  rw [symbol_mul S ce₂ cf₂ ch₂, symbol_mul S ce₁ cf₁ ch₁, casimir_diag ef fe hh,
    ef, eh, fe, fh, he, hf, hh]
  have u : 2 * (2 * (e₁ * f₂) + 2 * (f₁ * e₂) + h₁ * h₂)
      = (4 * (e₁ * f₂) + 4 * (f₁ * e₂)) * (E * F + F * E) + 2 * (h₁ * h₂) := by
    rw [S.anti]; noncomm_ring
  have v : K e₁ f₁ h₁ + K e₂ f₂ h₂ + 2 * (2 * (e₁ * f₂) + 2 * (f₁ * e₂) + h₁ * h₂)
      - K e₁ f₁ h₁ - K e₂ f₂ h₂ = 2 * (2 * (e₁ * f₂) + 2 * (f₁ * e₂) + h₁ * h₂) := by abel
  rw [v, u]; noncomm_ring

/-- An expression `aH + bE + cF` that commutes with the spin strand has `b = c = 0`, `2a = 0`. -/
theorem spin_part_zero (S : SpinStrand E F H) {a b c : A}
    (ca : Apart E F H a) (cb : Apart E F H b) (cc : Apart E F H c)
    (P : Apart E F H (a * H + b * E + c * F)) : 2 * a = 0 ∧ b = 0 ∧ c = 0 := by
  have kill : ∀ x : A, x * E = 0 → Apart E F H x → x = 0 := fun x hx cx => by
    have h1 : x * (F * E) = 0 := by rw [← mul_assoc, ← cx.F, mul_assoc, hx, mul_zero]
    have h2 : x * (E * F) = 0 := by rw [← mul_assoc, hx, zero_mul]
    rw [← mul_one x, ← S.anti, mul_add, h1, h2, add_zero]
  have kill' : ∀ x : A, x * F = 0 → Apart E F H x → x = 0 := fun x hx cx => by
    have h1 : x * (E * F) = 0 := by rw [← mul_assoc, ← cx.E, mul_assoc, hx, mul_zero]
    have h2 : x * (F * E) = 0 := by rw [← mul_assoc, hx, zero_mul]
    rw [← mul_one x, ← S.anti, mul_add, h1, h2, add_zero]
  have pE : 2 * a * E = c * H := by
    have l : E * (a * H + b * E + c * F) = a * (E * H) + b * (E * E) + c * (E * F) := by
      rw [mul_add, mul_add, ← mul_assoc, ← mul_assoc, ← mul_assoc, ca.E, cb.E, cc.E]
      simp only [mul_assoc]
    have k := P.E
    rw [l, add_mul, add_mul, mul_assoc a, mul_assoc b, mul_assoc c, S.EH, S.EE, S.HE] at k
    have : c * H = c * (E * F) - c * (F * E) := by rw [← S.comm, mul_sub]
    rw [this]
    linear_combination (norm := noncomm_ring) -k
  have pF : b * H = 2 * a * F := by
    have l : F * (a * H + b * E + c * F) = a * (F * H) + b * (F * E) + c * (F * F) := by
      rw [mul_add, mul_add, ← mul_assoc, ← mul_assoc, ← mul_assoc, ca.F, cb.F, cc.F]
      simp only [mul_assoc]
    have k := P.F
    rw [l, add_mul, add_mul, mul_assoc a, mul_assoc b, mul_assoc c, S.FH, S.FF, S.HF] at k
    have : b * H = b * (E * F) - b * (F * E) := by rw [← S.comm, mul_sub]
    rw [this]
    linear_combination (norm := noncomm_ring) -k
  have hc : c = 0 := kill c (by
    have := congrArg (· * E) pE
    simpa [mul_assoc, S.EE, S.HE] using this.symm) cc
  have hb : b = 0 := kill' b (by
    have := congrArg (· * F) pF
    simpa [mul_assoc, S.FF, S.HF] using this) cb
  refine ⟨kill _ (by rw [pE, hc, zero_mul]) ⟨?_, ?_, ?_⟩, hb, hc⟩
  · rw [two_mul, mul_add, add_mul, ca.E]
  · rw [two_mul, mul_add, add_mul, ca.F]
  · rw [two_mul, mul_add, add_mul, ca.H]

/-- **The constant and the weight are forced.** Give the horizontal part a central weight `w` and
the operator a central constant `s`. If its square commutes with the spin strand, then
`4(s - w²)h = 0`, `4w(s - 1)f = 0` and `4w(s - 1)e = 0`. Where the particle has no torsion and
`w ≠ 0` this says `s = 1` and `w² = 1`. -/
theorem family_forced (S : SpinStrand E F H) {e f h w s : A} (r : Sl2Rel e f h)
    (ce : Apart E F H e) (cf : Apart E F H f) (ch : Apart E F H h)
    (cw : ∀ x, w * x = x * w) (cs : ∀ x, s * x = x * s)
    (P : Apart E F H ((symbol E F H e f h w + s) * (symbol E F H e f h w + s))) :
    4 * (s - w * w) * h = 0 ∧ 4 * w * (s - 1) * f = 0 ∧ 4 * w * (s - 1) * e = 0 := by
  have ap : ∀ {x y : A}, Apart E F H x → Apart E F H y → Apart E F H (x * y) := fun p q =>
    ⟨by rw [← mul_assoc, p.E, mul_assoc, q.E, mul_assoc],
     by rw [← mul_assoc, p.F, mul_assoc, q.F, mul_assoc],
     by rw [← mul_assoc, p.H, mul_assoc, q.H, mul_assoc]⟩
  have ad : ∀ {x y : A}, Apart E F H x → Apart E F H y → Apart E F H (x + y) := fun p q =>
    ⟨by rw [mul_add, add_mul, p.E, q.E], by rw [mul_add, add_mul, p.F, q.F],
     by rw [mul_add, add_mul, p.H, q.H]⟩
  have sb : ∀ {x y : A}, Apart E F H x → Apart E F H y → Apart E F H (x - y) := fun p q =>
    ⟨by rw [mul_sub, sub_mul, p.E, q.E], by rw [mul_sub, sub_mul, p.F, q.F],
     by rw [mul_sub, sub_mul, p.H, q.H]⟩
  have o : Apart E F H (1 : A) := ⟨by simp, by simp, by simp⟩
  have aw : Apart E F H w := ⟨(cw E).symm, (cw F).symm, (cw H).symm⟩
  have as : Apart E F H s := ⟨(cs E).symm, (cs F).symm, (cs H).symm⟩
  have two : Apart E F H (2 : A) := by have := ad o o; rwa [one_add_one_eq_two] at this
  have four : Apart E F H (4 : A) := by
    have := ad two two; rwa [show (2 : A) + 2 = 4 by norm_num] at this
  have wh : h * (w * f) = w * (f * h) - 2 * (w * f) := by
    rw [← mul_assoc, ← cw h, mul_assoc, r.hf]; noncomm_ring
  have we : h * (w * e) = w * (e * h) + 2 * (w * e) := by
    rw [← mul_assoc, ← cw h, mul_assoc, r.he]; noncomm_ring
  have ww : ∀ x y : A, w * x * (w * y) = w * w * (x * y) := fun x y => by
    rw [mul_assoc, ← mul_assoc x, ← cw x]; simp only [mul_assoc]
  have e1 : symbol E F H e f h w = symbol E F H (w * e) (w * f) h 1 := by
    unfold symbol; noncomm_ring
  have half : 2 * (F * E) = 1 - H := by rw [← S.anti, ← S.comm]; noncomm_ring
  have key : (symbol E F H e f h w + s) * (symbol E F H e f h w + s)
      = (h * h + 4 * (w * w) * (f * e) + 2 * (w * w) * h + s * s)
        + (2 * (s - w * w) * h * H + 4 * w * (s - 1) * f * E + 4 * w * (s - 1) * e * F) := by
    have q : (symbol E F H e f h w + s) * (symbol E F H e f h w + s)
        = symbol E F H e f h w * symbol E F H e f h w + 2 * (s * symbol E F H e f h w) + s * s := by
      rw [add_mul, mul_add, mul_add, ← cs (symbol E F H e f h w)]; noncomm_ring
    rw [q, e1, symbol_mul S (ap aw ce) (ap aw cf) ch, ww, ww, r.ef, wh, we]
    have g1 : 4 * (w * w * (f * e)) * (E * F) + 4 * (w * w * (f * e + h)) * (F * E)
        = 4 * (w * w) * (f * e) * (E * F + F * E) + 2 * (w * w) * h * (2 * (F * E)) := by
      noncomm_ring
    have g2 : s * symbol E F H (w * e) (w * f) h 1
        = s * h * H + 2 * (w * s * f) * E + 2 * (w * s * e) * F := by
      rw [cw s]; unfold symbol; noncomm_ring
    rw [g2, add_assoc (h * h), g1, S.anti, half]; noncomm_ring
  rw [key] at P
  have Q := sb P (ad (ad (ad (ap ch ch) (ap (ap four (ap aw aw)) (ap cf ce)))
    (ap (ap two (ap aw aw)) ch)) (ap as as))
  rw [add_sub_cancel_left] at Q
  have cf' := ap (ap (ap four aw) (sb as o)) cf
  have ce' := ap (ap (ap four aw) (sb as o)) ce
  obtain ⟨x, y, z⟩ := spin_part_zero S (ap (ap two (sb as (ap aw aw))) ch) cf' ce' Q
  refine ⟨?_, y, z⟩
  rw [← x]; noncomm_ring

/-- **Twice the Dirac symbol is the Casimir of the pair less the two Casimirs**, the pair being the
particle and the spin strand itself, whose own Casimir is `3`. -/
theorem two_mul_symbol (S : SpinStrand E F H) {e f h : A}
    (ce : Apart E F H e) (cf : Apart E F H f) (ch : Apart E F H h) :
    K E F H = 3 ∧ K (e + E) (f + F) (h + H) - K e f h - K E F H = 2 * symbol E F H e f h 1 := by
  refine ⟨?_, ?_⟩
  · have : K E F H = 2 * (E * F + F * E) + H * H := by unfold K; noncomm_ring
    rw [this, S.anti, S.HH]; norm_num
  · rw [casimir_diag cf.E ce.F ch.H]; unfold symbol; noncomm_ring

/-- **Super time, assembled**: the square, and the constant and weight it forces. -/
theorem super_time_square (S : SpinStrand E F H) {e f h : A} (r : Sl2Rel e f h)
    (ce : Apart E F H e) (cf : Apart E F H f) (ch : Apart E F H h) :
    dirac E F H e f h * dirac E F H e f h = K e f h + 1 ∧
    ∀ w s : A, (∀ x, w * x = x * w) → (∀ x, s * x = x * s) →
      Apart E F H ((symbol E F H e f h w + s) * (symbol E F H e f h w + s)) →
      4 * (s - w * w) * h = 0 ∧ 4 * w * (s - 1) * f = 0 ∧ 4 * w * (s - 1) * e = 0 :=
  ⟨dirac_sq S r ce cf ch, fun _ _ cw cs P => family_forced S r ce cf ch cw cs P⟩

/-- **Meetings, assembled**: Dirac symbols add over particles, their anticommutator is what the pair
adds to the Casimirs, and one symbol is half of that for the particle and the spin strand. -/
theorem super_time_meeting (S : SpinStrand E F H) {e₁ f₁ h₁ e₂ f₂ h₂ : A}
    (ce₁ : Apart E F H e₁) (cf₁ : Apart E F H f₁) (ch₁ : Apart E F H h₁)
    (ce₂ : Apart E F H e₂) (cf₂ : Apart E F H f₂) (ch₂ : Apart E F H h₂)
    (ef : e₂ * f₁ = f₁ * e₂) (eh : e₂ * h₁ = h₁ * e₂)
    (fe : f₂ * e₁ = e₁ * f₂) (fh : f₂ * h₁ = h₁ * f₂)
    (he : h₂ * e₁ = e₁ * h₂) (hf : h₂ * f₁ = f₁ * h₂) (hh : h₂ * h₁ = h₁ * h₂) :
    symbol E F H (e₁ + e₂) (f₁ + f₂) (h₁ + h₂) 1
        = symbol E F H e₁ f₁ h₁ 1 + symbol E F H e₂ f₂ h₂ 1 ∧
    symbol E F H e₁ f₁ h₁ 1 * symbol E F H e₂ f₂ h₂ 1
        + symbol E F H e₂ f₂ h₂ 1 * symbol E F H e₁ f₁ h₁ 1
      = K (e₁ + e₂) (f₁ + f₂) (h₁ + h₂) - K e₁ f₁ h₁ - K e₂ f₂ h₂ ∧
    K (e₁ + E) (f₁ + F) (h₁ + H) - K e₁ f₁ h₁ - K E F H = 2 * symbol E F H e₁ f₁ h₁ 1 :=
  ⟨symbol_add .., meeting_generator S ce₁ cf₁ ch₁ ce₂ cf₂ ch₂ ef eh fe fh he hf hh,
    (two_mul_symbol S ce₁ cf₁ ch₁).2⟩

end Spin

/-! ### The label: twist, and the meeting with one spin strand -/

section Label
variable {R : Type*} [CommRing R]

/-- The twist on the label `a`, with `u² = q`. -/
def twist (u : Rˣ) (a : ℤ) : Rˣ := u ^ (a * (a + 2))

/-- On the label `a` the square of super time is `(a + 1)²`, and the twist is `u` to that power
less one. -/
theorem twist_eq_dirac_sq (u : Rˣ) (a : ℤ) : twist u a = u ^ ((a + 1) ^ 2 - 1) := by
  unfold twist; congr 1; ring

/-- Meeting of the label `a` with one spin strand, on the summand `a + 1`: the full braiding is
`q ^ (D - 1)` with `D = a + 1`. -/
theorem meeting_up (u : Rˣ) (a : ℤ) :
    twist u (a + 1) * (twist u a)⁻¹ * (twist u 1)⁻¹ = (u ^ (2 : ℤ)) ^ ((a + 1) - 1) := by
  unfold twist; rw [← zpow_neg, ← zpow_neg, ← zpow_add, ← zpow_add, ← zpow_mul]; congr 1; ring

/-- The same on the summand `a - 1`, where `D = -(a + 1)`. -/
theorem meeting_down (u : Rˣ) (a : ℤ) :
    twist u (a - 1) * (twist u a)⁻¹ * (twist u 1)⁻¹ = (u ^ (2 : ℤ)) ^ (-(a + 1) - 1) := by
  unfold twist; rw [← zpow_neg, ← zpow_neg, ← zpow_add, ← zpow_add, ← zpow_mul]; congr 1; ring

end Label

end QOU.QuantumGroup.SuperTime
