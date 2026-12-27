import CompactQuantumMetrics.OqSLInvariantOperators
import QOU.BraidsAndKnots.WindingForm

/-!
# The winding form and the eigenforms of an invariant operator

The winding form of an oriented closed braid (`WindingForm.orientedForm`) is a matrix coefficient of
`O_q(SL_2)`. Let `Δ` be a linear operator on `O_q(SL_2)` that commutes with the left coaction and
preserves the right weights (`InvariantOperator`). The `q`-Laplacian is such an operator when the
calculus, the contact form and the inner product are left-invariant and invariant under the right
circle.

* If all strands run the same way, as for every knot, the winding form is an eigenform of `Δ`.
  This holds over every commutative ring.
* If `Δ 1 = 0`, the winding form of `T(2,n)` with antiparallel strands is a constant plus an
  eigenform, whenever its coefficient `μ` is a unit.
* If a polynomial of `Δ` whose roots have unit differences kills the winding form, the form is a sum
  of eigenforms, and each of them has the weight of the winding form (`winding_eigenforms`).

Over `ℝ` and `ℂ` a self-adjoint `Δ` satisfies the last hypothesis: see
`QOU.Transcendental.BraidsAndKnots.WindingParticles`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.WindingForm

open Finset AlgebraicSubstrate.OqMat ClosureReebWeight

theorem sum_wt : ∑ i, wt i = 0 := by decide

section Ring

variable {R : Type*} [CommRing R] {q : Rˣ}

theorem eq_const_of_sum_wt {m : ℕ} (u : ℤˣ) (e : Fin m → Fin 2)
    (h : ∑ k, wt (e k) = ∑ _k : Fin m, wt (label u)) : e = fun _ => label u := by
  have h1 : ∀ (u : ℤˣ) (i : Fin 2), u * wt i ≤ u * wt (label u) := by decide
  have h2 : ∀ (u : ℤˣ) (i : Fin 2), (u : ℤ) * wt i = u * wt (label u) → i = label u := by decide
  have h3 := (sum_eq_sum_iff_of_le (s := univ) fun k _ => h1 u (e k)).1 (by
    rw [← mul_sum, h, mul_sum])
  exact funext fun k => h2 u _ (h3 k (mem_univ k))

/-- **If all strands run the same way, the winding form is an eigenform.** -/
theorem parallel_eigenform (Δ : InvariantOperator R q wt sum_wt) {m : ℕ}
    (π : Equiv.Perm (Fin m)) (u : ℤˣ) :
    ∃ μ : R, Δ.toFun (orientedForm R q π fun _ => u) = μ • orientedForm R q π fun _ => u :=
  ⟨_, Δ.apply_const _ _ fun e he => eq_const_of_sum_wt u e he⟩

/-- **The winding form of a knot is an eigenform.** -/
theorem knot_eigenform (Δ : InvariantOperator R q wt sum_wt) {m : ℕ}
    (π : Equiv.Perm (Fin m)) [Subsingleton (Component π)] (o : Component π → ℤˣ) :
    ∃ μ : R, Δ.toFun (orientedForm R q π o) = μ • orientedForm R q π o := by
  rcases isEmpty_or_nonempty (Component π) with h | ⟨⟨c⟩⟩
  · obtain rfl : o = fun _ => 1 := funext fun x => h.elim x
    exact parallel_eigenform Δ π 1
  · obtain ⟨u, rfl⟩ : ∃ u, o = fun _ => u :=
      ⟨o c, funext fun x => congrArg o (Subsingleton.elim x c)⟩
    exact parallel_eigenform Δ π _

