import MathlibExt.CompactQuantum.HaarAlgebra
import MathlibExt.WeightedGraph.HalfLine
import Mathlib.Algebra.Star.Subalgebra
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Banica's theorem over an ordered commutative ring

Let `K` be an ordered commutative ring and `R` a commutative `K`-algebra with an involution and a real part `re : R → K` (`RealPart`), such as
`ℝ` and `ℂ`. Let `G` be a `HaarAlgebra` over `R` with `re h(x* x) > 0` for `x ≠ 0`, and let `u` be a unitary corepresentation of
dimension `n` with self-adjoint character and with coefficients that generate the algebra. The fusion graph of `u` has the characters
of `G` as vertices and the multiplicity of `b` in `u ⊗ a` as the entry `N_{ab}`.

* `PositiveHaarAlgebra.Coamenable`: the counit is bounded by left multiplication, in the seminorm of `h`;
* `PositiveHaarAlgebra.coamenable_iff_form`: for an archimedean `K`, `G` is coamenable exactly when `n` is approached by the quotients
  `⟨x, N x⟩ / ⟨x, x⟩` of finitely supported vectors `x`;
* `PositiveHaarAlgebra.coamenable_iff_amenable`: this is so exactly when the fusion graph has finite sets with small boundary.

No completion, no norm and no division occur. "Close to `n`" is written as `m n - ε` for every `ε, m > 0`: the distance is `ε / m`.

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

section theorems

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K R] [RealPart K R]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A)
variable {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep R A ι)

/-- `a` is bounded, and it moves almost invariant vectors by almost its counit. -/
def Tame (a : A) : Prop :=
  (∃ C, 0 ≤ C ∧ ∀ x, G.nsq (a * x) ≤ C * G.nsq x) ∧ ∀ η m : K, 0 < η → 0 < m → ∃ δ n : K, 0 < δ ∧ 0 < n ∧ ∀ x,
    n * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) ≤ δ * G.nsq x →
      m * G.nsq (a * x - counit (R := R) a • x) ≤ η * G.nsq x

/-- Two conditions `n s ≤ δ t` and `n' s ≤ δ' t` follow from one. -/
theorem common_bound {δ δ' n n' : K} (hδ : 0 < δ) (hδ' : 0 < δ') (hn : 0 < n) (hn' : 0 < n') :
    ∃ e k : K, 0 < e ∧ 0 < k ∧ ∀ s t : K, 0 ≤ t → k * s ≤ e * t → n * s ≤ δ * t ∧ n' * s ≤ δ' * t := by
  refine ⟨min (δ * n') (δ' * n), n * n', lt_min (mul_pos hδ hn') (mul_pos hδ' hn), mul_pos hn hn', fun s t ht h => ⟨?_, ?_⟩⟩
  · have h1 := h.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) ht)
    exact le_of_mul_le_mul_left (by linarith) hn'
  · have h1 := h.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) ht)
    exact le_of_mul_le_mul_left (by linarith) hn

