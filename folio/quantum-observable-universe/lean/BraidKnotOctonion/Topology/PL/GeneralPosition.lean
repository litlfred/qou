/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# General position is dense, and crossing signs are locally constant — over `[CommRing R]` & ordered fields

Constructive / algebraic stratification (`qou-ifwe`, `qou-dk7p`) of `GeneralPosition` with
**`0` `ℝ` imports, `0` `AnalyticAt`, `0` `Continuous`, and `0` `TopologicalSpace`**:

1. **Orientation polynomials over `[CommRing R]`:**
   `det4R`, `pluckerR`, `cXR`, `det4PolyR`, `eval_det4PolyR`, `Distinct4`,
   `det4PolyR_ne_zero` (`[Nontrivial R]`), and `GeneralPosition` (`GeneralPosition.comp`).
2. **Polynomial Zariski density in open `ℓ^∞` boxes over any strict ordered field `K`:**
   `exists_eval_ne_zero_near_field`, `exists_forall_eval_ne_zero_near_field`, and
   `exists_generalPosition_near_field` — proved purely algebraically by evaluating along affine rays
   and bounding roots of univariate polynomials (`Polynomial.card_roots'`), replacing the analytic
   identity theorem (`AnalyticAt`).
3. **Explicit `ε–δ` local constancy of `posBK` and `iotaK` over any strict ordered field `K`:**
   `exists_eval_close_field`, `posBK_const_near`, and `iotaK_locally_const_field`.

(The `ℝ` topological/metric specialisations `dense_generalPosition`, `isOpen_generalPosition`,
`iota_eventually_eq_of_continuousAt`, etc. live in
`QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`.)
-/

namespace QOU.MathlibExt.PL

open Finset MvPolynomial

/-! ### 1. Orientations and `GeneralPosition` over `[CommRing R]` -/

section CommRingOrientations

/-- The orientation of four points in `R³`: determinant of `b − a, c − a, d − a`. -/
def det4R {R : Type*} [CommRing R] (a b c d : Fin 3 → R) : R :=
  (b 0 - a 0) * ((c 1 - a 1) * (d 2 - a 2) - (c 2 - a 2) * (d 1 - a 1)) -
  (b 1 - a 1) * ((c 0 - a 0) * (d 2 - a 2) - (c 2 - a 2) * (d 0 - a 0)) +
  (b 2 - a 2) * ((c 0 - a 0) * (d 1 - a 1) - (c 1 - a 1) * (d 0 - a 0))

/-- Three-term Grassmann–Plücker relation over any `[CommRing R]`. -/
theorem pluckerR {R : Type*} [CommRing R] (a b c d e f : Fin 3 → R) :
    det4R a b c d * det4R a b e f - det4R a b c e * det4R a b d f +
      det4R a b c f * det4R a b d e = 0 := by
  simp only [det4R]; ring

/-- Coordinate `c` of point `a` as a multivariate polynomial over `R`. -/
noncomputable abbrev cXR {R ι : Type*} [CommRing R] (a : ι) (c : Fin 3) :
    MvPolynomial (ι × Fin 3) R := X (a, c)

/-- `det4R` of points `i, j, k, l` as a multivariate polynomial over `R`. -/
noncomputable def det4PolyR {R ι : Type*} [CommRing R] (i j k l : ι) :
    MvPolynomial (ι × Fin 3) R :=
  (cXR j 0 - cXR i 0) * ((cXR k 1 - cXR i 1) * (cXR l 2 - cXR i 2) -
    (cXR k 2 - cXR i 2) * (cXR l 1 - cXR i 1)) -
  (cXR j 1 - cXR i 1) * ((cXR k 0 - cXR i 0) * (cXR l 2 - cXR i 2) -
    (cXR k 2 - cXR i 2) * (cXR l 0 - cXR i 0)) +
  (cXR j 2 - cXR i 2) * ((cXR k 0 - cXR i 0) * (cXR l 1 - cXR i 1) -
    (cXR k 1 - cXR i 1) * (cXR l 0 - cXR i 0))

/-- Flattened coordinates of a configuration in `R³`. -/
def coordsR {R ι : Type*} (x : ι → Fin 3 → R) : ι × Fin 3 → R := fun p => x p.1 p.2

theorem eval_det4PolyR {R ι : Type*} [CommRing R] (x : ι → Fin 3 → R) (i j k l : ι) :
    eval (coordsR x) (det4PolyR (R := R) i j k l) = det4R (x i) (x j) (x k) (x l) := by
  simp [det4PolyR, det4R, coordsR, cXR]

