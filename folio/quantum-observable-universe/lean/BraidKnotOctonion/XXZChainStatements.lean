import BraidKnotOctonion.TemperleyLiebXXZChain

/-!
# The Temperley–Lieb sum is the open XXZ chain, in one statement

`temperley_lieb_sum_open_xxz_chain` states every item of the page of that name, for `n + 1` strands.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.Braiding.XXZChain

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
open QOU.Braiding.JimboCoproduct QOU.MathlibExt.TemperleyLiebSpinChainTwo

/-- **The Temperley–Lieb sum and the open XXZ chain.** Let `q qi = 1`, `2 Δ = q + qi`, `2 h = q - qi`
and `ι² = -1`. The operators `e_k` have the entries of
the page on the factors `k`, `k + 1`, satisfy the Temperley–Lieb relations with loop weight `q + qi`,
`-2 ∑ e_k` is the XXZ operator minus `Δ n` minus the boundary term, and the operator with the boundary
term commutes with `E`, `F`, `K` and every other diagonal operator of the same kind. -/
theorem temperley_lieb_sum_open_xxz_chain {R : Type*} [CommRing R] {q qi ι Δ h : R}
    (hqi : q * qi = 1) (hι : ι * ι = -1) (hΔ : 2 * Δ = q + qi) (hh : 2 * h = q - qi) (n : ℕ) :
    (∀ (k : Fin n) (v : Vec R n 2) (c : ColorConfig n 2), tlGen q qi k v c
      = sing q (c k.castSucc) (c k.succ) * (qi * v (put c k 0 1) - v (put c k 1 0))) ∧
    ((∀ k : Fin n, tlGen q qi k * tlGen q qi k
        = algebraMap R (Module.End R (Vec R n 2)) (q + qi) * tlGen q qi k) ∧
      (∀ i j : Fin n, i.val + 1 = j.val →
        tlGen q qi i * tlGen q qi j * tlGen q qi i = tlGen q qi i ∧
        tlGen q qi j * tlGen q qi i * tlGen q qi j = tlGen q qi j) ∧
      ∀ i j : Fin n, (i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) →
        tlGen q qi i * tlGen q qi j = tlGen q qi j * tlGen q qi i) ∧
    ((-2 : R) • ∑ k : Fin n, tlGen q qi k
      = xxz ι Δ n - algebraMap R _ (Δ * n) - h • (atSite pZ 0 - atSite pZ (Fin.last n)) ∧
      xxzOpen ι Δ h n = xxz ι Δ n - h • (atSite pZ 0 - atSite pZ (Fin.last n))) ∧
    ((∀ w, xxzOpen ι Δ h n (coprodE q qi 1 0 w) = coprodE q qi 1 0 (xxzOpen ι Δ h n w)) ∧
      (∀ w, xxzOpen ι Δ h n (coprodF q qi 1 0 w) = coprodF q qi 1 0 (xxzOpen ι Δ h n w)) ∧
      (∀ w, xxzOpen ι Δ h n (diagOp (kE q qi 1 0) w) = diagOp (kE q qi 1 0) (xxzOpen ι Δ h n w)) ∧
      ∀ (g : Fin 2 → R) (w), xxzOpen ι Δ h n (diagOp g w) = diagOp g (xxzOpen ι Δ h n w)) := by
  obtain ⟨hE, hF, hK⟩ := xxzOpen_commute_coproducts hqi hι hΔ hh n
  exact ⟨tlGen_apply hqi, ⟨tlGen_sq hqi, fun _ _ hij => ⟨tlGen_adj_up hqi hij, tlGen_adj_down hqi hij⟩,
      fun _ _ hf => tlGen_comm hqi hf⟩,
    ⟨neg_two_sum_tlGen hqi hι hΔ hh n, rfl⟩, hE, hF, hK _, hK⟩

end QOU.Braiding.XXZChain
