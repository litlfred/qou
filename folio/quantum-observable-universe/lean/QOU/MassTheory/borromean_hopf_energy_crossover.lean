import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# QOU.Archimedean.borromean_hopf_energy_crossover

Canonical Lean declaration for content block at
[`quantum-observable-universe/observations/borromean-hopf-energy-crossover.ts`](quantum-observable-universe/observations/borromean-hopf-energy-crossover.ts).

The three manuscript sub-claims (the two phase-mass formulae and the
crossover condition) are stated over the **opaque physical input** `V_B`
(the Borromean volume); no faithful Mathlib structure realises the
phase-mass map, so per the vacuity-fix playbook pattern C the proposition
is **named** as a `def … : Prop` over the context — honestly recording the
conditional conjecture rather than projecting context fields.  The context
class carries the genuine *inputs*; a Lean instance would be the conjecture.

The crossover conjunct was a `diquark_favoured : Prop` field until
2026-09-07, read back as `ctx.diquark_favoured ↔ |E_D| > |E_B|`.  A field
typed with the *universe* `Prop` holds a proposition as DATA, so the
instance chose it: `diquark_favoured := |E_D| > |E_B|` made that conjunct
`Iff.rfl` and it constrained nothing.  The manuscript states the condition
outright — *"The crossover occurs when |𝔈_D| > |𝔈_B|"* — so it is now
stated outright, over `E_B` and `E_D`, which the context already carries.
-/

namespace QOU.Archimedean


/-- Abstract context (inputs) for the `borromean_hopf_energy_crossover`
    claim — the aether parameter, the Borromean volume, and the two
    phase masses and binding energies.  No field asserts a conclusion. -/
class BorromeanHopfEnergyCrossoverContext where
  /-- Aether parameter `q : ℝ` (`q > 1`). -/
  q : ℝ
  q_gt_one : 1 < q
  /-- Borromean hyperbolic volume `V_B ≈ 7.32772`. -/
  V_B : ℝ
  /-- Mass of the Borromean phase (two `B_3` baryons + inter-baryon Hopf
      binding). -/
  M_B : ℝ
  /-- Mass of the Hopf-diquark phase. -/
  M_D : ℝ
  /-- Binding energy per baryon-number in the Borromean phase. -/
  E_B : ℝ
  /-- Binding energy per baryon-number in the diquark phase. -/
  E_D : ℝ

/-- **Manuscript statement** (full body):

**Proposition.**
Let $q > 1$ be the aether parameter and $\hbar_q = (q-1)/q$.
Consider $6$ quarks (two baryon-number units) with flavor content
$(\mathfrak{u}, \mathfrak{d}, \mathfrak{s})^{\otimes 2}$.  These
$6$ quarks can be assembled in two topologically distinct
configurations:

- **Borromean phase** ($\mathcal{P}_B$): two Borromean baryons
  $\mathcal{B}_3 \cdot \mathcal{B}_3$, each with Borromean
  volume $V_B = 7.32772$ and inter-baryon Hopf binding.