/-- **Two antiparallel strands.** If `Δ` kills the constants, the winding form satisfies
`Δ α = μ α + ν`. If `μ` is a unit, `α` is an eigenform with eigenvalue `μ` plus a constant. -/
theorem antiparallel_eigenform (Δ : InvariantOperator R q wt sum_wt) (h1 : Δ.toFun 1 = 0) {n : ℕ}
    (o : Component (t2Perm n) → ℤˣ) (ho : o (comp _ 0) = -o (comp _ 1)) :
    ∃ μ ν : R, Δ.toFun (orientedForm R q (t2Perm n) o) =
        μ • orientedForm R q (t2Perm n) o + ν • 1 ∧
      ∀ ρ : R, μ * ρ = 1 → Δ.toFun (orientedForm R q (t2Perm n) o + (ρ * ν) • 1) =
        μ • (orientedForm R q (t2Perm n) o + (ρ * ν) • 1) := by
  have h : ∃ μ ν : R, Δ.toFun (orientedForm R q (t2Perm n) o) =
      μ • orientedForm R q (t2Perm n) o + ν • 1 := by
    have hl : ∀ u : ℤˣ, label u = 1 - label (-u) := by decide
    have h2 : orientedForm R q (t2Perm n) o =
        slx R q 2 (label (o (comp _ 0))) (label (o (comp _ 0))) *
          slx R q 2 (1 - label (o (comp _ 0))) (1 - label (o (comp _ 0))) := by
      rw [ho, ← hl]
      simp only [orientedForm, closureForm, comp_apply]
      simp [strandProd, ho]
    rw [h2]
    exact Δ.apply_antiparallel (by decide) _
  obtain ⟨μ, ν, h⟩ := h
  refine ⟨μ, ν, h, fun ρ hρ => ?_⟩
  rw [map_add, map_smul, h1, h, smul_zero, add_zero, smul_add, smul_smul, ← mul_assoc, hρ, one_mul]

/-- An element in the row and of the right weight of the winding form has the weight of the winding
form, for every circle. -/
theorem lrWeight_of_rowWeight (r s : ℤ) {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ)
    {a : OqSL R q 2} (ha : a ∈ rowWeight R q wt sum_wt (fun k => label (o (comp π k)))
      (∑ k, wt (label (o (comp π (π k)))))) :
    a ∈ lrWeight R q r s ((r + s) * winding π o) := by
  have h := mem_of_rowWeight (hρ := sum_smul_wt r) (hκ' := sum_smul_wt s) s rfl ha
  simp only [Pi.smul_apply, wt_label, comp_apply, smul_eq_mul, ← mul_sum, ← add_mul] at h
  exact h

/-- **The winding form is a sum of eigenforms of its own weight**, over every commutative ring, if
the product of `Δ - μ` over a list of scalars with unit differences kills it. -/
theorem winding_eigenforms (Δ : InvariantOperator R q wt sum_wt) (r s : ℤ) {m : ℕ}
    (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ) (l : List R)
    (hl : l.Pairwise fun μ ν => IsUnit (ν - μ)) (h : Δ.Kills l (orientedForm R q π o)) :
    ∃ f : Fin l.length → OqSL R q 2, orientedForm R q π o = ∑ i, f i ∧
      ∀ i, Δ.toFun (f i) = l.get i • f i ∧ f i ∈ lrWeight R q r s ((r + s) * winding π o) := by
  obtain ⟨f, h1, h2⟩ := Δ.exists_eigenvector_sum l hl _ _ h
  exact ⟨f, h1, fun i => ⟨(h2 i).2, lrWeight_of_rowWeight r s π o (h2 i).1⟩⟩

/-- **Odd torus links are fermions.** If `r + s ≠ 0` and `n` is odd, the winding form of `T(2,n)` is
an eigenform with a part of non-zero weight, for either orientation. -/
theorem odd_eigenform [Nontrivial R] (Δ : InvariantOperator R q wt sum_wt) {r s : ℤ}
    (h : r + s ≠ 0) (n : ℕ) (hn : n % 2 = 1) (o : Component (t2Perm n) → ℤˣ) :
    (∃ μ : R, Δ.toFun (orientedForm R q (t2Perm n) o) = μ • orientedForm R q (t2Perm n) o) ∧
      neZeroPart (lrWeight R q r s) (orientedForm R q (t2Perm n) o) ≠ 0 := by
  haveI : Subsingleton (Component (t2Perm n)) := (Nat.card_eq_one_iff_unique.1
    ((t2_components n).trans (if_neg (by omega)))).1
  exact ⟨knot_eigenform Δ _ o, (fermion_boson_rule h n).1 hn o⟩

end Ring

end QOU.BraidsAndKnots.WindingForm
