import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.CodiscreteWithinNeBot
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum

/-! Chain step of `QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum`: `exists_finset_factorisation`. Statement and proof unchanged. -/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn
namespace CircleIntegralFinsetSum
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
section Factorisation
open Filter Topology MeromorphicOn

/-- **An analytic function factorises over its zeros on a relatively compact,
connected open set.**

`extract_zeros_poles` gives this modulo a codiscrete set and in `finprod`/`zpow`
form; the identity theorem upgrades the equality and
`finprod_zpow_eq_finset_prod_npow` normalises the shape.

The multiplicities are strictly positive and `S ⊆ V`, so `S` is *exactly* the
zero set of `f` on `V` — without those, `a ∈ S` would carry no information and
the factorisation could not be read backwards. -/
theorem exists_finset_factorisation {V K : Set ℂ} (hV : IsOpen V)
    (hVconn : IsPreconnected V) (hVne : V.Nonempty) (hK : IsCompact K) (hVK : V ⊆ K)
    {f : ℂ → ℂ} (hf : AnalyticOnNhd ℂ f K)
    (hord : ∀ u : V, meromorphicOrderAt f u ≠ ⊤) :
    ∃ (S : Finset ℂ) (m : ℂ → ℕ) (g : ℂ → ℂ),
      AnalyticOnNhd ℂ g V ∧ (∀ u : V, g u ≠ 0) ∧ (∀ a ∈ S, 0 < m a) ∧
      (∀ a ∈ S, a ∈ V) ∧
      Set.EqOn f (fun z => (∏ a ∈ S, (z - a) ^ (m a)) * g z) V := by
  have hfV : AnalyticOnNhd ℂ f V := hf.mono hVK
  have hmV : MeromorphicOn f V := hfV.meromorphicOn
  -- finitely many zeros, because `K` is compact
  have hfinite : (divisor f V).support.Finite :=
    CircleIntegralFinsetSum.divisor_support_finite_of_subset hf.meromorphicOn hK hVK
  obtain ⟨g, hg, hgne, hEq⟩ := hmV.extract_zeros_poles hord hfinite
  -- the divisor is `≥ 0` because `f` is analytic
  have hDnn : ∀ x, 0 ≤ (divisor f V) x := fun x => hfV.divisor_nonneg x
  refine ⟨hfinite.toFinset, fun a => ((divisor f V) a).toNat, g, hg, hgne, ?_, ?_, ?_⟩
  · -- a point of the support has a nonzero, hence positive, divisor value
    intro a ha
    have hne0 : (divisor f V) a ≠ 0 := by
      have := (Set.Finite.mem_toFinset hfinite).1 ha
      rwa [Function.mem_support] at this
    have hnn := hDnn a
    -- `show` first: the goal is a beta-redex, which `omega` treats as opaque
    show 0 < ((divisor f V) a).toNat
    omega
  · -- a divisor is supported inside its domain
    exact fun a ha =>
      (divisor f V).supportWithinDomain ((Set.Finite.mem_toFinset hfinite).1 ha)
  -- upgrade the codiscrete equality to genuine equality
  haveI : NeBot (codiscreteWithin V) := CircleIntegralFinsetSum.codiscreteWithin_neBot hV hVne
  refine CircleIntegralFinsetSum.eqOn_of_eventuallyEq_codiscreteWithin hfV ?_ hVconn ?_
  · -- the right-hand side is analytic on `V`
    have : AnalyticOnNhd ℂ (fun z : ℂ => ∏ a ∈ hfinite.toFinset, (z - a) ^ (((divisor f V) a).toNat)) V := by
      refine Finset.analyticOnNhd_fun_prod _ (fun a _ => ?_)
      exact (analyticOnNhd_id.sub analyticOnNhd_const).pow _
    exact this.mul hg
  · filter_upwards [hEq] with z hz
    rw [hz, Pi.smul_apply', smul_eq_mul]
    congr 1
    have hms : (Function.mulSupport
        fun u : ℂ => (fun x : ℂ => x - u) ^ ((divisor f V) u)).Finite := by
      refine hfinite.subset fun u hu => ?_
      simp only [Function.mem_mulSupport] at hu
      simp only [Function.mem_support]
      intro h
      exact hu (by simp [h])
    rw [finprod_apply hms z]
    exact finprod_zpow_eq_finset_prod_npow hDnn hfinite z

end Factorisation
end CircleIntegralFinsetSum
