import Mathlib.Tactic
import QOU.StandardModel.HiggsCupCapChannel

/-!
# The Higgs as the connection across the chiral gap (two readings, preregistered)

Primary source: Chamseddine–Connes, *The spectral action principle* (hep-th/9606001),
§3, Eq. (3.8): the inner fluctuation `A = Σ aᵢ[D, bᵢ]` puts the Higgs on the off-diagonal
blocks linking the L and R sectors, i.e. the Higgs is the finite-difference connection across
the two-point chirality space. Preregistration: `docs/audits/2026-12-13-higgs-braided-properties.md`.

**P1.** Read the two chiral crossings `σ` (`L₊`) and `σ⁻¹` (`L₋`) as the two sheets.
* `skein_difference`: `σ - σ⁻¹ = (q - q⁻¹)·1` (the skein relation): the difference across the
  sheets is the scalar `h` times the smoothing.
* `chiral_difference_factor`: every chiral difference `σⁿ - σ⁻ⁿ` is `(σ - σ⁻¹)` times a
  symmetric (mirror-even) sum, `chiral_cofactor_mirror`.
* `gap_vanishes_iff`: the scalar `h = q - q⁻¹` vanishes exactly when `q² = 1`.

**P2.** In `e² = [2] e` read the closed loop `[2] = q + q⁻¹` as the condensate and the open
cup–cap `e` as the vertex.
* `closed_loop_mirror`, `closed_loop_at_one`: the closed part is mirror-even and equals `2`
  at `q = 1`.

The two readings give different vacuum scalars (`h` versus `[2]`); neither identifies a
particle. Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsChiralConnection

/-- The skein relation: with `σ⁻¹ = σ - (q - qi)`, `σ - σ⁻¹ = q - qi`. -/
theorem skein_difference {A : Type*} [Ring A] (σ σi q qi : A) (hinv : σi = σ - (q - qi)) :
    σ - σi = q - qi := by
  rw [hinv]; abel

/-- Every chiral difference factors through the basic one. -/
theorem chiral_difference_factor {R : Type*} [CommRing R] (x y : R) (n : ℕ) :
    x ^ n - y ^ n = (x - y) * ∑ i ∈ Finset.range n, x ^ i * y ^ (n - 1 - i) := by
  rw [mul_comm]; exact (geom_sum₂_mul x y n).symm

/-- The cofactor is symmetric in the two sheets (mirror-even). -/
theorem chiral_cofactor_mirror {R : Type*} [CommRing R] (x y : R) (n : ℕ) :
    ∑ i ∈ Finset.range n, y ^ i * x ^ (n - 1 - i) =
      ∑ i ∈ Finset.range n, x ^ i * y ^ (n - 1 - i) :=
  geom_sum₂_comm y x n

/-- The gap scalar `h = q - qi` vanishes exactly when `q² = 1`. -/
theorem gap_vanishes_iff {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q - qi = 0 ↔ q ^ 2 = 1 := by
  constructor
  · intro h
    have : q = qi := sub_eq_zero.mp h
    rw [sq]; nth_rewrite 2 [this]; exact hq
  · intro h
    have : q = qi := by
      calc q = q * (q * qi) := by rw [hq, mul_one]
        _ = q ^ 2 * qi := by ring
        _ = qi := by rw [h, one_mul]
    rw [this, sub_self]

/-- P2: the closed loop `[2] = q + qi` is mirror-even. -/
theorem closed_loop_mirror {R : Type*} [CommRing R] (q qi : R) : qi + q = q + qi :=
  add_comm qi q

/-- P2: at `q = 1` the closed loop is `2`, so this condensate survives the classical limit. -/
theorem closed_loop_at_one {R : Type*} [CommRing R] : (1 : R) + 1 = 2 := by norm_num

/-- P2: the clasp identity `e² = [2] e` (from `HiggsCupCapChannel`). -/
theorem clasp {A : Type*} [Ring A] (σ q qi : A) (hq : q * qi = 1)
    (hqc : ∀ x : A, q * x = x * q) (hqic : ∀ x : A, qi * x = x * qi)
    (hecke : σ * σ = (q - qi) * σ + 1) :
    (q - σ) * (q - σ) = (q + qi) * (q - σ) :=
  QOU.StandardModel.HiggsCupCapChannel.cupcap_sq σ q qi hq hqc hqic hecke

/-! ### The two vacuum scalars are the two mirror parts of `q` -/

/-- `[2] + h = 2q`: the condensate scalar and the gap scalar are the mirror-even and
    mirror-odd parts of the same `q`. -/
theorem even_add_odd {R : Type*} [CommRing R] (q qi : R) : (q + qi) + (q - qi) = 2 * q := by
  ring

/-- `[2] - h = 2qi`. -/
theorem even_sub_odd {R : Type*} [CommRing R] (q qi : R) : (q + qi) - (q - qi) = 2 * qi := by
  ring

/-- `[2]² - h² = 4`: the two scalars lie on one hyperbola (`2 cosh`, `2 sinh` of `ln q`). -/
theorem even_sq_sub_odd_sq {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (q + qi) ^ 2 - (q - qi) ^ 2 = 4 := by
  linear_combination 4 * hq

end QOU.StandardModel.HiggsChiralConnection
