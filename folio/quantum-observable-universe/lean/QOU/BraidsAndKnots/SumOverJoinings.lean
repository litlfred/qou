/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.TrivialCentralIdempotent
import HeckeTemperleyLieb.HeckeCarrierEquiv
import MathlibExt.StrandAntisymmetriser
import MathlibExt.SymmetricGroupPoincare

set_option autoImplicit false

/-!
# The sum over all ways to join strands, and the average inside a confined body

Everything is over a commutative ring `K`.

* `Letters`: crossings `s i` of neighbours in an algebra, with `s² = (a - b) s + a b`, the braid
  relation and far commutation.
* `joinings`: the sum over all `(n + 1)!` permutations of the product of `-a⁻¹ s i` along a reduced
  word. It reuses `TrivialCentralIdempotent.x` at the parameter `b a⁻¹`.
* `mul_joinings`, `joinings_mul`: every crossing multiplies it by `-b`.
* `joinings_sq`: its square is `∏ (1 + Q + ⋯ + Q^k)` times itself, `Q = b a⁻¹`.
* `joinings_eq_smul`: it is that number times every projection on the antisymmetric part.
* `joinings_strand`: for a strand in a braided category it is that number times the antisymmetriser.
* `joinings_volume`: if the determinant is trivial it factors through the empty strand.
* `volume_compress`: between such projections every process is an endomorphism of the empty strand.
* `state_over_eq_under`: a state passes over and under every object alike.
* `averages_inside_a_body`: these statements together, for a Hecke strand with units `r` and `q`.

The symmetriser is the case `a ↦ -b`, `b ↦ -a` (`Letters.swap`).
-/

namespace QOU.BraidsAndKnots.SumOverJoinings

open QOU.Hecke.TwBasis QOU.BraidKnot
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)
open QOU.Hecke.IwahoriHecke (σ)

section Algebra

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {n : ℕ}

/-- Crossings of neighbours among `n + 1` strands, with eigenvalues `a` and `-b`. -/
structure Letters (a b : K) (s : Fin n → A) : Prop where
  quad : ∀ i, s i * s i = (a - b) • s i + (a * b) • 1
  braid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
    s i * s ⟨(i : ℕ) + 1, hi⟩ * s i = s ⟨(i : ℕ) + 1, hi⟩ * s i * s ⟨(i : ℕ) + 1, hi⟩
  comm : ∀ i j : Fin n, (j : ℕ) + 2 ≤ (i : ℕ) → s i * s j = s j * s i

/-- The same crossings, with the two eigenvalues in the other order. -/
theorem Letters.swap {a b : K} {s : Fin n → A} (h : Letters a b s) : Letters (-b) (-a) s :=
  ⟨fun i => by rw [h.quad i]; congr 2 <;> ring, h.braid, h.comm⟩

variable {a : Kˣ} {b : K} {s : Fin n → A}

/-- The letters define a representation of the Hecke algebra with parameter `b a⁻¹`, in which the
generator is `-a⁻¹ s i`. -/
noncomputable def rep (h : Letters (a : K) b s) :
    QOU.Hecke.IwahoriHecke K (b * ↑a⁻¹) n →ₐ[K] A :=
  QOU.SchurWeyl.iwahoriLift K (b * ↑a⁻¹) n (fun i => (-(↑a⁻¹ : K)) • s i)
    (fun i => by
      have e : (↑a⁻¹ : K) * a = 1 := a.inv_mul
      rw [smul_mul_smul_comm, h.quad i, smul_add, smul_smul, smul_smul, smul_smul]
      congr 2
      · linear_combination (↑a⁻¹ : K) * e
      · linear_combination (↑a⁻¹ : K) * b * e)
    (fun i hi => by
      simp only [smul_mul_assoc, mul_smul_comm, h.braid i hi])
    (fun i j hij => by simp only [smul_mul_assoc, mul_smul_comm, h.comm i j hij])

