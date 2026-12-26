import HeckeTemperleyLieb.TLPathModel
import QOU.BraidsAndKnots.JonesRepBaseChange

/-!
# Positivity of the Markov trace after an extension of the base ring

Let `φ : K → C` be a homomorphism from an ordered commutative ring `K` to a commutative ring `C`
with an involution that fixes the image of `K`, and let `C = K + K i` with `i² = −1` and `i`
anti-invariant (for example `ℝ → ℂ`).

* `tau_mapTL_tower`: the Markov trace over `C` of an element that comes from `K` is the image of its
  Markov trace over `K`;
* `positive_of_base`: if the Markov trace over `K` is positive, so is the one over `C`;
* `positive_of_graph`: the Markov trace over `C` is positive when the loop value comes from an
  eigenvalue of a finite graph over `K` whose eigenvector is a vector of squares of units.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov QOU.MathlibExt.TemperleyLiebPath
open Finset

variable {K C : Type*} [CommRing K] [CommRing C] {φ : K →+* C}

/-- The Markov trace over `C` of an element from `K` is the image of its Markov trace over `K`. -/
theorem tau_mapTL_tower {δ ε : K} {δ' ε' : C} (h : φ δ = δ') (h' : φ ε = ε') (T : MarkovTower δ' ε')
    (S : MarkovTower δ ε) : ∀ (n : ℕ) (x : TLFin K δ n), T.τ n (mapTL φ h n x) = φ (S.τ n x)
  | 0, x => by
    have hx := mul_eq_aug_smul (p := (1 : TLFin K δ 0)) (fun i => i.elim0) x
    rw [one_mul] at hx
    rw [hx, mapTL_smul, map_one, map_smul, map_smul, T.tr_one, S.tr_one, smul_eq_mul, smul_eq_mul, map_mul, map_one]
  | n + 1, x => by
    refine tau_mem_jones n (fun x => T.τ (n + 1) (mapTL φ h (n + 1) x) = φ (S.τ (n + 1) x))
      (fun x y hx hy => ?_) (fun c x hx => ?_) (fun x => ?_) (fun a b => ?_) x <;> beta_reduce at *
    · rw [map_add, map_add, map_add, map_add, hx, hy]
    · rw [mapTL_smul, map_smul, map_smul, hx, smul_eq_mul, smul_eq_mul, map_mul]
    · rw [mapTL_incl, T.tr_incl, S.tr_incl, tau_mapTL_tower h h' T S n]
    · rw [map_mul (mapTL φ h (n + 1)), map_mul (mapTL φ h (n + 1)), mapTL_e, mapTL_incl, mapTL_incl,
        tau_incl_last_incl, tau_incl_last_incl, ← map_mul, tau_mapTL_tower h h' T S n, map_mul φ, h']

variable [StarRing C]

/-- The change of rings commutes with the reversal of words. -/
theorem rev_mapTL [StarRing K] (hφ : ∀ a, star (φ a) = φ (star a)) {δ : K} {δ' : C} (h : φ δ = δ') (hδ : star δ = δ)
    (hδ' : star δ' = δ') {n : ℕ} (x : TLFin K δ n) : rev hδ' (mapTL φ h n x) = mapTL φ h n (rev hδ x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [mapTL_e, rev_e, rev_e, mapTL_e]
  | algebraMap r =>
    rw [rev_algebraMap, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, mapTL_smul, mapTL_smul, map_one,
      ← hφ, ← Algebra.algebraMap_eq_smul_one, rev_algebraMap, Algebra.algebraMap_eq_smul_one]
  | add y z _ _ hy hz => simp only [map_add, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, rev_mul, rev_mul, map_mul, hy, hz]

omit [StarRing C] in
/-- Every element of the algebra over `C = K + K i` is `a + i b` with `a`, `b` from `K`. -/
theorem exists_mapTL {i : C} (hi : i * i = -1) (hC : ∀ c : C, ∃ a b : K, c = φ a + φ b * i) {δ : K} {δ' : C}
    (h : φ δ = δ') {n : ℕ} (x : TLFin C δ' n) : ∃ a b : TLFin K δ n, x = mapTL φ h n a + i • mapTL φ h n b := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨j, rfl⟩ := hy; exact ⟨e K δ adjFin j, 0, by simp⟩
  | algebraMap r =>
    obtain ⟨a, b, rfl⟩ := hC r
    refine ⟨a • 1, b • 1, ?_⟩
    rw [mapTL_smul, mapTL_smul, map_one, Algebra.algebraMap_eq_smul_one, smul_smul, ← add_smul, mul_comm i]
  | add y z _ _ hy hz =>
    obtain ⟨a, b, rfl⟩ := hy; obtain ⟨c, d, rfl⟩ := hz
    exact ⟨a + c, b + d, by simp only [map_add, smul_add]; abel⟩
  | mul y z _ _ hy hz =>
    obtain ⟨a, b, rfl⟩ := hy; obtain ⟨c, d, rfl⟩ := hz
    refine ⟨a * c - b * d, a * d + b * c, ?_⟩
    simp only [map_add, map_sub, map_mul, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul, hi]
    module

variable [PartialOrder C] [IsOrderedRing C]

/-- **Positivity after an extension of the base ring**: the Markov trace over `C = K + K i` is
positive when the one over `K` is. -/
theorem positive_of_base [StarRing K] [TrivialStar K] [PartialOrder K] (hφ : ∀ a, star (φ a) = φ a)
    (hpos : ∀ a, 0 ≤ a → 0 ≤ φ a) {i : C} (hi : i * i = -1) (his : star i = -i)
    (hC : ∀ c : C, ∃ a b : K, c = φ a + φ b * i) {δ ε : K} {δ' ε' : C} (h : φ δ = δ') (h' : φ ε = ε')
    (T : MarkovTower δ' ε') (hδ' : star δ' = δ') (S : MarkovTower δ ε) {n : ℕ} (hS : Positive S (star_trivial δ) n) :
    Positive T hδ' n := by
  intro x
  obtain ⟨a, b, rfl⟩ := exists_mapTL hi hC h x
  have hab : S.τ n (rev (star_trivial δ) b * a) = S.τ n (rev (star_trivial δ) a * b) := by
    have := tau_rev S (star_trivial δ) (star_trivial ε) n (rev (star_trivial δ) a * b)
    rwa [rev_mul, rev_rev, star_trivial] at this
  have hr (y : TLFin K δ n) : rev hδ' (mapTL φ h n y) = mapTL φ h n (rev (star_trivial δ) y) :=
    rev_mapTL (fun a => by rw [hφ, star_trivial]) h _ hδ' y
  have e : T.τ n (rev hδ' (mapTL φ h n a + i • mapTL φ h n b) * (mapTL φ h n a + i • mapTL φ h n b))
      = φ (S.τ n (rev (star_trivial δ) a * a)) + φ (S.τ n (rev (star_trivial δ) b * b)) := by
    simp only [map_add, rev_smul, hr, his, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_smul,
      ← map_mul, tau_mapTL_tower h h' T S, smul_eq_mul, hab]
    linear_combination -φ (S.τ n (rev (star_trivial δ) b * b)) * hi
  rw [e]
  exact add_nonneg (hpos _ (hS a)) (hpos _ (hS b))

/-- **Positivity from a graph**: the Markov trace over `C = K + K i` is positive when the loop value
is the eigenvalue `δ` of a finite graph over the ordered ring `K`, with an eigenvector `ν²` for
units `ν`. -/
theorem positive_of_graph [StarRing K] [TrivialStar K] [LinearOrder K] [IsStrictOrderedRing K]
    (hφ : ∀ a, star (φ a) = φ a) (hpos : ∀ a, 0 ≤ a → 0 ≤ φ a) {i : C} (hi : i * i = -1) (his : star i = -i)
    (hC : ∀ c : C, ∃ a b : K, c = φ a + φ b * i) {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
    [DecidableRel A] (hA : ∀ a b, A a b → A b a) {ν ν' : V → K} (hν : ∀ a, ν a * ν' a = 1) {δ ε : K}
    (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) (v₀ : V) (hδ : δ * ε = 1) (hε : 0 ≤ ε) {δ' ε' : C}
    (h : φ δ = δ') (h' : δ' * ε' = 1) (T : MarkovTower δ' ε') (hδ' : star δ' = δ') (n : ℕ) : Positive T hδ' n :=
  positive_of_base hφ hpos hi his hC h (by
    have e : δ' * φ ε = 1 := by rw [← h, ← map_mul, hδ, map_one]
    linear_combination ε' * e - φ ε * h') T hδ' (pathTower hA hν heig v₀ hδ) (positive_pathTower hA hν heig v₀ hδ hε n)

end QOU.LinkCarrier
