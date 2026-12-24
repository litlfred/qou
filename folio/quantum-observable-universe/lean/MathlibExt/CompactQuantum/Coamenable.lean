import MathlibExt.CompactQuantum.HaarAlgebra
import MathlibExt.WeightedGraph.HalfLine
import Mathlib.Algebra.Star.Subalgebra
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Banica's theorem over an ordered field

Let `K` be an ordered field and `R` a commutative `K`-algebra with an involution and a real part `re : R → K` (`RealPart`), such as
`ℝ` and `ℂ`. Let `G` be a `HaarAlgebra` over `R` with `re h(x* x) > 0` for `x ≠ 0`, and let `u` be a unitary corepresentation of
dimension `n` with self-adjoint character and with coefficients that generate the algebra. The fusion graph of `u` has the characters
of `G` as vertices and the multiplicity of `b` in `u ⊗ a` as the entry `N_{ab}`.

* `PositiveHaarAlgebra.Coamenable`: the counit is bounded by left multiplication, in the seminorm of `h`;
* `PositiveHaarAlgebra.coamenable_iff_form`: for an archimedean `K`, `G` is coamenable exactly when `n` is approached by the quotients
  `⟨x, N x⟩ / ⟨x, x⟩` of finitely supported vectors `x`;
* `PositiveHaarAlgebra.coamenable_iff_amenable`: this is so exactly when the fusion graph has finite sets with small boundary.

No completion and no norm occur. The identities (`defect`, `haar_comb`, `fusionGraph`, `comb_op`) hold over every ordered commutative
ring `K`; the division by small constants needs a field.

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset TensorProduct Coalgebra

namespace MathlibExt

universe u v w

/-- A real part: `R` is an algebra with involution over the ordered ring `K`, with a `K`-linear map `re : R → K` that is the identity on
`K`, and `z* z` is in `K` for each `z`. -/
class RealPart (K R : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R] [StarRing R] [Algebra K R] where
  /-- The real part. -/
  re : R →ₗ[K] K
  re_one : re 1 = 1
  re_star : ∀ z, re (star z) = re z
  star_algebraMap : ∀ t : K, star (algebraMap K R t) = algebraMap K R t
  star_mul_self : ∀ z : R, star z * z = algebraMap K R (re (star z * z))

namespace RealPart

variable (K : Type*) {R : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R] [StarRing R] [Algebra K R] [RealPart K R]

/-- `|z|² = z* z`, as an element of `K`. -/
def normSq (z : R) : K := re (star z * z)

theorem algebraMap_normSq (z : R) : algebraMap K R (normSq K z) = star z * z := (star_mul_self z).symm

variable {K}

theorem re_algebraMap_mul (t : K) (z : R) : re (algebraMap K R t * z) = t * re (K := K) z := by
  rw [← Algebra.smul_def, map_smul, smul_eq_mul]

theorem re_algebraMap (t : K) : re (algebraMap K R t) = t := by
  rw [← mul_one (algebraMap K R t), re_algebraMap_mul, re_one, mul_one]

theorem re_natCast (n : ℕ) : re (K := K) (n : R) = n := by rw [← map_natCast (algebraMap K R), re_algebraMap]

theorem normSq_algebraMap (t : K) : normSq K (algebraMap K R t) = t ^ 2 := by
  rw [normSq, star_algebraMap, re_algebraMap_mul, re_algebraMap, sq]

theorem normSq_natCast (n : ℕ) : normSq K (n : R) = (n : K) ^ 2 := by rw [← map_natCast (algebraMap K R), normSq_algebraMap]

end RealPart

/-- A Haar algebra with a positive Haar functional: `re h(x* x) > 0` for `x ≠ 0`. -/
structure PositiveHaarAlgebra (K : Type*) (R : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R] [StarRing R]
    [Algebra K R] [RealPart K R] (A : Type u) [Ring A] [StarRing A] [Bialgebra R A] [StarModule R A] extends
    HaarAlgebra.{u, v, w} R A where
  haar_pos : ∀ x, x ≠ 0 → 0 < RealPart.re (K := K) (haar (star x * x))

namespace PositiveHaarAlgebra

open WeightedGraph RealPart

variable {R : Type*} [CommRing R] [StarRing R] {A : Type u} [Ring A] [StarRing A] [Bialgebra R A] [StarModule R A]

section ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K R] [RealPart K R]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A)

/-! ## The `L²` norm of the Haar state -/

/-- `⟨x, y⟩ = re h(x* y)`. -/
def re (x y : A) : K := RealPart.re (G.haar (star x * y))

/-- `‖x‖² = h(x* x)`. -/
def nsq (x : A) : K := G.re x x

theorem nsq_nonneg (x : A) : 0 ≤ G.nsq x := by
  by_cases h : x = 0
  · simp [nsq, re, h]
  · exact (G.haar_pos x h).le

theorem re_comm (x y : A) : G.re x y = G.re y x := by
  rw [re, re, ← RealPart.re_star, ← G.haar_star, star_mul, star_star]

