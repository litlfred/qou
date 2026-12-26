import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge
import MathlibExt.DividedPowerHurwitzRing

/-!
# Chen signatures in divided powers, over a commutative ring (DP-7)

Bean `qou-wka6` (milestone `qou-ifwe`). Owner ruling 2026-12-07: "No fractions. Lots doing
divided powers. Follow corpus".

The Chen signature of a linear segment `x : α → K` is `segmentSig x w = wordProd x w / |w|!`, and
`ChenMultiplicativeIntegralBridge` proves it shuffle-group-like over a field of characteristic
zero. The factorial is a divided power. Here the signature is carried in divided-power
coordinates `S̃(w) = |w|! · S(w)`, over any commutative ring `R`, with no division:

* `IsShuffleGroupLikeDP S̃`: `S̃ [] = 1` and `⟨S̃, u ⧢ v⟩ = C(|u| + |v|, |u|) · S̃ u · S̃ v`.
  This is `Δ_sh S = S ⊗ S` read in divided powers.
* `chenSigMulDP F G w = ∑_k C(|w|, k) · F (w_{<k}) · G (w_{≥k})`: Chen's path concatenation,
  the binomial (Hurwitz) deconcatenation product.
* `isShuffleGroupLikeDP_wordProd`: the segment `wordProd x` is DP group-like
  (from `shuffleEval_wordProd`).
* `IsShuffleGroupLikeDP.chenSigMulDP`: DP group-likeness is closed under concatenation.
* `isShuffleGroupLikeDP_piecewiseLinearDP`: so every piecewise-linear path signature is
  DP group-like.
* `piecewiseLinearSigDP_eq_factorial_mul`: over a `ℚ`-algebra the DP signature is `|w|!` times
  the Chen signature `piecewiseLinearSig`.

**Method (corpus divided powers).** `hurwitzLift S̃ w = C (S̃ w) · γ_{|w|}` puts the word length
into the divided-power basis `γ_n = u^{[n]}` of the Hurwitz ring
`MathlibExt.DividedPowerHurwitzRing.HurwitzSeries R`, where `γ_i γ_j = C(i + j, i) γ_{i+j}`.
Under the lift, DP group-likeness is plain group-likeness
(`hurwitzLift_isShuffleGroupLike_iff`) and `chenSigMulDP` is plain `chenSigMul`
(`chenSigMul_hurwitzLift`). So the closure theorem is the existing
`IsShuffleGroupLike.chenSigMul`, applied over the ring `HurwitzSeries R`.
-/

namespace QOU.Torsion.ChenMultiplicativeIntegralBridge

open MathlibExt.DividedPowerHurwitzRing
open MathlibExt.DividedPowerHurwitzRing.HurwitzSeries

section ChenDividedPower

variable {α R : Type*} [CommRing R]

/-- **Divided-power group-like signature.** `S̃ [] = 1` and
`⟨S̃, u ⧢ v⟩ = C(|u| + |v|, |u|) · S̃ u · S̃ v`: the condition `Δ_sh S = S ⊗ S` on
`S(w) = S̃(w) / |w|!`, stated with the factorials cleared. -/
def IsShuffleGroupLikeDP (S : List α → R) : Prop :=
  S [] = 1 ∧ ∀ u v : List α,
    shuffleEval S u v = (Nat.choose (u.length + v.length) u.length : R) * S u * S v

/-- **Divided-power Chen concatenation** `(F ⋆ G)(w) = ∑_k C(|w|, k) · F(w_{<k}) · G(w_{≥k})`. -/
def chenSigMulDP (F G : List α → R) (w : List α) : R :=
  ∑ k ∈ Finset.range (w.length + 1),
    (Nat.choose w.length k : R) * F (w.take k) * G (w.drop k)

/-- Put the word length into the divided-power basis: `hurwitzLift S w = C (S w) · γ_{|w|}`. -/
def hurwitzLift (S : List α → R) (w : List α) : HurwitzSeries R :=
  C (S w) * dpGamma w.length