/-- Four indices are pairwise distinct. -/
def Distinct4 {ι : Type*} (i j k l : ι) : Prop :=
  i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l

instance {ι : Type*} [DecidableEq ι] (i j k l : ι) : Decidable (Distinct4 i j k l) := by
  unfold Distinct4; infer_instance

/-- `det4PolyR i j k l ≠ 0` over any nontrivial commutative ring when `i, j, k, l` are distinct. -/
theorem det4PolyR_ne_zero {R ι : Type*} [CommRing R] [Nontrivial R] [DecidableEq ι]
    {i j k l : ι} (h : Distinct4 i j k l) :
    det4PolyR (R := R) i j k l ≠ 0 := by
  obtain ⟨hij, hik, hil, hjk, hjl, hkl⟩ := h
  intro h0
  let x : ι → Fin 3 → R := fun a =>
    if a = j then ![1, 0, 0] else if a = k then ![0, 1, 0] else if a = l then ![0, 0, 1] else 0
  have hxi : x i = 0 := by simp [x, hij, hik, hil]
  have hxj : x j = ![1, 0, 0] := by simp [x]
  have hxk : x k = ![0, 1, 0] := by simp [x, hjk.symm]
  have hxl : x l = ![0, 0, 1] := by simp [x, hjl.symm, hkl.symm]
  have h1 := eval_det4PolyR x i j k l
  rw [h0, map_zero, hxi, hxj, hxk, hxl] at h1
  simp [det4R] at h1

/-- Finite set of all quadruples of pairwise distinct indices. -/
noncomputable def distinctQuads {ι : Type*} [Fintype ι] [DecidableEq ι] :
    Finset (ι × ι × ι × ι) :=
  Finset.univ.filter fun t => Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2

theorem mem_distinctQuads {ι : Type*} [Fintype ι] [DecidableEq ι] {t : ι × ι × ι × ι} :
    t ∈ (distinctQuads : Finset (ι × ι × ι × ι)) ↔ Distinct4 t.1 t.2.1 t.2.2.1 t.2.2.2 := by
  simp [distinctQuads]

/-- A configuration in `R³` is in **general position** when every four distinct points have
non-vanishing orientation `det4R`. (Agrees definitionally with `SignedIntersection.det4` at `R = ℝ`.) -/
def GeneralPosition {R ι : Type*} [CommRing R] (x : ι → Fin 3 → R) : Prop :=
  ∀ i j k l, Distinct4 i j k l → det4R (x i) (x j) (x k) (x l) ≠ 0

lemma GeneralPosition.comp {R ι κ : Type*} [CommRing R] {x : ι → Fin 3 → R}
    (hx : GeneralPosition x) {f : κ → ι} (hf : Function.Injective f) :
    GeneralPosition (x ∘ f) := by
  intro i j k l h
  obtain ⟨a, b, c, d, e, g⟩ := h
  exact hx _ _ _ _ ⟨hf.ne a, hf.ne b, hf.ne c, hf.ne d, hf.ne e, hf.ne g⟩