theorem re_add_left (x y z : A) : G.re (x + y) z = G.re x z + G.re y z := by
  simp [re, add_mul]

theorem re_add_right (x y z : A) : G.re x (y + z) = G.re x y + G.re x z := by
  simp [re, mul_add]

theorem re_neg_right (x y : A) : G.re x (-y) = -G.re x y := by simp [re]

theorem re_neg_left (x y : A) : G.re (-x) y = -G.re x y := by simp [re]

theorem re_sum_right {ι : Type*} (s : Finset ι) (x : A) (y : ι → A) :
    G.re x (∑ i ∈ s, y i) = ∑ i ∈ s, G.re x (y i) := by simp [re, mul_sum]

theorem re_rsmul_left (t : K) (x y : A) : G.re (algebraMap K R t • x) y = t * G.re x y := by
  rw [re, star_smul, star_algebraMap, smul_mul_assoc, map_smul, smul_eq_mul, re_algebraMap_mul, re]

theorem re_rsmul_right (t : K) (x y : A) : G.re x (algebraMap K R t • y) = t * G.re x y := by
  rw [re, mul_smul_comm, map_smul, smul_eq_mul, re_algebraMap_mul, re]

theorem re_mul_left (a x y : A) : G.re (a * x) y = G.re x (star a * y) := by
  simp [re, mul_assoc]

theorem nsq_add (x y : A) : G.nsq (x + y) = G.nsq x + G.nsq y + 2 * G.re x y := by
  simp only [nsq, re_add_left, re_add_right, G.re_comm y x]; ring

theorem nsq_sub (x y : A) : G.nsq (x - y) = G.nsq x + G.nsq y - 2 * G.re x y := by
  rw [sub_eq_add_neg, nsq_add, re_neg_right, nsq, nsq, nsq, re_neg_right, re_neg_left]; ring

theorem nsq_smul (c : R) (x : A) : G.nsq (c • x) = normSq K c * G.nsq x := by
  rw [nsq, re, star_smul, smul_mul_smul_comm, map_smul, smul_eq_mul, ← algebraMap_normSq K, re_algebraMap_mul]; rfl

theorem nsq_one : G.nsq 1 = 1 := by rw [nsq, re, star_one, one_mul, G.haar_one, re_one]

include G in
theorem normSq_nonneg (c : R) : 0 ≤ normSq K c := by
  have := G.nsq_nonneg (c • 1)
  rwa [nsq_smul, nsq_one, mul_one] at this

theorem nsq_add_le (x y : A) : G.nsq (x + y) ≤ 2 * G.nsq x + 2 * G.nsq y := by
  have h := G.nsq_nonneg (x - y)
  rw [nsq_sub] at h
  rw [nsq_add]; linarith

theorem re_sq_le (x y : A) : G.re x y ^ 2 ≤ G.nsq x * G.nsq y := by
  rcases (G.nsq_nonneg y).eq_or_lt with h | h
  · have hy : y = 0 := by
      by_contra h'
      exact (G.haar_pos y h').ne h
    simp [hy, re, nsq]
  · have h1 := G.nsq_nonneg (algebraMap K R (G.nsq y) • x - algebraMap K R (G.re x y) • y)
    rw [nsq_sub, nsq_smul, nsq_smul, re_rsmul_left, re_rsmul_right, normSq_algebraMap, normSq_algebraMap] at h1
    have h2 : 0 ≤ G.nsq y * (G.nsq x * G.nsq y - G.re x y ^ 2) := by nlinarith
    exact sub_nonneg.1 (nonneg_of_mul_nonneg_right h2 h)

/-- The counit is bounded by the seminorm of left multiplication for `h`. -/
def Coamenable : Prop := ∀ (a : A) (C : K), (∀ b, G.nsq (a * b) ≤ C * G.nsq b) → normSq K (counit (R := R) a) ≤ C

/-! ## Almost invariant vectors -/

variable {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep R A ι)

theorem sum_nsq_mat (j : ι) (x : A) : ∑ i, G.nsq (u.mat i j * x) = G.nsq x := by
  simp only [nsq, G.re_mul_left]
  rw [← re_sum_right]
  simp only [← mul_assoc, ← sum_mul, u.star_mul_mat, if_true, one_mul]

theorem sum_nsq_star (i : ι) (x : A) : ∑ j, G.nsq (star (u.mat i j) * x) = G.nsq x := by
  simp only [nsq, G.re_mul_left, star_star]
  rw [← re_sum_right]
  simp only [← mul_assoc, ← sum_mul, u.mat_mul_star, if_true, one_mul]

/-- How far a vector is from being invariant. -/
theorem defect (x : A) : ∑ j, ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0) =
    2 * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) := by
  have h : ∀ i j, G.nsq (u.mat i j * x - if i = j then x else 0) = G.nsq (u.mat i j * x) +
      (if i = j then G.nsq x else 0) - 2 * if i = j then G.re x (u.mat i j * x) else 0 := by
    intro i j
    rw [nsq_sub]
    split_ifs
    · rw [G.re_comm x]
    · simp [nsq, re]
  simp only [h, sum_sub_distrib, sum_add_distrib, G.sum_nsq_mat, ← mul_sum, sum_ite_eq', mem_univ,
    if_true, sum_const, card_univ, nsmul_eq_mul]
  rw [Corep.character, sum_mul, re_sum_right]; ring

