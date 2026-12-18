import BraidKnotOctonion.WhiteheadLemma1Derived

/-!
# The Whitehead link as a braid closure

The Whitehead link is the closure of the three-strand braid `β = σ₁⁻² σ₂ σ₁⁻¹ σ₂`. On
`V_N^{⊗3}` (`N = m + 1`, `q = σ²`), with the braid action of `QuantumSl2BraidActionEnd`, this
file proves for every `N`

    vdvWhiteheadLinkJones q N = q^{(N²−1)/2} [N]⁻¹ τ(β)      (`vdvWhiteheadLinkJones_eq_braidTrace`).

Here `τ = tr(K^{⊗3} ·)` is the braid-closure quantum trace `qtrace` of
`QuantumSl2MarkovTraceEnd`, `[N] = tr_{V_N}(K)` is its value on the unknot, and
`q^{(N²−1)/2} = σ^{N²−1}` corrects the framing of `β` (writhe `−1`). So van der Veen's printed
formula is the normalised braid-closure trace, with no sign.

**The sign `(−1)^{N−1}`.** The tangle form of the same number, `tr(K⊗K · B · q^{N²−1} X)` with
the belt `B` and the clasp `X` built from the Kauffman cup and cap, differs from the
braid-closure trace by `(−1)^{N−1}` (`trace_belt_clasp_eq_braidTrace`). The sign is the flype:
turning the hook of the clasp over costs `(−1)^m s^{m(m+2)} Ř` (`claspXbar_eq_rCheck_mul_claspX`
and `trace_flype` of `QuantumSl2FlypeEnd`).

The ring-level identity is `qtrace_whitehead_vdv` of `QuantumSl2WhiteheadEnd`; this file reads it
at `s = σ`, `si = σ⁻¹`.

Issue #7912.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2 (qint zpowOf)
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.TensorEmbed (coxA)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)

/-- The Whitehead braid `σ₁⁻² σ₂ σ₁⁻¹ σ₂` as a word in the Artin group `B₃`. -/
def whiteheadWord : BraidGroupN 2 :=
  (braidGen (coxA 2) 0)⁻¹ * (braidGen (coxA 2) 0)⁻¹ * braidGen (coxA 2) 1
    * (braidGen (coxA 2) 0)⁻¹ * braidGen (coxA 2) 1

theorem whiteheadWord_eq : whiteheadWord = whiteheadBraidWord := rfl

section BraidClosure

variable (σ : ℂ) (hσ : σ ≠ 0) (m : ℕ) (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
  (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0)

theorem sq_zpow_split :
    (σ ^ 2) ^ ((m : ℤ) * (m + 2)) = σ ^ (m * (m + 2)) * σ ^ ((m : ℤ) * (m + 2)) := by
  rw [show ((m : ℤ) * (m + 2)) = ((m * (m + 2) : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
    zpow_natCast, ← pow_mul, ← pow_add]
  congr 1; ring

include hint in
/-- **The sign `(−1)^{N−1}`.** The belt–clasp trace is `(−1)^{N−1} q^{(N²−1)/2}` times the
braid-closure trace of the Whitehead braid. -/
theorem trace_belt_clasp_eq_braidTrace :
    LinearMap.trace ℂ _ (kk σ σ⁻¹ m * (beltT (sigma_mul_inv hσ) m
        * ((σ ^ 2) ^ ((m : ℤ) * (m + 2)) • claspX (sigma_mul_inv hσ) m)))
      = (-1) ^ m * σ ^ (m * (m + 2))
          * qtrace (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint)
              ⟨2, whiteheadWord⟩ := by
  rw [whiteheadWord_eq, qtrace_whitehead, zpowOf_sigma hσ, mul_smul_comm, mul_smul_comm,
    LinearMap.map_smul, smul_eq_mul, sq_zpow_split σ m]
  have hs : ((-1 : ℂ) ^ m) * (-1) ^ m = 1 := by rw [← mul_pow]; simp
  linear_combination (-(σ ^ (m * (m + 2)) * σ ^ ((m : ℤ) * (m + 2))
    * LinearMap.trace ℂ _ (kk σ σ⁻¹ m * (beltT (sigma_mul_inv hσ) m
        * claspX (sigma_mul_inv hσ) m)))) * hs

include hint in
/-- **The Whitehead link as a braid closure, for every `N`.** van der Veen's formula is the
framing-corrected braid-closure quantum trace of `σ₁⁻² σ₂ σ₁⁻¹ σ₂`, normalised by the unknot:
`vdvWhiteheadLinkJones q N = σ^{m(m+2)} [N]⁻¹ τ(β)`, `N = m + 1`, `q = σ²`. -/
theorem vdvWhiteheadLinkJones_eq_braidTrace :
    vdvWhiteheadLinkJones (σ ^ 2) (m + 1)
      = σ ^ (m * (m + 2)) * (qint (σ ^ 2) (m + 1))⁻¹
          * qtrace (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint)
              ⟨2, whiteheadWord⟩ := by
  rw [vdvWhiteheadLinkJones_eq_vdvRing σ hσ m hq2 hint, whiteheadWord_eq, qtrace_whitehead_vdv,
    zpowOf_sigma hσ, sq_zpow_split σ m]
  ring

end BraidClosure

end QOU.Knot.FigureEightVolume
