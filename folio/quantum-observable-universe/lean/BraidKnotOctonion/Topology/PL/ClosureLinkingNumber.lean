/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkingNumberAny
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false

/-!
# The linking number of a closed braid, computed on its geometric closure

`linkNum P Q` (`LinkingNumberAny`) is the signed number of crossings of `Q` with a cone over `P`,
after every point has been moved by an infinitesimal into general position. This file evaluates
it on the geometric closure `GeomBraid.closureLink w` of a braid word, without moving anything.

## The method

* `linkNum_eq_sum`. Fix a cone point `o`. A pair (edge of `Q`, triangle of the cone) contributes
  nothing when the edge does not cross the triangle, since a crossing after the move is a crossing
  before it (`Crosses.of_near`); it contributes the unmoved signed intersection `iota` when the five
  orientations that `iota` reads are nonzero, since the move does not change their signs. So if
  every pair is of one of the two kinds, `linkNum P Q` is the sum of the unmoved `iota` over the
  pairs of the second kind.
* `not_crosses_of_sepZ`. A segment does not cross a triangle when a linear form is smaller on both
  ends of the segment than on the three corners of the triangle.
* `two_mul_pt`. The vertices of the closure are half-integral: twice the vertex is the integral
  point `ptZ w p k`. Orientations of half-integral points have the signs of the orientations of the
  doubled integral points (`eight_mul_det4`), so every sign above is a sign of an integer.
* `linkNum_closureComp_eq`. Hence the linking number of two components of the closure is an
  integer `coneSum` computed from the word, provided the Boolean `coneCheck` holds; both are
  evaluated by the kernel (`decide +kernel`) for a given word, a given cone point and a given list
  of linear forms.

## What is a THEOREM here

* `linkNumL_closure_negHopf` : the closure of `σ₁⁻²` in `B₂` (the negative Hopf link) has linking
  number `-1`.
* `IsSplitLink L` : `L` is Δ-equivalent to a link whose components fall into two nonempty groups on
  the two sides of a horizontal plane (a DEFINITION).
* `not_isSplitLink_of_linkNumL_ne_zero` : a link of two components with nonzero linking number is not
  split.
* `closure_negHopf_not_split` : **the negative Hopf link is not split.**
* `linkNumL_closure_hadronWord`, `closure_hadronWord_not_split` : the same for the closure of
  `σ₁⁻³ σ₂⁻² σ₃⁻³` in `B₄`, two left-handed trefoils on the strands `{1, 2}` and `{3, 4}` joined by
  the clasp `σ₂⁻²`.

No `sorry`, no axiom, no empirical input. No `native_decide`.

## Literature

The cone count is the classical definition of the linking number as the intersection number of one
component with a surface bounded by the other; see D. Rolfsen, *Knots and Links*, Publish or
Perish 1976, §5.D, where it is also observed that a split link has linking number zero.
-/

namespace QOU.MathlibExt.PL

open Polygon Polynomial Infinitesimal
open scoped Infinitesimal

/-! ## 1. The cone count, pair by pair -/

section cone

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The five orientations that `iota p q o a b` reads are nonzero. -/
def ConeGenPos (p q o a b : Fin 3 → 𝕜) : Prop :=
  det4 o a b p ≠ 0 ∧ det4 o a b q ≠ 0 ∧ det4 p q o a ≠ 0 ∧ det4 p q a b ≠ 0 ∧ det4 p q b o ≠ 0

variable (P Q : Polygon 𝕜 (Fin 3 → 𝕜))