theorem defect_star (x : A) : ∑ i, ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) =
    2 * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) := by
  have h : ∀ i j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) =
      G.nsq (star (u.mat i j) * x) +
      (if i = j then G.nsq x else 0) - 2 * if i = j then G.re x (u.mat i j * x) else 0 := by
    intro i j
    rw [nsq_sub]
    split_ifs
    · rw [G.re_mul_left, star_star]
    · simp [nsq, re]
  simp only [h, sum_sub_distrib, sum_add_distrib, G.sum_nsq_star, ← mul_sum, sum_ite_eq, mem_univ,
    if_true, sum_const, card_univ, nsmul_eq_mul]
  rw [Corep.character, sum_mul, re_sum_right]; ring

/-! ## The fusion graph -/

theorem injective_algebraMap (K R : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R] [StarRing R] [Algebra K R]
    [RealPart K R] : Function.Injective (algebraMap K R) := fun s t h => by
  have := congrArg (RealPart.re (K := K)) h
  rwa [re_algebraMap, re_algebraMap] at this

include K in
theorem charZero (R : Type*) [CommRing R] [StarRing R] [Algebra K R] [RealPart K R] : CharZero R :=
  ⟨fun m n h => by
    have h1 : algebraMap K R m = algebraMap K R n := by rw [map_natCast, map_natCast]; exact h
    exact Nat.cast_injective (injective_algebraMap K R h1)⟩

/-- A finite combination of characters with coefficients in `K`. -/
noncomputable def combK : (G.Irr →₀ K) →+ A :=
  G.comb.toAddMonoidHom.comp (Finsupp.mapRange.addMonoidHom (algebraMap K R).toAddMonoidHom)

theorem combK_apply (x : G.Irr →₀ K) : G.combK x = x.sum fun a t => algebraMap K R t • G.chi a :=
  Finsupp.sum_mapRange_index (hf := map_zero (algebraMap K R)) fun _ => zero_smul _ _

theorem combK_single (a : G.Irr) (t : K) : G.combK (Finsupp.single a t) = algebraMap K R t • G.chi a := by
  rw [combK_apply, Finsupp.sum_single_index (by simp)]

