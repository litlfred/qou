import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.KzSummable
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# Local monodromy: the `n`-strand KZ holonomy satisfies the Hecke quadratic

Let `A` be a complete normed `ℂ`-algebra, `ρ : S_{m+2} →* A` any representation, `κ, c ∈ ℂ`,
and `θ = kzBraidRep ρ κ c : B_{m+2} →* Aˣ` the KZ holonomy representation
(`KZHolonomy.BraidRep`). With `ϑ = 2πiκ`, `q = e^{ϑ}`, `s = e^{ϑc}`, this file proves
that `β_j = s • θ(σ_j)` satisfies `β_j² = (q − q⁻¹)β_j + 1` for **every** strand count `≥ 2`,
every coupling `κ` and every generator (`kzBraidRep_sigma_isHeckeQuad`), so `θ` factors through
the Iwahori–Hecke algebra `H_{m+2}(q)` (`heckeOfKZ`, `heckeOfKZ_σ`).

## Proof (local monodromy at the collision divisor `z₀ = z₁`)

1. **The chart.** Along the half-turn `γ₀` the configuration is
   `z(u) = (½ − u/2, ½ + u/2, 2, 3, …)` at `u = e^{iπt}`, and the KZ coefficient is
   `ω(γ₀)(γ₀') = iπ · M(u)` with
   `M(u) = 2κ r₀₁ + 2κ Σ_k (u/(u + a_k) r₀ₖ + u/(u − a_k) r₁ₖ)`, `a_k = 2k + 3 ≥ 3`,
   `r_ab = ρ(s_ab) − c` (`kzForm_genPath_zero`). `M` is a power series `Σ Mₙ uⁿ` on `|u| < 3`
   (`hasSum_Mc`) with `‖Mₙ‖ ≤ C 3⁻ⁿ` (`norm_Mc_le`) and `M₀ = 2κ(P − c)`, `P = ρ(s₀₁)`.
2. **Fuchsian solution.** If `M₀` is non-resonant (`κ ∉ ±ℕ/4`, `nonResonant_Mc0`), the normalised
   formal solution `H` of `u H' + H M₀ = M H` (`QOU.KZ.FuchsianFormal`) converges on `|u| < 3`
   (`QOU.KZ.FuchsianConvergence`), and `F(t) = H(e^{iπt}) e^{iπ t M₀}` solves the transport
   equation along `γ₀` (`hasDerivWithinAt_Fsol`); so `T₀(1) H(1) = H(−1) e^{iπ M₀}`.
3. **Exchange symmetry.** `Mₙ = (−1)ⁿ P Mₙ P` (`McGen_sym`, in `QOU.Core.KZLocalMonodromyAlgebra`), hence by uniqueness of the formal
   solution `Hₖ = (−1)ᵏ P Hₖ P` (`formalSol_sym`) and `H(−u) = P H(u) P` (`cseries_Hc_neg`). This gives
   the **monodromy relation** `θ(σ₀) H(1) = H(1) · P e^{iπ M₀}` (`monodromy_relation`).
4. **`H(1)` is a unit** (`isUnit_Hc_one`): `H(ε)` is a unit for small `ε`, and `H(u) u^{M₀}`
   solves a linear ODE along `[ε, 1]`, whose fundamental solution is a unit.
5. So `θ(σ₀)` is conjugate to `P e^{iπ M₀} = e^{ϑ(1−c)} e₊ − e^{−ϑ(1+c)} e₋`
   (`e± = (1 ± P)/2`), which satisfies the Hecke quadratic (`isHeckeQuad_P_usol`, as in `QOU.Mass.KZTwoStrandHecke`).
6. **All couplings.** The Hecke defect is continuous in `κ` (`continuous_kzBraidRep_σ`) and
   vanishes off the countable resonant set, whose complement is dense; so it vanishes everywhere
   (`kzBraidRep_sigma_zero_isHeckeQuad`). All generators are conjugate
   (`QOU.Mass.BraidHeckeFactor.isHeckeQuad_all_of_zero`).