/-- **The linking number as a sum over pairs.** If every pair (edge `j` of `Q`, edge `i` of `P`)
either does not cross the cone triangle `o P.v i P.v (i+1)` and gets `f j i = 0`, or has nonzero
orientations and gets its signed intersection, then `linkNum P Q = ∑ f`. -/
theorem linkNum_eq_sum (hA : Apart P Q) (o : Fin 3 → 𝕜) (f : Fin (Q.n + 1) → Fin (P.n + 1) → ℤ)
    (h : ∀ j i,
      (¬ Crosses (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) ∧ f j i = 0) ∨
      (ConeGenPos (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)) ∧
        f j i = iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i)))) :
    linkNum P Q = ∑ j, ∑ i, f j i := by
  rw [← coneCount_eq_linkNum hA o (stdTags_injective _ _)]
  unfold coneCount lkCone
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  rcases h j i with ⟨hc, hf⟩ | ⟨⟨h1, h2, h3, h4, h5⟩, hf⟩
  · rw [hf]
    apply iota_eq_zero
    intro hx
    apply hc
    have := hx.of_near
    simp only [Polygon.nearby, st_near] at this ⊢
    exact this
  · rw [hf]
    have key : ∀ (a b c d : Fin 3 → 𝕜) (k l m n : ℕ), det4 a b c d ≠ 0 →
        posB (det4 (near a k) (near b l) (near c m) (near d n)) = posB (det4 a b c d) := by
      intro a b c d k l m n h
      have e : (det4 (near a k) (near b l) (near c m) (near d n)).coeff 0 = det4 a b c d := by
        simp only [coeff_det4, st_near]
      rw [posB_eq (by rwa [e]), e]
    show iota (near (Q.v j) _) (near (Q.v (Q.next j)) _) (near o _) (near (P.v i) _)
      (near (P.v (P.next i)) _) = _
    unfold iota
    rw [key _ _ _ _ _ _ _ _ h1, key _ _ _ _ _ _ _ _ h2, key _ _ _ _ _ _ _ _ h3,
      key _ _ _ _ _ _ _ _ h4, key _ _ _ _ _ _ _ _ h5]

end cone

/-! ## 2. Half-integral points -/

section halfInt

/-- The integral linear form `φ` at the integral point `x`. -/
def zdot (φ x : Fin 3 → ℤ) : ℤ := φ 0 * x 0 + φ 1 * x 1 + φ 2 * x 2

/-- `φ` is smaller at both ends of the segment `pq` than at the three corners `a, b, c`. -/
def sepZ (φ p q a b c : Fin 3 → ℤ) : Bool :=
  decide (max (zdot φ p) (zdot φ q) < min (zdot φ a) (min (zdot φ b) (zdot φ c)))

/-- `x` is half of the integral point `X`. -/
def HalfOf (x : Fin 3 → ℝ) (X : Fin 3 → ℤ) : Prop := ∀ i, 2 * x i = X i

lemma zdot_half {x : Fin 3 → ℝ} {X : Fin 3 → ℤ} (hx : HalfOf x X) (φ : Fin 3 → ℤ) :
    ((zdot φ X : ℤ) : ℝ) = 2 * ((φ 0 : ℝ) * x 0 + φ 1 * x 1 + φ 2 * x 2) := by
  simp only [zdot, Int.cast_add, Int.cast_mul, ← hx 0, ← hx 1, ← hx 2]
  ring