theorem rep_σ (h : Letters (a : K) b s) (i : Fin n) :
    rep h (σ K (b * ↑a⁻¹) n i) = (-(↑a⁻¹ : K)) • s i :=
  QOU.SchurWeyl.iwahoriLift_σ K _ n _ _ _ _ i

/-- **The sum over all ways to join `n + 1` strands**, one term for each permutation. -/
noncomputable def joinings (h : Letters (a : K) b s) : A :=
  ∑ w : Equiv.Perm (Fin (n + 1)), rep h (Tw K (b * ↑a⁻¹) n w)

theorem joinings_eq (h : Letters (a : K) b s) :
    joinings h = rep h (TrivialCentralIdempotent.x K (b * ↑a⁻¹) n) :=
  (map_sum (rep h) _ _).symm

theorem letter_eq (h : Letters (a : K) b s) (i : Fin n) :
    s i = (-(a : K)) • rep h (σ K (b * ↑a⁻¹) n i) := by
  rw [rep_σ, smul_smul, neg_mul_neg, Units.mul_inv, one_smul]

/-- **Every crossing is absorbed**, from the left. -/
theorem mul_joinings (h : Letters (a : K) b s) (i : Fin n) :
    s i * joinings h = (-b) • joinings h := by
  rw [letter_eq h i, joinings_eq, smul_mul_assoc, ← map_mul, TrivialCentralIdempotent.σ_mul_x,
    map_smul, smul_smul]
  congr 1
  linear_combination (-b) * a.mul_inv

/-- **Every crossing is absorbed**, from the right. -/
theorem joinings_mul (h : Letters (a : K) b s) (i : Fin n) :
    joinings h * s i = (-b) • joinings h := by
  rw [letter_eq h i, joinings_eq, mul_smul_comm, ← map_mul, TrivialCentralIdempotent.x_mul_σ,
    map_smul, smul_smul]
  congr 1
  linear_combination (-b) * a.mul_inv

/-- The factorial `[1] [2] ⋯ [m]` at the parameter `Q`, with `[k] = 1 + Q + ⋯ + Q^(k-1)`. -/
def fact (Q : K) (m : ℕ) : K := ∏ k ∈ Finset.range m, ∑ j ∈ Finset.range (k + 1), Q ^ j

/-- The sum of `Q` to the length, over all permutations, is the factorial. -/
theorem poincare_eq (Q : K) : TrivialCentralIdempotent.poincare K Q n = fact Q (n + 1) := by
  rw [fact, ← SymmetricGroupPoincare.sum_pow_length, TrivialCentralIdempotent.poincare]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [QOU.Hecke.Inversions.length_eq_invCount]
  rfl

/-- **The sum over all joinings is a multiple of a projection**: its square is the factorial
times itself. -/
theorem joinings_sq (h : Letters (a : K) b s) :
    joinings h * joinings h = fact (b * ↑a⁻¹) (n + 1) • joinings h := by
  rw [joinings_eq, ← map_mul, TrivialCentralIdempotent.x_mul_x, map_smul, poincare_eq]

/-- On an element that every crossing multiplies by `-b`, the sum is the factorial. -/
theorem joinings_mul_of_absorb (h : Letters (a : K) b s) {p : A}
    (hp : ∀ i, s i * p = (-b) • p) : joinings h * p = fact (b * ↑a⁻¹) (n + 1) • p := by
  have hσ : ∀ i, rep h (σ K (b * ↑a⁻¹) n i) * p = (b * ↑a⁻¹) • p := fun i => by
    rw [rep_σ, smul_mul_assoc, hp, smul_smul]; congr 1; ring
  have hw : ∀ (ω : List (Fin n)) (g : QOU.Hecke.IwahoriHecke K (b * ↑a⁻¹) n) (c : K),
      rep h g * p = c • p →
      rep h (ω.foldl (fun g i => σ K (b * ↑a⁻¹) n i * g) g) * p
        = ((b * ↑a⁻¹) ^ ω.length * c) • p := by
    intro ω
    induction ω with
    | nil => intro g c hg; simpa using hg
    | cons i ω ih =>
      intro g c hg
      rw [List.foldl_cons, ih _ ((b * ↑a⁻¹) * c) (by
        rw [map_mul, mul_assoc, hg, mul_smul_comm, hσ, smul_smul, mul_comm c]),
        List.length_cons]
      congr 1; ring
  rw [joinings, Finset.sum_mul, ← poincare_eq, TrivialCentralIdempotent.poincare, Finset.sum_smul]
  refine Finset.sum_congr rfl fun w _ => ?_
  have hlen : (reducedWord n w).length = (permCoxeterSystem n).length w := by
    have hred := reducedWord_isReduced n w
    rw [CoxeterSystem.IsReduced, wordProd_reducedWord] at hred
    exact hred.symm
  rw [Tw, TwOf, hw _ 1 1 (by simp), mul_one, hlen]

