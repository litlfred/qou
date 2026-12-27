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
* If `Δ` is self-adjoint for an inner product, every winding form is a finite sum of eigenforms
  with real eigenvalues, and each of them has the weight of the winding form.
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

end Ring

section Spectral

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜ˣ}

/-- **The winding form is a sum of eigenforms of its own weight.** Let `Δ` be an invariant operator
on `O_q(SL_2)` that is self-adjoint for an inner product. Then the winding form of every oriented
closed braid is a finite sum of eigenforms of `Δ` with real eigenvalues, and each eigenform has
weight `r + s` times the winding. -/
theorem winding_eigenforms (Δ : InvariantOperator 𝕜 q wt sum_wt)
    (B : InnerProductSpace.Core 𝕜 (OqSL 𝕜 q 2))
    (hΔ : ∀ x y, B.inner (Δ.toFun x) y = B.inner x (Δ.toFun y)) (r s : ℤ) {m : ℕ}
    (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ) :
    ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q π o = ∑ μ ∈ S, f μ ∧
      ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧
        f μ ∈ lrWeight 𝕜 q r s ((r + s) * winding π o) := by
  obtain ⟨S, f, h1, h2⟩ := Δ.exists_eigenvector_sum B hΔ (fun k => label (o (comp π k)))
    fun k => label (o (comp π (π k)))
  refine ⟨S, f, h1, fun μ hμ => ⟨(h2 μ hμ).2, ?_⟩⟩
  have h3 := mem_of_rowWeight (hρ := sum_smul_wt r) (hκ' := sum_smul_wt s) s rfl (h2 μ hμ).1
  simp only [Pi.smul_apply, wt_label, comp_apply, smul_eq_mul, ← mul_sum, ← add_mul] at h3
  exact h3

-- Ref: [leitner2026]
/-- **The winding form as a particle** (`prop:winding-eigenforms`). Let `Δ` be an invariant operator
on `O_q(SL_2)` that is self-adjoint for an inner product, and let the circle act with weight `r`
times the left plus `s` times the right.

1. The winding form of every oriented closed braid is a finite sum of eigenforms with real
   eigenvalues, each of weight `r + s` times the winding.
2. The winding form of a knot is an eigenform.
3. If `r + s ≠ 0` and `n` is odd, the winding form of `T(2,n)` is an eigenform with a part of
   non-zero weight, for either orientation.
4. For the antiparallel orientations of `T(2,n)`, all those eigenforms have weight zero. -/
theorem winding_particles (Δ : InvariantOperator 𝕜 q wt sum_wt)
    (B : InnerProductSpace.Core 𝕜 (OqSL 𝕜 q 2))
    (hΔ : ∀ x y, B.inner (Δ.toFun x) y = B.inner x (Δ.toFun y)) (r s : ℤ) :
    (∀ {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ),
      ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q π o = ∑ μ ∈ S, f μ ∧
        ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧
          f μ ∈ lrWeight 𝕜 q r s ((r + s) * winding π o)) ∧
    (∀ {m : ℕ} (π : Equiv.Perm (Fin m)), closureComponents π = 1 → ∀ o : Component π → ℤˣ,
      ∃ μ : 𝕜, Δ.toFun (orientedForm 𝕜 q π o) = μ • orientedForm 𝕜 q π o) ∧
    (r + s ≠ 0 → ∀ n : ℕ, n % 2 = 1 → ∀ o,
      (∃ μ : 𝕜, Δ.toFun (orientedForm 𝕜 q (t2Perm n) o) = μ • orientedForm 𝕜 q (t2Perm n) o) ∧
        neZeroPart (lrWeight 𝕜 q r s) (orientedForm 𝕜 q (t2Perm n) o) ≠ 0) ∧
    ∀ (n : ℕ) (o : Component (t2Perm n) → ℤˣ), o (comp _ 0) = -o (comp _ 1) →
      ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q (t2Perm n) o = ∑ μ ∈ S, f μ ∧
        ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧ f μ ∈ lrWeight 𝕜 q r s 0 := by
  have hk : ∀ {m : ℕ} (π : Equiv.Perm (Fin m)), closureComponents π = 1 →
      ∀ o : Component π → ℤˣ,
        ∃ μ : 𝕜, Δ.toFun (orientedForm 𝕜 q π o) = μ • orientedForm 𝕜 q π o := by
    intro m π h o
    haveI : Subsingleton (Component π) := (Nat.card_eq_one_iff_unique.1 h).1
    exact knot_eigenform Δ π o
  refine ⟨fun π o => winding_eigenforms Δ B hΔ r s π o, hk, fun h n hn o => ⟨hk _ ?_ o, ?_⟩, ?_⟩
  · rw [t2_components, if_neg (by omega)]
  · exact (fermion_boson_rule h n).1 hn o
  · intro n o ho
    have h := winding_eigenforms Δ B hΔ r s (t2Perm n) o
    rwa [((t2_weight n).2.2 o).2 ho, mul_zero] at h

end Spectral

end QOU.BraidsAndKnots.WindingForm
