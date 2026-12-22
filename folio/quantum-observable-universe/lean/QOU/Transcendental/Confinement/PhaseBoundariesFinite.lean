import QOU.Transcendental.RealAlgebraic.Definable
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered

/-!
# A confined particle has finitely many phase boundaries

The confinement semidefinite program at `q` asks for coefficients `c` such that every block
`∑ w, c w • ρ l w q` is positive definite, together with finitely many polynomial equations in `c`
over `ℝ[q]` (the normalisation). The entries of the blocks are rational functions of `q` with a
common denominator `d` that has no zero on the open locus `G`. Then the set of `q ∈ G` where the
program is strictly feasible has finitely many boundary points in `G`, and strict feasibility is
constant on every interval that avoids a finite set (`finite_phaseBoundaries`).

Positive definiteness is written as `∀ x ≠ 0, 0 < x ⬝ M x`, so strict feasibility is one existential
and one universal block of quantifiers over a polynomial condition. After multiplication by `d ^ 2`
the Tarski–Seidenberg theorem (`QOU.Transcendental.RealAlgebraic.Definable`) applies.

The companion result, that the stability index is analytic on a non-degenerate phase, is in
`QOU.Transcendental.Confinement.StabilityIndexAnalytic`.
-/

open Polynomial Matrix QOU.RealAlgebraic

namespace QOU.Confinement

variable {Λ W J : Type} [Finite Λ] [Fintype W] [Finite J] {n : Λ → Type} [∀ l, Fintype (n l)]

/-- Some `c` satisfies the equations `e j` and makes every block positive definite. -/
def StrictlyFeasible (ρ : ∀ l, W → ℝ → Matrix (n l) (n l) ℝ) (e : J → MvPolynomial W ℝ[X])
    (q : ℝ) : Prop :=
  ∃ c : W → ℝ, (∀ j, MvPolynomial.eval₂ (evalRingHom q) c (e j) = 0) ∧
    ∀ l, (∑ w, c w • ρ l w q).PosDef

/-- Strict feasibility with polynomial entries is a definable condition on the parameter. -/
theorem isDefinable_strictlyFeasible (N : ∀ l, W → n l → n l → ℝ[X]) (e : J → MvPolynomial W ℝ[X]) :
    IsDefinable (A := ℝ[X]) (K := ℝ) Empty fun φ _ => ∃ c : W → ℝ,
      (∀ j, MvPolynomial.eval₂ φ c (e j) = 0) ∧ ∀ l, ∀ x : n l → ℝ, x ≠ 0 →
        0 < ∑ i, ∑ j, ∑ w, x i * x j * (c w * φ (N l w i j)) := by
  have h1 : ∀ l, IsDefinable (A := ℝ[X]) (K := ℝ) W fun φ c => ∀ x : n l → ℝ, x ≠ 0 →
      0 < ∑ i, ∑ j, ∑ w, x i * x j * (c w * φ (N l w i j)) := fun l => by
    have h2 := (isDefinable_forall_finite (A := ℝ[X]) (K := ℝ) (σ := W ⊕ n l) fun i : n l =>
      isDefinable_eq_zero (MvPolynomial.X (Sum.inr i))).or
      (isDefinable_pos (A := ℝ[X]) (K := ℝ) (∑ i : n l, ∑ j : n l, ∑ w : W,
        MvPolynomial.X (Sum.inr i) * MvPolynomial.X (Sum.inr j) *
          (MvPolynomial.X (Sum.inl w) * MvPolynomial.C (N l w i j))))
    refine (h2.forall polynomialIVT_real).congr fun φ c => forall_congr' fun x => ?_
    simp only [MvPolynomial.eval₂_X, Sum.elim_inr, Sum.elim_inl, MvPolynomial.eval₂_sum,
      MvPolynomial.eval₂_mul, MvPolynomial.eval₂_C, ne_eq, funext_iff, Pi.zero_apply]
    tauto
  have h3 := ((isDefinable_forall_finite fun j => isDefinable_eq_zero (A := ℝ[X]) (K := ℝ) (e j)).and
    (isDefinable_forall_finite h1)).comp (Sum.inr : W → Empty ⊕ W)
  exact (h3.exists polynomialIVT_real W).congr fun φ y => Iff.rfl