- **Diquark phase** ($\mathcal{P}_D$): three Hopf diquark
  pairs ([Hopf diquark](#def:hopf-diquark))
  $D_{[\mathfrak{u}\mathfrak{d}]} \cdot D_{[\mathfrak{d}\mathfrak{s}]} \cdot D_{[\mathfrak{s}\mathfrak{u}]}$, each bound by $\mathcal{L}_H$.

Then:

1. **Mass comparison.**  The Borromean phase has mass

$$
  M_B
  = 
  2 \cdot \frac{V_B}{\hbar_q^2}
  = 
  \frac{2 \times 7.32772}{((q-1)/q)^2}
  = 
  \frac{14.6554 q^2}{(q-1)^2}.
$$

   The diquark phase has mass from crossing energy only
   (Hopf link volume is zero):

$$
  M_D
  = 
  3 \cdot \tfrac{1}{3}(q + q^{-1})
  = 
  q + q^{-1}
   \approx  2.011  \text{Skein units}.
$$

   Since $\mathrm{Vol}(\mathcal{L}_H) = 0$, the diquark
   mass is **purely from crossing energy**, not from
   hyperbolic volume.  At any $q > 1$: $M_D \ll M_B$.

2. **Binding energy comparison.**  The binding energy
   per baryon number is:

   - Borromean: $\mathfrak{E}_B = -V_B / \hbar_q^2$ (from
     Borromean volume)
   - Diquark: $\mathfrak{E}_D = -\tfrac{3}{2}(q + q^{-1})$
     (from three Hopf links shared between two baryon-number
     units, strong channel only since the CFL condensate is
     color-neutral)

   The crossover occurs when $|\mathfrak{E}_D| > |\mathfrak{E}_B|$,
   i.e., when the Hopf-link binding per baryon number exceeds
   the Borromean binding:

$$
  \frac{3}{2}(q + q^{-1})
   > 
  \frac{V_B}{\hbar_q^2}
  = 
  \frac{7.32772 q^2}{(q-1)^2}.
$$

3. **At $q = q_0$.**

$$
  \frac{3}{2}(q + q^{-1})
  = 
  \frac{3}{2}(q_0 + q_0^{-1})
  = 
  \frac{3}{2} \times 2.0108
  =  3.

[…truncated; see manuscript for remainder…]

    The proposition is **named** below as a `def … : Prop` (pattern C):
    `V_B` and the energy-comparison predicate are opaque inputs, so the
    three-part claim is recorded as the conditional conjecture over the
    context rather than discharged by a fake projection. -/
-- Ref: [leitner2026] quantum-observable-universe/observations/borromean-hopf-energy-crossover.ts
def borromean_hopf_energy_crossover (ctx : BorromeanHopfEnergyCrossoverContext) :
    Prop :=
  ctx.M_B = 2 * ctx.V_B / ((ctx.q - 1) / ctx.q) ^ 2 ∧
  ctx.M_D = ctx.q + ctx.q⁻¹ ∧
  |ctx.E_D| > |ctx.E_B|

/-- **Symbolic crossover thresholds (proved), `rem:borromean-hopf-energy-crossover`.**
    Over any ordered commutative ring `K`, with `q > 1` and a free Borromean volume
    `V_B > 0`, take the two phase masses and binding energies in the
    denominator-free form of the remark
    (`ħ_q = (q-1)/q`, so `V_B/ħ_q² = V_B q²/(q-1)²`):
    `M_B (q-1)² = 2 V_B q²`, `M_D q = q² + 1`,
    `E_B (q-1)² = -V_B q²`, `2 E_D q = -3 (q² + 1)`.
    Then the diquark phase is lighter exactly when
    `(q²+1)(q-1)² < 2 V_B q³`, and the Hopf binding exceeds the Borromean
    binding exactly when `2 V_B q³ < 3 (q²+1)(q-1)²`. No value of `V_B` and
    no measured input enters. -/
-- Ref: [leitner2026] quantum-observable-universe/observations/borromean-hopf-energy-crossover.md
theorem borromean_hopf_crossover_symbolic {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q V_B M_B M_D E_B E_D : K)
    (hq : 1 < q) (hV : 0 < V_B)
    (hMB : M_B * (q - 1) ^ 2 = 2 * V_B * q ^ 2) (hMD : M_D * q = q ^ 2 + 1)
    (hEB : E_B * (q - 1) ^ 2 = -(V_B * q ^ 2)) (hED : 2 * E_D * q = -(3 * (q ^ 2 + 1))) :
    (M_D < M_B ↔ (q ^ 2 + 1) * (q - 1) ^ 2 < 2 * V_B * q ^ 3) ∧
    (|E_B| < |E_D| ↔ 2 * V_B * q ^ 3 < 3 * (q ^ 2 + 1) * (q - 1) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hd : 0 < (q - 1) ^ 2 := by have : 0 < q - 1 := by linarith
                                  positivity
  have hc : 0 < q * (q - 1) ^ 2 := mul_pos hq0 hd
  have hEBneg : E_B < 0 := by
    by_contra h
    push_neg at h
    have : 0 ≤ E_B * (q - 1) ^ 2 := mul_nonneg h hd.le
    have : 0 < V_B * q ^ 2 := by positivity
    linarith
  have hEDneg : E_D < 0 := by
    by_contra h
    push_neg at h
    have : 0 ≤ 2 * E_D * q := by positivity
    have : 0 < 3 * (q ^ 2 + 1) := by positivity
    linarith
  rw [abs_of_neg hEBneg, abs_of_neg hEDneg]
  constructor
  · have e1 : M_D * (q * (q - 1) ^ 2) = (q ^ 2 + 1) * (q - 1) ^ 2 := by
      linear_combination (q - 1) ^ 2 * hMD
    have e2 : M_B * (q * (q - 1) ^ 2) = 2 * V_B * q ^ 3 := by
      linear_combination q * hMB
    rw [← e1, ← e2]
    exact (mul_lt_mul_iff_of_pos_right hc).symm
  · have e1 : -E_B * (2 * q * (q - 1) ^ 2) = 2 * V_B * q ^ 3 := by
      linear_combination (-2 * q) * hEB
    have e2 : -E_D * (2 * q * (q - 1) ^ 2) = 3 * (q ^ 2 + 1) * (q - 1) ^ 2 := by
      linear_combination (-(q - 1) ^ 2) * hED
    have hc2 : 0 < 2 * q * (q - 1) ^ 2 := by positivity
    rw [← e1, ← e2]
    exact (mul_lt_mul_iff_of_pos_right hc2).symm

end QOU.Archimedean
