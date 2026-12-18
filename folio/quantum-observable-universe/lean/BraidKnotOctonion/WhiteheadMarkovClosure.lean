import BraidKnotOctonion.WhiteheadBraidClosure

/-!
# The Whitehead trace as a Markov invariant

`WhiteheadBraidClosure` writes van der Veen's formula as the framing-corrected trace
`θ · τ(β)` of the braid `β = σ₁⁻² σ₂ σ₁⁻¹ σ₂`, with `θ = q^{(N²−1)/2}` and `τ` the quantum trace
`qtrace` of `QuantumSl2MarkovTraceEnd` on the word `whiteheadWord ∈ B₃`. The writhe of `β` is
`−1`, so `θ · τ(β)` is exactly the writhe-normalised functional `θ^{−w} τ` of
`jonesSl2_isMarkovInvariant`:

    vdvWhiteheadLinkJones q N = [N]⁻¹ · J(β),      J = θ^{−w(·)} τ      (`vdvWhiteheadLinkJones_eq_jones`).

`J` is unchanged by both Markov moves, so van der Veen's formula equals `[N]⁻¹ J(β')` for every
braid `β'` Markov-equivalent to `β` (`vdvWhiteheadLinkJones_eq_jones_of_markovEquiv`). It is an
invariant of the closed braid, not of the chosen word.

Issue #7912.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1
-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links"
-/

namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2 (qint zpowOf)
open QOU.Mass.QuantumSl2.Alg

section Closure

open QOU.IwahoriHecke.TensorEmbed (coxA coxA_symm)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.IwahoriHecke.JonesNormalisation (writhe)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- The writhe of the Whitehead braid is `−1`. -/
theorem writhe_whiteheadWord :
    artinFraming.w 2 whiteheadWord = Multiplicative.ofAdd (-1 : ℤ) := by
  show writhe (coxA 2) coxA_symm _ = _
  simp [whiteheadWord]

variable (σ : ℂ) (hσ : σ ≠ 0) (m : ℕ) (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
  (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0)

include hint in
/-- **van der Veen's formula is the coloured Jones functional of the Whitehead braid.**
With `J = θ^{−w(·)} τ` the writhe-normalised quantum trace of `jonesSl2_isMarkovInvariant`,
`vdvWhiteheadLinkJones q N = [N]⁻¹ · J(σ₁⁻² σ₂ σ₁⁻¹ σ₂)`, `N = m + 1`, `q = σ²`. -/
theorem vdvWhiteheadLinkJones_eq_jones :
    vdvWhiteheadLinkJones (σ ^ 2) (m + 1)
      = (qint (σ ^ 2) (m + 1))⁻¹ * normalise artinFraming (thetaU (sigma_mul_inv hσ) m)⁻¹ 1
          (qtrace (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint))
            ⟨2, whiteheadWord⟩ := by
  rw [normalise_apply, writhe_whiteheadWord, toAdd_ofAdd, zpow_neg_one, inv_inv, one_pow,
    mul_one, vdvWhiteheadLinkJones_eq_braidTrace σ hσ m hq2 hint, coe_thetaU, zpowOf_sigma hσ,
    show ((m : ℤ) * (m + 2)) = ((m * (m + 2) : ℕ) : ℤ) by push_cast; ring, zpow_natCast]
  ring

include hint in
/-- **The Whitehead formula is an invariant of the closed braid.** For every braid `p`
Markov-equivalent to `σ₁⁻² σ₂ σ₁⁻¹ σ₂`, `vdvWhiteheadLinkJones q N = [N]⁻¹ · J(p)`. -/
theorem vdvWhiteheadLinkJones_eq_jones_of_markovEquiv {p : Tot BraidGroupN}
    (h : MarkovEquiv artinTower ⟨2, whiteheadWord⟩ p) :
    vdvWhiteheadLinkJones (σ ^ 2) (m + 1)
      = (qint (σ ^ 2) (m + 1))⁻¹ * normalise artinFraming (thetaU (sigma_mul_inv hσ) m)⁻¹ 1
          (qtrace (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint)) p := by
  rw [vdvWhiteheadLinkJones_eq_jones σ hσ m hq2 hint,
    (jonesSl2_isMarkovInvariant (sigma_mul_inv hσ) m (isUnit_sq_sub hq2)
      (isUnit_qfact hq2 hint)).descends h]

end Closure

end QOU.Knot.FigureEightVolume