/-- **The sum is the factorial times the projection.** `p` is a projection on the antisymmetric
part: the crossings multiply it by `-b`, and it fixes what they multiply by `-b`. -/
theorem joinings_eq_smul (h : Letters (a : K) b s) {p : A} (hp : ∀ i, s i * p = (-b) • p)
    (fix : ∀ e : A, (∀ i, e * s i = (-b) • e) → e * p = e) :
    joinings h = fact (b * ↑a⁻¹) (n + 1) • p := by
  rw [← joinings_mul_of_absorb h hp, fix _ (joinings_mul h)]

/-- **Another shape is not reached.** If one crossing acts on `e` by the other eigenvalue `a`, then
`a + b` times the compression of `e` by the sum is zero. -/
theorem joinings_mul_other (h : Letters (a : K) b s) {e : A} (i : Fin n)
    (he : s i * e = (a : K) • e) : ((a : K) + b) • (joinings h * e) = 0 := by
  have t : joinings h * (s i * e) = (-b) • (joinings h * e) := by
    rw [← mul_assoc, joinings_mul, smul_mul_assoc]
  rw [he, mul_smul_comm] at t
  rw [add_smul, t]; module

end Algebra

section Strand

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The crossing of the strands `i` and `i + 1` among `n + 1` copies of `Y`. -/
def cross (Y : C) : ∀ n, Fin n → (copies Y (n + 1) ⟶ copies Y (n + 1))
  | n + 1, ⟨0, _⟩ => firstCrossing Y n
  | n + 1, ⟨i + 1, hi⟩ => Y ◁ cross Y n ⟨i, Nat.lt_of_succ_lt_succ hi⟩

theorem cross_crossing (Y : C) : ∀ n (i : Fin n), Crossing Y (n + 1) (cross Y n i)
  | n + 1, ⟨0, _⟩ => .first n
  | n + 1, ⟨i + 1, hi⟩ => .later (cross_crossing Y n ⟨i, Nat.lt_of_succ_lt_succ hi⟩)

theorem crossing_cross {Y : C} {k : ℕ} {g : copies Y k ⟶ copies Y k} (hg : Crossing Y k g) :
    ∀ n (e : k = n + 1), ∃ i, g = eqToHom (by rw [e]) ≫ cross Y n i ≫ eqToHom (by rw [e]) := by
  induction hg with
  | first k =>
    rintro n e
    obtain rfl : n = k + 1 := by omega
    exact ⟨⟨0, k.succ_pos⟩, by simp [cross, firstCrossing]⟩
  | @later k g h ih =>
    rintro n e
    obtain rfl : n = k := by omega
    cases n with
    | zero => cases h
    | succ n =>
      obtain ⟨⟨i, hi⟩, h'⟩ := ih n rfl
      exact ⟨⟨i + 1, Nat.succ_lt_succ hi⟩, by simpa [cross] using congrArg (Y ◁ ·) h'⟩

