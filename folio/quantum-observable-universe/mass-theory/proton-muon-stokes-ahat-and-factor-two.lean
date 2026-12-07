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
   proton–muon tension relation $(m_{\mu,\mathrm{pred}} - m_{\mu,\mathrm{exp}})/m_{\mu,\mathrm{exp}} =
   (12 - k_{\mathrm{req}})/(2\,m_{\mu,\mathrm{exp}}\,F_{\mathrm{Bor}}(q))$ over any `[Field F]`.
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
    {F : Type*} [Field F] {q v mpRatio mmuExp kReq : F}
    (hq : q ≠ 0) (h1 : 1 + q ≠ 0) (h2 : 1 + q + q ^ 2 ≠ 0)
    (hp : massProton q v = mpRatio)
    (hreq : 2 * mmuExp * fBor q - kReq = mpRatio)
    (h2f : (2 : F) ≠ 0) (hmu : mmuExp ≠ 0) (hf : fBor q ≠ 0) :
    ((qU : R) * (hbarQUnit qU) ^ 2 = symmChordUnit qU ∧
      (massMuon q v - mmuExp) / mmuExp = (12 - kReq) / (2 * mmuExp * fBor q)) ∧
    ((qSeries * hbarQSeries ^ 2) * ahatSqSeries = PowerSeries.X ^ 2 ∧
      PowerSeries.coeff 2 ahatSqSeries = -(1 / 12) ∧
      PowerSeries.coeff 4 ahatSqSeries = 1 / 240 ∧
      PowerSeries.coeff 6 ahatSqSeries = -(1 / 6048)) ∧
    siteIncidentSum w = 2 * unorderedBondSum w ∧
    (plancherelTrivIwahori q + 2 * plancherelStdIwahori q + plancherelSignIwahori q = 1 ∧
      plancherelSignIwahori q⁻¹ = plancherelTrivIwahori q) :=
  ProtonMuonCarrierAndFactorTwoBridge.proton_muon_stokes_ahat_and_factor_two_bridge
    qU w hloop hsym hq h1 h2 hp hreq h2f hmu hf

end QOU.MassTheory