/-- Coefficient extraction as an additive map. -/
private def coeffHom (n : ℕ) : HurwitzSeries R →+ R where
  toFun f := f.coeff n
  map_zero' := rfl
  map_add' _ _ := rfl

private theorem C_mul_C (a b : R) : (C a * C b : HurwitzSeries R) = C (a * b) := by
  ext n
  rw [coeff_C_mul]
  by_cases h : n = 0 <;> simp [h]

theorem coeff_hurwitzLift (S : List α → R) (w : List α) (n : ℕ) :
    (hurwitzLift S w).coeff n = if n = w.length then S w else 0 := by
  rw [hurwitzLift, coeff_C_mul, coeff_dpGamma]
  split_ifs <;> simp

/-- `C a γ_i · C b γ_j = C(C(i + j, i) a b) γ_{i+j}`, read off on coefficients. -/
private theorem coeff_lift_mul (a b : R) (i j n : ℕ) :
    ((C a * dpGamma i) * (C b * dpGamma j) : HurwitzSeries R).coeff n =
      if n = i + j then (Nat.choose (i + j) i : R) * a * b else 0 := by
  have h : ((C a * dpGamma i) * (C b * dpGamma j) : HurwitzSeries R) =
      C a * (C b * (dpGamma i * dpGamma j)) := by ring
  rw [h, dpGamma_mul_dpGamma, coeff_C_mul, coeff_C_mul, coeff_C_mul, coeff_dpGamma]
  split_ifs <;> ring

private theorem length_of_mem_shuffles :
    ∀ (p q z : List α), z ∈ shuffles p q → z.length = p.length + q.length := by
  intro p
  induction p with
  | nil => intro q z hz; simp [shuffles] at hz; subst hz; simp
  | cons a p ihp =>
    intro q
    induction q with
    | nil => intro z hz; simp [shuffles] at hz; subst hz; simp
    | cons b q ihq =>
      intro z hz
      simp only [shuffles, List.mem_append, List.mem_map] at hz
      rcases hz with ⟨z', hz', rfl⟩ | ⟨z', hz', rfl⟩
      · have := ihp (b :: q) z' hz'; simp at this ⊢; omega
      · have := ihq z' hz'; simp at this ⊢; omega

theorem coeff_shuffleEval_hurwitzLift (S : List α → R) (u v : List α) (n : ℕ) :
    (shuffleEval (hurwitzLift S) u v).coeff n =
      if n = u.length + v.length then shuffleEval S u v else 0 := by
  have hmap := map_list_sum (coeffHom (R := R) n) ((shuffles u v).map (hurwitzLift S))
  change ((shuffles u v).map (hurwitzLift S)).sum.coeff n = _
  change coeffHom n _ = _ at hmap ⊢
  rw [hmap, List.map_map]
  have hcongr : (shuffles u v).map (coeffHom (R := R) n ∘ hurwitzLift S) =
      (shuffles u v).map (fun w => if n = u.length + v.length then S w else 0) := by
    refine List.map_congr_left fun w hw => ?_
    change (hurwitzLift S w).coeff n = _
    rw [coeff_hurwitzLift, length_of_mem_shuffles u v w hw]
  rw [hcongr]
  split_ifs
  · rfl
  · simp

/-- **Under the Hurwitz lift, divided-power group-likeness is group-likeness.** -/
theorem hurwitzLift_isShuffleGroupLike_iff (S : List α → R) :
    IsShuffleGroupLike (hurwitzLift S) ↔ IsShuffleGroupLikeDP S := by
  constructor
  · rintro ⟨h0, h⟩
    refine ⟨?_, fun u v => ?_⟩
    · have := congrArg (fun f : HurwitzSeries R => f.coeff 0) h0
      simpa [coeff_hurwitzLift] using this
    · have := congrArg (fun f : HurwitzSeries R => f.coeff (u.length + v.length)) (h u v)
      simp only [coeff_shuffleEval_hurwitzLift, hurwitzLift, coeff_lift_mul, if_true] at this
      exact this
  · rintro ⟨h0, h⟩
    refine ⟨?_, fun u v => ?_⟩
    · ext n
      rw [coeff_hurwitzLift, h0]
      by_cases hn : n = 0 <;> simp [hn]
    · ext n
      rw [coeff_shuffleEval_hurwitzLift]
      change _ = ((C (S u) * dpGamma u.length) * (C (S v) * dpGamma v.length)).coeff n
      rw [coeff_lift_mul, h u v]

