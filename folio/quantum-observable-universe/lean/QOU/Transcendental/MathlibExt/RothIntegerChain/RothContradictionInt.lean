import QOU.Transcendental.MathlibExt.RothIntegerChain
import QOU.Transcendental.MathlibExt.RothAuxiliaryInt
import QOU.Transcendental.MathlibExt.RothContradiction
import QOU.Transcendental.MathlibExt.RothContradiction.RothContradictionAtWitness

/-!
# `RothIntegerChain`, step 2 of 2: `roth_contradiction_int`

Split from `QOU.Transcendental.MathlibExt.RothIntegerChain` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 roth_contradiction_int
-/


open NumberField Finset

namespace MvPolynomial


section Chain

variable {m : ℕ} {K : Type*} [Field K] [NumberField K]

/-- **Steps 1 → 2 → 3 → 4, with the coefficient rings agreeing throughout.**

Step 1 supplies the polynomial (`exists_rothPolySet_auxiliary`), step 2 turns the approximation
quality into a lower bound on the index at the rational point, step 3 (Roth's Lemma) caps that
index from above, and step 4 collides them.

What is left over is exactly what the earlier stages isolated and nothing new: `Γ_m`'s clauses
(`hg`), the approximation quality (`hclose`, `hT`), and the two numeric comparisons (`hlog`,
`hgap`).  Choosing parameters that satisfy them is the remaining work. -/
theorem roth_contradiction_int (hm : 1 ≤ m) {p q F : ℕ} (hp : 0 < p) (hpq : p ≤ q)
    {r Hh : Fin m → ℕ} (hr : ∀ h, r h ≠ 0)
    (α : Fin m → 𝓞 K) (ψ : K →+* ℝ) {ε : ℚ} (hε : 0 < ε)
    (hεm : ((Module.finrank ℚ K : ℕ) : ℚ) < 4 * ε ^ 2 * (m : ℚ))
    (hpos : 0 < Fintype.card ({i // i ∈ (idxBoxF r).filter
        (fun i => idxWeight r i ≤ (m : ℚ) / 2 - ε * (m : ℚ))}
      × Module.Free.ChooseBasisIndex ℤ (𝓞 K)))
    (pn : Fin m → ℤ) (qd : Fin m → ℕ) (hq : ∀ h, qd h ≠ 0)
    {G T : Fin m → ℝ} (hG0 : ∀ h, 0 ≤ G h)
    (hGT : ∀ h, G h ≤ Real.exp (-(T h)))
    (hclose : ∀ h, |(((pn h : ℚ) / (qd h : ℚ) : ℚ) : ℝ)
        - ψ ((algebraMap (𝓞 K) K) (α h))| ≤ G h)
    {Kc : ℝ} (hK0 : 0 ≤ Kc) (hT : ∀ h, Kc ≤ T h * (r h : ℝ))
    {B : ℝ} (hB1 : 1 ≤ B) (hα : ∀ h, |ψ ((algebraMap (𝓞 K) K) (α h))| ≤ B)
    (hκ : InRothFracSet Hh (fun h => (pn h : ℚ) / (qd h : ℚ)))
    {ν : ℚ} (hν0 : 0 ≤ ν)
    (hgap : (rothConstant m : ℚ) ^ (2 ^ (m - 1)) * ((p : ℚ) / (q : ℚ)) < ν ^ (2 ^ (m - 1)))
    (hg : RothGammaFull (Equiv.refl (Fin m)) p q F r (fun j => (Hh j : ℤ))
      ⌈siegelHeight r α ((m : ℚ) / 2 - ε * (m : ℚ))⌉)
    (hCpos : 0 < taylorConst r
      ((⌈siegelHeight r α ((m : ℚ) / 2 - ε * (m : ℚ))⌉ : ℤ) : ℝ) B)
    (hlog : Real.log (taylorConst r
        ((⌈siegelHeight r α ((m : ℚ) / 2 - ε * (m : ℚ))⌉ : ℤ) : ℝ) B)
        + ∑ h, (r h : ℝ) * Real.log (qd h)
      < Kc * ((((m : ℚ) / 2 - ε * (m : ℚ) : ℚ) : ℝ) - ((ν : ℚ) : ℝ))) :
    False := by
  obtain ⟨P, hA, hidx, hH⟩ := exists_rothPolySet_auxiliary r hr α ψ hε hεm hpos
  exact roth_contradiction hm hp hpq hr hg pn qd hq
    (fun h => ψ ((algebraMap (𝓞 K) K) (α h))) hG0 hGT hclose hK0 hT hB1 hα
    P hA.2.1 hA hκ hH hν0 hidx hCpos hlog hgap


end Chain
end MvPolynomial
