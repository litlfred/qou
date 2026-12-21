import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.ExistsFinsetFactorisation
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum

/-! Chain step of `QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum`: `analyticOrderAt_eq_of_finset_factorisation`. Statement and proof unchanged. -/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn
namespace CircleIntegralFinsetSum
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
section Factorisation
open Filter Topology MeromorphicOn

/-- **In a `Finset` factorisation the exponent at a factor is the order of
vanishing there.**

Splitting `(· − a)^{m a}` off the product leaves an analytic function that does
not vanish at `a` — the two remaining kinds of factor, `(· − b)^{m b}` for
`b ≠ a` and the cofactor `g`, are both nonzero there — and that is exactly what
`analyticOrderAt f a = m a` says. -/
theorem analyticOrderAt_eq_of_finset_factorisation {V : Set ℂ} (hV : IsOpen V)
    {S : Finset ℂ} {m : ℂ → ℕ} {f g : ℂ → ℂ}
    (hg : AnalyticOnNhd ℂ g V) (hgne : ∀ z ∈ V, g z ≠ 0) (hSV : ∀ a ∈ S, a ∈ V)
    (hEq : Set.EqOn f (fun z => (∏ a ∈ S, (z - a) ^ (m a)) * g z) V)
    {a : ℂ} (ha : a ∈ S) : analyticOrderAt f a = m a := by
  have haV : a ∈ V := hSV a ha
  have hpow : ∀ T : Finset ℂ,
      AnalyticOnNhd ℂ (fun z : ℂ => ∏ b ∈ T, (z - b) ^ (m b)) V := fun T =>
    Finset.analyticOnNhd_fun_prod _ fun b _ => (analyticOnNhd_id.sub analyticOnNhd_const).pow _
  -- `f` is analytic at `a`, since it agrees with an analytic function near it
  have hfA : AnalyticAt ℂ f a :=
    (((hpow S) a haV).mul (hg a haV)).congr
      (Filter.eventuallyEq_of_mem (hV.mem_nhds haV) hEq).symm
  rw [hfA.analyticOrderAt_eq_natCast]
  obtain ⟨m', hm'⟩ := Multiset.exists_cons_of_mem ha
  have hnd : (a ::ₘ m').Nodup := hm' ▸ S.nodup
  obtain ⟨ham', hnd'⟩ := Multiset.nodup_cons.mp hnd
  let T : Finset ℂ := ⟨m', hnd'⟩
  have hST : S = T.cons a ham' := Finset.eq_of_veq hm'
  refine ⟨fun z => (∏ b ∈ T, (z - b) ^ (m b)) * g z,
    ((hpow T) a haV).mul (hg a haV), ?_, ?_⟩
  · refine mul_ne_zero (Finset.prod_ne_zero_iff.2 fun b hb => ?_) (hgne a haV)
    exact pow_ne_zero _ (sub_ne_zero.2 fun hEq_ba => ham' (hEq_ba ▸ hb))
  · filter_upwards [hV.mem_nhds haV] with z hz
    have hval : f z = (∏ b ∈ S, (z - b) ^ (m b)) * g z := hEq hz
    rw [hval, hST, Finset.prod_cons, smul_eq_mul, mul_assoc]

end Factorisation
end CircleIntegralFinsetSum
