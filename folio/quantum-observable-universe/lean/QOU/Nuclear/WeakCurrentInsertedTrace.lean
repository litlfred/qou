import QOU.Nuclear.FlavourC1LabelledTrace
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# The weak-current-inserted flavour trace (a reading, not adopted)

Front G, Dec 5 2026, continuing the `Q_β` gap lead (PR 11668, 11685).

C1 reads the decay functional as `ε_n − ε_p`, the `K`-weighted trace of `V³` on each nucleon
weight space. That functional has equal block weights `(1, 1)` (`refined_equal_blocks`). This file
records the **current-inserted** reading: put the weak current pair through the trace, the
`n → p → n` loop `Δ(F)Δ(E)` on `W_n` and the `p → n → p` loop `Δ(E)Δ(F)` on `W_p`.

The coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, iterated to three strands, was
restricted to the weight spaces by the exact probe
`computations/probes/flavour/weak_current_inserted_trace_probe.py`. In the basis in which `V³`
on `W_p` is `V3A` (and on `W_n` is `V3B`), both loops are the same matrix
`J = 1 + w wᵀ` with `w = (q⁻¹, 1, q)`. The probe also checks that `Δ(E)`, `Δ(F)` commute with
both braid generators on `(C²)^{⊗3}`.

## Proved here (any commutative ring, `q·qi = 1`)

1. `J_w`: `J w = [2]² w` (the `χ_(3)` line, `w = qi·(1, q, q²)`), and `J v = v` whenever
   `wᵀ v = 0`: block weights `([2]², 1)`, not C1's `(1, 1)`.
2. `trace_J_V3A`, `trace_J_V3B`: `tr(J·V³) = tr(V³) + [3]` on both weight spaces.
3. `currentDecay_eq`: the current-inserted functional is `C1 + (qi − q)·[3]·d`, i.e.
   `−(q − qi)·([2]² + χ₍₂,₁₎(V³))·d`.
4. `classical_ratio`: at `q = 1` its block sum is `6` against C1's `3`, so in any common unit the
   classical value doubles: `Q_β/m_e = 3/2` instead of `3/4` under U-1.

## What is NOT claimed

* That the decay functional is the current-inserted one. That would replace the C1 reading
  (`def:decay-functional-weight-trace`, N33): a core-definition change, the owner's own tap.
* The other loop order (`FE` on `W_p`, `EF` on `W_n`) passes through the `Δ` sectors `uuu`, `ddd`
  instead of the n↔p channel; the probe records it (classical ratio `1`) and it is not used.
* No measured value enters. The comparison of `3/2` with the classical gap of PR 11668 is in the
  audit only, and the reading is not chosen by it.
-/

namespace QOU.QBeta.WeakCurrentInsertedTrace

open Matrix
open QOU.QBeta.FlavourC1LabelledTrace

variable {R : Type*} [CommRing R]

/-- The `K`-twisted trivial vector `w = (qi, 1, q)` (`= qi · trivVec`). -/
def wvec (q qi : R) : Fin 3 → R := ![qi, 1, q]

/-- The current loop on a nucleon weight space: `J = 1 + w wᵀ`. -/
def J (q qi : R) : Matrix (Fin 3) (Fin 3) R := 1 + vecMulVec (wvec q qi) (wvec q qi)

theorem J_eq (q qi : R) (hq : q * qi = 1) :
    J q qi = !![1 + qi ^ 2, qi, 1; qi, 2, q; 1, q, 1 + q ^ 2] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [J, wvec, vecMulVec] <;> (first | ring1 | linear_combination hq)

/-- `J v = v + (w ⬝ v)·w`. -/
theorem J_mulVec (q qi : R) (v : Fin 3 → R) :
    J q qi *ᵥ v = v + (wvec q qi ⬝ᵥ v) • wvec q qi := by
  ext i; fin_cases i <;>
    simp [J, wvec, vecMulVec, mulVec, dotProduct, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.add_apply] <;> ring

/-- `w ⬝ w = q² + 2 + qi²` when `q·qi = 1`, i.e. `[2]² − 1 + 1`. -/
theorem w_dot_w (q qi : R) (hq : q * qi = 1) :
    wvec q qi ⬝ᵥ wvec q qi + 1 = (q + qi) ^ 2 := by
  simp [wvec, dotProduct, Fin.sum_univ_three]
  linear_combination -2 * hq

/-- **Block weight on the `χ_(3)` line**: `J w = [2]² w`. -/
theorem J_w (q qi : R) (hq : q * qi = 1) :
    J q qi *ᵥ wvec q qi = (q + qi) ^ 2 • wvec q qi := by
  have h := w_dot_w q qi hq
  rw [J_mulVec, ← h]
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- **Block weight `1` on the complement**: `J v = v` whenever `wᵀ v = 0`. -/
theorem J_perp (q qi : R) (v : Fin 3 → R) (hv : wvec q qi ⬝ᵥ v = 0) :
    J q qi *ᵥ v = v := by
  rw [J_mulVec, hv, zero_smul, add_zero]

/-- `tr_{W_p}(J·V³) = tr_{W_p}(V³) + [3]`. -/
theorem trace_J_V3A (q qi : R) (hq : q * qi = 1) :
    trace (J q qi * V3A q qi) = trace (V3A q qi) + (q ^ 2 + 1 + qi ^ 2) := by
  rw [J_eq q qi hq, trace_V3A_eq]
  simp [V3A, VA, Ap1, Ap2Inv, Matrix.trace_fin_three]
  linear_combination (-q^5*qi + 4*q^4*qi^2 - 6*q^3*qi^3 + 2*q^3*qi + 4*q^2*qi^4
    - 4*q^2*qi^2 + q^2 - q*qi^5 + 2*q*qi^3 + qi^2 + 1) * hq