No numerical input; sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound`.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §5.1 gap 1

Archimedean step: T3 `three_le_norm_aSp`. The remaining 28 statement(s) of this file are one per module in the `LocalMonodromy/` chain; import `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma` for all of them.

-/

namespace KZHolonomy.LocalMonodromy
open _root_.QOU.Mass


open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex


variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)


/-! ## The coefficients near the collision `z₀ = z₁` -/


/-- `a_k = 2(k+2) − 1 = 2k + 3`: the spectator `k+2` meets `z₀`, `z₁` at `u = ∓ a_k`. -/
noncomputable def aSp (k : Fin m) : ℂ := 2 * (k : ℕ) + 3

lemma three_le_norm_aSp (k : Fin m) : 3 ≤ ‖aSp k‖ := by
  have : aSp k = (((2 * (k : ℕ) + 3 : ℕ) : ℝ) : ℂ) := by simp [aSp]
  rw [this, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  push_cast; have : (0 : ℝ) ≤ (k : ℕ) := by positivity
  linarith

/-- The power-series coefficients of `M(u) = 2κ r₀₁ + 2κ Σ_k (u/(u+a_k) r₀ₖ + u/(u−a_k) r₁ₖ)`,
`McGen` of `QOU.Core.KZLocalMonodromyAlgebra` at `b k = a_k⁻¹`. -/
noncomputable def Mc : ℕ → A := McGen ρ c κ (fun k => (aSp k)⁻¹)

/-- The coefficient as a function. -/
noncomputable def Xf (u : ℂ) : A :=
  (2 * κ) • resid ρ c 0 1 + ∑ k : Fin m, (2 * κ) •
    ((u / (u + aSp k)) • resid ρ c 0 (spec k) + (u / (u - aSp k)) • resid ρ c 1 (spec k))

/-- The constant `C` of the geometric bound. -/
noncomputable def Cb : ℝ :=
  ∑ k : Fin m, ‖2 * κ‖ * (‖resid ρ c 0 (spec k)‖ + ‖resid ρ c 1 (spec k)‖)

/-! ## Summation: `M(u) = Σ Mₙ uⁿ` for `|u| < 3` -/


lemma aSp_ne_zero (k : Fin m) : aSp k ≠ 0 := by
  intro h; have := three_le_norm_aSp k; rw [h, norm_zero] at this; norm_num at this


lemma norm_inv_aSp_le (k : Fin m) : ‖(aSp k)⁻¹‖ ≤ 1 / 3 := by
  rw [norm_inv]
  exact inv_anti₀ (by norm_num) (three_le_norm_aSp k) |>.trans_eq (by norm_num)


lemma Cb_nonneg : 0 ≤ Cb ρ κ c := by unfold Cb; positivity


lemma norm_Mc_le (n : ℕ) (hn : 0 < n) : ‖Mc ρ κ c n‖ ≤ Cb ρ κ c * (1 / 3) ^ n := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  simp only [Mc, McGen, Cb, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
  have hi0 : ‖(aSp k)⁻¹‖ ^ (n + 1) ≤ (1 / 3) ^ (n + 1) :=
    pow_le_pow_left₀ (norm_nonneg _) (norm_inv_aSp_le k) _
  have hi : ‖(aSp k)⁻¹ ^ (n + 1)‖ ≤ (1 / 3) ^ (n + 1) := by rw [norm_pow]; exact hi0
  have hi' : ‖(-1 : ℂ) ^ n * (aSp k)⁻¹ ^ (n + 1)‖ ≤ (1 / 3) ^ (n + 1) := by
    rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]; exact hi
  rw [norm_smul]
  have h2 := norm_sub_le (((-1) ^ n * (aSp k)⁻¹ ^ (n + 1)) • resid ρ c 0 (spec k))
    (((aSp k)⁻¹ ^ (n + 1)) • resid ρ c 1 (spec k))
  rw [norm_smul, norm_smul] at h2
  calc ‖2 * κ‖ * ‖((-1) ^ n * (aSp k)⁻¹ ^ (n + 1)) • resid ρ c 0 (spec k) -
        ((aSp k)⁻¹ ^ (n + 1)) • resid ρ c 1 (spec k)‖
      ≤ ‖2 * κ‖ * ((1 / 3) ^ (n + 1) * ‖resid ρ c 0 (spec k)‖ +
          (1 / 3) ^ (n + 1) * ‖resid ρ c 1 (spec k)‖) := by
        gcongr
        exact h2.trans (add_le_add (by gcongr) (by gcongr))
    _ = _ := by ring


lemma boundedOn_Mc (r : ℝ) (hr : r < 3) : BoundedOn (Mc ρ κ c) r := by
  intro s hs0 hs
  refine ⟨‖Mc ρ κ c 0‖ + Cb ρ κ c, fun k => ?_⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp only [pow_zero, mul_one]; linarith [Cb_nonneg ρ κ c]
  · have hq : s * (1 / 3) ≤ 1 := by nlinarith
    calc ‖Mc ρ κ c k‖ * s ^ k ≤ Cb ρ κ c * (1 / 3) ^ k * s ^ k := by
          gcongr; exact norm_Mc_le ρ κ c k hk
      _ = Cb ρ κ c * (s * (1 / 3)) ^ k := by rw [mul_pow]; ring
      _ ≤ Cb ρ κ c * 1 := by
          gcongr
          · exact Cb_nonneg ρ κ c
          · exact pow_le_one₀ (by positivity) hq
      _ ≤ _ := by linarith [norm_nonneg (Mc ρ κ c 0)]


/-- Non-resonance of the residue `2κ(P − c)`. -/
lemma nonResonant_Mc0 (hκ : ∀ k : ℕ, 0 < k → (k : ℂ) ^ 2 ≠ 4 * (2 * κ) ^ 2) :
    NonResonant (Mc ρ κ c 0) := by
  have e : ∀ k : ℕ, indicial (Mc ρ κ c 0) k = indicial ((2 * κ) • Pm ρ) k := by
    intro k; funext X
    simp only [indicial, ad, Mc, McGen, resid, Pm, smul_sub, sub_mul, mul_sub,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    abel
  intro k hk
  rw [e]
  exact nonResonant_smul_involution (Pm ρ) (Pm_sq ρ) (2 * κ) hκ k hk


/-- The normalised formal solution `H(u) = Σ Hₖ uᵏ`, `H₀ = 1`, of `u H' + H M₀ = M H`. -/
noncomputable def Hc (hNR : NonResonant (Mc ρ κ c 0)) : ℕ → A := formalSol (Mc ρ κ c) hNR

