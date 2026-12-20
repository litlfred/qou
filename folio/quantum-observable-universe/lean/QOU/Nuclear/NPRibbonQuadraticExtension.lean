import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The n–p split: ribbon normalisation and the quadratic extension of the vacuum ring

Audit `docs/audits/2026-12-14-np-ribbon-and-quadratic-extension.md`; preregistrations
`computations/probes/np_c3_proof/PREREGISTRATION-a1-split.md` and `PREREGISTRATION-quadratic-extension.md`.

On `V³` the two nucleon sectors have equal plain trace `t` and the pivot `K` is the scalar `q` (neutron, udd) or `q⁻¹`
(proton, uud) on them. A normalisation divides each sector's `K`-weighted trace `K_s·t` by a normaliser `N_s`.

* `split_zero_iff`: the split `K_n t/N_n − K_p t/N_p` vanishes (for `t ≠ 0`) **iff** `K_n N_p = K_p N_n`, i.e. iff the
  normalisers are proportional to the pivot. The categorical (quantum-dimension) normaliser `N_s = 3K_s` is such, so
  the ribbon split is zero (`ribbon_split_zero`); the classical count `N_s = 3` is not, and gives `(q − q⁻¹)t/3`
  (`classical_split`). `defect_eq`: each per-state value is the categorical one plus `(K_s − 1)t/3`.
* Quadratic extension (`k ∋ δ = q + q⁻¹`, `q` a root of `x² − δx + 1`): `root_eq`, `different_eq` (`f'(q) = q − q⁻¹`),
  `different_sq` (`(q − q⁻¹)² = δ² − 4`, zero at `q = 1`).
* `electron_odd_part`: the Galois-odd part of the electron class mass `[4]q⁻³` is `−[4][3](q − q⁻¹)/2`, cleared:
  `[4]q⁻³ − [4]q³ = −[4](q² + 1 + q⁻²)(q − q⁻¹)`.
* `cell_framing`: with `3ε = (q − q⁻¹)t` and `m_rw = [2](q − q⁻¹)q⁻²`, the cell `X` (`X·m_rw = ε[2]²`) satisfies
  `3X = [2]·q²·t`: the different cancels and the only monomial left is the framing `q²`.

Ring-first, no fractions (`q * qi = 1`), no measured value.
-/

namespace QOU.Nuclear.NPRibbonQuadraticExtension

variable {R : Type*} [CommRing R]

/-- **When the split vanishes.** With normalised values `v_s·N_s = K_s·t`, the split `v_n − v_p` is zero iff
`K_n N_p = K_p N_n` (given `t ≠ 0` and nonzero normalisers). -/
theorem split_zero_iff [IsDomain R] {Kn Kp Nn Np t vn vp : R} (hn : vn * Nn = Kn * t) (hp : vp * Np = Kp * t)
    (hNn : Nn ≠ 0) (hNp : Np ≠ 0) (ht : t ≠ 0) :
    vn = vp ↔ Kn * Np = Kp * Nn := by
  constructor
  · intro h
    have h1 : (Kn * Np) * t = (Kp * Nn) * t := by
      calc (Kn * Np) * t = (vn * Nn) * Np := by rw [hn]; ring
        _ = (vp * Np) * Nn := by rw [h]; ring
        _ = (Kp * Nn) * t := by rw [hp]; ring
    exact mul_right_cancel₀ ht h1
  · intro h
    have h1 : vn * (Nn * Np) = vp * (Nn * Np) := by
      calc vn * (Nn * Np) = (vn * Nn) * Np := by ring
        _ = Kn * Np * t := by rw [hn]; ring
        _ = Kp * Nn * t := by rw [h]
        _ = (vp * Np) * Nn := by rw [hp]; ring
        _ = vp * (Nn * Np) := by ring
    exact mul_right_cancel₀ (mul_ne_zero hNn hNp) h1