theorem combK_smul (t : K) (y : G.Irr →₀ K) : G.combK (t • y) = algebraMap K R t • G.combK y := by
  rw [combK_apply, Finsupp.sum_smul_index' fun _ => by simp, combK_apply, Finsupp.smul_sum]
  exact Finsupp.sum_congr fun b _ => by rw [smul_eq_mul, map_mul, mul_smul]

theorem haar_combK (x y : G.Irr →₀ K) : G.haar (star (G.combK x) * G.combK y) = algebraMap K R (ip x y) := by
  rw [combK_apply, combK_apply, Finsupp.sum, star_sum, Finsupp.sum, sum_mul, map_sum, ip, Finsupp.sum, map_sum]
  refine sum_congr rfl fun a _ => ?_
  rw [mul_sum, map_sum]
  simp only [star_smul, smul_mul_smul_comm, map_smul, G.haar_character, smul_eq_mul, mul_ite, mul_one, mul_zero, star_algebraMap,
    sum_ite_eq, Finsupp.mem_support_iff]
  split_ifs with h
  · rw [map_mul]
  · simp [not_not.1 h]

theorem re_combK (x y : G.Irr →₀ K) : G.re (G.combK x) (G.combK y) = ip x y := by rw [re, haar_combK, re_algebraMap]

theorem counit_chi (a : G.Irr) : counit (R := R) (G.chi a) = (Fintype.card (G.J a) : R) := by
  haveI := G.faithful
  exact (G.irr a).counit_character

variable [IsDomain R] {κ : Type w} [Fintype κ] [DecidableEq κ]

/-- The multiplicity as an element of `K`. It is a natural number. -/
noncomputable def multK (v : Corep R A κ) (a : G.Irr) : K := ((G.exists_mult_eq_natCast v a).choose : ℕ)

theorem algebraMap_multK (v : Corep R A κ) (a : G.Irr) : algebraMap K R (G.multK v a) = G.mult v a := by
  rw [multK, map_natCast]; exact (G.exists_mult_eq_natCast v a).choose_spec.symm

theorem multK_nonneg (v : Corep R A κ) (a : G.Irr) : 0 ≤ G.multK v a := Nat.cast_nonneg _

/-- The multiplicities as a finitely supported function with values in `K`. -/
noncomputable def multFK (v : Corep R A κ) : G.Irr →₀ K := Finsupp.ofSupportFinite (G.multK v) ((G.finite_mult v).subset fun a ha h => ha (by
  apply injective_algebraMap K R
  rw [algebraMap_multK, map_zero]; exact h))

theorem character_eq_combK (v : Corep R A κ) : v.character = G.combK (G.multFK v) := by
  rw [G.character_eq]
  exact congrArg G.comb (Finsupp.ext fun a => (G.algebraMap_multK v a).symm)

theorem multK_eq (v : Corep R A κ) (a : G.Irr) : G.multK v a = G.re (G.chi a) v.character := by
  have h : G.chi a = G.combK (Finsupp.single a 1) := by rw [combK_single, map_one, one_smul]
  rw [h, G.character_eq_combK v, re_combK, ip, Finsupp.sum_single_index (zero_mul _), one_mul]
  rfl

variable {u} in
/-- **The fusion graph** of a corepresentation with self-adjoint character: `N_{ab}` is the multiplicity of `b` in `u ⊗ a`, and the
dimensions are an eigenvector for the dimension of `u`. -/
noncomputable def fusionGraph (hχ : star u.character = u.character) : WeightedGraph G.Irr K where
  N a := G.multFK (u.tensor (G.irr a).toCorep)
  d a := Fintype.card (G.J a)
  D := Fintype.card ι
  nonneg a b := G.multK_nonneg _ _
  symm a b := by
    change G.multK _ b = G.multK _ a
    rw [multK_eq, multK_eq, Corep.character_tensor, Corep.character_tensor, re_comm, re_mul_left, hχ]
    rfl
  d_pos a := by exact_mod_cast Fintype.card_pos
  eigen a := by
    haveI := G.faithful
    have h := congrArg (counit (R := R)) (G.character_eq_combK (u.tensor (G.irr a).toCorep))
    rw [Corep.character_tensor, Bialgebra.counit_mul, u.counit_character, (G.irr a).counit_character, combK_apply, Finsupp.sum,
      map_sum] at h
    simp only [map_smul, counit_chi, smul_eq_mul] at h
    apply injective_algebraMap K R
    rw [Finsupp.sum, map_sum, map_mul, map_natCast, map_natCast, h]
    exact sum_congr rfl fun b _ => by rw [map_mul, map_natCast]

variable {u} in
/-- The operator of the fusion graph is multiplication by the character of `u`. -/
theorem combK_op (hχ : star u.character = u.character) (x : G.Irr →₀ K) :
    G.combK ((G.fusionGraph hχ).op x) = u.character * G.combK x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, map_add, mul_add, hx, hy]
  | single a t =>
    rw [combK_single, op, Finsupp.linearCombination_single, combK_smul, mul_smul_comm]
    congr 1
    change G.combK (G.multFK _) = _
    rw [← character_eq_combK, Corep.character_tensor]; rfl

end ring

section field

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K R] [RealPart K R]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A)
variable {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep R A ι)

/-- `a` is bounded, and it moves almost invariant vectors by almost its counit. -/
def Tame (a : A) : Prop :=
  (∃ C, 0 ≤ C ∧ ∀ x, G.nsq (a * x) ≤ C * G.nsq x) ∧ ∀ η > 0, ∃ δ > 0, ∀ x,
    Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x →
      G.nsq (a * x - counit (R := R) a • x) ≤ η * G.nsq x

variable {u} in
theorem Tame.add {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a + b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨2 * C + 2 * C', by positivity, fun x => ?_⟩, fun η hη => ?_⟩
  · rw [add_mul]
    refine (G.nsq_add_le _ _).trans ?_
    linarith [hC x, hC' x]
  · obtain ⟨δ, hδ, h1⟩ := ha (η / 4) (by positivity)
    obtain ⟨δ', hδ', h2⟩ := hb (η / 4) (by positivity)
    refine ⟨min δ δ', lt_min hδ hδ', fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h0))
    have e2 := h2 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h0))
    have e : (a + b) * x - counit (R := R) (a + b) • x =
        (a * x - counit (R := R) a • x) + (b * x - counit (R := R) b • x) := by
      rw [map_add, add_smul, add_mul]; abel
    rw [e]
    refine (G.nsq_add_le _ _).trans ?_
    linarith

variable {u} in
theorem Tame.mul {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a * b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨C * C', by positivity, fun x => ?_⟩, fun η hη => ?_⟩
  · rw [mul_assoc, mul_assoc]
    exact (hC _).trans (mul_le_mul_of_nonneg_left (hC' x) hC0)
  · set t := normSq K (counit (R := R) b)
    have ht : 0 ≤ t := G.normSq_nonneg _
    obtain ⟨δ, hδ, h1⟩ := ha (η / (4 * (t + 1))) (by positivity)
    obtain ⟨δ', hδ', h2⟩ := hb (η / (4 * (C + 1))) (by positivity)
    refine ⟨min δ δ', lt_min hδ hδ', fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h0))
    have e2 := h2 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h0))
    have e : a * b * x - counit (R := R) (a * b) • x =
        a * (b * x - counit (R := R) b • x) +
          counit (R := R) b • (a * x - counit (R := R) a • x) := by
      rw [Bialgebra.counit_mul, mul_sub, smul_sub, mul_smul_comm, mul_assoc, smul_smul,
        mul_comm (counit (R := R) b)]
      abel
    rw [e]
    refine (G.nsq_add_le _ _).trans ?_
    rw [nsq_smul]
    have f1 : C * (η / (4 * (C + 1)) * G.nsq x) ≤ η / 4 * G.nsq x := by
      rw [← mul_assoc]
      refine mul_le_mul_of_nonneg_right ?_ h0
      rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    have f2 : t * (η / (4 * (t + 1)) * G.nsq x) ≤ η / 4 * G.nsq x := by
      rw [← mul_assoc]
      refine mul_le_mul_of_nonneg_right ?_ h0
      rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith
    have g1 := (hC _).trans (mul_le_mul_of_nonneg_left e2 hC0)
    have g2 := mul_le_mul_of_nonneg_left e1 ht
    linarith