-- Exchange symmetry of the formal solution, `Hₖ = (−1)ᵏ P Hₖ P`: `formalSol_sym` in
-- `QOU.Core.KZLocalMonodromyAlgebra`, applied with `McGen_sym`.


section Path
variable (t : ℝ)

lemma gp'_spec (k : Fin m) : genPath' (0 : Fin (m + 1)) t (spec k) = 0 := by
  have h0 := spec_ne_zero k
  have h1 := spec_ne_one k
  simp only [genPath', Fin.castSucc_zero, Fin.succ_zero_eq_one, h0, h1, if_false]


end Path

section Path
variable (t : ℝ)
local notation "Z" => genPath (0 : Fin (m + 1)) t
local notation "Z'" => genPath' (0 : Fin (m + 1)) t

lemma dkl (k l : Fin m) : dlogPair Z Z' (spec k) (spec l) = 0 := by
  rw [dlogPair, gp'_spec, gp'_spec, sub_self, zero_div]


end Path

section Analytic
variable [CompleteSpace A]

omit [CompleteSpace A] in
open QOU.KZ.FuchsianConvergence in
lemma boundedOn_Hc (hNR : NonResonant (Mc ρ κ c 0)) : BoundedOn (Hc ρ κ c hNR) 2 := by
  intro s hs0 hs
  exact bounded_weighted (Mc ρ κ c) _ (formalSol_zero _ hNR) (formalSol_isFormalGauge _ hNR)
    (Cb ρ κ c) (1 / 3) s (Cb_nonneg ρ κ c) (by norm_num) hs0 (by linarith) (norm_Mc_le ρ κ c)


end Analytic

section Analytic
variable [CompleteSpace A]

lemma kz_sigma_zero_eq :
    ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A) =
      Pm ρ * genFund ρ κ c (0 : Fin (m + 1)) 1 := by
  rw [kzBraidRep_σ]; rfl


end Analytic

section Main
variable [CompleteSpace A]

/-- The resonant couplings `κ ∈ ±ℕ/4`. -/
def resonantSet : Set ℂ := {κ | ∃ k : ℕ, 0 < k ∧ (k : ℂ) ^ 2 = 4 * (2 * κ) ^ 2}


end Main

section Main
variable [CompleteSpace A]

lemma countable_resonantSet : resonantSet.Countable := by
  refine (Set.countable_range (fun p : ℕ × Bool =>
    if p.2 then (p.1 : ℂ) / 4 else -((p.1 : ℂ) / 4))).mono ?_
  rintro κ ⟨k, -, hk⟩
  have : ((k : ℂ) - 4 * κ) * ((k : ℂ) + 4 * κ) = 0 := by linear_combination hk
  rcases mul_eq_zero.1 this with h | h
  · exact ⟨(k, true), by simp only [if_true]; linear_combination h / 4⟩
  · exact ⟨(k, false), by simp only [Bool.false_eq_true, if_false]; linear_combination -h / 4⟩


end Main


end KZHolonomy.LocalMonodromy
