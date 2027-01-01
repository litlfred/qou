/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import QOU.StandardModel.ComplexSkewCayleyJarlskog
import QOU.StandardModel.CkmPhaseSignOrientationField

/-!
# `κ` at the `C₅`-fixed cusps of Bring: residual symmetry does not fix it

Follow-on to `QOU.StandardModel.CkmPhaseSignOrientationField` (Dec 19). There
`sign J_CKM = sign r · sign G`, with leading factor `A = 3λμ(t_u − t_d)`, where `t` is the
`5`-content of a sector's coupling (hops `4 : (1, 1)`, `5 : (2, −1)`), and modular forms on Bring
carry `5`s whose size "no symmetry fixes". Here the one place a symmetry could act is tested: the
couplings evaluated at a point fixed by the generation `C₅`, a `C₅`-fixed cusp `p_j` (tangent
character `ζ^j`). Preregistration: `kappa-c5-cusps-prereg.md` (Dec 26 2026, before computing).

**Results.**
* `fibre_exponent_Lk`, `fibre_exponent_M2`: on `L_k = K^k(D)^{k−1}` (`k ≥ 1`, weight `2k`) the
  `C₅` fibre character at `p_j` is `ζ^{−j}` for every `k`; on `M₂ = H⁰(K(D))` it is trivial.
  By residual symmetry the value of an equivariant multiplet at `p_j` lies in that eigenline.
* `four_restricted_c5`, `five_restricted_c5`: restricted to `C₅`, the `4` has each nontrivial
  character once and no trivial one; the `5` has every character once. So at `p_j` both the `4`
  and the `5` parts of a weight-`2k` coupling have exactly one allowed line, the charge `−j`
  line, the same in both sectors and at every weight; an `M₂` coupling has no `4` part and only
  the charge-`0` part of its `5`, so it has no hops at the cusp.
* `weight6_four_content`, `weight6_five_content` (with `s4_*` on main): from weight 4 on, the `4`
  and the `5` each occur at least three times. Since `deg L_k(−D) = 30k − 48 > 6` for `k ≥ 2`,
  evaluation onto the cusp fibres is onto (Riemann–Roch, cited), so each charge component is a
  nonzero linear form on its multiplicity space: `t` at `p_j` is a free ratio.
* `kappa_flips_with_five_content`: with everything else fixed (down sector pure `4`, up sector
  `4 + t·5`), the Jarlskog plaquette is `6888960` at `t = 1/4`, `0` at `t = 0` and `−1036800` at
  `t = −1/4`. So the sign of CP violation, and with it `κ`, changes with the free `5`-content.

**Table over weight pairs** (`S₂ = H^{1,0}`, `M₂`, `M_{2k}` for `k ≥ 2`): `(S₂, S₂)`: `t_u = t_d = 0`,
`J = 0`, `κ` undefined; any pair with `M₂`: no hops at the cusp in that sector; every other pair:
`t` free in at least one sector, `κ` undetermined. No cell fixes `κ`.

**Verdict.** No-go: even at the `C₅`-fixed cusps, `κ` is the sign of a free combination of
coupling coefficients. Fixing it needs a new premise (a specific modular multiplet per sector).
No weights are adopted and no measured sign is used.

Tier: proved (exponent arithmetic, the class sums, the plaquette witnesses). Cited: the
holomorphic Lefschetz traces (computed exactly in
`computations/probes/ckm_cp_sign_fixer/kappa_c5_cusps.py`, reusing
`bring_modular_forms_a5_content.py`), residual symmetry at fixed points, Riemann–Roch vanishing.
-/

namespace QOU.StandardModel.KappaResidualC5Cusps

open QOU.StandardModel.ComplexSkewCayleyJarlskog

/-- Fibre exponent of `L_k = K^k(D)^{k−1}` at a cusp with tangent `a`: `a^{−k} · a^{k−1} = a^{−1}`. -/
theorem fibre_exponent_Lk (k : ℤ) : -k + (k - 1) = -1 := by ring

/-- Fibre exponent of `K(D)` at a cusp: `a^{−1} · a = a^0`. -/
theorem fibre_exponent_M2 : (-1 : ℤ) + 1 = 0 := by norm_num

/-- `4|C₅`: trivial character `0` times (`(4 + 4·(−1))/5`), each nontrivial one once
(`(4 − (−1))/5`); `χ₄ = −1` on every nontrivial element of `C₅`. -/
theorem four_restricted_c5 : (4 + 4 * (-1) : ℤ) = 0 * 5 ∧ (4 - (-1) : ℤ) = 1 * 5 := by norm_num

/-- `5|C₅`: every character once (`χ₅ = 0` on nontrivial elements of `C₅`). -/
theorem five_restricted_c5 : (5 + 4 * 0 : ℤ) = 1 * 5 ∧ (5 - 0 : ℤ) = 1 * 5 := by norm_num

/-- Weight 6 (`H⁰(K³(D)²)`, traces `63, −1, 0, −2, −2` on `e, (12)(34), (123), 5A, 5B`) has
five `4`s. -/
theorem weight6_four_content : (1 * 63 * 4 + 15 * (-1) * 0 + 20 * 0 * 1 + 12 * (-2) * (-1) +
    12 * (-2) * (-1) : ℤ) = 5 * 60 := by norm_num