theorem cross_braid (Y : C) : ∀ n i (hi : i + 1 < n),
    cross Y n ⟨i, by omega⟩ ≫ cross Y n ⟨i + 1, hi⟩ ≫ cross Y n ⟨i, by omega⟩
      = cross Y n ⟨i + 1, hi⟩ ≫ cross Y n ⟨i, by omega⟩ ≫ cross Y n ⟨i + 1, hi⟩
  | n + 2, 0, _ => firstCrossing_braid Y n
  | n + 1, i + 1, hi => by
    simp only [cross, ← MonoidalCategory.whiskerLeft_comp]
    exact congrArg (Y ◁ ·) (cross_braid Y n i (Nat.lt_of_succ_lt_succ hi))

theorem cross_comm (Y : C) : ∀ n i j (hi : i < n) (hj : j < n), j + 2 ≤ i →
    cross Y n ⟨j, hj⟩ ≫ cross Y n ⟨i, hi⟩ = cross Y n ⟨i, hi⟩ ≫ cross Y n ⟨j, hj⟩
  | n + 2, i + 2, 0, hi, _, _ => firstCrossing_comm _
  | n + 1, i + 1, j + 1, hi, hj, h => by
    simp only [cross, ← MonoidalCategory.whiskerLeft_comp]
    exact congrArg (Y ◁ ·) (cross_comm Y n i j _ _ (by omega))

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C] {a : Rˣ} {b : R} {Y : C}

theorem cross_quad (h : TwoEigenvalues (a : R) b Y) : ∀ n i,
    cross Y n i ≫ cross Y n i = ((a : R) - b) • cross Y n i + ((a : R) * b) • 𝟙 _
  | n + 1, ⟨0, _⟩ => h.first n
  | n + 1, ⟨i + 1, hi⟩ => by
    simp only [cross]
    rw [← MonoidalCategory.whiskerLeft_comp, cross_quad h n]
    simp [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul]

/-- The crossings of a strand with two eigenvalues are letters in the endomorphisms of its
copies. -/
theorem strandLetters (h : TwoEigenvalues (a : R) b Y) (n : ℕ) :
    Letters (A := End (copies Y (n + 1))) (a : R) b (fun i => End.of (cross Y n i)) :=
  ⟨fun i => End.ext (cross_quad h n i),
    fun i hi => End.ext (cross_braid Y n i hi),
    fun i j hij => End.ext (cross_comm Y n i j i.2 j.2 hij)⟩

/-- **The sum over all ways to join `n + 1` copies of a strand is the factorial times the
antisymmetriser.** -/
theorem joinings_strand (h : TwoEigenvalues (a : R) b Y) {n : ℕ}
    (hu : ∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum (a : R) b i)) :
    (joinings (strandLetters h n)).asHom
      = fact (b * ↑a⁻¹) (n + 1) • antisymmetriser (a : R) b Y (n + 1) := by
  refine congrArg End.asHom (joinings_eq_smul (A := End (copies Y (n + 1))) (strandLetters h n)
    (p := End.of (antisymmetriser (a : R) b Y (n + 1))) (fun i => End.ext ?_) fun e he => End.ext ?_)
  · exact (isAntisymmetriser h hu).right _ (cross_crossing Y n i)
  · refine antisymmetriser_comp hu fun g hg => ?_
    obtain ⟨i, rfl⟩ := crossing_cross hg n rfl
    simpa using congrArg End.asHom (he i)

/-- **With trivial determinant the sum over all joinings factors through the empty strand.** -/
theorem joinings_volume (h : TwoEigenvalues (a : R) b Y) {n : ℕ}
    (hu : ∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum (a : R) b i))
    (S : VolumePair (a : R) b Y (n + 1)) :
    (joinings (strandLetters h n)).asHom = fact (b * ↑a⁻¹) (n + 1) • (S.vol ≫ S.covol) := by
  rw [joinings_strand h hu, S.vol_covol]

end Strand

