import QOU.Transcendental.MathlibExt.RothContradiction.LogTaylorConst
import QOU.Transcendental.MathlibExt.RothContradiction

/-!
# `RothContradiction`, step 5 of 6: `roth_contradiction`

Split from `QOU.Transcendental.MathlibExt.RothContradiction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 roth_contradiction
-/

namespace MvPolynomial

open Finset

variable {m : ℕ}

/-- **Step 4.**  Steps 2 and 3 in one place: the Taylor lower bound and Roth's Lemma's upper bound
on the same index, contradicting each other as soon as the numeric hypotheses hold.

The last two hypotheses are the whole of the parameter bookkeeping — `hlog` is Roth's inequality
(sizes on the left, index gap times approximation exponent on the right) and `hgap` says the ratio
`p/q` that `Γ_m` supplies is smaller than `(ν/c_m)^{2^{m−1}}`. -/
theorem roth_contradiction (hm : 1 ≤ m) {p q F : ℕ} (hp : 0 < p) (hpq : p ≤ q)
    {a : ℤ} {r Hh : Fin m → ℕ} (hr : ∀ h, r h ≠ 0)
    (hg : RothGammaFull (Equiv.refl (Fin m)) p q F r (fun j => (Hh j : ℤ)) a)
    (pn : Fin m → ℤ) (qd : Fin m → ℕ) (hq : ∀ h, qd h ≠ 0)
    (α : Fin m → ℝ) {G T : Fin m → ℝ} (hG0 : ∀ h, 0 ≤ G h)
    (hGT : ∀ h, G h ≤ Real.exp (-(T h)))
    (hclose : ∀ h, |(((pn h : ℚ) / (qd h : ℚ) : ℚ) : ℝ) - α h| ≤ G h)
    {K : ℝ} (hK0 : 0 ≤ K) (hT : ∀ h, K ≤ T h * (r h : ℝ))
    {B : ℝ} (hB1 : 1 ≤ B) (hα : ∀ h, |α h| ≤ B)
    (P : MvPolynomial (Fin m) ℤ) (hdeg : ∀ h, degreeOf h P ≤ r h)
    (hA : InRothPolySet a r P) (hκ : InRothFracSet Hh (fun h => (pn h : ℚ) / (qd h : ℚ)))
    {H : ℝ} (hH : ∀ k, |((coeff k P : ℤ) : ℝ)| ≤ H)
    {μ ν : ℚ} (hν0 : 0 ≤ ν)
    (hidx : ((μ : ℚ) : WithTop ℚ) ≤ index r α (map (Int.castRingHom ℝ) P))
    (hCpos : 0 < taylorConst r H B)
    (hlog : Real.log (taylorConst r H B) + ∑ h, (r h : ℝ) * Real.log (qd h)
      < K * ((μ : ℝ) - (ν : ℝ)))
    (hgap : (rothConstant m : ℚ) ^ (2 ^ (m - 1)) * ((p : ℚ) / (q : ℚ)) < ν ^ (2 ^ (m - 1))) :
    False := by
  obtain ⟨Θ, _, hΘbound, hΘidx⟩ :=
    index_le_rothBound sqrtOrderedField_real hm hp hpq (Equiv.refl (Fin m)) hg hA hκ
  -- no coercion bridge needed: `algebraMap ℤ ℚ` and `Int.castRingHom ℚ` unify definitionally
  -- (see `algebraMap_int_rat`, which is a recorded check rather than a step).
  exact false_of_le_index_of_rothBound hν0
    (le_index_rational_of_log r hr pn qd hq α hG0 hGT hclose hK0 hT hB1 hα P hdeg hH hidx
      hCpos hlog)
    hΘidx hΘbound hgap

end MvPolynomial