/-- **Ribbon split is zero.** Normalising by the quantum dimension `3K_s` gives the same value on both sectors. -/
theorem ribbon_split_zero [IsDomain R] {q qi t vn vp : R} (hq : q * qi = 1)
    (hn : vn * (3 * q) = q * t) (hp : vp * (3 * qi) = qi * t) (h3 : (3 : R) ≠ 0) : vn = vp := by
  have hq0 : q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have hqi0 : qi ≠ 0 := right_ne_zero_of_mul_eq_one hq
  have e1 : 3 * vn = t := mul_left_cancel₀ hq0 (by linear_combination hn)
  have e2 : 3 * vp = t := mul_left_cancel₀ hqi0 (by linear_combination hp)
  exact mul_left_cancel₀ h3 (e1.trans e2.symm)

/-- **Classical count.** Normalising both sectors by `3` gives `3(v_n − v_p) = (q − q⁻¹)t`. -/
theorem classical_split {q qi t vn vp : R} (hn : vn * 3 = q * t) (hp : vp * 3 = qi * t) :
    3 * (vn - vp) = (q - qi) * t := by linear_combination hn - hp

/-- **Defect form.** The per-state value is the categorical value plus `(K − 1)t/3`, cleared by 3. -/
theorem defect_eq {K t v w : R} (hv : v * 3 = K * t) (hw : w * 3 = t) : 3 * (v - w) = (K - 1) * t := by
  linear_combination hv - hw

/-- `q` is a root of `x² − δx + 1` over the vacuum ring, `δ = q + q⁻¹`. -/
theorem root_eq {q qi : R} (hq : q * qi = 1) : q ^ 2 - (q + qi) * q + 1 = 0 := by
  linear_combination (-1 : R) * hq

/-- **The different.** `f'(q) = 2q − δ = q − q⁻¹`. -/
theorem different_eq (q qi : R) : 2 * q - (q + qi) = q - qi := by ring

/-- `(q − q⁻¹)² = δ² − 4`: the different squared lies in the vacuum ring and vanishes at `δ = 2` (`q = 1`). -/
theorem different_sq {q qi : R} (hq : q * qi = 1) : (q - qi) ^ 2 = (q + qi) ^ 2 - 4 := by
  linear_combination (-4 : R) * hq

/-- **Galois-odd part of the electron class mass.** With `[4] = q³ + q + q⁻¹ + q⁻³` (bar-invariant),
`[4]q⁻³ − [4]q³ = −[4](q² + 1 + q⁻²)(q − q⁻¹)`. -/
theorem electron_odd_part {q qi : R} (hq : q * qi = 1) :
    let four := q ^ 3 + q + qi + qi ^ 3
    four * qi ^ 3 - four * q ^ 3 = -(four * (q ^ 2 + 1 + qi ^ 2) * (q - qi)) := by
  intro four
  have : qi ^ 3 - q ^ 3 = -((q ^ 2 + 1 + qi ^ 2) * (q - qi)) := by
    linear_combination (qi - q) * hq
  calc four * qi ^ 3 - four * q ^ 3 = four * (qi ^ 3 - q ^ 3) := by ring
    _ = -(four * (q ^ 2 + 1 + qi ^ 2) * (q - qi)) := by rw [this]; ring

/-- **The cell is a framing monomial times vacuum-ring factors.** With `3ε = (q − q⁻¹)t` and
`X·([2](q − q⁻¹)q⁻²) = ε[2]²`, `3X = [2]q²t`. -/
theorem cell_framing [IsDomain R] {q qi ε t X : R} (hq : q * qi = 1) (h3 : 3 * ε = (q - qi) * t)
    (hX : X * ((q + qi) * (q - qi) * qi ^ 2) = ε * (q + qi) ^ 2)
    (hh : q - qi ≠ 0) (h2 : q + qi ≠ 0) :
    3 * X = (q + qi) * q ^ 2 * t := by
  have h1 : ((q + qi) * (q - qi)) * (3 * X * qi ^ 2) = ((q + qi) * (q - qi)) * ((q + qi) * t) := by
    linear_combination 3 * hX + (q + qi) ^ 2 * h3
  have h4 : 3 * X * qi ^ 2 = (q + qi) * t := mul_left_cancel₀ (mul_ne_zero h2 hh) h1
  linear_combination q ^ 2 * h4 + (-(3 * X) * (q * qi + 1)) * hq

end QOU.Nuclear.NPRibbonQuadraticExtension
