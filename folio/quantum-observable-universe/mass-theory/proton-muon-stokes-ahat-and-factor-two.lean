/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge

set_option autoImplicit false

/-!
# Block Witness for `prop:proton-muon-stokes-ahat-and-factor-two`

Packages the four constructive items of `prop:proton-muon-stokes-ahat-and-factor-two` from
`QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge` with zero transcendental imports.
-/

namespace QOU.MassTheory

open QOU.Core.MassInRing
open QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge

/-- Bundled theorem statement for `prop:proton-muon-stokes-ahat-and-factor-two`:
1. Step-carrier factorization $q\,(1 - q^{-1})^2 = q + q^{-1} - 2$ over any `[CommRing R]` and
   generic-offset proton–muon residual $2\,(m_{\mu,\mathrm{pred}} - m_{\mu,\mathrm{exp}})\,F_{\mathrm{Bor}}(q)
   = k_{\mathrm{sub}} - k_{\mathrm{req}}$ and its relative form
   $(m_{\mu,\mathrm{pred}} - m_{\mu,\mathrm{exp}})/m_{\mu,\mathrm{exp}} =
   (k_{\mathrm{sub}} - k_{\mathrm{req}})/(2\,m_{\mu,\mathrm{exp}}\,F_{\mathrm{Bor}}(q))$ over any `[CommRing F]`,
   when $2\,m_{\mu,\mathrm{exp}}\,F_{\mathrm{Bor}}(q)$ is a unit,
   for the proton functional `massProtonWithSub q v kSub` with an arbitrary offset `kSub`.
2. All-orders formal series identity $(q(X)\,\hbar_q(X)^2)\,\widehat{A}(X)^2 = X^2$ in `PowerSeries ℚ`
   together with low-order Bernoulli coefficients $1, 0, -1/12, 0, 1/240, 0, -1/6048$.
3. Exact finite-graph site-versus-bond factor-$2$ handshaking $\sum_{u,v} w(u,v) = 2\sum_{u<v} w(u,v)$
   over any `[CommRing R]`.
4. Exact $H_3(q)$ Iwahori–Hecke Plancherel partition of unity
   $P_{(3)}^{\mathrm{Iw}}(q) + 2\,P_{(2,1)}^{\mathrm{Iw}}(q) + P_{(1^3)}^{\mathrm{Iw}}(q) = 1$
   and bar-inversion duality $P_{(1^3)}^{\mathrm{Iw}}(q^{-1}) = P_{(3)}^{\mathrm{Iw}}(q)$. -/
theorem proton_muon_stokes_ahat_and_factor_two_bridge
    {R : Type*} [CommRing R] (qU : Rˣ)
    {V : Type*} [Fintype V] [LinearOrder V] (w : V → V → R)
    (hloop : ∀ v : V, w v v = 0) (hsym : ∀ u v : V, w u v = w v u)
    {F : Type*} [CommRing F] {q v kSub mpRatio mmuExp kReq : F}
    (hq : IsUnit q) (h1 : IsUnit (1 + q)) (h2 : IsUnit (1 + q + q ^ 2))
    (hp : massProtonWithSub q v kSub = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    ((qU : R) * (hbarQUnit qU) ^ 2 = symmChordUnit qU ∧
      2 * (massMuon q v - mmuExp) * fBor q = kSub - kReq ∧
      (massMuon q v - mmuExp) * Ring.inverse mmuExp =
        (kSub - kReq) * Ring.inverse (2 * mmuExp * fBor q)) ∧
    ((qSeries * hbarQSeries ^ 2) * ahatSqSeries = PowerSeries.X ^ 2 ∧
      PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) ∧
      PowerSeries.coeff 4 ahatSqSeries = 1 / 240 ∧
      PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048)) ∧
    siteIncidentSum w = 2 * unorderedBondSum w ∧
    (plancherelTrivIwahori q + 2 * plancherelStdIwahori q + plancherelSignIwahori q = 1 ∧
      plancherelSignIwahori (Ring.inverse q) = plancherelTrivIwahori q) :=
  ProtonMuonCarrierAndFactorTwoBridge.proton_muon_stokes_ahat_and_factor_two_bridge
    qU w hloop hsym hq h1 h2 hp hreq hu

/-- **Full statement** of `prop:proton-muon-stokes-ahat-and-factor-two`, every clause of the
four items in one conjunction:
1. `h_q = (q + 1) ħ_q` and `q ħ_q² = q + q⁻¹ - 2` for a unit `q` of a commutative ring, and, for
   the proton functional `m_p = 2 m_μ F_Bor(q) - k_sub` with an arbitrary offset `k_sub`
   (`massProtonWithSub`), the muon residual `2 (m_μ - r_μ) F_Bor(q) = k_sub - k_req` and its
   relative form `(m_μ - r_μ)/r_μ = (k_sub - k_req)/(2 r_μ F_Bor(q))`, both over a commutative
   ring, the second when `2 r_μ F_Bor(q)` is a unit;
