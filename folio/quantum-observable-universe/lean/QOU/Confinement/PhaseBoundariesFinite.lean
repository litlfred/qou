import QOU.RealAlgebraic.Definable

/-!
# A confined particle has finitely many phase boundaries

The confinement semidefinite program at `q` asks for coefficients `c` such that every block
`∑ w, c w * ρ l w q` is a positive definite form, together with finitely many polynomial equations
in `c` over `K[q]` (the normalisation). The entries `ρ l w q i j` are rational functions of `q`,
written `d q * ρ l w q i j = N l w i j (q)` with a common denominator `d` that has no zero on the
generic locus `G`. Then strict feasibility is constant on every interval that avoids a finite
set (`exists_finite_phaseBoundaries`).

Positive definiteness is the condition `∀ x ≠ 0, 0 < x ⬝ M x`, so strict feasibility is one
existential and one universal block of quantifiers over a polynomial condition. After multiplication
by `d ^ 2` the Tarski–Seidenberg theorem (`QOU.RealAlgebraic.Definable`) applies.

The base `K` is an ordered commutative ring with the properties `OrderedLine`. The real case, with
the finite frontier, is `QOU.Transcendental.Confinement.PhaseBoundariesFinite`.
-/

open Polynomial QOU.RealAlgebraic

namespace QOU.Confinement

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {Λ W J : Type} [Finite Λ] [Fintype W] [Finite J] {n : Λ → Type} [∀ l, Fintype (n l)]

/-- Some `c` satisfies the equations `e j` and makes the quadratic form of every block
`∑ w, c w * ρ l w q` positive definite. -/
def StrictlyFeasible (ρ : ∀ l, W → K → n l → n l → K) (e : J → MvPolynomial W K[X]) (q : K) : Prop :=
  ∃ c : W → K, (∀ j, MvPolynomial.eval₂ (evalRingHom q) c (e j) = 0) ∧
    ∀ l, ∀ x : n l → K, x ≠ 0 → 0 < ∑ i, ∑ j, ∑ w, x i * x j * (c w * ρ l w q i j)

/-- Strict feasibility with polynomial entries is a definable condition on the parameter. -/
theorem isDefinable_strictlyFeasible (H : OrderedLine K) (N : ∀ l, W → n l → n l → K[X])
    (e : J → MvPolynomial W K[X]) :
    IsDefinable (A := K[X]) (K := K) Empty fun φ _ => ∃ c : W → K,
      (∀ j, MvPolynomial.eval₂ φ c (e j) = 0) ∧ ∀ l, ∀ x : n l → K, x ≠ 0 →
        0 < ∑ i, ∑ j, ∑ w, x i * x j * (c w * φ (N l w i j)) := by
  have h1 : ∀ l, IsDefinable (A := K[X]) (K := K) W fun φ c => ∀ x : n l → K, x ≠ 0 →
      0 < ∑ i, ∑ j, ∑ w, x i * x j * (c w * φ (N l w i j)) := fun l => by
    have h2 := (isDefinable_forall_finite (A := K[X]) (K := K) (σ := W ⊕ n l) fun i : n l =>
      isDefinable_eq_zero (MvPolynomial.X (Sum.inr i))).or
      (isDefinable_pos (A := K[X]) (K := K) (∑ i : n l, ∑ j : n l, ∑ w : W,
        MvPolynomial.X (Sum.inr i) * MvPolynomial.X (Sum.inr j) *
          (MvPolynomial.X (Sum.inl w) * MvPolynomial.C (N l w i j))))
    refine (h2.forall H).congr fun φ c => forall_congr' fun x => ?_
    simp only [MvPolynomial.eval₂_X, Sum.elim_inr, Sum.elim_inl, MvPolynomial.eval₂_sum,
      MvPolynomial.eval₂_mul, MvPolynomial.eval₂_C, ne_eq, funext_iff, Pi.zero_apply]
    tauto
  have h3 := ((isDefinable_forall_finite fun j => isDefinable_eq_zero (A := K[X]) (K := K) (e j)).and
    (isDefinable_forall_finite h1)).comp (Sum.inr : W → Empty ⊕ W)
  exact (h3.exists H W).congr fun φ y => Iff.rfl

/-- On `G`, strict feasibility agrees with a definable condition. -/
theorem exists_isDefinable (H : OrderedLine K) {G : Set K} {ρ : ∀ l, W → K → n l → n l → K}
    (N : ∀ l, W → n l → n l → K[X]) (d : K[X]) (hd : ∀ q ∈ G, d.eval q ≠ 0)
    (hρ : ∀ q ∈ G, ∀ l w i j, d.eval q * ρ l w q i j = (N l w i j).eval q)
    (e : J → MvPolynomial W K[X]) :
    ∃ S : (K[X] →+* K) → (Empty → K) → Prop, IsDefinable Empty S ∧
      ∀ q ∈ G, StrictlyFeasible ρ e q ↔ S (evalRingHom q) Empty.elim := by
  refine ⟨_, isDefinable_strictlyFeasible H (fun l w i j => d * N l w i j) e, fun q hq => ?_⟩
  refine exists_congr fun c => and_congr_right fun _ => forall_congr' fun l =>
    forall_congr' fun x => imp_congr_right fun _ => ?_
  have key : ∑ i, ∑ j, ∑ w, x i * x j * (c w * evalRingHom q (d * N l w i j)) =
      (d.eval q) ^ 2 * ∑ i, ∑ j, ∑ w, x i * x j * (c w * ρ l w q i j) := by
    simp only [Finset.mul_sum, coe_evalRingHom, eval_mul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun w _ => ?_
    rw [← hρ q hq]; ring
  rw [key, mul_pos_iff_of_pos_left (sq_pos_of_ne_zero (hd q hq))]

/-- **Finitely many phase boundaries.** Strict feasibility is constant between the points of a
finite set. -/
theorem exists_finite_phaseBoundaries (H : OrderedLine K) {G : Set K}
    {ρ : ∀ l, W → K → n l → n l → K}
    (N : ∀ l, W → n l → n l → K[X]) (d : K[X]) (hd : ∀ q ∈ G, d.eval q ≠ 0)
    (hρ : ∀ q ∈ G, ∀ l w i j, d.eval q * ρ l w q i j = (N l w i j).eval q)
    (e : J → MvPolynomial W K[X]) :
    ∃ B : Set K, B.Finite ∧ ∀ a ∈ G, ∀ b ∈ G, (∀ x ∈ B, ¬ (min a b ≤ x ∧ x ≤ max a b)) →
      (StrictlyFeasible ρ e a ↔ StrictlyFeasible ρ e b) := by
  obtain ⟨S, hS, h⟩ := exists_isDefinable H N d hd hρ e
  obtain ⟨B, hB, h'⟩ := exists_finite_boundary H hS
  exact ⟨B, hB, fun a ha b hb hab => by rw [h a ha, h b hb]; exact h' a b hab⟩

end QOU.Confinement