variable {u} in
theorem Tame.add {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a + b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨2 * C + 2 * C', by positivity, fun x => ?_⟩, fun η m hη hm => ?_⟩
  · rw [add_mul]
    refine (G.nsq_add_le _ _).trans ?_
    linarith [hC x, hC' x]
  · obtain ⟨δ, n, hδ, hn, h1⟩ := ha η (4 * m) hη (by positivity)
    obtain ⟨δ', n', hδ', hn', h2⟩ := hb η (4 * m) hη (by positivity)
    obtain ⟨e, k, he, hk, h3⟩ := common_bound hδ hδ' hn hn'
    refine ⟨e, k, he, hk, fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (h3 _ _ h0 hx).1
    have e2 := h2 x (h3 _ _ h0 hx).2
    have e : (a + b) * x - counit (R := R) (a + b) • x =
        (a * x - counit (R := R) a • x) + (b * x - counit (R := R) b • x) := by
      rw [map_add, add_smul, add_mul]; abel
    rw [e]
    refine (mul_le_mul_of_nonneg_left (G.nsq_add_le _ _) hm.le).trans ?_
    linarith

variable {u} in
theorem Tame.mul {a b : A} (ha : G.Tame u a) (hb : G.Tame u b) : G.Tame u (a * b) := by
  obtain ⟨⟨C, hC0, hC⟩, ha⟩ := ha
  obtain ⟨⟨C', hC0', hC'⟩, hb⟩ := hb
  refine ⟨⟨C * C', by positivity, fun x => ?_⟩, fun η m hη hm => ?_⟩
  · rw [mul_assoc, mul_assoc]
    exact (hC _).trans (mul_le_mul_of_nonneg_left (hC' x) hC0)
  · set t := normSq K (counit (R := R) b)
    have ht : 0 ≤ t := G.normSq_nonneg _
    obtain ⟨δ, n, hδ, hn, h1⟩ := ha η (4 * m * (t + 1)) hη (by positivity)
    obtain ⟨δ', n', hδ', hn', h2⟩ := hb η (4 * m * (C + 1)) hη (by positivity)
    obtain ⟨e, k, he, hk, h3⟩ := common_bound hδ hδ' hn hn'
    refine ⟨e, k, he, hk, fun x hx => ?_⟩
    have h0 := G.nsq_nonneg x
    have e1 := h1 x (h3 _ _ h0 hx).1
    have e2 := h2 x (h3 _ _ h0 hx).2
    have e : a * b * x - counit (R := R) (a * b) • x =
        a * (b * x - counit (R := R) b • x) +
          counit (R := R) b • (a * x - counit (R := R) a • x) := by
      rw [Bialgebra.counit_mul, mul_sub, smul_sub, mul_smul_comm, mul_assoc, smul_smul,
        mul_comm (counit (R := R) b)]
      abel
    rw [e]
    refine (mul_le_mul_of_nonneg_left (G.nsq_add_le _ _) hm.le).trans ?_
    rw [nsq_smul]
    have g1 := mul_le_mul_of_nonneg_left (hC (b * x - counit (R := R) b • x)) hm.le
    have g2 := mul_nonneg hm.le (G.nsq_nonneg (b * x - counit (R := R) b • x))
    have g3 := mul_nonneg hm.le (G.nsq_nonneg (a * x - counit (R := R) a • x))
    change m * (2 * _ + 2 * (t * _)) ≤ _
    linarith

theorem Tame.algebraMap (c : R) : G.Tame u (algebraMap R A c) := by
  refine ⟨⟨normSq K c, G.normSq_nonneg c, fun x => ?_⟩, fun η m hη hm => ⟨1, 1, one_pos, one_pos, fun x _ => ?_⟩⟩
  · rw [← Algebra.smul_def, nsq_smul]
  · rw [Bialgebra.counit_algebraMap, ← Algebra.smul_def, sub_self]
    have h0 := G.nsq_nonneg x
    simp only [nsq, re, mul_zero, map_zero]
    exact mul_nonneg hη.le h0

theorem Tame.mat (i j : ι) : G.Tame u (u.mat i j) := by
  haveI := G.faithful
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η m hη hm => ⟨η, 2 * m, hη, by positivity, fun x hx => ?_⟩⟩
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
    linarith [mul_le_mul_of_nonneg_left h1 hm.le]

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
  refine ⟨⟨1, one_pos.le, fun x => ?_⟩, fun η m hη hm => ⟨η, 2 * m, hη, by positivity, fun x hx => ?_⟩⟩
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
    linarith [mul_le_mul_of_nonneg_left h1 hm.le]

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
    (h : ∀ δ n : K, 0 < δ → 0 < n → ∃ x : A, x ≠ 0 ∧
      n * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) ≤ δ * G.nsq x) : G.Coamenable := by
  intro a C hC
  have hC0 : 0 ≤ C := by
    have h1 := (G.nsq_nonneg _).trans (hC 1)
    rwa [nsq_one, mul_one] at h1
  by_contra hlt
  set T := normSq K (counit (R := R) a)
  -- `t / r` is the weight `s` in `‖y‖² ≤ (1 + s) ‖x‖² + (1 + s⁻¹) ‖x - y‖²`
  set t := T - C
  have ht : 0 < t := sub_pos.2 (not_le.1 hlt)
  set r := 2 * C + 2
  have hr : 0 < r := by positivity
  obtain ⟨δ, n, hδ, hn, h1⟩ := (G.tame hu a).2 (t ^ 2) (r * (r + t)) (by positivity) (by positivity)
  obtain ⟨x, hx, h2⟩ := h δ n hδ hn
  have hpos : 0 < G.nsq x := G.haar_pos x hx
  have h3 := h1 x h2
  set y := a * x
  set z := counit (R := R) a • x
  have h4 : t * r * G.nsq z ≤ t * (t + r) * G.nsq y + r * (r + t) * G.nsq (y - z) := by
    have h5 := G.nsq_nonneg (algebraMap K R t • y + algebraMap K R r • (y - z))
    rw [nsq_add, nsq_smul, nsq_smul, re_rsmul_left, re_rsmul_right, normSq_algebraMap, normSq_algebraMap] at h5
    have h6 : G.re y (y - z) = G.nsq y - G.re y z := by
      rw [sub_eq_add_neg, re_add_right, re_neg_right, nsq, ← sub_eq_add_neg]
    have h7 := G.nsq_sub y z
    rw [h6] at h5
    have h8 : 2 * G.re y z = G.nsq y + G.nsq z - G.nsq (y - z) := by rw [h7]; ring
    have h9 : 2 * (t * (r * (G.nsq y - G.re y z))) = t * r * (G.nsq y - G.nsq z + G.nsq (y - z)) := by
      linear_combination -(t * r) * h8
    rw [h9] at h5
    linarith
  have hz : G.nsq z = T * G.nsq x := G.nsq_smul _ _
  have h10 := mul_le_mul_of_nonneg_left (hC x) (by positivity : 0 ≤ t * (t + r))
  rw [hz] at h4
  have h11 : t * r * (T * G.nsq x) - t * (t + r) * (C * G.nsq x) - t ^ 2 * G.nsq x = t ^ 2 * (C + 1) * G.nsq x := by
    simp only [r, t]; ring
  have h12 : 0 < t ^ 2 * (C + 1) * G.nsq x := by positivity
  linarith

variable {u} in
/-- If the quotients `⟨x, N x⟩ / ⟨x, x⟩` of the fusion graph come close to the dimension of `u`, then `G` is coamenable. -/
theorem coamenable_of_form [IsDomain R] (hu : Generates u) (hχ : star u.character = u.character)
    (h : ∀ ε m : K, 0 < ε → 0 < m → ∃ x : G.Irr →₀ K, x ≠ 0 ∧
      (m * Fintype.card ι - ε) * ip x x ≤ m * ip x ((G.fusionGraph hχ).op x)) : G.Coamenable := by
  refine G.coamenable_of_vectors u hu fun ε m hε hm => ?_
  obtain ⟨x, hx, h1⟩ := h ε m hε hm
  refine ⟨G.combK x, fun h0 => ?_, ?_⟩
  · have := G.re_combK x x
    rw [h0] at this
    exact (ip_self_pos hx).ne (by simpa [re] using this)
  · rw [← G.combK_op hχ, re_combK, nsq, re_combK]
    linarith

/-- If `a^m c ≤ b^m M` for all `m`, with `b, c > 0`, then `a ≤ b`. -/
theorem le_of_pow_mul_le [Archimedean K] {a b c M : K} (hb : 0 < b) (hc : 0 < c) (h : ∀ m : ℕ, a ^ m * c ≤ b ^ m * M) : a ≤ b := by
  by_contra hlt
  rw [not_le] at hlt
  have hd : 0 < a - b := sub_pos.2 hlt
  have key : ∀ m : ℕ, b ^ m * (b + m * (a - b)) ≤ a ^ m * b := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      have h1 := mul_le_mul_of_nonneg_left ih (hb.trans hlt).le
      have h2 : 0 ≤ b ^ m * (m * (a - b) ^ 2) := by positivity
      have h3 : b ^ (m + 1) * (b + ((m + 1 : ℕ) : K) * (a - b)) + b ^ m * (m * (a - b) ^ 2) = a * (b ^ m * (b + m * (a - b))) := by
        push_cast; ring
      calc _ ≤ _ := le_add_of_nonneg_right h2
        _ = _ := h3
        _ ≤ _ := h1
        _ = _ := by ring
  obtain ⟨m, hm⟩ := Archimedean.arch (b * M) (mul_pos hd hc)
  rw [nsmul_eq_mul] at hm
  have h1 := (mul_le_mul_of_nonneg_right (key m) hc.le).trans (by linarith [mul_le_mul_of_nonneg_left (h m) hb.le] :
    a ^ m * b * c ≤ b ^ m * (b * M))
  rw [mul_assoc] at h1
  have h2 := le_of_mul_le_mul_left h1 (pow_pos hb m)
  linarith [mul_pos hb hc]

variable {u} in
/-- Multiplication by the character of `u` is bounded on `A` by each bound `r / s` of the form of the fusion graph. The moments of the
character grow no faster than the powers of that bound. -/
theorem nsq_character_mul_le [IsDomain R] [Archimedean K] (hχ : star u.character = u.character) {s r : K} (hs : 0 < s) (hr : 0 < r)
    (h : ∀ x, s * ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x) (b : A) :
    s ^ 2 * G.nsq (u.character * b) ≤ r ^ 2 * G.nsq b := by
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
  -- the moments are at most `M (r / s)^(2m)`
  let e0 : G.Irr →₀ K := Finsupp.single G.triv 1
  let k : ℕ → G.Irr →₀ K := fun m => ((G.fusionGraph hχ).op ^ m) e0
  have hsucc : ∀ m, k (m + 1) = (G.fusionGraph hχ).op (k m) := fun m => by simp only [k, pow_succ']; rfl
  have hk : ∀ m, (s ^ 2) ^ m * ip (k m) (k m) ≤ (r ^ 2) ^ m := by
    intro m
    induction m with
    | zero => simp [k, e0, ip, Finsupp.sum_single_index]
    | succ m ih =>
      have h1 := mul_le_mul_of_nonneg_left ((G.fusionGraph hχ).normSq_op_le hs.le hr h (k m)) (by positivity : 0 ≤ (s ^ 2) ^ m)
      have h2 := mul_le_mul_of_nonneg_left ih (sq_nonneg r)
      rw [hsucc, pow_succ (s ^ 2), pow_succ (r ^ 2)]
      linarith
  have hpow : ∀ m, χ ^ m = G.combK (k m) := by
    intro m
    induction m with
    | zero => rw [pow_zero]; simp [k, e0, combK_single, G.chi_triv]
    | succ m ih => rw [hsucc, combK_op, ← ih, pow_succ']
  let β : G.Irr → K := fun a => G.re b (G.chi a * b)
  have hβ : (Function.support β).Finite := by
    refine (G.finite_haar b b).subset fun a ha => ?_
    by_contra hn
    simp only [Set.mem_setOf_eq, not_exists, not_not, mul_assoc] at hn
    refine ha ?_
    simp only [β, re, HaarAlgebra.chi, Corep.character, sum_mul, mul_sum, map_sum, hn, sum_const_zero, map_zero]
  set M := ∑ a ∈ hβ.toFinset, |β a|
  have hmom : ∀ m, (s ^ 2) ^ m * t m ≤ (r ^ 2) ^ m * M := by
    intro m
    have e1 : t m = ∑ a ∈ (k (2 * m)).support, k (2 * m) a * β a := by
      have : t m = G.re b (G.combK (k (2 * m)) * b) := by
        rw [← hpow]
        simp only [t, nsq, re_mul_left, hstar, ← mul_assoc, ← pow_add]
        congr 3; ring
      rw [this, combK_apply, Finsupp.sum, sum_mul, re_sum_right]
      exact sum_congr rfl fun a _ => by rw [smul_mul_assoc, re_rsmul_right]
    have e2 : ∀ a, |(s ^ 2) ^ m * k (2 * m) a| ≤ (r ^ 2) ^ m := by
      intro a
      refine abs_le_of_sq_le_sq ?_ (by positivity)
      have h1 : k (2 * m) a ^ 2 ≤ ip (k (2 * m)) (k (2 * m)) := by
        rw [ip_eq _ (subset_union_left (s₂ := {a})), sq]
        exact single_le_sum (f := fun a => k (2 * m) a * k (2 * m) a)
          (fun _ _ => mul_self_nonneg _) (mem_union_right _ (mem_singleton_self a))
      calc ((s ^ 2) ^ m * k (2 * m) a) ^ 2 = (s ^ 2) ^ (2 * m) * k (2 * m) a ^ 2 := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left h1 (by positivity)
        _ ≤ _ := (hk _).trans (le_of_eq (by ring))
    rw [e1, mul_sum, mul_sum]
    calc _ ≤ ∑ a ∈ (k (2 * m)).support ∪ hβ.toFinset, (r ^ 2) ^ m * |β a| := by
          refine (sum_le_sum fun a _ => ?_).trans (sum_le_sum_of_subset_of_nonneg
            subset_union_left fun a _ _ => by positivity)
          refine (le_abs_self _).trans ?_
          rw [← mul_assoc, abs_mul]
          exact mul_le_mul_of_nonneg_right (e2 a) (abs_nonneg _)
      _ = _ := (sum_subset subset_union_right fun a _ ha => by
          have : β a = 0 := by simpa using ha
          rw [this, abs_zero, mul_zero]).symm
  have e0' : t 0 = G.nsq b := by simp [t]
  have e1' : t 1 = G.nsq (χ * b) := by simp [t]
  rw [← e0', ← e1']
  rcases (ht0 0).eq_or_lt with h0 | h0
  · have h1 : t 1 = 0 := by
      have : t 1 ^ 2 ≤ 0 := by simpa [← h0] using hconv 0
      exact pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm this (sq_nonneg _))
    rw [h1, ← h0, mul_zero, mul_zero]
  rcases (ht0 1).eq_or_lt with h1 | h1
  · rw [← h1, mul_zero]; positivity
  -- the quotients of consecutive moments increase
  have hgrow : ∀ m, 0 < t m ∧ t 1 * t m ≤ t 0 * t (m + 1) := by
    intro m
    induction m with
    | zero => exact ⟨h0, (mul_comm _ _).le⟩
    | succ m ih =>
      have h2 : 0 < t (m + 1) := pos_of_mul_pos_right ((mul_pos h1 ih.1).trans_le ih.2) h0.le
      refine ⟨h2, le_of_mul_le_mul_left ?_ ih.1⟩
      change t m * (t 1 * t (m + 1)) ≤ t m * (t 0 * t (m + 2))
      linarith [mul_le_mul_of_nonneg_right ih.2 h2.le, mul_le_mul_of_nonneg_left (hconv m) h0.le]
  have hlow : ∀ m, t 1 ^ m * t 0 ≤ t 0 ^ m * t m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      calc t 1 ^ (m + 1) * t 0 = t 1 * (t 1 ^ m * t 0) := by ring
        _ ≤ t 1 * (t 0 ^ m * t m) := mul_le_mul_of_nonneg_left ih h1.le
        _ = t 0 ^ m * (t 1 * t m) := by ring
        _ ≤ t 0 ^ m * (t 0 * t (m + 1)) := mul_le_mul_of_nonneg_left (hgrow m).2 (by positivity)
        _ = _ := by ring
  refine le_of_pow_mul_le (c := t 0) (M := M) (by positivity) h0 fun m => ?_
  calc (s ^ 2 * t 1) ^ m * t 0 = (s ^ 2) ^ m * (t 1 ^ m * t 0) := by ring
    _ ≤ (s ^ 2) ^ m * (t 0 ^ m * t m) := mul_le_mul_of_nonneg_left (hlow m) (by positivity)
    _ = t 0 ^ m * ((s ^ 2) ^ m * t m) := by ring
    _ ≤ t 0 ^ m * ((r ^ 2) ^ m * M) := mul_le_mul_of_nonneg_left (hmom m) (by positivity)
    _ = _ := by ring

variable {u} in
/-- If `G` is coamenable, each bound `r / s` of the form of the fusion graph is at least the dimension of `u`. -/
theorem card_le_of_coamenable [IsDomain R] [Archimedean K] (hχ : star u.character = u.character) (h : G.Coamenable) {s r : K}
    (hs : 0 < s) (hr : 0 < r) (hform : ∀ x, s * ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x) : s * Fintype.card ι ≤ r := by
  haveI := G.faithful
  have h1 := h (algebraMap K R s • u.character) (r ^ 2) fun b => by
    rw [smul_mul_assoc, nsq_smul, normSq_algebraMap]; exact G.nsq_character_mul_le hχ hs hr hform b
  rw [map_smul, u.counit_character, smul_eq_mul, ← map_natCast (algebraMap K R), ← map_mul, normSq_algebraMap] at h1
  exact le_of_sq_le_sq h1 hr.le

variable {u} in
/-- **Banica's theorem over an archimedean ordered commutative ring.** Let the coefficients of `u` generate the algebra and let its
character be self-adjoint. Then `G` is coamenable exactly when the quotients `⟨x, N x⟩ / ⟨x, x⟩` of the fusion graph come arbitrarily
close to the dimension of `u`. -/
theorem coamenable_iff_form [IsDomain R] [Archimedean K] (hu : Generates u) (hχ : star u.character = u.character) :
    G.Coamenable ↔ ∀ ε m : K, 0 < ε → 0 < m → ∃ x : G.Irr →₀ K, x ≠ 0 ∧
      (m * Fintype.card ι - ε) * ip x x ≤ m * ip x ((G.fusionGraph hχ).op x) := by
  refine ⟨fun h ε m hε hm => ?_, G.coamenable_of_form hu hχ⟩
  by_contra hn
  simp only [not_exists, not_and, not_le] at hn
  rcases lt_or_ge 0 (m * (Fintype.card ι : K) - ε) with h1 | h1
  · have := G.card_le_of_coamenable hχ h hm h1 fun x => by
      rcases eq_or_ne x 0 with rfl | hx
      · simp [ip]
      · exact (hn x hx).le
    linarith
  · have h2 := hn (Finsupp.single G.triv 1) (by simp)
    have h3 := mul_nonneg hm.le ((G.fusionGraph hχ).form_single_nonneg G.triv)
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

end theorems

end PositiveHaarAlgebra

end MathlibExt