lemma generalPosition_iff {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (x : ι → Fin 3 → R) :
    GeneralPosition x ↔
      ∀ t ∈ (distinctQuads : Finset (ι × ι × ι × ι)),
        det4R (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0 := by
  constructor
  · intro h t ht
    exact h _ _ _ _ (mem_distinctQuads.1 ht)
  · intro h i j k l hd
    exact h (i, j, k, l) (mem_distinctQuads.2 hd)

end CommRingOrientations

/-! ### 2. Polynomial Zariski density in open boxes over strict ordered fields -/

section OrderedFieldDensity

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Univariate restriction of `P : MvPolynomial σ K` along the affine ray `t ↦ x + t • v`. -/
noncomputable def rayPoly {σ : Type*} (P : MvPolynomial σ K) (x v : σ → K) : Polynomial K :=
  MvPolynomial.eval₂ Polynomial.C (fun i => Polynomial.C (x i) + Polynomial.C (v i) * Polynomial.X) P

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem eval_rayPoly {σ : Type*} (P : MvPolynomial σ K) (x v : σ → K) (t : K) :
    Polynomial.eval t (rayPoly P x v) = MvPolynomial.eval (fun i => x i + v i * t) P := by
  unfold rayPoly
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp => simp [hp]

omit [IsStrictOrderedRing K] in
/-- A univariate polynomial over `K` vanishing on an injective `ℕ`-indexed sequence is zero. -/
theorem poly_eq_zero_of_eval_seq_zero (q : Polynomial K) (t : ℕ → K)
    (hinj : Function.Injective t) (hz : ∀ m : ℕ, q.eval (t m) = 0) : q = 0 := by
  by_contra hq
  let S : Finset K := (Finset.range (q.natDegree + 1)).image t
  have hcard : S.card = q.natDegree + 1 := by
    rw [Finset.card_image_of_injective _ hinj, Finset.card_range]
  have hsub : S ⊆ q.roots.toFinset := by
    intro r hr
    rw [Multiset.mem_toFinset, Polynomial.mem_roots hq]
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hr
    exact hz m
  have h1 : S.card ≤ q.roots.toFinset.card := Finset.card_le_card hsub
  have h2 : q.roots.toFinset.card ≤ q.roots.card := Multiset.toFinset_card_le q.roots
  have h3 : q.roots.card ≤ q.natDegree := Polynomial.card_roots' q
  omega

/-- **Constructive polynomial non-vanishing in every `ε`-box** over any strict ordered field `K`:
for any nonzero `P : MvPolynomial σ K` (`[Fintype σ]`), `x : σ → K`, and `ε > 0`, there is `y`
with `∀ i, |y i - x i| < ε` and `eval y P ≠ 0` (`0` `AnalyticAt`, `0` `TopologicalSpace`). -/
theorem exists_eval_ne_zero_near_field {σ : Type*} [Fintype σ] {P : MvPolynomial σ K}
    (hP : P ≠ 0) (x : σ → K) {ε : K} (hε : 0 < ε) :
    ∃ y : σ → K, (∀ i, |y i - x i| < ε) ∧ eval y P ≠ 0 := by
  by_contra hall
  push_neg at hall
  apply hP
  apply MvPolynomial.funext
  intro z
  rw [map_zero]
  set v : σ → K := fun i => z i - x i
  set M : K := 1 + ∑ i : σ, |v i|
  have hsum_nn : 0 ≤ ∑ i : σ, |v i| := Finset.sum_nonneg fun i _ => abs_nonneg (v i)
  have hM : 0 < M := by linarith
  set c : K := ε / (2 * M)
  have hc : 0 < c := div_pos hε (mul_pos two_pos hM)
  let t : ℕ → K := fun m => c / ((m : K) + 1)
  have hinj : Function.Injective t := by
    intro m₁ m₂ hm
    have hm1 : (0 : K) < (m₁ : K) + 1 := by positivity
    have hm2 : (0 : K) < (m₂ : K) + 1 := by positivity
    have heq : c * ((m₂ : K) + 1) = c * ((m₁ : K) + 1) := (div_eq_div_iff hm1.ne' hm2.ne').mp hm
    have h12 : (m₂ : K) + 1 = (m₁ : K) + 1 := mul_left_cancel₀ hc.ne' heq
    have hnat : (m₁ : K) = (m₂ : K) := by linarith
    exact Nat.cast_injective hnat
  have hz_ray : ∀ m : ℕ, (rayPoly P x v).eval (t m) = 0 := by
    intro m
    rw [eval_rayPoly]
    apply hall
    intro i
    have hm1 : (1 : K) ≤ (m : K) + 1 := by
      have : (0 : K) ≤ m := Nat.cast_nonneg m
      linarith
    have htm_pos : 0 < t m := div_pos hc (by linarith)
    have htm_le : t m ≤ c := div_le_self hc.le hm1
    have hvi_le : |v i| ≤ ∑ j : σ, |v j| :=
      Finset.single_le_sum (fun j _ => abs_nonneg (v j)) (Finset.mem_univ i)
    have hvi_lt : |v i| < M := by linarith
    rw [show x i + v i * t m - x i = v i * t m by ring, abs_mul, abs_of_pos htm_pos]
    have hprod : |v i| * t m ≤ M * c :=
      mul_le_mul hvi_lt.le htm_le htm_pos.le hM.le
    have hMc : M * c = ε / 2 := by
      dsimp only [c]
      rw [mul_div_assoc', mul_comm 2 M]
      exact mul_div_mul_left ε 2 hM.ne'
    linarith
  have hq0 : rayPoly P x v = 0 := poly_eq_zero_of_eval_seq_zero (rayPoly P x v) t hinj hz_ray
  have hev1 := eval_rayPoly P x v 1
  rw [hq0, Polynomial.eval_zero] at hev1
  have hzv : (fun i => x i + v i * 1) = z := by
    funext i; simp [v]
  rw [hzv] at hev1
  exact hev1.symm

/-- **Finite family of nonzero polynomials over `K`**: non-vanishing point in every `ε`-box. -/
theorem exists_forall_eval_ne_zero_near_field {σ ι : Type*} [Fintype σ]
    (s : Finset ι) (P : ι → MvPolynomial σ K) (hP : ∀ i ∈ s, P i ≠ 0)
    (x : σ → K) {ε : K} (hε : 0 < ε) :
    ∃ y : σ → K, (∀ a, |y a - x a| < ε) ∧ ∀ i ∈ s, eval y (P i) ≠ 0 := by
  have hprod : (∏ i ∈ s, P i) ≠ 0 := Finset.prod_ne_zero_iff.2 hP
  obtain ⟨y, hy, hne⟩ := exists_eval_ne_zero_near_field hprod x hε
  refine ⟨y, hy, ?_⟩
  simpa [map_prod, Finset.prod_ne_zero_iff] using hne

/-- **Every configuration in `K³` has configurations in `GeneralPosition` arbitrarily close.** -/
theorem exists_generalPosition_near_field {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : ι → Fin 3 → K) {ε : K} (hε : 0 < ε) :
    ∃ y : ι → Fin 3 → K, GeneralPosition y ∧ ∀ i c, |y i c - x i c| < ε := by
  obtain ⟨y_flat, hy_close, hy_ne⟩ := exists_forall_eval_ne_zero_near_field
    (distinctQuads (ι := ι))
    (fun t => det4PolyR (R := K) t.1 t.2.1 t.2.2.1 t.2.2.2)
    (fun t ht => det4PolyR_ne_zero (mem_distinctQuads.1 ht))
    (coordsR x) hε
  let y : ι → Fin 3 → K := fun i c => y_flat (i, c)
  have hcoords : coordsR y = y_flat := by funext ⟨i, c⟩; rfl
  refine ⟨y, (generalPosition_iff y).2 fun t ht => ?_, fun i c => hy_close (i, c)⟩
  rw [← eval_det4PolyR, hcoords]
  exact hy_ne t ht

end OrderedFieldDensity

/-! ### 3. Explicit `ε–δ` local constancy of `posBK` and `iotaK` over strict ordered fields -/

section OrderedFieldLocalConstancy

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Every multivariate polynomial over `K` is `ε–δ` continuous in the `ℓ^∞` box norm. -/
theorem exists_eval_close_field {σ : Type*} (P : MvPolynomial σ K) (x₀ : σ → K) :
    ∀ {ε : K}, 0 < ε → ∃ δ > 0, ∀ y : σ → K, (∀ i, |y i - x₀ i| < δ) →
      |eval y P - eval x₀ P| < ε := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    intro ε hε
    exact ⟨1, one_pos, fun y _ => by simp [hε]⟩
  | add p q hp hq =>
    intro ε hε
    obtain ⟨δ₁, hδ₁, hp'⟩ := hp (half_pos hε)
    obtain ⟨δ₂, hδ₂, hq'⟩ := hq (half_pos hε)
    refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy => ?_⟩
    have e1 := hp' y fun i => (hy i).trans_le (min_le_left _ _)
    have e2 := hq' y fun i => (hy i).trans_le (min_le_right _ _)
    simp only [map_add]
    have htri := abs_add_le (eval y p - eval x₀ p) (eval y q - eval x₀ q)
    rw [show eval y p - eval x₀ p + (eval y q - eval x₀ q) =
      (eval y p + eval y q) - (eval x₀ p + eval x₀ q) by ring] at htri
    linarith
  | mul_X p i hp =>
    intro ε hε
    set B₁ : K := |x₀ i| + 1
    set B₂ : K := |eval x₀ p| + 1
    have hB₁ : 0 < B₁ := by positivity
    have hB₂ : 0 < B₂ := by positivity
    obtain ⟨δ₁, hδ₁, hp'⟩ := hp (div_pos (half_pos hε) hB₁)
    set δ : K := min 1 (min δ₁ ((ε / 2) / B₂))
    have hδ : 0 < δ := lt_min one_pos (lt_min hδ₁ (div_pos (half_pos hε) hB₂))
    refine ⟨δ, hδ, fun y hy => ?_⟩
    have hy1 : |y i - x₀ i| < 1 := (hy i).trans_le (min_le_left _ _)
    have hy_δ₁ : ∀ j, |y j - x₀ j| < δ₁ :=
      fun j => (hy j).trans_le ((min_le_right _ _).trans (min_le_left _ _))
    have hy_B₂ : |y i - x₀ i| < (ε / 2) / B₂ :=
      (hy i).trans_le ((min_le_right _ _).trans (min_le_right _ _))
    have hyi_bound : |y i| ≤ B₁ := by
      have htri := abs_add_le (y i - x₀ i) (x₀ i)
      rw [sub_add_cancel] at htri
      linarith
    have hp_diff : |eval y p - eval x₀ p| < (ε / 2) / B₁ := hp' y hy_δ₁
    have ht1 : |eval y p - eval x₀ p| * |y i| < ε / 2 := by
      calc
        |eval y p - eval x₀ p| * |y i| ≤ |eval y p - eval x₀ p| * B₁ :=
          mul_le_mul_of_nonneg_left hyi_bound (abs_nonneg _)
        _ < ((ε / 2) / B₁) * B₁ := mul_lt_mul_of_pos_right hp_diff hB₁
        _ = ε / 2 := div_mul_cancel₀ _ hB₁.ne'
    have ht2 : |eval x₀ p| * |y i - x₀ i| < ε / 2 := by
      calc
        |eval x₀ p| * |y i - x₀ i| ≤ B₂ * |y i - x₀ i| :=
          mul_le_mul_of_nonneg_right (by dsimp [B₂]; linarith) (abs_nonneg _)
        _ < B₂ * ((ε / 2) / B₂) := mul_lt_mul_of_pos_left hy_B₂ hB₂
        _ = ε / 2 := mul_div_cancel₀ _ hB₂.ne'
    simp only [map_mul, eval_X]
    have hsplit : eval y p * y i - eval x₀ p * x₀ i =
        (eval y p - eval x₀ p) * y i + eval x₀ p * (y i - x₀ i) := by ring
    rw [hsplit]
    have htri := abs_add_le ((eval y p - eval x₀ p) * y i) (eval x₀ p * (y i - x₀ i))
    rw [abs_mul, abs_mul] at htri
    linarith

/-- Sign indicator `0 < x` over any strict linearly ordered field `K`. -/
def posBK (x : K) : Bool := decide (0 < x)

/-- Explicit `δ > 0` sign stability for a nonzero multivariate polynomial at `x₀`. -/
theorem posBK_const_near {σ : Type*} (P : MvPolynomial σ K) (x₀ : σ → K)
    (h0 : eval x₀ P ≠ 0) :
    ∃ δ > 0, ∀ y : σ → K, (∀ i, |y i - x₀ i| < δ) → posBK (eval y P) = posBK (eval x₀ P) := by
  obtain ⟨δ, hδ, hclose⟩ := exists_eval_close_field P x₀ (abs_pos.mpr h0)
  refine ⟨δ, hδ, fun y hy => ?_⟩
  have hlt := hclose y hy
  rw [abs_lt] at hlt
  rcases lt_or_gt_of_ne h0 with hneg | hpos
  · rw [abs_of_neg hneg] at hlt
    have hy_neg : eval y P < 0 := by linarith
    simp [posBK, not_lt.mpr hy_neg.le, not_lt.mpr hneg.le]
  · rw [abs_of_pos hpos] at hlt
    have hy_pos : 0 < eval y P := by linarith
    simp [posBK, hy_pos, hpos]

/-- Ordered-field signed segment–triangle crossing number `iotaK`. -/
def iotaK (p q a b c : Fin 3 → K) : ℤ :=
  if posBK (det4R a b c p) != posBK (det4R a b c q) ∧
      posBK (det4R p q a b) == posBK (det4R p q b c) ∧
      posBK (det4R p q b c) == posBK (det4R p q c a) then
    if posBK (det4R a b c q) then 1 else -1
  else 0

/-- **Constructive `ε–δ` local constancy of `iotaK`** over any strict linearly ordered field `K`. -/
theorem iotaK_locally_const_field {p q a b c : Fin 3 → K}
    (h1 : det4R a b c p ≠ 0) (h2 : det4R a b c q ≠ 0) (h3 : det4R p q a b ≠ 0)
    (h4 : det4R p q b c ≠ 0) (h5 : det4R p q c a ≠ 0) :
    ∃ ε > 0, ∀ p' q' a' b' c' : Fin 3 → K,
      (∀ s, |p' s - p s| < ε) → (∀ s, |q' s - q s| < ε) → (∀ s, |a' s - a s| < ε) →
      (∀ s, |b' s - b s| < ε) → (∀ s, |c' s - c s| < ε) →
      iotaK p' q' a' b' c' = iotaK p q a b c := by
  let x₀ : Fin 5 → Fin 3 → K := ![p, q, a, b, c]
  have e1 : eval (coordsR x₀) (det4PolyR (R := K) 2 3 4 0) ≠ 0 := by simpa [eval_det4PolyR, x₀] using h1
  have e2 : eval (coordsR x₀) (det4PolyR (R := K) 2 3 4 1) ≠ 0 := by simpa [eval_det4PolyR, x₀] using h2
  have e3 : eval (coordsR x₀) (det4PolyR (R := K) 0 1 2 3) ≠ 0 := by simpa [eval_det4PolyR, x₀] using h3
  have e4 : eval (coordsR x₀) (det4PolyR (R := K) 0 1 3 4) ≠ 0 := by simpa [eval_det4PolyR, x₀] using h4
  have e5 : eval (coordsR x₀) (det4PolyR (R := K) 0 1 4 2) ≠ 0 := by simpa [eval_det4PolyR, x₀] using h5
  obtain ⟨δ₁, hδ₁, s1⟩ := posBK_const_near _ (coordsR x₀) e1
  obtain ⟨δ₂, hδ₂, s2⟩ := posBK_const_near _ (coordsR x₀) e2
  obtain ⟨δ₃, hδ₃, s3⟩ := posBK_const_near _ (coordsR x₀) e3
  obtain ⟨δ₄, hδ₄, s4⟩ := posBK_const_near _ (coordsR x₀) e4
  obtain ⟨δ₅, hδ₅, s5⟩ := posBK_const_near _ (coordsR x₀) e5
  set ε : K := min δ₁ (min δ₂ (min δ₃ (min δ₄ δ₅)))
  have hε : 0 < ε := lt_min hδ₁ (lt_min hδ₂ (lt_min hδ₃ (lt_min hδ₄ hδ₅)))
  refine ⟨ε, hε, fun p' q' a' b' c' dp dq da db dc => ?_⟩
  let y : Fin 5 → Fin 3 → K := ![p', q', a', b', c']
  have hy : ∀ idx : Fin 5 × Fin 3, |coordsR y idx - coordsR x₀ idx| < ε := by
    rintro ⟨i, s⟩
    fin_cases i
    · exact dp s
    · exact dq s
    · exact da s
    · exact db s
    · exact dc s
  have k1 := s1 (coordsR y) fun idx => (hy idx).trans_le (min_le_left _ _)
  have k2 := s2 (coordsR y) fun idx => (hy idx).trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have k3 := s3 (coordsR y) fun idx =>
    (hy idx).trans_le ((min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _)))
  have k4 := s4 (coordsR y) fun idx =>
    (hy idx).trans_le ((min_le_right _ _).trans ((min_le_right _ _).trans
      ((min_le_right _ _).trans (min_le_left _ _))))
  have k5 := s5 (coordsR y) fun idx =>
    (hy idx).trans_le ((min_le_right _ _).trans ((min_le_right _ _).trans
      ((min_le_right _ _).trans (min_le_right _ _))))
  simp only [eval_det4PolyR, x₀, y, Fin.isValue]
    at k1 k2 k3 k4 k5
  -- Ensure indices 2, 3, 4 reduce cleanly:
  have r1 : posBK (det4R a' b' c' p') = posBK (det4R a b c p) := by simpa using k1
  have r2 : posBK (det4R a' b' c' q') = posBK (det4R a b c q) := by simpa using k2
  have r3 : posBK (det4R p' q' a' b') = posBK (det4R p q a b) := by simpa using k3
  have r4 : posBK (det4R p' q' b' c') = posBK (det4R p q b c) := by simpa using k4
  have r5 : posBK (det4R p' q' c' a') = posBK (det4R p q c a) := by simpa using k5
  unfold iotaK
  rw [r1, r2, r3, r4, r5]

end OrderedFieldLocalConstancy

end QOU.MathlibExt.PL
