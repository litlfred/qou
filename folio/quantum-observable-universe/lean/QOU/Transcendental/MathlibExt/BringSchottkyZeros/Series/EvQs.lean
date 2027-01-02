import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.EvNorm3

/-!
# Convergence of the theta constants: `ev_qs`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_qs`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

/-- A theta series converges on the unit disc. -/
theorem ev_qs {V : Type*} {S : V → ℤ} {Q : V → ℕ} (hS : ∀ v, |S v| ≤ 1)
    (hQ : ∀ r : ℝ, 0 ≤ r → r < 1 → Summable fun v => r ^ Q v)
    (hfin : ∀ N, {v | Q v = N}.Finite) :
    Ev (qs S Q) fun z => ∑' v, (S v : ℂ) * z ^ Q v := fun z hz => by
  have hs : Summable fun v => (S v : ℂ) * z ^ Q v := by
    refine .of_norm_bounded (hQ ‖z‖ (norm_nonneg _) hz) fun v => ?_
    rw [norm_mul, norm_pow, norm_intCast]
    refine mul_le_of_le_one_left (by positivity) ?_
    exact_mod_cast hS v
  refine (hs.hasSum.tsum_fiberwise Q).congr_fun fun N => ?_
  have e : ∀ b : Q ⁻¹' {N}, (S b : ℂ) * z ^ Q b = (S b : ℂ) * z ^ N := fun b => by
    rw [show Q b = N from b.2]
  rw [tsum_congr e, tsum_mul_right, coeff_qs]
  congr 1
  haveI : Fintype (Q ⁻¹' {N}) := (hfin N).fintype
  rw [finsum_mem_eq_finite_toFinset_sum _ (hfin N), tsum_fintype, Int.cast_sum]
  symm
  refine Finset.sum_bij (fun b _ => b.1) (fun b _ => ?_) (fun a _ b _ h => Subtype.ext h)
    (fun b hb => ⟨⟨b, by simpa using hb⟩, Finset.mem_univ _, rfl⟩) fun b _ => rfl
  simp [show Q b = N from b.2]

end

end MathlibExt.BringSchottkyZeros