/-- **Under the Hurwitz lift, binomial concatenation is Chen concatenation.** -/
theorem chenSigMul_hurwitzLift (F G : List α → R) :
    chenSigMul (hurwitzLift F) (hurwitzLift G) = hurwitzLift (chenSigMulDP F G) := by
  funext w
  ext n
  have hsum := map_sum (coeffHom (R := R) n)
    (fun k => hurwitzLift F (w.take k) * hurwitzLift G (w.drop k)) (Finset.range (w.length + 1))
  change coeffHom n (chenSigMul (hurwitzLift F) (hurwitzLift G) w) = _
  unfold chenSigMul
  rw [hsum, coeff_hurwitzLift]
  have hterm : ∀ k ∈ Finset.range (w.length + 1),
      coeffHom (R := R) n (hurwitzLift F (w.take k) * hurwitzLift G (w.drop k)) =
        if n = w.length then
          (Nat.choose w.length k : R) * F (w.take k) * G (w.drop k) else 0 := by
    intro k hk
    have hk' : k ≤ w.length := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    change ((C (F (w.take k)) * dpGamma (w.take k).length) *
      (C (G (w.drop k)) * dpGamma (w.drop k).length) : HurwitzSeries R).coeff n = _
    rw [coeff_lift_mul, List.length_take, List.length_drop, min_eq_left hk',
      Nat.add_sub_cancel' hk']
  rw [Finset.sum_congr rfl hterm]
  split_ifs
  · rfl
  · simp

/-- The trivial signature lifts to the trivial signature. -/
theorem hurwitzLift_chenSigOne :
    hurwitzLift (chenSigOne : List α → R) = chenSigOne := by
  funext w
  ext n
  rw [coeff_hurwitzLift]
  cases w with
  | nil => by_cases hn : n = 0 <;> simp [chenSigOne, hn]
  | cons a w => simp [chenSigOne]

theorem isShuffleGroupLikeDP_one : IsShuffleGroupLikeDP (chenSigOne : List α → R) := by
  rw [← hurwitzLift_isShuffleGroupLike_iff, hurwitzLift_chenSigOne]
  exact isShuffleGroupLike_one

/-- **A linear segment is DP group-like over any commutative ring**: `wordProd x` is the
segment signature `wordProd x w / |w|!` in divided-power coordinates. -/
theorem isShuffleGroupLikeDP_wordProd (x : α → R) : IsShuffleGroupLikeDP (wordProd x) :=
  ⟨rfl, shuffleEval_wordProd x⟩

/-- **Chen's concatenation theorem in divided powers, over any commutative ring.** -/
theorem IsShuffleGroupLikeDP.chenSigMulDP {S₂ S₁ : List α → R}
    (h₂ : IsShuffleGroupLikeDP S₂) (h₁ : IsShuffleGroupLikeDP S₁) :
    IsShuffleGroupLikeDP (ChenMultiplicativeIntegralBridge.chenSigMulDP S₂ S₁) := by
  rw [← hurwitzLift_isShuffleGroupLike_iff, ← chenSigMul_hurwitzLift]
  exact ((hurwitzLift_isShuffleGroupLike_iff S₂).mpr h₂).chenSigMul
    ((hurwitzLift_isShuffleGroupLike_iff S₁).mpr h₁)

/-- Divided-power Chen signature of a piecewise-linear path `[x₁, …, x_N]`, over any
commutative ring: the DP Chen product of its segments `wordProd xᵢ`. Over a `ℚ`-algebra it is
`|w|!` times `piecewiseLinearSig` (`piecewiseLinearSigDP_eq_factorial_mul`). -/
def piecewiseLinearSigDP : List (α → R) → (List α → R)
  | [] => chenSigOne
  | x :: xs => chenSigMulDP (piecewiseLinearSigDP xs) (wordProd x)