section Neutral

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- **Every process inside a neutral body is an endomorphism of the empty strand.** -/
theorem volume_compress {B : C} (v : B ⟶ 𝟙_ C) (u : 𝟙_ C ⟶ B) (T : B ⟶ B) :
    (v ≫ u) ≫ T ≫ (v ≫ u) = v ≫ (u ≫ T ≫ v) ≫ u := by simp

variable [BraidedCategory C]

/-- **A state of `B` passes over and under every object alike.** -/
theorem state_over_eq_under {B : C} (u : 𝟙_ C ⟶ B) (X : C) :
    u ▷ X ≫ (β_ B X).hom = u ▷ X ≫ (β_ X B).inv := by
  rw [BraidedCategory.braiding_naturality_left, BraidedCategory.braiding_inv_naturality_left,
    braiding_tensorUnit_left, braiding_inv_tensorUnit_right]

/-- So the projection of a neutral body passes over and under every object alike. -/
theorem neutral_projection_over_eq_under {B : C} (v : B ⟶ 𝟙_ C) (u : 𝟙_ C ⟶ B) (X : C) :
    (v ≫ u) ▷ X ≫ (β_ B X).hom = (v ≫ u) ▷ X ≫ (β_ X B).inv := by
  rw [comp_whiskerRight, Category.assoc, Category.assoc, state_over_eq_under]

end Neutral

section Page

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand

universe v u w