/-- Weight 6 has five `5`s. -/
theorem weight6_five_content : (1 * 63 * 5 + 15 * (-1) * 1 + 20 * 0 * (-1) + 12 * (-2) * 0 +
    12 * (-2) * 0 : ℤ) = 5 * 60 := by norm_num

/-- Degree of `L_k(−D)`: `6k + 24(k−1) − 24 = 30k − 48 > 6 = 2g − 2` for `k ≥ 2`. -/
theorem deg_twisted_gt (k : ℕ) (hk : 2 ≤ k) : 6 < 30 * k - 48 := by omega

/-- **`κ` flips with the free `5`-content.** Down hops pure `4`, `(1, 1)`; up hops `i·4(1 + 2t, 1 − t)`
at `t = 1/4, 0, −1/4`, i.e. `i(6, 3)`, `i(4, 4)`, `i(2, 5)`. -/
theorem kappa_flips_with_five_content :
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 6⟩ ⟨0, 3⟩ ⟨1, 0⟩ ⟨1, 0⟩) = 6888960 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 4⟩ ⟨0, 4⟩ ⟨1, 0⟩ ⟨1, 0⟩) = 0 ∧
    jarlskogPlaquette1122 (ckmTwoSectorNumer (R := ℤ) ⟨0, 2⟩ ⟨0, 5⟩ ⟨1, 0⟩ ⟨1, 0⟩) = -1036800 := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## Which fixed multiplet could each sector carry (criteria preregistered Dec 26)

Criteria (`kappa-multiplet-criteria-prereg.md`, fixed before any sign): C1 covariance
(`Y ∈ 4 ⊗ 4 = 1 + 3 + 3' + 4 + 5`; spinorial `A₅'` multiplets excluded); C2 multiplets on Bring;
C3 weights/anomaly (not decisive, main assigns no weights); C4 multiplicity one in its weight;
C5 both single-step hops non-zero at the `C₅`-fixed cusp in each sector.

C4 survivors, from the Lefschetz content (class sums below): `S₂ · 4`, `M₂ · 4`, weight-4 `3`
and `3'`, and singlets at weights 8 and 10. C5 then removes `M₂ · 4` (trivial fibre character,
and `4` has no charge-0 line: `fibre_exponent_M2`, `four_restricted_c5`), the singlets (charge 0,
no hops), and `3`, `3'` (hop pattern `(0, 1)`: no `1 → 2` hop, main's addendum 3). The only
survivor is `S₂ · 4`, Bring's cubic, in both sectors, where the plaquette vanishes
(`only_surviving_pair_has_no_cp`). So no fixed multiplet pair defines `κ`. -/

/-- `M₂` (traces `27, −1, 0, 2, 2`) has one `4`. -/
theorem m2_four_content : (1 * 27 * 4 + 15 * (-1) * 0 + 20 * 0 * 1 + 12 * 2 * (-1) +
    12 * 2 * (-1) : ℤ) = 1 * 60 := by norm_num

/-- Weight 4 (traces `33, 1, 0, −2, −2`) has one `3`: `χ₃ = 3, −1, 0, φ, 1 − φ`, and the two
`5`-classes contribute `−2·12·(φ + (1 − φ)) = −24`. -/
theorem weight4_three_content (φ : ℤ) : (1 * 33 * 3 + 15 * 1 * (-1) + 20 * 0 * 0 + 12 * (-2) * φ +
    12 * (-2) * (1 - φ) : ℤ) = 1 * 60 := by ring

/-- Weight 4 has one `3'` (`χ₃' = 3, −1, 0, 1 − φ, φ`). -/
theorem weight4_three'_content (φ : ℤ) : (1 * 33 * 3 + 15 * 1 * (-1) + 20 * 0 * 0 +
    12 * (-2) * (1 - φ) + 12 * (-2) * φ : ℤ) = 1 * 60 := by ring

/-- Weight 8 (traces `93, 1, 0, −2, −2`) has one singlet. -/
theorem weight8_singlet_content : (1 * 93 + 15 * 1 + 20 * 0 + 12 * (-2) + 12 * (-2) : ℤ) = 1 * 60 := by
  norm_num

/-- Weight 10 (traces `123, −1, 0, −2, −2`) has one singlet. -/
theorem weight10_singlet_content : (1 * 123 + 15 * (-1) + 20 * 0 + 12 * (-2) + 12 * (-2) : ℤ) =
    1 * 60 := by norm_num

/-- **The only surviving pair gives no CP violation.** Both sectors carry `S₂ · 4` (Bring's
cubic): up hops `i r λ y φ (1, 1)`, down hops `y φ (1, 1)`; the plaquette vanishes. -/
theorem only_surviving_pair_has_no_cp {R : Type*} [CommRing R] (r lam y ph : R) :
    jarlskogPlaquette1122 (ckmTwoSectorNumer ⟨0, r * (lam * y) * ph⟩ ⟨0, r * (lam * y) * ph⟩
      ⟨y * ph, 0⟩ ⟨y * ph, 0⟩) = 0 :=
  QOU.StandardModel.CkmPhaseSignOrientationField.plaquette_zero_on_bring_clebsches r lam y ph

end QOU.StandardModel.KappaResidualC5Cusps