theorem Tame.algebraMap (c : R) : G.Tame u (algebraMap R A c) := by
  refine ⟨⟨normSq K c, G.normSq_nonneg c, fun x => ?_⟩, fun η hη => ⟨1, one_pos, fun x _ => ?_⟩⟩
  · rw [← Algebra.smul_def, nsq_smul]
  · rw [Bialgebra.counit_algebraMap, ← Algebra.smul_def, sub_self]
    have h0 := G.nsq_nonneg x
    simp only [nsq, re, mul_zero, map_zero]
    exact mul_nonneg hη.le h0

theorem Tame.mat (i j : ι) : G.Tame u (u.mat i j) := by
  haveI := G.faithful
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η hη => ⟨η / 2, by positivity, fun x hx => ?_⟩⟩
  · rw [one_mul, ← G.sum_nsq_mat u j x]
    exact single_le_sum (f := fun i => G.nsq (u.mat i j * x)) (fun _ _ => G.nsq_nonneg _)
      (mem_univ i)
  · have h1 : G.nsq (u.mat i j * x - if i = j then x else 0) ≤
        ∑ j, ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0) :=
      (single_le_sum (f := fun i => G.nsq (u.mat i j * x - if i = j then x else 0))
        (fun _ _ => G.nsq_nonneg _) (mem_univ i)).trans
        (single_le_sum (f := fun j => ∑ i, G.nsq (u.mat i j * x - if i = j then x else 0))
          (fun _ _ => sum_nonneg fun _ _ => G.nsq_nonneg _) (mem_univ j))
    rw [defect] at h1
    rw [u.counit_mat, ite_smul, one_smul, zero_smul]
    linarith

theorem counit_star_mat [FaithfulSMul R A] (i j : ι) :
    counit (R := R) (star (u.mat i j)) = if i = j then 1 else 0 := by
  have := congrArg (counit (R := R)) (u.star_mul_mat j i)
  rw [map_sum] at this
  simp only [Bialgebra.counit_mul, u.counit_mat, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ,
    if_true] at this
  rw [this]
  by_cases hij : i = j
  · simp [hij]
  · simp [hij, Ne.symm hij]

theorem Tame.star_mat (i j : ι) : G.Tame u (star (u.mat i j)) := by
  haveI := G.faithful
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η hη => ⟨η / 2, by positivity, fun x hx => ?_⟩⟩
  · rw [one_mul, ← G.sum_nsq_star u i x]
    exact single_le_sum (f := fun j => G.nsq (star (u.mat i j) * x)) (fun _ _ => G.nsq_nonneg _)
      (mem_univ j)
  · have h1 : G.nsq (star (u.mat i j) * x - if i = j then x else 0) ≤
        ∑ i, ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0) :=
      (single_le_sum (f := fun j => G.nsq (star (u.mat i j) * x - if i = j then x else 0))
        (fun _ _ => G.nsq_nonneg _) (mem_univ j)).trans
        (single_le_sum (f := fun i => ∑ j, G.nsq (star (u.mat i j) * x - if i = j then x else 0))
          (fun _ _ => sum_nonneg fun _ _ => G.nsq_nonneg _) (mem_univ i))
    rw [defect_star] at h1
    rw [counit_star_mat, ite_smul, one_smul, zero_smul]
    linarith

/-- The coefficients of `u` generate the algebra. -/
def Generates : Prop := StarAlgebra.adjoin R {x | ∃ i j, x = u.mat i j} = ⊤

variable {u} in
theorem tame (hu : Generates u) (a : A) : G.Tame u a := by
  have ha : a ∈ StarAlgebra.adjoin R {x | ∃ i j, x = u.mat i j} := by
    rw [hu]; exact StarSubalgebra.mem_top
  change a ∈ Algebra.adjoin R _ at ha
  induction ha using Algebra.adjoin_induction with
  | mem x hx =>
    rcases hx with ⟨i, j, rfl⟩ | hx
    · exact Tame.mat G u i j
    · obtain ⟨i, j, h⟩ := hx
      rw [← star_star x, h]; exact Tame.star_mat G u i j
  | algebraMap c => exact Tame.algebraMap G u c
  | add x y _ _ hx hy => exact hx.add G hy
  | mul x y _ _ hx hy => exact hx.mul G hy

/-- Almost invariant vectors make the quantum group coamenable. -/
theorem coamenable_of_vectors (hu : Generates u)
    (h : ∀ δ > 0, ∃ x : A, x ≠ 0 ∧
      Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x) : G.Coamenable := by
  intro a C hC
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hC0 : 0 ≤ C := by
    have h1 := (G.nsq_nonneg _).trans (hC 1)
    rwa [nsq_one, mul_one] at h1
  -- `s` is the weight in `‖x + y‖² ≤ (1 + s) ‖x‖² + (1 + s⁻¹) ‖y‖²`
  set s := ε / (2 * (C + 1))
  have hs : 0 < s := by positivity
  obtain ⟨δ, hδ, h1⟩ := (G.tame hu a).2 (ε / (2 * (1 + s⁻¹))) (by positivity)
  obtain ⟨x, hx, h2⟩ := h δ hδ
  have hpos : 0 < G.nsq x := G.haar_pos x hx
  have h3 := h1 x h2
  set y := a * x
  set z := counit (R := R) a • x
  have h4 : G.nsq z ≤ (1 + s) * G.nsq y + (1 + s⁻¹) * G.nsq (y - z) := by
    have h5 := G.nsq_nonneg (algebraMap K R s • y + (y - z))
    rw [nsq_add, nsq_smul, re_rsmul_left, normSq_algebraMap] at h5
    have h6 : G.re y (y - z) = G.nsq y - G.re y z := by
      rw [sub_eq_add_neg, re_add_right, re_neg_right, nsq, ← sub_eq_add_neg]
    have h7 := G.nsq_sub y z
    have h8 : 0 ≤ s⁻¹ * (s ^ 2 * G.nsq y + G.nsq (y - z) + 2 * (s * G.re y (y - z))) :=
      mul_nonneg (inv_nonneg.2 hs.le) h5
    have h9 : s⁻¹ * (s ^ 2 * G.nsq y + G.nsq (y - z) + 2 * (s * G.re y (y - z))) =
        s * G.nsq y + s⁻¹ * G.nsq (y - z) + 2 * G.re y (y - z) := by
      have : s⁻¹ * s = 1 := inv_mul_cancel₀ hs.ne'
      linear_combination (s * G.nsq y + 2 * G.re y (y - z)) * this
    rw [h9, h6] at h8
    linarith
  rw [nsq_smul] at h4
  have h10 := hC x
  have h11 : (1 + s⁻¹) * (ε / (2 * (1 + s⁻¹)) * G.nsq x) = ε / 2 * G.nsq x := by
    have : (1 + s⁻¹) ≠ 0 := by positivity
    rw [← mul_assoc]; congr 1
    rw [mul_div_assoc', div_eq_div_iff (by positivity) (by norm_num)]; ring
  have h12 : s * C ≤ ε / 2 := by
    rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have h13 := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 1 + s⁻¹)
  have h14 := mul_le_mul_of_nonneg_left h10 (by positivity : 0 ≤ 1 + s)
  refine le_of_mul_le_mul_right ?_ hpos
  nlinarith [mul_le_mul_of_nonneg_right h12 hpos.le]



variable {u} in
/-- If the quotients `⟨x, N x⟩ / ⟨x, x⟩` of the fusion graph come close to the dimension of `u`, then `G` is coamenable. -/
theorem coamenable_of_form [IsDomain R] (hu : Generates u) (hχ : star u.character = u.character)
    (h : ∀ δ > 0, ∃ x : G.Irr →₀ K, x ≠ 0 ∧ (Fintype.card ι - δ) * ip x x ≤ ip x ((G.fusionGraph hχ).op x)) : G.Coamenable := by
  refine G.coamenable_of_vectors u hu fun δ hδ => ?_
  obtain ⟨x, hx, h1⟩ := h δ hδ
  refine ⟨G.combK x, fun h0 => ?_, ?_⟩
  · have := G.re_combK x x
    rw [h0] at this
    exact (ip_self_pos hx).ne (by simpa [re] using this)
  · rw [← G.combK_op hχ, re_combK, nsq, re_combK]
    linarith