/-- **Every piecewise-linear path signature is DP group-like, over any commutative ring.** -/
theorem isShuffleGroupLikeDP_piecewiseLinearDP (xs : List (α → R)) :
    IsShuffleGroupLikeDP (piecewiseLinearSigDP xs) := by
  induction xs with
  | nil => exact isShuffleGroupLikeDP_one
  | cons x xs ih => exact ih.chenSigMulDP (isShuffleGroupLikeDP_wordProd x)

/-- **The DP Chen product scales by `|w|!`.** If `F = |·|! · f` and `G = |·|! · g` on every word,
then `F ⋆_DP G = |·|! · (f ⋆ g)`: the term `C(n, k) · k! f · (n - k)! g` is `n! · f g`. -/
theorem chenSigMulDP_factorial (F G f g : List α → R)
    (hF : ∀ w, F w = (w.length.factorial : R) * f w)
    (hG : ∀ w, G w = (w.length.factorial : R) * g w) (w : List α) :
    chenSigMulDP F G w = (w.length.factorial : R) * chenSigMul f g w := by
  unfold chenSigMulDP chenSigMul
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ w.length := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [hF, hG, List.length_take, List.length_drop, min_eq_left hk',
    ← Nat.choose_mul_factorial_mul_factorial hk']
  push_cast
  ring

/-- **The DP signature is `|w|!` times the Chen signature, over a `ℚ`-algebra.** Dividing the
divided-power signature of a piecewise linear path by `|w|!` recovers `piecewiseLinearSig`. -/
theorem piecewiseLinearSigDP_eq_factorial_mul [Algebra ℚ R] (xs : List (α → R)) (w : List α) :
    piecewiseLinearSigDP xs w = (w.length.factorial : R) * piecewiseLinearSig xs w := by
  induction xs generalizing w with
  | nil => cases w <;> simp [piecewiseLinearSigDP, piecewiseLinearSig, chenSigOne]
  | cons x xs ih =>
    rw [piecewiseLinearSigDP, piecewiseLinearSig]
    refine chenSigMulDP_factorial _ _ _ _ ih (fun v => ?_) w
    rw [segmentSig, mul_left_comm, Ring.mul_inverse_cancel _ (isUnit_factorial_cast _), mul_one]

/-- **`prop:chen-signature-divided-powers`, items 1–3, over any commutative ring.** (1) every
segment `wordProd x` is DP group-like; (2) DP group-likeness is closed under the DP Chen product;
(3) the DP signature of a piecewise linear path, the DP Chen product of its segments, is DP
group-like; and, over a `ℚ`-algebra, the DP signature is `|w|!` times the Chen signature
`piecewiseLinearSig`, so dividing by `|w|!` recovers it. -/
theorem chen_signature_divided_powers :
    (∀ x : α → R, IsShuffleGroupLikeDP (wordProd x)) ∧
    (∀ S T : List α → R, IsShuffleGroupLikeDP S → IsShuffleGroupLikeDP T →
      IsShuffleGroupLikeDP (chenSigMulDP S T)) ∧
    (∀ xs : List (α → R), IsShuffleGroupLikeDP (piecewiseLinearSigDP xs)) ∧
    (∀ [Algebra ℚ R] (xs : List (α → R)) (w : List α),
      piecewiseLinearSigDP xs w = (w.length.factorial : R) * piecewiseLinearSig xs w) :=
  ⟨isShuffleGroupLikeDP_wordProd, fun _ _ hS hT => hS.chenSigMulDP hT,
    isShuffleGroupLikeDP_piecewiseLinearDP, fun xs w => piecewiseLinearSigDP_eq_factorial_mul xs w⟩

end ChenDividedPower

end QOU.Torsion.ChenMultiplicativeIntegralBridge