2. `(q(X) ħ_q(X)²) Â(X)² = X²` in `ℚ[[X]]`, the coefficients `1, -1/12, 1/240, -1/6048` of
   `Â(X)²`, and the divided-power cleared-denominator identity through degree `8`;
3. `Σ_{u,v} w(u,v) = 2 Σ_{u<v} w(u,v)`, its constant-load form `|V| d = 2 Σ_{u<v} w(u,v)`, and the
   counts `2·4 = 8`, `2·6 = 12`;
4. the `H_3(q)` Plancherel partition of unity, bar duality, and the four weights equal to `1/6`
   at `q = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/proton-muon-stokes-ahat-and-factor-two.md -/
theorem proton_muon_stokes_ahat_and_factor_two
    {R : Type*} [CommRing R] (qU : Rˣ) {γ : ℕ → R} (hγ : IsDividedPowerSeq γ)
    {V : Type*} [Fintype V] [LinearOrder V] (w : V → V → R) (d : R)
    (hloop : ∀ v : V, w v v = 0) (hsym : ∀ u v : V, w u v = w v u)
    (hreg : ∀ u : V, (∑ v : V, w u v) = d)
    {F : Type*} [CommRing F] {q v kSub mpRatio mmuExp kReq : F}
    (hq : IsUnit q) (h1 : IsUnit (1 + q)) (h2 : IsUnit (1 + q + q ^ 2))
    (hp : massProtonWithSub q v kSub = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (hu : IsUnit (2 * mmuExp * fBor q)) :
    (heckeStepUnit qU = ((qU : R) + 1) * hbarQUnit qU ∧
      (qU : R) * (hbarQUnit qU) ^ 2 = symmChordUnit qU ∧
      2 * (massMuon q v - mmuExp) * fBor q = kSub - kReq ∧
      (massMuon q v - mmuExp) * Ring.inverse mmuExp =
        (kSub - kReq) * Ring.inverse (2 * mmuExp * fBor q)) ∧
    ((qSeries * hbarQSeries ^ 2) * ahatSqSeries = PowerSeries.X ^ 2 ∧
      PowerSeries.coeff 0 ahatSqSeries = 1 ∧
      PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) ∧
      PowerSeries.coeff 4 ahatSqSeries = 1 / 240 ∧
      PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048) ∧
      ((2 * γ 2) * (210 * γ 0) = 210 * (γ 1 * γ 1) ∧
        (2 * γ 2) * (-35 * γ 2) + (2 * γ 4) * (210 * γ 0) = 0 ∧
        (2 * γ 2) * (21 * γ 4) + (2 * γ 4) * (-35 * γ 2) + (2 * γ 6) * (210 * γ 0) = 0 ∧
        (2 * γ 2) * (-25 * γ 6) + (2 * γ 4) * (21 * γ 4) + (2 * γ 6) * (-35 * γ 2) +
          (2 * γ 8) * (210 * γ 0) = 0)) ∧
    (siteIncidentSum w = 2 * unorderedBondSum w ∧
      (Fintype.card V : R) * d = 2 * unorderedBondSum w ∧
      2 * 4 = (8 : ℕ) ∧ 2 * 6 = (12 : ℕ)) ∧
    (plancherelTrivIwahori q + 2 * plancherelStdIwahori q + plancherelSignIwahori q = 1 ∧
      plancherelSignIwahori (Ring.inverse q) = plancherelTrivIwahori q ∧
      plancherelSignIwahori (1 : F) = Ring.inverse 6 ∧
      plancherelSignQuadratic (1 : F) = Ring.inverse 6 ∧
      plancherelSignBalanced (1 : F) = Ring.inverse 6 ∧
      plancherelTrivIwahori (1 : F) = Ring.inverse 6) := by
  obtain ⟨hc0, _, hc2, _, hc4, _, hc6⟩ := coeff_ahatSqSeries_low
  exact ⟨⟨heckeStepUnit_eq_q_add_one_mul_hbarQUnit qU, q_mul_hbarQUnit_sq_eq_symmChordUnit qU,
      two_mul_muon_residual_mul_fBor_eq_kSub_sub_kReq hp hreq,
      muon_rel_error_eq_kSub_sub_kReq_div hp hreq hu⟩,
    ⟨q_mul_hbarQ_sq_mul_ahatSqSeries_eq_X_sq, hc0, hc2, hc4, hc6,
      ahat_divided_power_cleared_denom_order8 hγ⟩,
    ⟨siteIncidentSum_eq_two_mul_unorderedBondSum w hloop hsym,
      regular_site_load_eq_two_mul_unorderedBondSum w d hloop hsym hreg, by norm_num, by norm_num⟩,
    ⟨h3_iwahori_plancherel_sum_eq_one h1 h2, plancherelSignIwahori_inv_eq_triv hq,
      plancherelSign_candidates_at_one⟩⟩

end QOU.MassTheory