/-- `tr_{W_n}(J·V³) = tr_{W_p}(V³) + [3]`. -/
theorem trace_J_V3B (q qi : R) (hq : q * qi = 1) :
    trace (J q qi * V3B q qi) = trace (V3A q qi) + (q ^ 2 + 1 + qi ^ 2) := by
  rw [J_eq q qi hq, trace_V3A_eq]
  simp [V3B, VB, Bn1, Bn2Inv, Matrix.trace_fin_three]
  linear_combination (2*q^4 - 8*q^3*qi + 12*q^2*qi^2 - 8*q*qi^3 + 2*q*qi + 2*qi^4 + 1) * hq

/-- The current-inserted decay functional on the γγ base, normalisation `d` (`= 1/[2]³`). -/
def currentDecay (q qi d : R) : R :=
  qi * trace (J q qi * V3B q qi) * d - q * trace (J q qi * V3A q qi) * d

/-- **The current-inserted functional is C1 plus `(qi − q)·[3]·d`.** -/
theorem currentDecay_eq (q qi d : R) (hq : q * qi = 1) :
    currentDecay q qi d
      = (epsN' qi d (V3B q qi) - epsP' q d (V3A q qi)) + (qi - q) * (q ^ 2 + 1 + qi ^ 2) * d := by
  unfold currentDecay epsN' epsP'
  rw [trace_J_V3A q qi hq, trace_J_V3B q qi hq, trace_V3B_eq_V3A q qi hq]
  ring

/-- **Block form**: `−(q − qi)·([2]² + χ₍₂,₁₎(V³))·d`, against C1's `−(q − qi)·(1 + χ₍₂,₁₎)·d`. -/
theorem currentDecay_blocks (q qi d : R) (hq : q * qi = 1) :
    currentDecay q qi d = -(q - qi) * ((q + qi) ^ 2 + chi21 q qi) * d := by
  rw [currentDecay_eq q qi d hq]
  unfold epsN' epsP' chi21
  rw [trace_V3B_eq_V3A q qi hq]
  linear_combination (2 * (q - qi) * d) * hq

/-- **Classical block sums**: at `q = 1`, `[2]² + χ₍₂,₁₎ = 6` and `1 + χ₍₂,₁₎ = 3`. So in any
common unit the current-inserted reading is exactly twice C1 in the classical limit. -/
theorem classical_ratio :
    ((1 : R) + 1) ^ 2 + chi21 (1 : R) 1 = 2 * (1 + chi21 (1 : R) 1) ∧ 1 + chi21 (1 : R) 1 = 3 := by
  unfold chi21; rw [trace_V3A_eq]; constructor <;> ring

/-! ## Rate side: the loop carries the axial depletion of `g_A⁽⁰⁾`

The corpus derives `g_A⁽⁰⁾(q) = (5/3)·[3]/[2]²` from the spin-flavour charge `5/3`
(`SpinFlavour.axial_charge`) and the identity `[2]² − 1 = [3]`
(`WeakDecayKMSPassivityAndCouplings.axial_reflection_depletion_cleared`). Here both factors are
read off the current loop: `[2]²` is its eigenvalue on the `χ_(3)` line and `[3]` its excess
`w ⬝ w` over C1. So the cleared `g_A⁽⁰⁾` identity holds with the loop's own data. This identifies
the loop's q-structure with the axial coupling's; the factor `5/3` still comes from spin-flavour,
not from this loop. -/

open QOU.StandardModel in
/-- The loop eigenvalue on `χ_(3)` is `[2]²` and its excess over C1 is `[3]`, for a unit `q`. -/
theorem loop_data_unit (q : Rˣ) :
    J (q : R) ↑q⁻¹ *ᵥ wvec (q : R) ↑q⁻¹ = (qTwoUnit q) ^ 2 • wvec (q : R) ↑q⁻¹ ∧
      wvec (q : R) ↑q⁻¹ ⬝ᵥ wvec (q : R) ↑q⁻¹ = qThreeUnit q := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  refine ⟨?_, ?_⟩
  · rw [J_w _ _ hq]; rfl
  · simp [wvec, dotProduct, Fin.sum_univ_three, qThreeUnit]; ring

open QOU.StandardModel in
/-- **The axial depletion from the loop**: with `λ` the loop eigenvalue on `χ_(3)` and `w ⬝ w` its
excess, `3⟨p↑|A|p↑⟩·(λ − 1) = 5⟨p↑|p↑⟩·(w ⬝ w)`, the cleared form of
`g_A⁽⁰⁾ = (5/3)(1 − λ⁻¹)`. -/
theorem axial_depletion_from_loop (q : Rˣ) (lam : R)
    (hlam : J (q : R) ↑q⁻¹ *ᵥ wvec (q : R) ↑q⁻¹ = lam • wvec (q : R) ↑q⁻¹) :
    3 * (spinFlavourAxialSum : R) * (lam - 1) =
      5 * (spinFlavourNormSq : R) * (wvec (q : R) ↑q⁻¹ ⬝ᵥ wvec (q : R) ↑q⁻¹) := by
  obtain ⟨h1, h2⟩ := loop_data_unit (R := R) q
  -- the middle entry of `w` is `1`, so the eigenvalue is read off there
  have e : lam = (qTwoUnit q) ^ 2 := by
    have a := congrFun hlam 1
    have b := congrFun h1 1
    simp [wvec] at a b
    rw [← a, b]
  rw [e, h2, ← axial_reflection_depletion_cleared]

end QOU.QBeta.WeakCurrentInsertedTrace