/-- Positive definiteness as a condition on the quadratic form in coordinates. -/
theorem posDef_iff_forall {m : Type} [Fintype m] {M : Matrix m m ℝ} (hM : M.IsHermitian) :
    M.PosDef ↔ ∀ x : m → ℝ, x ≠ 0 → 0 < ∑ i, ∑ j, x i * x j * M i j := by
  have : ∀ x : m → ℝ, star x ⬝ᵥ (M *ᵥ x) = ∑ i, ∑ j, x i * x j * M i j := fun x => by
    simp only [dotProduct, mulVec, star_trivial, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  simp only [PosDef, hM, true_and, this]

/-- On `G`, strict feasibility agrees with a definable condition. -/
theorem exists_isDefinable {G : Set ℝ} {ρ : ∀ l, W → ℝ → Matrix (n l) (n l) ℝ}
    (hh : ∀ l w q, (ρ l w q).IsHermitian) (N : ∀ l, W → n l → n l → ℝ[X]) (d : ℝ[X])
    (hd : ∀ q ∈ G, d.eval q ≠ 0)
    (hρ : ∀ q ∈ G, ∀ l w i j, ρ l w q i j = (N l w i j).eval q / d.eval q)
    (e : J → MvPolynomial W ℝ[X]) :
    ∃ S : (ℝ[X] →+* ℝ) → (Empty → ℝ) → Prop, IsDefinable Empty S ∧
      ∀ q ∈ G, StrictlyFeasible ρ e q ↔ S (evalRingHom q) Empty.elim := by
  refine ⟨_, isDefinable_strictlyFeasible (fun l w i j => d * N l w i j) e, fun q hq => ?_⟩
  refine exists_congr fun c => and_congr_right fun _ => forall_congr' fun l => ?_
  have hH : (∑ w, c w • ρ l w q).IsHermitian := by
    rw [IsHermitian, conjTranspose_sum]
    exact Finset.sum_congr rfl fun w _ => by rw [conjTranspose_smul, hh l w q, star_trivial]
  rw [posDef_iff_forall hH]
  refine forall_congr' fun x => imp_congr_right fun _ => ?_
  have h0 := hd q hq
  have key : ∑ i, ∑ j, ∑ w, x i * x j * (c w * evalRingHom q (d * N l w i j)) =
      (d.eval q) ^ 2 * ∑ i, ∑ j, x i * x j * (∑ w, c w • ρ l w q) i j := by
    simp only [Finset.mul_sum, sum_apply, smul_apply, smul_eq_mul, coe_evalRingHom, eval_mul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun w _ => ?_
    rw [hρ q hq]; field_simp
  rw [key, mul_pos_iff_of_pos_left (by positivity)]

/-- **Finitely many phase boundaries.** -/
theorem finite_phaseBoundaries {G : Set ℝ} (hG : IsOpen G)
    {ρ : ∀ l, W → ℝ → Matrix (n l) (n l) ℝ}
    (hh : ∀ l w q, (ρ l w q).IsHermitian) (N : ∀ l, W → n l → n l → ℝ[X]) (d : ℝ[X])
    (hd : ∀ q ∈ G, d.eval q ≠ 0)
    (hρ : ∀ q ∈ G, ∀ l w i j, ρ l w q i j = (N l w i j).eval q / d.eval q)
    (e : J → MvPolynomial W ℝ[X]) :
    (frontier {q ∈ G | StrictlyFeasible ρ e q} ∩ G).Finite ∧
      ∃ B : Set ℝ, B.Finite ∧ ∀ a ∈ G, ∀ b ∈ G, (∀ x ∈ B, ¬ (min a b ≤ x ∧ x ≤ max a b)) →
        (StrictlyFeasible ρ e a ↔ StrictlyFeasible ρ e b) := by
  obtain ⟨S, hS, h⟩ := exists_isDefinable hh N d hd hρ e
  constructor
  · refine (finite_frontier hS).subset ?_
    have : {q ∈ G | StrictlyFeasible ρ e q} = {q | S (evalRingHom q) Empty.elim} ∩ G := by
      ext q; exact ⟨fun ⟨h1, h2⟩ => ⟨(h q h1).1 h2, h1⟩, fun ⟨h1, h2⟩ => ⟨h2, (h q h2).2 h1⟩⟩
    rw [this, frontier_inter_open_inter hG]
    exact Set.inter_subset_left
  · obtain ⟨B, hB, h'⟩ := exists_finite_boundary polynomialIVT_real hS
    exact ⟨B, hB, fun a ha b hb hab => by rw [h a ha, h b hb]; exact h' a b hab⟩

end QOU.Confinement
