import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA

/-!
# Step C, braiding: the analytic `D_ℏ` braiding as the h-adic one at `h = 2πiℏ`

Step C of `docs/audits/2026-11-27-kz-trio-strangler-plan.md` (bean `qou-tnz5`). The h-adic
Drinfeld category (`QOU/BraidsAndKnots/HAdicDrinfeld/`) braids two representations by
`σ ∘ E_N(h t)`, with `E_N(x) = Σ_{i<N} x^i / (2^i i!)` the truncation of `exp(x/2)`
(`FormalBridgeA.expHalfT`) and `t` the `𝔤𝔩₂` Casimir, which acts on `V ⊗ V` as the flip `PV`.
The analytic `D_ℏ` braids `V ⊗ V` by `βmat ℏ V V = PV · exp(iπℏ (PV − ½))`.

* `tendsto_βmat` — **the comparison**: for every pair of tensor words `X, Y`, with
  `t_{X,Y} = tB(bL, bR)` the `𝔤𝔩₂` block Casimir, `β_{X,Y}` is the limit of
  `glScalar · σ · E_N(2πiℏ · t_{X,Y})`. The scalar `glScalar = e^{−iπℏ|X||Y|/2}` is central: it
  is the `𝔤𝔩₂`/`𝔰𝔩₂` normalisation `½|X||Y|` that `Braiding` records. For `X = Y = V`,
  `t = PV` and the h-adic side is `PV · E_N(2πiℏ · PV)`, the two-strand factor of
  `FormalBridgeA.dSigma1` at `c = 2πiℏ`.

The algebra (`exp` of a sum of commuting terms, the `𝔰𝔩₂` vs `𝔤𝔩₂` Casimir) is inside the proof;
the archimedean input is that the truncations `E_N(x)` sum to `exp(x/2)`, the integer-index
tower `N ↦ E_N(x)` summed at a point (type T2).

So the analytic braiding is the specialisation of the h-adic one, with one
archimedean step. The associator does not compare this way: the h-adic category takes a rational
`Φ`, the analytic one takes `Φ_KZ`, and they agree only up to a twist (Drinfeld). That comparison
is the cited `FormalBridgeA.DrinfeldKohnoCited`, which this file does not touch.

Archimedean step: T2 tendsto_βmat

Sorry-free.

-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that
--   is closely connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open Filter Topology Finset Obj QOU.KZ.BlockResidues
open QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA (expHalfT)

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- The central `𝔤𝔩₂`/`𝔰𝔩₂` scalar `e^{−iπℏ |X||Y| / 2}` of the braiding of `X ⊗ Y`. -/
def glScalar (c : ℂ) (X Y : Obj) : ℂ :=
  Complex.exp (Real.pi * Complex.I * -(c * ((1 / 2 : ℂ) * ((bL X Y).card * (bR X Y).card : ℕ))))

/-- **Step C for the braiding.** `β_{X,Y}` of `D_ℏ` is the limit of the h-adic braiding
`σ · E_N(h t_{X,Y})` at `h = 2πiℏ`, times the central scalar `glScalar`. The one archimedean
input is that the truncations `E_N(x)` sum to `exp(x/2)`. -/
theorem tendsto_βmat (c : ℂ) (X Y : Obj) :
    Tendsto (fun N => glScalar c X Y • (reidx (swapLegs X Y) *
        expHalfT N ((2 * Real.pi * Complex.I * c) • tB ℂ 2 (bL X Y) (bR X Y))))
      atTop (𝓝 (βmat c X Y)) := by
  -- the truncations converge to `exp(x/2)`
  have hE : ∀ x : EndL (Leaves (tensor X Y)),
      Tendsto (fun N => expHalfT N x) atTop (𝓝 (NormedSpace.exp ((1 / 2 : ℂ) • x))) := by
    intro x
    have h := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) ((1 / 2 : ℂ) • x)).tendsto_sum_nat
    refine h.congr fun N => ?_
    unfold expHalfT
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_pow, smul_smul, ← Rat.cast_smul_eq_qsmul ℂ]
    congr 1
    push_cast
    rw [one_div, inv_pow, mul_inv, mul_comm]
  -- the braiding is `glScalar · σ · exp(½ h t)`
  set r : ℂ := (1 / 2 : ℂ) * ((bL X Y).card * (bR X Y).card : ℕ)
  have hsplit : c • tsl (bL X Y) (bR X Y) =
      c • tB ℂ 2 (bL X Y) (bR X Y) + (-(c * r)) • (1 : EndL (Leaves (tensor X Y))) := by
    rw [tB_eq_tsl (disj_bLR X Y), smul_add, smul_smul, neg_smul, add_neg_cancel_right]
  have hcomm : Commute (c • tB ℂ 2 (bL X Y) (bR X Y))
      ((-(c * r)) • (1 : EndL (Leaves (tensor X Y)))) :=
    (Commute.one_right _).smul_right _ |>.smul_left _
  have hβ : βmat c X Y = glScalar c X Y • (reidx (swapLegs X Y) *
      NormedSpace.exp ((1 / 2 : ℂ) •
        ((2 * Real.pi * Complex.I * c) • tB ℂ 2 (bL X Y) (bR X Y)))) := by
    rw [βmat, hsplit, expi_add hcomm, expi_smul_one, Matrix.mul_smul, Matrix.mul_one,
      ← Matrix.mul_smul, glScalar]
    congr 1
    unfold expi
    rw [smul_smul, smul_smul,
      show (1 / 2 * (2 * (Real.pi : ℂ) * Complex.I * c)) = Real.pi * Complex.I * c by ring]
  rw [hβ]
  have hc : Continuous fun M : EndL (Leaves (tensor X Y)) =>
      glScalar c X Y • (reidx (swapLegs X Y) * M) :=
    (continuous_const_smul _).comp (continuous_const.matrix_mul continuous_id)
  exact (hc.tendsto _).comp (hE _)

end QOU.KZ.Drinfeld

end