/-- **A separating linear form rules out a crossing.** -/
theorem not_crosses_of_sepZ {p q a b c : Fin 3 → ℝ} {P Q A B C : Fin 3 → ℤ} (hp : HalfOf p P)
    (hq : HalfOf q Q) (ha : HalfOf a A) (hb : HalfOf b B) (hc : HalfOf c C) (φ : Fin 3 → ℤ)
    (h : sepZ φ P Q A B C = true) : ¬ Crosses p q a b c := by
  rintro ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩
  have key : ∀ i, s * p i + t * q i = u * a i + v * b i + w * c i := fun i => by
    simpa using congrFun e i
  have h' := of_decide_eq_true h
  have hPm : zdot φ P + 1 ≤ min (zdot φ A) (min (zdot φ B) (zdot φ C)) :=
    Int.add_one_le_iff.2 (lt_of_le_of_lt (le_max_left _ _) h')
  have hQm : zdot φ Q + 1 ≤ min (zdot φ A) (min (zdot φ B) (zdot φ C)) :=
    Int.add_one_le_iff.2 (lt_of_le_of_lt (le_max_right _ _) h')
  have hmA : min (zdot φ A) (min (zdot φ B) (zdot φ C)) ≤ zdot φ A := min_le_left _ _
  have hmB : min (zdot φ A) (min (zdot φ B) (zdot φ C)) ≤ zdot φ B :=
    (min_le_right _ _).trans (min_le_left _ _)
  have hmC : min (zdot φ A) (min (zdot φ B) (zdot φ C)) ≤ zdot φ C :=
    (min_le_right _ _).trans (min_le_right _ _)
  generalize min (zdot φ A) (min (zdot φ B) (zdot φ C)) = m at hPm hQm hmA hmB hmC
  have rP : ((zdot φ P : ℤ) : ℝ) + 1 ≤ m := by exact_mod_cast hPm
  have rQ : ((zdot φ Q : ℤ) : ℝ) + 1 ≤ m := by exact_mod_cast hQm
  have rA : (m : ℝ) ≤ zdot φ A := by exact_mod_cast hmA
  have rB : (m : ℝ) ≤ zdot φ B := by exact_mod_cast hmB
  have rC : (m : ℝ) ≤ zdot φ C := by exact_mod_cast hmC
  rw [zdot_half hp] at rP
  rw [zdot_half hq] at rQ
  rw [zdot_half ha] at rA
  rw [zdot_half hb] at rB
  rw [zdot_half hc] at rC
  have lin : s * (2 * ((φ 0 : ℝ) * p 0 + φ 1 * p 1 + φ 2 * p 2)) +
      t * (2 * ((φ 0 : ℝ) * q 0 + φ 1 * q 1 + φ 2 * q 2)) =
      u * (2 * ((φ 0 : ℝ) * a 0 + φ 1 * a 1 + φ 2 * a 2)) +
      v * (2 * ((φ 0 : ℝ) * b 0 + φ 1 * b 1 + φ 2 * b 2)) +
      w * (2 * ((φ 0 : ℝ) * c 0 + φ 1 * c 1 + φ 2 * c 2)) := by
    linear_combination (2 * (φ 0 : ℝ)) * key 0 + (2 * (φ 1 : ℝ)) * key 1 + (2 * (φ 2 : ℝ)) * key 2
  have hm := congrArg (fun z => z * (m : ℝ)) h1
  (try simp only at hm)
  nlinarith [mul_le_mul_of_nonneg_left rP hs, mul_le_mul_of_nonneg_left rQ ht,
    mul_le_mul_of_nonneg_left rA hu, mul_le_mul_of_nonneg_left rB hv,
    mul_le_mul_of_nonneg_left rC hw]

/-- Orientations scale by `8` when the points are doubled. -/
theorem eight_mul_det4 {a b c d : Fin 3 → ℝ} {A B C D : Fin 3 → ℤ} (ha : HalfOf a A)
    (hb : HalfOf b B) (hc : HalfOf c C) (hd : HalfOf d D) :
    8 * det4 a b c d = ((det4 A B C D : ℤ) : ℝ) := by
  simp only [det4, Int.cast_add, Int.cast_sub, Int.cast_mul, ← ha 0, ← ha 1, ← ha 2, ← hb 0,
    ← hb 1, ← hb 2, ← hc 0, ← hc 1, ← hc 2, ← hd 0, ← hd 1, ← hd 2]
  ring

lemma posB_of_eight {x : ℝ} {y : ℤ} (h : 8 * x = y) : posB x = posB y := by
  unfold posB
  refine decide_eq_decide.2 ?_
  constructor
  · intro hx
    have : (0 : ℝ) < y := by rw [← h]; positivity
    exact_mod_cast this
  · intro hy
    have : (0 : ℝ) < y := by exact_mod_cast hy
    linarith

lemma posB_det4_half {a b c d : Fin 3 → ℝ} {A B C D : Fin 3 → ℤ} (ha : HalfOf a A)
    (hb : HalfOf b B) (hc : HalfOf c C) (hd : HalfOf d D) :
    posB (det4 a b c d) = posB (det4 A B C D) :=
  posB_of_eight (eight_mul_det4 ha hb hc hd)

lemma det4_ne_zero_half {a b c d : Fin 3 → ℝ} {A B C D : Fin 3 → ℤ} (ha : HalfOf a A)
    (hb : HalfOf b B) (hc : HalfOf c C) (hd : HalfOf d D) (h : det4 A B C D ≠ 0) :
    det4 a b c d ≠ 0 := by
  intro h0
  have := eight_mul_det4 ha hb hc hd
  rw [h0, mul_zero] at this
  exact h (by exact_mod_cast this.symm)

/-- The signed intersection of half-integral points is that of the doubled integral points. -/
theorem iota_half {p q a b c : Fin 3 → ℝ} {P Q A B C : Fin 3 → ℤ} (hp : HalfOf p P)
    (hq : HalfOf q Q) (ha : HalfOf a A) (hb : HalfOf b B) (hc : HalfOf c C) :
    iota p q a b c = iota P Q A B C := by
  unfold iota
  rw [posB_det4_half ha hb hc hp, posB_det4_half ha hb hc hq, posB_det4_half hp hq ha hb,
    posB_det4_half hp hq hb hc, posB_det4_half hp hq hc ha]

theorem coneGen_half {p q a b c : Fin 3 → ℝ} {P Q A B C : Fin 3 → ℤ} (hp : HalfOf p P)
    (hq : HalfOf q Q) (ha : HalfOf a A) (hb : HalfOf b B) (hc : HalfOf c C)
    (h : ConeGenPos P Q A B C) : ConeGenPos p q a b c := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  exact ⟨det4_ne_zero_half ha hb hc hp h1, det4_ne_zero_half ha hb hc hq h2,
    det4_ne_zero_half hp hq ha hb h3, det4_ne_zero_half hp hq hb hc h4,
    det4_ne_zero_half hp hq hc ha h5⟩

instance (P Q A B C : Fin 3 → ℤ) : Decidable (ConeGenPos P Q A B C) := by
  unfold ConeGenPos; infer_instance

/-- One pair is decided: separated by one of the forms `Φ`, or in general position. -/
def pairOK (Φ : List (Fin 3 → ℤ)) (p q o a b : Fin 3 → ℤ) : Bool :=
  Φ.any (fun φ => sepZ φ p q o a b) || decide (ConeGenPos p q o a b)

/-- The contribution of one pair: `0` when separated, the signed intersection otherwise. -/
noncomputable def pairVal (Φ : List (Fin 3 → ℤ)) (p q o a b : Fin 3 → ℤ) : ℤ :=
  if Φ.any (fun φ => sepZ φ p q o a b) = true then 0 else iota p q o a b

/-- The next vertex index of a polygon with vertices `0, …, N`. -/
def nextIdx (N i : ℕ) : ℕ := if i = N then 0 else i + 1

/-- Every pair of an edge of `W` (vertices `0, …, M`) and an edge of `V` (vertices `0, …, N`) is
decided. -/
def coneCheck (Φ : List (Fin 3 → ℤ)) (V W : ℕ → Fin 3 → ℤ) (N M : ℕ) (o : Fin 3 → ℤ) : Bool :=
  (List.range (M + 1)).all fun j => (List.range (N + 1)).all fun i =>
    pairOK Φ (W j) (W (nextIdx M j)) o (V i) (V (nextIdx N i))

/-- The sum of the contributions. -/
noncomputable def coneSum (Φ : List (Fin 3 → ℤ)) (V W : ℕ → Fin 3 → ℤ) (N M : ℕ)
    (o : Fin 3 → ℤ) : ℤ :=
  ((List.range (M + 1)).map fun j => ((List.range (N + 1)).map fun i =>
    pairVal Φ (W j) (W (nextIdx M j)) o (V i) (V (nextIdx N i))).sum).sum

lemma sum_fin_eq_list (N : ℕ) (g : ℕ → ℤ) :
    ∑ i : Fin (N + 1), g i.val = ((List.range (N + 1)).map g).sum := by
  rw [Fin.sum_univ_eq_sum_range g (N + 1)]
  generalize N + 1 = K
  induction K with
  | zero => rfl
  | succ K ih => rw [Finset.sum_range_succ, ih, List.range_succ, List.map_append, List.sum_append]; simp

/-- **The linking number of two polygons with half-integral vertices**, from the Boolean check. -/
theorem linkNum_eq_coneSum (P Q : Polygon ℝ (Fin 3 → ℝ)) (V W : ℕ → Fin 3 → ℤ) (N M : ℕ)
    (hN : P.n = N) (hM : Q.n = M) (hV : ∀ i : Fin (P.n + 1), HalfOf (P.v i) (V i.val))
    (hW : ∀ j : Fin (Q.n + 1), HalfOf (Q.v j) (W j.val)) (hA : Apart P Q)
    (o : Fin 3 → ℝ) (O : Fin 3 → ℤ) (ho : HalfOf o O) (Φ : List (Fin 3 → ℤ))
    (hc : coneCheck Φ V W N M O = true) :
    linkNum P Q = coneSum Φ V W N M O := by
  have nextP : ∀ i : Fin (P.n + 1), (P.next i).val = nextIdx N i.val := fun i => by
    rw [next_val, nextIdx, ← hN]
  have nextQ : ∀ j : Fin (Q.n + 1), (Q.next j).val = nextIdx M j.val := fun j => by
    rw [next_val, nextIdx, ← hM]
  rw [linkNum_eq_sum P Q hA o (fun j i => pairVal Φ (W j.val) (W (nextIdx M j.val)) O (V i.val)
    (V (nextIdx N i.val)))]
  · simp only [coneSum]
    rw [← sum_fin_eq_list]
    · subst hN hM
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← sum_fin_eq_list]
  · intro j i
    have hj : j.val ∈ List.range (M + 1) := List.mem_range.2 (hM ▸ j.isLt)
    have hi : i.val ∈ List.range (N + 1) := List.mem_range.2 (hN ▸ i.isLt)
    have hok := List.all_eq_true.1 (List.all_eq_true.1 hc _ hj) _ hi
    have h1 := hW j
    have h2 : HalfOf (Q.v (Q.next j)) (W (nextIdx M j.val)) := by rw [← nextQ]; exact hW _
    have h3 := hV i
    have h4 : HalfOf (P.v (P.next i)) (V (nextIdx N i.val)) := by rw [← nextP]; exact hV _
    unfold pairOK at hok
    by_cases hs : (Φ.any fun φ => sepZ φ (W j.val) (W (nextIdx M j.val)) O (V i.val)
        (V (nextIdx N i.val))) = true
    · left
      obtain ⟨φ, -, hφ⟩ := List.any_eq_true.1 hs
      exact ⟨not_crosses_of_sepZ h1 h2 ho h3 h4 φ hφ, by simp only [pairVal, hs, if_true]⟩
    · right
      rw [Bool.not_eq_true] at hs
      rw [hs, Bool.false_or, decide_eq_true_eq] at hok
      refine ⟨coneGen_half h1 h2 ho h3 h4 hok, ?_⟩
      simp only [pairVal, hs]
      exact (iota_half h1 h2 ho h3 h4).symm

end halfInt

/-! ## 3. Split links -/

section split

/-- **A link split by a horizontal plane**: its components fall into two nonempty groups, one on
or below the plane `x₂ = c`, the other strictly above it. -/
def IsPlaneSplitLink (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ S : Finset (Fin L.k), S.Nonempty ∧ Sᶜ.Nonempty ∧ ∃ c : ℝ,
    (∀ i ∈ S, ∀ a, (L.comp i).v a 2 ≤ c) ∧ (∀ i ∉ S, ∀ a, c < (L.comp i).v a 2)

/-- **A split link**: a link Δ-equivalent to one split by a horizontal plane. In the classical
language, a 2-sphere in the complement separates the components into two nonempty groups: a
PL 2-sphere in `ℝ³` bounds a ball (Alexander), and an isotopy shrinks that ball into a
half-space. The direction from the sphere to the plane is proved in `Schoenflies/SplitSphere.lean`
(`Triangles.TriSphere.isSplitLink`); the other direction is cited, not proved. This definition is the one
the theorems below are about. -/
def IsSplitLink (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ L', DeltaEquiv L L' ∧ IsPlaneSplitLink L'

/-- **A link of two components with nonzero linking number is not split.** -/
theorem not_isSplitLink_of_linkNumL_ne_zero {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hk : L.k = 2)
    (h : linkNumL L ≠ 0) : ¬ IsSplitLink L := by
  rintro ⟨L', hL, S, ⟨i, hi⟩, ⟨j, hj⟩, c, hS, hSc⟩
  have hu : ∀ x : ℝ, 0 < x → IsUnit x := fun x hx => Ne.isUnit hx.ne'
  have hj' : j ∉ S := Finset.mem_compl.1 hj
  have hij : i ≠ j := fun e => hj' (e ▸ hi)
  have hk' : L'.k = 2 := hL.card_eq.symm.trans hk
  apply h
  rw [linkNumL_deltaEquiv hu hL, linkNumL_eq hu L' hk' hij,
    linkNum_eq_zero c (hS i hi) (hSc j hj')]

end split

/-! ## 4. The vertices of a closed braid are half-integral -/

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- The level `q + 1` of a position, as an integer. -/
def lvlZ (q : Fin n) : ℤ := q.val + 1

/-- `zeta` as an integer. -/
def zetaZ (s : ℕ) (q : Fin n) : ℤ :=
  if h : s < w.length then
    if q = loIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then 1 else -1)
    else if q = hiIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then -1 else 1)
    else 0
  else 0

/-- Twice the start of side `j` of the closing arc at level `a`, for a strip of length `m`. -/
def rectZ (m a : ℤ) : ℕ → Fin 3 → ℤ
  | 0 => ![2 * m, -2 * a, 0]
  | 1 => ![2 * (m + a), -2 * a, 0]
  | 2 => ![2 * (m + a), 2 * a, 0]
  | 3 => ![-2 * a, 2 * a, 0]
  | _ => ![-2 * a, -2 * a, 0]

/-- Twice the vertex `pt w p k 0`, an integral point. -/
def ptZ (p : Fin n) (k : ℕ) : Fin 3 → ℤ :=
  if k < 2 * w.length then
    if k % 2 = 0 then ![(k : ℤ), -2 * lvlZ (prefixPerm w (k / 2) p), 0]
    else ![(k : ℤ), -lvlZ (prefixPerm w (k / 2) p) -
        lvlZ (if h : k / 2 < w.length then crossingSwap (w.get ⟨k / 2, h⟩) (prefixPerm w (k / 2) p)
          else prefixPerm w (k / 2) p), 2 * zetaZ w (k / 2) (prefixPerm w (k / 2) p)]
  else rectZ w.length (lvlZ (endPerm w p)) (k - 2 * w.length)

lemma zeta_eq_zetaZ (s : ℕ) (q : Fin n) : zeta w s q = (zetaZ w s q : ℝ) := by
  unfold zeta zetaZ
  split_ifs <;> norm_num

lemma lvl_eq_lvlZ (q : Fin n) : lvl q = (lvlZ q : ℝ) := by
  simp [lvl, lvlZ]

/-- **The vertices of the closure are half-integral.** -/
theorem halfOf_pt (p : Fin n) (k : ℕ) : HalfOf (pt w p k 0) (ptZ w p k) := by
  intro i
  unfold pt ptZ
  by_cases hk : k < 2 * w.length
  · rw [if_pos hk, if_pos hk]
    by_cases hb : k % 2 = 0
    · rw [if_pos hb]
      fin_cases i <;> simp [stripYZ, hb, lvl_eq_lvlZ, zeta_eq_zetaZ] <;> ring
    · rw [if_neg hb]
      fin_cases i <;> simp [stripYZ, hb, lvl_eq_lvlZ, zeta_eq_zetaZ] <;> ring
  · rw [if_neg hk, if_neg hk]
    generalize k - 2 * w.length = j
    match j with
    | 0 => fin_cases i <;> simp [closureRect, rectZ, lvl_eq_lvlZ]
    | 1 => fin_cases i <;> simp [closureRect, rectZ, lvl_eq_lvlZ]
    | 2 => fin_cases i <;> simp [closureRect, rectZ, lvl_eq_lvlZ]
    | 3 => fin_cases i <;> simp [closureRect, rectZ, lvl_eq_lvlZ]
    | j + 4 => fin_cases i <;> simp [closureRect, rectZ, lvl_eq_lvlZ]

/-- Twice the vertex `i` of the component through `r`. -/
def compVertsZ (r : Fin n) (i : ℕ) : Fin 3 → ℤ :=
  ptZ w ((endPerm w)^[i / passLen w] r) (i % passLen w)

theorem halfOf_closureComp (r : Fin n) (i : Fin ((closureComp w r).n + 1)) :
    HalfOf ((closureComp w r).v i) (compVertsZ w r i.val) := by
  show HalfOf (compVerts w r i.val) _
  unfold compVerts compVertsZ
  rw [← Equiv.Perm.iterate_eq_pow]
  exact halfOf_pt w _ _

lemma closureComp_apart (a b : Fin (closureLink w).k) (hab : a ≠ b) :
    Apart ((closureLink w).comp a) ((closureLink w).comp b) :=
  apart_of_disjoint (fun _ hx => Ne.isUnit hx.ne') ((closureLink w).disjoint hab)

/-- **The linking number of two components of a closed braid**, from the Boolean check. -/
theorem linkNum_closureComp_eq (r r' : Fin n) (N M : ℕ) (hN : (closureComp w r).n = N)
    (hM : (closureComp w r').n = M) (hA : Apart (closureComp w r) (closureComp w r'))
    (o : Fin 3 → ℝ) (O : Fin 3 → ℤ) (ho : HalfOf o O) (Φ : List (Fin 3 → ℤ))
    (hc : coneCheck Φ (compVertsZ w r) (compVertsZ w r') N M O = true) :
    linkNum (closureComp w r) (closureComp w r') =
      coneSum Φ (compVertsZ w r) (compVertsZ w r') N M O :=
  linkNum_eq_coneSum _ _ _ _ N M hN hM (halfOf_closureComp w r) (halfOf_closureComp w r') hA o O
    ho Φ hc

lemma closureComp_n (r : Fin n) (d : ℕ) (hd : period w r = d) :
    (closureComp w r).n = d * passLen w - 1 := by
  rw [← hd]; rfl

/-- **The linking number of a closure with two components**, when the representatives of the
components are `r` and `r'`. -/
theorem linkNumL_closureLink_eq (r r' : Fin n) (hk : (closureLink w).k = 2)
    (hr : ∀ a, repOf w a = r ∨ repOf w a = r') :
    Apart (closureComp w r) (closureComp w r') ∧
      linkNumL (closureLink w) = linkNum (closureComp w r) (closureComp w r') := by
  have hinj : ∀ a b, repOf w a = repOf w b → a = b := fun a b h =>
    ((reps w).orderEmbOfFin rfl).injective h
  set a0 : Fin (closureLink w).k := ⟨0, by omega⟩
  set a1 : Fin (closureLink w).k := ⟨1, by omega⟩
  have h01 : a0 ≠ a1 := fun h => by simpa [a0, a1] using congrArg Fin.val h
  have hA := closureComp_apart w a0 a1 h01
  erw [closureLink_comp, closureLink_comp] at hA
  have hL : linkNumL (closureLink w) = linkNum (closureComp w (repOf w a0))
      (closureComp w (repOf w a1)) := by
    rw [linkNumL, dif_pos hk]; rfl
  rcases hr a0 with h0 | h0 <;> rcases hr a1 with h1 | h1
  · exact absurd (hinj _ _ (h0.trans h1.symm)) h01
  · rw [h0, h1] at hA hL; exact ⟨hA, hL⟩
  · rw [h0, h1] at hA hL; exact ⟨hA.symm, hL.trans (linkNum_symm hA).symm⟩
  · exact absurd (hinj _ _ (h0.trans h1.symm)) h01

/-! ## 5. The negative Hopf link -/

/-- `σ₁⁻²` in `B₂`, the negative Hopf link (generator index zero-based). -/
def negHopfWord : BraidWord 2 := [⟨0, false⟩, ⟨0, false⟩]

lemma endPerm_negHopfWord : endPerm negHopfWord = 1 := by decide

lemma reps_negHopfWord : reps negHopfWord = Finset.univ := by
  ext r
  simp [reps, endPerm_negHopfWord, Equiv.Perm.sameCycle_one]

lemma closureComp_negHopfWord_n (r : Fin 2) : (closureComp negHopfWord r).n = 8 := by
  have hp : period negHopfWord r = 1 := by
    rw [period, endPerm_negHopfWord, Equiv.Perm.coe_one, Function.minimalPeriod_id]
  show period negHopfWord r * passLen negHopfWord - 1 = 8
  rw [hp]; rfl

/-- The cone point `(-3, -3, -11)`, doubled. -/
def coneO : Fin 3 → ℤ := ![-6, -6, -22]

/-- The cone point `(-3, -3, -11)`. -/
def coneOR : Fin 3 → ℝ := ![-3, -3, -11]

lemma halfOf_coneO : HalfOf coneOR coneO := by
  intro i; fin_cases i <;> simp [coneOR, coneO] <;> norm_num

/-- Linear forms that separate every pair but one, for the negative Hopf link. -/
def negHopfForms : List (Fin 3 → ℤ) :=
  [![1, 2, -1], ![-2, -1, -1], ![1, -2, -1], ![1, 0, -2], ![-2, -2, 1], ![-2, 0, -2],
    ![-1, 2, -1], ![0, -2, -2]]

/-- **The closure of `σ₁⁻²` has linking number `-1`.** -/
theorem linkNumL_closure_negHopf : linkNumL (closureLink negHopfWord) = -1 := by
  have hk : (closureLink negHopfWord).k = 2 := by
    simp [reps_negHopfWord]
  have hr : ∀ a, repOf negHopfWord a = 0 ∨ repOf negHopfWord a = 1 := fun a => by
    generalize repOf negHopfWord a = x; fin_cases x <;> simp
  obtain ⟨hA, hL⟩ := linkNumL_closureLink_eq negHopfWord 0 1 hk hr
  rw [hL, linkNum_closureComp_eq negHopfWord 0 1 8 8 (closureComp_negHopfWord_n 0)
    (closureComp_negHopfWord_n 1) hA coneOR coneO halfOf_coneO negHopfForms (by decide +kernel)]
  decide +kernel

/-- **The negative Hopf link is not split.** -/
theorem closure_negHopf_not_split : ¬ IsSplitLink (closureLink negHopfWord) :=
  not_isSplitLink_of_linkNumL_ne_zero (by simp [reps_negHopfWord])
    (by rw [linkNumL_closure_negHopf]; decide)

/-! ## 6. Two left-handed trefoils joined by a clasp -/

/-- `σ₁⁻³ σ₂⁻² σ₃⁻³` in `B₄` (generator indices zero-based): the strands `{1, 2}` close to one
component and `{3, 4}` to the other, each through `σ⁻³`, and the two components meet only in the
clasp `σ₂⁻²`. -/
def hadronWord : BraidWord 4 :=
  [⟨0, false⟩, ⟨0, false⟩, ⟨0, false⟩, ⟨1, false⟩, ⟨1, false⟩, ⟨2, false⟩, ⟨2, false⟩,
    ⟨2, false⟩]

lemma endPerm_hadronWord : endPerm hadronWord = Equiv.swap 0 1 * Equiv.swap 2 3 := by decide

lemma period_hadronWord (r : Fin 4) : period hadronWord r = 2 := by
  have hper : Function.IsPeriodicPt (endPerm hadronWord) 2 r := by
    rw [endPerm_hadronWord]; revert r; decide
  have hfix : ¬ Function.IsFixedPt (endPerm hadronWord) r := by
    rw [endPerm_hadronWord]; revert r; decide
  exact Function.minimalPeriod_eq_prime hper hfix

lemma closureComp_hadronWord_n (r : Fin 4) : (closureComp hadronWord r).n = 41 := by
  show period hadronWord r * passLen hadronWord - 1 = 41
  rw [period_hadronWord]; rfl

lemma reps_hadronWord : reps hadronWord = {0, 2} := by
  have up : ∀ i : ℕ, 2 ≤ ((endPerm hadronWord) ^ i) 2 := by
    intro i
    induction i with
    | zero => decide
    | succ i ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      generalize ((endPerm hadronWord) ^ i) 2 = x at ih
      rw [endPerm_hadronWord]; revert x; decide
  ext r
  simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
    Finset.mem_singleton]
  constructor
  · intro h
    by_contra hr
    have hr' : r = 1 ∨ r = 3 := by fin_cases r <;> simp_all
    have hs := h _ (Equiv.Perm.sameCycle_apply_right.2 (Equiv.Perm.SameCycle.refl _ r))
    rw [endPerm_hadronWord] at hs
    rcases hr' with rfl | rfl <;> revert hs <;> decide
  · rintro (rfl | rfl) s hs
    · exact Fin.zero_le _
    · obtain ⟨i, hi⟩ := hs.exists_nat_pow_eq
      rw [← hi]; exact up i

/-- The cone point is `(-3, -3, -11)` again; these forms separate every pair but one. -/
def hadronForms : List (Fin 3 → ℤ) :=
  [![0, 2, -1], ![-2, 0, 0], ![1, -2, -1], ![1, 0, -1], ![0, -2, -2], ![1, 2, -1], ![-2, -2, 1],
    ![-2, 1, -1], ![-2, 1, 1]]

lemma closureLink_hadronWord_k : (closureLink hadronWord).k = 2 := by
  simp [reps_hadronWord]

/-- **The closure of `σ₁⁻³ σ₂⁻² σ₃⁻³` has linking number `-1`.** -/
theorem linkNumL_closure_hadronWord : linkNumL (closureLink hadronWord) = -1 := by
  have hr : ∀ a, repOf hadronWord a = 0 ∨ repOf hadronWord a = 2 := fun a => by
    have := repOf_mem hadronWord a
    rw [reps_hadronWord] at this
    simpa using this
  obtain ⟨hA, hL⟩ := linkNumL_closureLink_eq hadronWord 0 2 closureLink_hadronWord_k hr
  rw [hL, linkNum_closureComp_eq hadronWord 0 2 41 41 (closureComp_hadronWord_n 0)
    (closureComp_hadronWord_n 2) hA coneOR coneO halfOf_coneO hadronForms (by decide +kernel)]
  decide +kernel

/-- **The closure of `σ₁⁻³ σ₂⁻² σ₃⁻³` is not split.** -/
theorem closure_hadronWord_not_split : ¬ IsSplitLink (closureLink hadronWord) :=
  not_isSplitLink_of_linkNumL_ne_zero closureLink_hadronWord_k
    (by rw [linkNumL_closure_hadronWord]; decide)

end GeomBraid

end QOU.MathlibExt.PL
