import QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift

/-!
# What the neutron rate does not fix in its photon factors

Bean `qou-lpih`. Over a commutative ring, for the factorised rate `neutronFullRate`:

* `outer_inner_split_free`: a constant can be moved from the outer factor to the inner one without
  changing the rate, so the rate does not define `δ_out` by itself.
* `axial_photon_factor_absorbed`: a photon factor on `g_A` enters only through `g_A·(1 + δ)`.

No measured value enters.

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift

variable {R : Type*} [CommRing R]

/-- **The outer/inner split is free.** For every constant `c` with `1 + dOut + c` a unit there is
an inner factor that gives the same rate. -/
theorem outer_inner_split_free (K fC V2 gV gA0 dOut dRV dLam c : R)
    (h : IsUnit (1 + (dOut + c))) :
    ∃ dRV', neutronFullRate K fC V2 gV gA0 (dOut + c) dRV' dLam =
      neutronFullRate K fC V2 gV gA0 dOut dRV dLam := by
  obtain ⟨n, hn⟩ := isUnit_iff_exists_inv.1 h
  refine ⟨(1 + dOut) * (1 + dRV) * n - 1, ?_⟩
  unfold neutronFullRate neutronRadKernel
  linear_combination (K * fC * V2 * (1 + dOut) * (1 + dRV) *
    (gV ^ 2 + 3 * (gA0 * (1 + dLam)) ^ 2)) * hn

/-- **Only the product `g_A·(1 + δ)` enters the rate**, so no rate separates the photon factor of
the axial coupling from the coupling. -/
theorem axial_photon_factor_absorbed (K fC V2 gV gA0 dOut dRV dLam : R) :
    neutronFullRate K fC V2 gV gA0 dOut dRV dLam =
      neutronFullRate K fC V2 gV (gA0 * (1 + dLam)) dOut dRV 0 := by
  unfold neutronFullRate neutronRadKernel
  ring

end QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift
