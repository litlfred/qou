import MathlibExt.LRSymmetry.Stembridge
import MathlibExt.LRSymmetry.Branching
import MathlibExt.LRSymmetry.Straight

/-!
# Commutativity of Littlewood–Richardson coefficients

`c^ν_{λμ} = c^ν_{μλ}` for the combinatorial coefficient `lrCoeff`.

Proof. Take `n = |ν| + |λ| + |μ|` and sum
`eps(wt₁ T + δ, λ + δ) · eps(wt₂ T + δ, μ + δ)` over the semistandard fillings `T`
of `ν` by `Fin (n + n)`, where `wt₁`, `wt₂` are the two halves of the weight.
Branching (`ssytSum_branch`) and Stembridge's identity (`stembridge`, applied to
`κ` and to `ν / κ`) evaluate the sum to `Σ_{κ ≤ ν} [κ = λ] · #LR(ν/κ, μ)`, which
is `c^ν_{λμ}`. Exchanging the two halves of the alphabet leaves the sum
unchanged (`ssytSum_comp_perm`, from the Bender–Knuth involutions) and turns it
into the same expression for `(μ, λ)`, which is `c^ν_{μλ}`.

Ref: Stembridge (2002); Macdonald, *Symmetric Functions and Hall Polynomials*,
2nd ed. (1995), I.5 (the coproduct `s_ν(x, y) = Σ s_λ(x) s_{ν/λ}(y)`).
-/

namespace LittlewoodRichardson

open Finset

/-- The signed sum whose value is `c^ν_{λμ}`. -/
private def lrSignedSum (n : ℕ) (la mu nu : YoungDiagram) : ℤ :=
  ssytSum (n + n) nu ⊥ (fun w =>
    eps (shiftWt (fun i => w (Fin.castAdd n i))) (shiftWt (rowVec n la)) *
      eps (shiftWt (fun i => w (Fin.natAdd n i))) (shiftWt (rowVec n mu)))

private theorem lrSignedSum_eq (n : ℕ) (la mu nu : YoungDiagram)
    (hla : la.card ≤ n) (hmu : mu.card ≤ n) :
    lrSignedSum n la mu nu = (lrCoeff la mu nu : ℤ) := by
  unfold lrSignedSum
  rw [ssytSum_branch nu (fun v => eps (shiftWt v) (shiftWt (rowVec n la)))
    (fun v => eps (shiftWt v) (shiftWt (rowVec n mu)))]
  have hterm : ∀ kappa ∈ subdiagrams nu,
      ssytSum n kappa ⊥ (fun v => eps (shiftWt v) (shiftWt (rowVec n la))) *
          ssytSum n nu kappa (fun v => eps (shiftWt v) (shiftWt (rowVec n mu))) =
        if kappa = la then (LRcount n nu la mu : ℤ) else 0 := by
    intro kappa hk
    rw [stembridge kappa ⊥ la bot_le hla, stembridge nu kappa mu (mem_subdiagrams.mp hk) hmu,
      LRcount_bot kappa la hla]
    split_ifs with h
    · subst h; simp
    · simp
  rw [sum_congr rfl hterm, sum_ite_eq']
  split_ifs with h
  · rw [lrCoeff_eq_LRcount (mem_subdiagrams.mp h) hmu]
  · rw [lrCoeff_eq_zero_of_not_le (fun h' => h (mem_subdiagrams.mpr h'))]; simp

/-- **Commutativity of Littlewood–Richardson coefficients**:
    `c^ν_{λμ} = c^ν_{μλ}`. -/
theorem lrCoeff_comm (la mu nu : YoungDiagram) : lrCoeff la mu nu = lrCoeff mu la nu := by
  set n := la.card + mu.card
  have hla : la.card ≤ n := Nat.le_add_right _ _
  have hmu : mu.card ≤ n := Nat.le_add_left _ _
  have key : lrSignedSum n la mu nu = lrSignedSum n mu la nu := by
    unfold lrSignedSum
    rw [← ssytSum_comp_perm nu ⊥ (finAddFlip : Equiv.Perm (Fin (n + n)))]
    unfold ssytSum
    refine sum_congr rfl (fun T _ => ?_)
    simp only [Function.comp_apply, finAddFlip_apply_castAdd, finAddFlip_apply_natAdd]
    rw [mul_comm]
  have := (lrSignedSum_eq n la mu nu hla hmu).symm.trans
    (key.trans (lrSignedSum_eq n mu la nu hmu hla))
  exact_mod_cast this

end LittlewoodRichardson
