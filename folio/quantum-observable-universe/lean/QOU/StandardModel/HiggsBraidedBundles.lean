import QOU.StandardModel.HiggsExchangeSign
import QOU.StandardModel.GoldstoneChargeGrading
import QOU.StandardModel.HiggsSelfConjugate
import QOU.StandardModel.HiggsChiralConnection
import QOU.StandardModel.HiggsFrobeniusNakayama

/-!
# Higgs channels in braided monoidal terms: bundled statements

Each theorem collects the items of one paper proposition; the pieces are proved in the
imported modules. Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsBraidedBundles

open QOU.StandardModel

/-- `prop:higgs-singlet-adjoint-channels`. -/
theorem singlet_adjoint_channels {A : Type*} [Ring A] {R : Type*} [CommRing R] [IsDomain R]
    (σ σi q qi : A) (hq : q * qi = 1) (hqc : ∀ x : A, q * x = x * q)
    (hqic : ∀ x : A, qi * x = x * qi) (hecke : σ * σ = (q - qi) * σ + 1)
    (hinv : σi = σ - (q - qi)) (r ri : R) (hr : r * ri = 1) (hgen : r ^ 2 ≠ ri ^ 2) :
    (qi - σi = q - σ) ∧ ((q - σ) * (q - σ) = (q + qi) * (q - σ)) ∧
    (∑ c ∈ GoldstoneChargeGrading.charges, GoldstoneChargeGrading.piece r ri c
        = (-(r + ri)) ^ 2 - 1) ∧
    (∀ c ∈ GoldstoneChargeGrading.charges,
        GoldstoneChargeGrading.piece ri r c = GoldstoneChargeGrading.piece r ri (-c)) ∧
    (∀ c ∈ GoldstoneChargeGrading.charges,
        GoldstoneChargeGrading.piece ri r c = GoldstoneChargeGrading.piece r ri c ↔ c = 0) ∧
    (∀ c ∈ GoldstoneChargeGrading.charges, GoldstoneChargeGrading.piece (1 : R) 1 c = 1) :=
  ⟨HiggsCupCapChannel.cupcap_mirror_fixed σ σi q qi hinv,
   HiggsCupCapChannel.cupcap_sq σ q qi hq hqc hqic hecke,
   GoldstoneChargeGrading.pieces_sum r ri hr,
   GoldstoneChargeGrading.piece_mirror r ri,
   HiggsSelfConjugate.mirror_fixed_iff r ri hgen,
   GoldstoneChargeGrading.piece_at_one⟩

/-- `prop:higgs-frobenius-nakayama`. -/
theorem frobenius_nakayama {R : Type*} [CommRing R] [IsDomain R] (q qi : R) (hq : q * qi = 1)
    (hgen : q ^ 4 ≠ 1) :
    (∀ x y, HiggsFrobeniusNakayama.tau q qi (HiggsFrobeniusNakayama.E2.mul x y)
        = HiggsFrobeniusNakayama.tau q qi (HiggsFrobeniusNakayama.E2.mul (HiggsFrobeniusNakayama.nu q qi y) x)) ∧
    (∀ y, (HiggsFrobeniusNakayama.nu q qi y).b = qi ^ 2 * y.b) ∧
    (∀ y, (HiggsFrobeniusNakayama.nu q qi y).c = q ^ 2 * y.c) ∧
    (∀ y, HiggsFrobeniusNakayama.nu q qi y = y ↔ y.b = 0 ∧ y.c = 0) ∧
    HiggsFrobeniusNakayama.nu q qi HiggsFrobeniusNakayama.E2.one = HiggsFrobeniusNakayama.E2.one ∧
    (∀ y, HiggsFrobeniusNakayama.tau q qi (HiggsFrobeniusNakayama.nu q qi y)
        = HiggsFrobeniusNakayama.tau q qi y) ∧
    HiggsFrobeniusNakayama.tau q qi HiggsFrobeniusNakayama.E2.one = q + qi ∧
    HiggsFrobeniusNakayama.tau q qi (HiggsFrobeniusNakayama.E2.diag qi (-q)) = 0 :=
  ⟨HiggsFrobeniusNakayama.frobenius_twisted q qi hq,
   HiggsFrobeniusNakayama.nakayama_01 q qi,
   HiggsFrobeniusNakayama.nakayama_10 q qi,
   HiggsFrobeniusNakayama.nakayama_fixed_iff q qi hq hgen,
   HiggsFrobeniusNakayama.nakayama_one q qi hq,
   HiggsFrobeniusNakayama.counit_nakayama q qi hq,
   HiggsFrobeniusNakayama.counit_one q qi,
   HiggsFrobeniusNakayama.counit_neutral q qi⟩

/-- `prop:higgs-chiral-difference`. -/
theorem chiral_difference {A : Type*} [Ring A] {R : Type*} [CommRing R]
    (σ σi q qi : A) (hinv : σi = σ - (q - qi)) (r ri : R) (hr : r * ri = 1) :
    (σ - σi = q - qi) ∧
    (∀ (x y : R) (n : ℕ),
        x ^ n - y ^ n = (x - y) * ∑ i ∈ Finset.range n, x ^ i * y ^ (n - 1 - i)) ∧
    (∀ (x y : R) (n : ℕ), ∑ i ∈ Finset.range n, y ^ i * x ^ (n - 1 - i)
        = ∑ i ∈ Finset.range n, x ^ i * y ^ (n - 1 - i)) ∧
    (r - ri = 0 ↔ r ^ 2 = 1) ∧
    (∀ (μ : R → R) (g : R), μ g = g → g * μ g = g * g) ∧
    (∀ (μ : R → R) (g : R), μ g = -g → g * μ g = -(g * g)) ∧
    ((r + ri) + (r - ri) = 2 * r) ∧ ((r + ri) - (r - ri) = 2 * ri) ∧
    ((r + ri) ^ 2 - (r - ri) ^ 2 = 4) :=
  ⟨HiggsChiralConnection.skein_difference σ σi q qi hinv,
   HiggsChiralConnection.chiral_difference_factor,
   HiggsChiralConnection.chiral_cofactor_mirror,
   HiggsChiralConnection.gap_vanishes_iff r ri hr,
   fun μ _ h => HiggsExchangeSign.exchange_even μ h,
   fun μ _ h => HiggsExchangeSign.exchange_odd μ h,
   HiggsChiralConnection.even_add_odd r ri,
   HiggsChiralConnection.even_sub_odd r ri,
   HiggsChiralConnection.even_sq_sub_odd_sq r ri hr⟩

end QOU.StandardModel.HiggsBraidedBundles