/-- `q^j (1 + q⁻² + ⋯ + q^(-2 j)) = [j + 1]`. -/
theorem pow_mul_sum {K : Type*} [CommRing K] (q : Kˣ) : ∀ j : ℕ,
    (q : K) ^ j * ∑ i ∈ Finset.range (j + 1), ((↑q⁻¹ : K) ^ 2) ^ i = qnum (q : K) ↑q⁻¹ (j + 1)
  | 0 => by simp [qnum]
  | j + 1 => by
    have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
    rw [Finset.sum_range_succ', qnum, ← pow_mul_sum q j]
    simp only [pow_succ ((↑q⁻¹ : K) ^ 2), ← Finset.sum_mul]
    linear_combination (q : K) ^ j *
      (∑ i ∈ Finset.range (j + 1), ((↑q⁻¹ : K) ^ 2) ^ i) * (↑q⁻¹ : K) * e

/-- The factorial at `q⁻²` is `q^(-k (k - 1) / 2) [k]!`. -/
theorem fact_inv_sq {K : Type*} [CommRing K] (q : Kˣ) (k : ℕ) :
    fact ((↑q⁻¹ : K) ^ 2) k =
      (↑q⁻¹ : K) ^ (k * (k - 1) / 2) * ∏ j ∈ Finset.range k, qnum (q : K) ↑q⁻¹ (j + 1) := by
  rw [← Finset.sum_range_id_mul_two k |> fun h => (Nat.div_eq_of_eq_mul_left two_pos h.symm).symm,
    ← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib, fact]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [← pow_mul_sum, ← mul_assoc, ← mul_pow, Units.inv_mul, one_pow, one_mul]

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **Averages inside a body.** Composition is written in the order of the diagram.

1. If `P f P = c P` for a projection `P`, then `τ (P f) = c τ (P)` for every trace `τ`.
2. For a state `u` and `v` with `v ∘ u = 1`, the map `P = u ∘ v` is a projection, `P f P` is given by
   the endomorphism `v f u` of the empty strand, and `P` passes over and under every object alike.
3. For a Hecke strand with crossing `r g`, the sum over all joinings of `n + 1` copies is
   `q^(-k (k - 1) / 2) [k]!` times the antisymmetriser, `k = n + 1`. With trivial determinant the
   antisymmetriser factors through the empty strand.
4. The sum is zero on a map on which one crossing acts by `r q`. -/
theorem averages_inside_a_body :
    (∀ {B : C} (τ : (B ⟶ B) → R), (∀ (t : R) f, τ (t • f) = t * τ f) →
      (∀ f f' : B ⟶ B, τ (f ≫ f') = τ (f' ≫ f)) → ∀ {P f : B ⟶ B} {c : R}, P ≫ P = P →
      P ≫ f ≫ P = c • P → τ (P ≫ f) = c * τ P) ∧
    (∀ {B : C} (u : 𝟙_ C ⟶ B) (v : B ⟶ 𝟙_ C), u ≫ v = 𝟙 _ →
      (v ≫ u) ≫ (v ≫ u) = v ≫ u ∧
      (∀ f : B ⟶ B, (v ≫ u) ≫ f ≫ (v ≫ u) = v ≫ (u ≫ f ≫ v) ≫ u) ∧
      ∀ X : C, (v ≫ u) ▷ X ≫ (β_ B X).hom = (v ≫ u) ▷ X ≫ (β_ X B).inv) ∧
    ∀ (r q : Rˣ) (Y : C) (h : TwoEigenvalues ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) Y) (n : ℕ),
      (∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum (q : R) ↑q⁻¹ i)) →
      (joinings (strandLetters h n)).asHom =
          ((↑q⁻¹ : R) ^ ((n + 1) * (n + 1 - 1) / 2) *
            ∏ j ∈ Finset.range (n + 1), qnum (q : R) ↑q⁻¹ (j + 1)) •
            antisymmetriser ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) Y (n + 1) ∧
      (∀ S : VolumePair ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) Y (n + 1),
        antisymmetriser ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) Y (n + 1) = S.vol ≫ S.covol) ∧
      ∀ (i : Fin n) (e : copies Y (n + 1) ⟶ copies Y (n + 1)),
        e ≫ cross Y n i = (↑r * ↑q : R) • e → e ≫ (joinings (strandLetters h n)).asHom = 0 := by
  refine ⟨fun τ hs hc P f c hP hf => ?_, fun u v h => ⟨?_, volume_compress v u,
    neutral_projection_over_eq_under v u⟩, fun r q Y h n hu => ?_⟩
  · have t := congrArg τ hf
    rw [hs, hc, Category.assoc, hP, hc] at t
    exact t
  · rw [Category.assoc, ← Category.assoc u, h, Category.id_comp]
  have hq : ∀ i, qnum ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) (i + 1)
      = (r : R) ^ i * qnum (q : R) ↑q⁻¹ (i + 1) := by
    intro i
    induction i with
    | zero => simp [qnum]
    | succ i ih =>
      rw [qnum, ih, Units.val_mul, show qnum (q : R) ↑q⁻¹ (i + 1 + 1)
        = (q : R) ^ (i + 1) + ↑q⁻¹ * qnum (q : R) ↑q⁻¹ (i + 1) from rfl]
      ring
  have hu' : ∀ i, 0 < i → i ≤ n + 1 → IsUnit (qnum ((r * q : Rˣ) : R) (↑r * ↑q⁻¹ : R) i) := by
    rintro (_ | i) h0 hi
    · exact absurd h0 (lt_irrefl 0)
    · rw [hq]; exact (r.isUnit.pow i).mul (hu _ h0 hi)
  have hQ : (↑r * ↑q⁻¹ : R) * ↑(r * q)⁻¹ = (↑q⁻¹ : R) ^ 2 := by
    rw [mul_inv, Units.val_mul]
    linear_combination (↑q⁻¹ : R) ^ 2 * r.mul_inv
  refine ⟨by rw [joinings_strand h hu', hQ, fact_inv_sq], fun S => S.vol_covol.symm,
    fun i e he => ?_⟩
  have t := joinings_mul_other (A := End (copies Y (n + 1))) (strandLetters h n)
    (e := End.of e) i (End.ext (by simpa using he))
  have n0 : 0 < n := i.pos
  have h2 : IsUnit (((r * q : Rˣ) : R) + ↑r * ↑q⁻¹) := by
    have := hu' 2 two_pos (by omega)
    simpa [qnum] using this
  exact congrArg End.asHom ((h2.smul_eq_zero).1 t)

end Page

end QOU.BraidsAndKnots.SumOverJoinings