variable {u} in
/-- Multiplication by the character of `u` is bounded on `A` by each bound of the form of the fusion graph. The moments of the character
grow no faster than the powers of that bound. -/
theorem nsq_character_mul_le [IsDomain R] [Archimedean K] (hχ : star u.character = u.character) {r : K} (hr : 0 < r)
    (h : ∀ x, ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x) (b : A) :
    G.nsq (u.character * b) ≤ r ^ 2 * G.nsq b := by
  set χ := u.character
  let t : ℕ → K := fun m => G.nsq (χ ^ m * b)
  have ht0 : ∀ m, 0 ≤ t m := fun m => G.nsq_nonneg _
  have hstar : ∀ m, star (χ ^ m) = χ ^ m := fun m => by rw [star_pow, hχ]
  have hconv : ∀ m, t (m + 1) ^ 2 ≤ t m * t (m + 2) := by
    intro m
    have e : t (m + 1) = G.re (χ ^ m * b) (χ ^ (m + 2) * b) := by
      simp only [t, nsq, re_mul_left, hstar, ← mul_assoc, ← pow_add]
      congr 3; ring
    rw [e]; exact G.re_sq_le _ _
  -- the moments are at most `M r^(2m)`
  let e0 : G.Irr →₀ K := Finsupp.single G.triv 1
  let k : ℕ → G.Irr →₀ K := fun m => ((G.fusionGraph hχ).op ^ m) e0
  have hk : ∀ m, ip (k m) (k m) ≤ (r ^ 2) ^ m := by
    intro m
    induction m with
    | zero => simp [k, e0, ip, Finsupp.sum_single_index]
    | succ m ih =>
      have : k (m + 1) = (G.fusionGraph hχ).op (k m) := by
        simp only [k, pow_succ']; rfl
      rw [this, pow_succ']
      have h1 := (G.fusionGraph hχ).normSq_op_le zero_le_one hr (by simpa using h) (k m)
      rw [one_pow, one_mul] at h1
      exact h1.trans
        (mul_le_mul_of_nonneg_left ih (sq_nonneg r))
  have hpow : ∀ m, χ ^ m = G.combK (k m) := by
    intro m
    induction m with
    | zero => rw [pow_zero]; simp [k, e0, combK_single, G.chi_triv]
    | succ m ih =>
      have : k (m + 1) = (G.fusionGraph hχ).op (k m) := by
        simp only [k, pow_succ']; rfl
      rw [this, combK_op, ← ih, pow_succ']
  let β : G.Irr → K := fun a => G.re b (G.chi a * b)
  have hβ : (Function.support β).Finite := by
    refine (G.finite_haar b b).subset fun a ha => ?_
    by_contra hn
    simp only [Set.mem_setOf_eq, not_exists, not_not, mul_assoc] at hn
    refine ha ?_
    simp only [β, re, HaarAlgebra.chi, Corep.character, sum_mul, mul_sum, map_sum, hn, sum_const_zero, map_zero]
  set M := ∑ a ∈ hβ.toFinset, |β a|
  have hmom : ∀ m, t m ≤ (r ^ 2) ^ m * M := by
    intro m
    have e1 : t m = ∑ a ∈ (k (2 * m)).support, k (2 * m) a * β a := by
      have : t m = G.re b (G.combK (k (2 * m)) * b) := by
        rw [← hpow]
        simp only [t, nsq, re_mul_left, hstar, ← mul_assoc, ← pow_add]
        congr 3; ring
      rw [this, combK_apply, Finsupp.sum, sum_mul, re_sum_right]
      exact sum_congr rfl fun a _ => by rw [smul_mul_assoc, re_rsmul_right]
    have e2 : ∀ a, |k (2 * m) a| ≤ (r ^ 2) ^ m := by
      intro a
      refine abs_le_of_sq_le_sq ?_ (by positivity)
      calc k (2 * m) a ^ 2 ≤ ip (k (2 * m)) (k (2 * m)) := by
            rw [ip_eq _ (subset_union_left (s₂ := {a})), sq]
            exact single_le_sum (f := fun a => k (2 * m) a * k (2 * m) a)
              (fun _ _ => mul_self_nonneg _) (mem_union_right _ (mem_singleton_self a))
        _ ≤ _ := (hk _).trans (le_of_eq (by ring))
    rw [e1, mul_sum]
    calc _ ≤ ∑ a ∈ (k (2 * m)).support ∪ hβ.toFinset, (r ^ 2) ^ m * |β a| := by
          refine (sum_le_sum fun a _ => ?_).trans (sum_le_sum_of_subset_of_nonneg
            subset_union_left fun a _ _ => by positivity)
          refine (le_abs_self _).trans ?_
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_right (e2 a) (abs_nonneg _)
      _ = _ := (sum_subset subset_union_right fun a _ ha => by
          have : β a = 0 := by simpa using ha
          rw [this, abs_zero, mul_zero]).symm
  have e0' : t 0 = G.nsq b := by simp [t]
  have e1' : t 1 = G.nsq (χ * b) := by simp [t]
  rw [← e0', ← e1']
  by_contra hlt
  rw [not_le] at hlt
  have hr2 : 0 < r ^ 2 := by positivity
  have h0 : 0 < t 0 := by
    refine (ht0 0).lt_of_ne fun h' => ?_
    have := hconv 0
    have h1 : t 1 = 0 := by
      have : t 1 ^ 2 ≤ 0 := by simpa [← h'] using hconv 0
      exact pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm this (sq_nonneg _))
    rw [h1, ← h', mul_zero] at hlt
    exact lt_irrefl _ hlt
  set ρ := t 1 / t 0
  have hρ : r ^ 2 < ρ := (lt_div_iff₀ h0).2 hlt
  have hρ0 : 0 < ρ := hr2.trans hρ
  have hgrow : ∀ m, 0 < t m ∧ ρ * t m ≤ t (m + 1) := by
    intro m
    induction m with
    | zero => exact ⟨h0, (div_mul_cancel₀ _ h0.ne').le⟩
    | succ m ih =>
      have h1 : 0 < t (m + 1) := (mul_pos hρ0 ih.1).trans_le ih.2
      refine ⟨h1, ?_⟩
      have h2 := hconv m
      refine le_of_mul_le_mul_left ?_ ih.1
      nlinarith [mul_le_mul_of_nonneg_right ih.2 h1.le]
  have hlow : ∀ m, ρ ^ m * t 0 ≤ t m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      calc ρ ^ (m + 1) * t 0 = ρ * (ρ ^ m * t 0) := by ring
        _ ≤ ρ * t m := mul_le_mul_of_nonneg_left ih hρ0.le
        _ ≤ _ := (hgrow m).2
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (M / t 0) ((one_lt_div hr2).2 hρ)
  rw [div_lt_iff₀ h0, div_pow, div_mul_eq_mul_div, lt_div_iff₀ (by positivity)] at hm
  have := (hlow m).trans (hmom m)
  linarith

variable {u} in
/-- If `G` is coamenable, each bound of the form of the fusion graph is at least the dimension of `u`. -/
theorem card_le_of_coamenable [IsDomain R] [Archimedean K] (hχ : star u.character = u.character) (h : G.Coamenable) {r : K} (hr : 0 < r)
    (hform : ∀ x, ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x) : (Fintype.card ι : K) ≤ r := by
  haveI := G.faithful
  have h1 := h u.character _ (G.nsq_character_mul_le hχ hr hform)
  rw [u.counit_character, normSq_natCast] at h1
  exact le_of_sq_le_sq h1 hr.le

variable {u} in
/-- **Banica's theorem over an archimedean ordered field.** Let the coefficients of `u` generate the algebra and let its character be
self-adjoint. Then `G` is coamenable exactly when the quotients `⟨x, N x⟩ / ⟨x, x⟩` of the fusion graph come arbitrarily close to the
dimension of `u`. -/
theorem coamenable_iff_form [IsDomain R] [Archimedean K] (hu : Generates u) (hχ : star u.character = u.character) :
    G.Coamenable ↔ ∀ δ > 0, ∃ x : G.Irr →₀ K, x ≠ 0 ∧ (Fintype.card ι - δ) * ip x x ≤ ip x ((G.fusionGraph hχ).op x) := by
  refine ⟨fun h δ hδ => ?_, G.coamenable_of_form hu hχ⟩
  by_contra hn
  simp only [not_exists, not_and, not_le] at hn
  have hb : ∀ s : K, Fintype.card ι - δ ≤ s → 0 < s → (Fintype.card ι : K) ≤ s := fun s h1 h2 =>
    G.card_le_of_coamenable hχ h h2 fun x => by
      rcases eq_or_ne x 0 with rfl | hx
      · simp [ip]
      · exact (hn x hx).le.trans (mul_le_mul_of_nonneg_right h1 (ip_self_nonneg x))
  rcases lt_or_ge 0 ((Fintype.card ι : K) - δ) with h1 | h1
  · linarith [hb _ le_rfl h1]
  · have h2 := hn (Finsupp.single G.triv 1) (by simp)
    have h3 : 0 ≤ ip (Finsupp.single G.triv (1 : K)) ((G.fusionGraph hχ).op (Finsupp.single G.triv 1)) := by
      rw [ip, Finsupp.sum_single_index (zero_mul _), one_mul, op, Finsupp.linearCombination_single, one_smul]
      exact (G.fusionGraph hχ).nonneg _ _
    linarith [mul_nonneg (neg_nonneg.2 h1) (ip_self_nonneg (Finsupp.single G.triv (1 : K)))]

variable {u} in
/-- `G` is coamenable exactly when its fusion graph has finite sets with arbitrarily small boundary. -/
theorem coamenable_iff_amenable [IsDomain R] [Archimedean K] (hu : Generates u) (hχ : star u.character = u.character) :
    G.Coamenable ↔ (G.fusionGraph hχ).Amenable :=
  (G.coamenable_iff_form hu hχ).trans (G.fusionGraph hχ).amenable_iff_form.symm

variable {u} in
/-- If `u` has dimension `2` and its fusion graph is the half-line, as for the fundamental corepresentation of `SU_q(2)`, then `G` is
coamenable. -/
theorem coamenable_of_halfLine [IsDomain R] [Archimedean K] (hu : Generates u) (hχ : star u.character = u.character)
    (hcard : Fintype.card ι = 2) (e : G.Irr ≃ ℕ)
    (he : ∀ a b, (G.fusionGraph hχ).N a b = if e a = e b + 1 ∨ e b = e a + 1 then 1 else 0) : G.Coamenable :=
  (G.coamenable_iff_amenable hu hχ).2
    (amenable_of_halfLine _ e he (by change (Fintype.card ι : K) = 2; rw [hcard]; norm_num))

end field

end PositiveHaarAlgebra

end MathlibExt
