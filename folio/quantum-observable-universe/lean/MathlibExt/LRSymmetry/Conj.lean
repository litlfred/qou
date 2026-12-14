import MathlibExt.LRSymmetry.Comm
import MathlibExt.LRSymmetry.SuperSwap
import MathlibExt.LRSymmetry.SuperBranch

/-!
# Conjugation symmetry of Littlewood–Richardson coefficients

`c^{ν'}_{λ'μ'} = c^ν_{λμ}` for the combinatorial coefficient `lrCoeff`.

Proof. Sum `eps(wt_x T + δ, λ + δ) · eps(wt_y T + δ, μ + δ)` over super
semistandard fillings `T` of `ν` by an alphabet of `n` even letters `x` and `n`
odd letters `y`. With the even block first, branching (`superSum_branch_EO`),
transposition and Stembridge's identity give `c^{ν'}_{λ'μ}`; with the odd block
first (`superSum_branch_OE`) they give `c^ν_{μ'λ}`. The two sums agree
(`superSum_block`), so `c^{ν'}_{λ'μ} = c^ν_{μ'λ}`; replacing `μ` by `μ'` and using
`lrCoeff_comm` gives the statement. This is the combinatorial shadow of the
involution `ω` of the ring of symmetric functions.

Ref: Macdonald (1995), I.5 Ex. 23 and I.9 (9.2); Berele–Regev (1987).
-/

namespace LittlewoodRichardson

open Finset

private theorem lr_le_transpose_iff {la nu : YoungDiagram} :
    la.transpose ≤ nu.transpose ↔ la ≤ nu := YoungDiagram.transpose_le_iff

/-- The even-first super sum is `c^{ν'}_{λ'μ}`. -/
private theorem superEO_eq (n : ℕ) (la mu nu : YoungDiagram)
    (hla : la.card ≤ n) (hmu : mu.card ≤ n) :
    superSum (blockEO n) nu ⊥ (fun w =>
        eps (shiftWt (fun i => w (Fin.castAdd n i))) (shiftWt (rowVec n la)) *
          eps (shiftWt (fun i => w (Fin.natAdd n i))) (shiftWt (rowVec n mu))) =
      (lrCoeff la.transpose mu nu.transpose : ℤ) := by
  rw [superSum_branch_EO nu (fun v => eps (shiftWt v) (shiftWt (rowVec n la)))
    (fun v => eps (shiftWt v) (shiftWt (rowVec n mu)))]
  have hterm : ∀ kappa ∈ subdiagrams nu,
      ssytSum n kappa ⊥ (fun v => eps (shiftWt v) (shiftWt (rowVec n la))) *
          ssytSum n nu.transpose kappa.transpose
            (fun v => eps (shiftWt v) (shiftWt (rowVec n mu))) =
        if kappa = la then (LRcount n nu.transpose la.transpose mu : ℤ) else 0 := by
    intro kappa hk
    rw [stembridge kappa ⊥ la bot_le hla,
      stembridge nu.transpose kappa.transpose mu
        (YoungDiagram.transpose_mono (mem_subdiagrams.mp hk)) hmu,
      LRcount_bot kappa la hla]
    split_ifs with h
    · subst h; simp
    · simp
  rw [sum_congr rfl hterm, sum_ite_eq']
  split_ifs with h
  · rw [lrCoeff_eq_LRcount (YoungDiagram.transpose_mono (mem_subdiagrams.mp h)) hmu]
  · rw [lrCoeff_eq_zero_of_not_le (fun h' => h (mem_subdiagrams.mpr
      (lr_le_transpose_iff.mp h')))]; simp

/-- The odd-first super sum is `c^ν_{μ'λ}`. -/
private theorem superOE_eq (n : ℕ) (la mu nu : YoungDiagram)
    (hla : la.card ≤ n) (hmu : mu.card ≤ n) :
    superSum (blockOE n) nu ⊥ (fun w =>
        eps (shiftWt (fun i => w (Fin.natAdd n i))) (shiftWt (rowVec n la)) *
          eps (shiftWt (fun i => w (Fin.castAdd n i))) (shiftWt (rowVec n mu))) =
      (lrCoeff mu.transpose la nu : ℤ) := by
  have hc : ∀ w : Fin (n + n) → ℕ,
      eps (shiftWt (fun i => w (Fin.natAdd n i))) (shiftWt (rowVec n la)) *
          eps (shiftWt (fun i => w (Fin.castAdd n i))) (shiftWt (rowVec n mu)) =
        eps (shiftWt (fun i => w (Fin.castAdd n i))) (shiftWt (rowVec n mu)) *
          eps (shiftWt (fun i => w (Fin.natAdd n i))) (shiftWt (rowVec n la)) :=
    fun _ => mul_comm _ _
  simp only [hc]
  rw [superSum_branch_OE nu (fun v => eps (shiftWt v) (shiftWt (rowVec n mu)))
    (fun v => eps (shiftWt v) (shiftWt (rowVec n la)))]
  have hterm : ∀ kappa ∈ subdiagrams nu,
      ssytSum n kappa.transpose ⊥ (fun v => eps (shiftWt v) (shiftWt (rowVec n mu))) *
          ssytSum n nu kappa (fun v => eps (shiftWt v) (shiftWt (rowVec n la))) =
        if kappa = mu.transpose then (LRcount n nu mu.transpose la : ℤ) else 0 := by
    intro kappa hk
    rw [stembridge kappa.transpose ⊥ mu bot_le hmu,
      stembridge nu kappa la (mem_subdiagrams.mp hk) hla,
      LRcount_bot kappa.transpose mu hmu]
    have : kappa.transpose = mu ↔ kappa = mu.transpose := by
      constructor
      · rintro rfl; rw [YoungDiagram.transpose_transpose]
      · rintro rfl; rw [YoungDiagram.transpose_transpose]
    by_cases h : kappa = mu.transpose
    · rw [if_pos (this.mpr h), if_pos h]; subst h; simp
    · rw [if_neg (fun h' => h (this.mp h')), if_neg h]; simp
  rw [sum_congr rfl hterm, sum_ite_eq']
  split_ifs with h
  · rw [lrCoeff_eq_LRcount (mem_subdiagrams.mp h) hla]
  · rw [lrCoeff_eq_zero_of_not_le (fun h' => h (mem_subdiagrams.mpr h'))]; simp

/-- `c^{ν'}_{λ'μ} = c^ν_{μ'λ}`. -/
theorem lrCoeff_transpose_left (la mu nu : YoungDiagram) :
    lrCoeff la.transpose mu nu.transpose = lrCoeff mu.transpose la nu := by
  set n := la.card + mu.card
  have hla : la.card ≤ n := Nat.le_add_right _ _
  have hmu : mu.card ≤ n := Nat.le_add_left _ _
  have key := superSum_block (n := n) nu ⊥ (fun x y =>
    eps (shiftWt x) (shiftWt (rowVec n la)) * eps (shiftWt y) (shiftWt (rowVec n mu)))
  rw [superEO_eq n la mu nu hla hmu, superOE_eq n la mu nu hla hmu] at key
  exact_mod_cast key

/-- **Conjugation symmetry of Littlewood–Richardson coefficients**:
    `c^{ν'}_{λ'μ'} = c^ν_{λμ}`. -/
theorem lrCoeff_transpose (la mu nu : YoungDiagram) :
    lrCoeff la.transpose mu.transpose nu.transpose = lrCoeff la mu nu := by
  rw [lrCoeff_transpose_left, YoungDiagram.transpose_transpose, lrCoeff_comm]

end LittlewoodRichardson
