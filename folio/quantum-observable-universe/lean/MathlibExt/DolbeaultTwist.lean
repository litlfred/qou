import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The curvature term of a twisted Dolbeault operator on a surface

Let `A` be a commutative ring with two commuting derivations `d` and `d'`; the model is the ring
of smooth complex functions on a chart `z` of a surface, with `d = ∂/∂z` and `d' = ∂/∂z̄`.  A
conformal metric `ρ |dz|²` is a unit `ρ`, and a holomorphic line bundle `E` with a Hermitian
metric is, in a holomorphic frame, a unit `h`, the squared length of the frame.  Then

* `s ↦ d' s` is `∂̄ : E → E ⊗ K̄`, in the frame `dz̄` of `K̄`;
* `dbarStar` is its formal adjoint `∂̄*` (`dbarStar_adjoint`);
* a connection is a pair `(a, b)`, with `∇' s = d s + a s` and `∇'' s = d' s + b s`;
  `roughLap` is `∇*∇` (`roughLap_adjoint`);
* `gaussCurv ρ` is the Gaussian curvature `κ`, and `meanCurv ρ h` is the curvature `Θ` of `E`,
  contracted with the metric, with the sign for which `Θ` has integral `2π deg E`.

The main result is `two_dolbeaultDirac_sq`: `2 (∂̄ + ∂̄*)²` is `∇*∇ - Θ` on `E` and
`∇*∇ + κ + Θ` on `E ⊗ K̄`.  No division by an integer occurs.
-/

namespace MathlibExt.DolbeaultTwist

variable {A : Type*} [CommRing A] (d d' : Derivation ℤ A A)

/-- The logarithmic derivative `u⁻¹ D u` of a unit. -/
def logD (D : Derivation ℤ A A) (u : Aˣ) : A := ↑u⁻¹ * D u

theorem mul_logD (D : Derivation ℤ A A) (u : Aˣ) : (u : A) * logD D u = D u := by
  simp [logD]

theorem logD_mul (D : Derivation ℤ A A) (u v : Aˣ) : logD D (u * v) = logD D u + logD D v := by
  have hu := u.inv_mul
  have hv := v.inv_mul
  simp only [logD, mul_inv, Units.val_mul, Derivation.leibniz, smul_eq_mul]
  linear_combination (↑v⁻¹ * D v) * hu + (↑u⁻¹ * D u) * hv

theorem logD_one (D : Derivation ℤ A A) : logD D 1 = 0 := by simp [logD]

theorem logD_inv (D : Derivation ℤ A A) (u : Aˣ) : logD D u⁻¹ = -logD D u := by
  have h := logD_mul D u u⁻¹
  rw [mul_inv_cancel, logD_one] at h
  linear_combination -h

theorem logD_zpow (D : Derivation ℤ A A) (u : Aˣ) (n : ℤ) : logD D (u ^ n) = n * logD D u := by
  induction n using Int.induction_on with
  | zero => simp [logD_one]
  | succ n ih => rw [zpow_add_one, logD_mul, ih]; push_cast; ring
  | pred n ih => rw [zpow_sub_one, logD_mul, ih, logD_inv]; push_cast; ring

theorem deriv_inv (D : Derivation ℤ A A) (u : Aˣ) :
    D (↑u⁻¹ : A) = -(↑u⁻¹ * logD D u) := by
  rw [← mul_logD D u⁻¹, logD_inv]; ring

variable {d d'}

/-- `∂̄ ∂ log u = ∂ ∂̄ log u`. -/
theorem logD_comm (hc : ∀ f, d (d' f) = d' (d f)) (u : Aˣ) :
    d (logD d' u) = d' (logD d u) := by
  simp only [logD, Derivation.leibniz, smul_eq_mul, deriv_inv, hc]
  ring

variable (d d')

/-- The Gaussian curvature `κ` of the metric `ρ |dz|²`. -/
def gaussCurv (ρ : Aˣ) : A := -(2 * ↑ρ⁻¹ * d' (logD d ρ))

/-- The curvature `Θ` of a line bundle whose holomorphic frame has squared length `h`, contracted
with the metric `ρ |dz|²`. -/
def meanCurv (ρ h : Aˣ) : A := -(2 * ↑ρ⁻¹ * d' (logD d h))

/-- `Θ` is additive under tensor products of line bundles. -/
theorem meanCurv_mul (ρ h k : Aˣ) :
    meanCurv d d' ρ (h * k) = meanCurv d d' ρ h + meanCurv d d' ρ k := by
  simp only [meanCurv, logD_mul, map_add]; ring

/-- The frame `dz ^ n` of `K ^ n` has squared length `ρ ^ (-n)` up to a constant, and
`Θ (K ^ n) = - n κ`. -/
theorem meanCurv_canonical (ρ : Aˣ) (n : ℤ) :
    meanCurv d d' ρ (ρ ^ (-n)) = -(n * gaussCurv d d' ρ) := by
  have hn : d' (n : A) = 0 := by simp
  simp only [meanCurv, gaussCurv, logD_zpow, Derivation.leibniz, smul_eq_mul]
  rw [show ((-n : ℤ) : A) = -(n : A) by push_cast; rfl, map_neg, hn]
  ring

/-- `∇' s = d s + a s`. -/
def conn (a s : A) : A := d s + a * s

/-- The rough Laplacian `∇*∇` of the connection `(a, b)`. -/
def roughLap (ρ : Aˣ) (a b s : A) : A :=
  -(2 * ↑ρ⁻¹ * (conn d a (conn d' b s) + conn d' b (conn d a s)))

/-- `∇*∇` on `E`, for the Chern connection of the metric. -/
def lapE (ρ h : Aˣ) (s : A) : A := roughLap d d' ρ (logD d h) 0 s

/-- `∇*∇` on `E ⊗ K̄`, for the Chern connection of `E` and the Levi-Civita connection. -/
def lapEKbar (ρ h : Aˣ) (t : A) : A := roughLap d d' ρ (logD d h) (-logD d' ρ) t

/-- The formal adjoint `∂̄* : E ⊗ K̄ → E`. -/
def dbarStar (ρ h : Aˣ) (t : A) : A := -(2 * ↑ρ⁻¹ * conn d (logD d h) t)

/-- The curvature of a connection is multiplication by `d b - d' a`. -/
theorem conn_commutator (hc : ∀ f, d (d' f) = d' (d f)) (a b s : A) :
    conn d a (conn d' b s) - conn d' b (conn d a s) = (d b - d' a) * s := by
  simp only [conn, map_add, Derivation.leibniz, smul_eq_mul, hc]
  ring

/-- On `E`: `2 ∂̄*∂̄ = ∇*∇ - Θ`. -/
theorem two_dbarStar_dbar (hc : ∀ f, d (d' f) = d' (d f)) (ρ h : Aˣ) (s : A) :
    2 * dbarStar d ρ h (d' s) = lapE d d' ρ h s - meanCurv d d' ρ h * s := by
  simp only [dbarStar, lapE, roughLap, meanCurv, conn, map_add, Derivation.leibniz, smul_eq_mul,
    hc, zero_mul, add_zero]
  ring

/-- On `E ⊗ K̄`: `2 ∂̄∂̄* = ∇*∇ + κ + Θ`. -/
theorem two_dbar_dbarStar (hc : ∀ f, d (d' f) = d' (d f)) (ρ h : Aˣ) (t : A) :
    2 * d' (dbarStar d ρ h t) =
      lapEKbar d d' ρ h t + (gaussCurv d d' ρ + meanCurv d d' ρ h) * t := by
  have h2 : d' (2 : A) = 0 := by simpa using d'.map_natCast 2
  have e := logD_comm hc ρ
  simp only [dbarStar, lapEKbar, roughLap, meanCurv, gaussCurv, conn, map_add, map_neg,
    Derivation.leibniz, smul_eq_mul, hc, deriv_inv, h2, e]
  ring

/-- The Dolbeault-Dirac operator `∂̄ + ∂̄*` on `E ⊕ E ⊗ K̄`. -/
def dolbeaultDirac (ρ h : Aˣ) (x : A × A) : A × A := (dbarStar d ρ h x.2, d' x.1)

/-- **The curvature term.**  `2 (∂̄ + ∂̄*)² = ∇*∇ - Θ` on `E` and `∇*∇ + κ + Θ` on `E ⊗ K̄`. -/
theorem two_dolbeaultDirac_sq (hc : ∀ f, d (d' f) = d' (d f)) (ρ h : Aˣ) (x : A × A) :
    (2 : A) • dolbeaultDirac d d' ρ h (dolbeaultDirac d d' ρ h x) =
      (lapE d d' ρ h x.1 - meanCurv d d' ρ h * x.1,
        lapEKbar d d' ρ h x.2 + (gaussCurv d d' ρ + meanCurv d d' ρ h) * x.2) :=
  Prod.ext (two_dbarStar_dbar d d' hc ρ h x.1) (two_dbar_dbarStar d d' hc ρ h x.2)

/-- The case `E = K ^ n ⊗ L`: the zeroth-order terms are `n κ - Θ_L` and `(1 - n) κ + Θ_L`. -/
theorem two_dolbeaultDirac_sq_canonical (hc : ∀ f, d (d' f) = d' (d f)) (ρ l : Aˣ) (n : ℤ)
    (x : A × A) :
    (2 : A) • dolbeaultDirac d d' ρ (ρ ^ (-n) * l) (dolbeaultDirac d d' ρ (ρ ^ (-n) * l) x) =
      (lapE d d' ρ (ρ ^ (-n) * l) x.1 + (n * gaussCurv d d' ρ - meanCurv d d' ρ l) * x.1,
        lapEKbar d d' ρ (ρ ^ (-n) * l) x.2 +
          ((1 - n) * gaussCurv d d' ρ + meanCurv d d' ρ l) * x.2) := by
  rw [two_dolbeaultDirac_sq d d' hc, meanCurv_mul, meanCurv_canonical]
  ext <;> simp only <;> ring

/-- The spin case `E ⊗ E = K`: `2 Θ = - κ`, so twice each of the two zeroth-order terms
`- Θ` and `κ + Θ` is `κ`. -/
theorem spin_terms {ρ h : Aˣ} (hs : h * h = ρ⁻¹) :
    2 * -meanCurv d d' ρ h = gaussCurv d d' ρ ∧
      2 * (gaussCurv d d' ρ + meanCurv d d' ρ h) = gaussCurv d d' ρ := by
  have e := meanCurv_mul d d' ρ h h
  have k := meanCurv_canonical d d' ρ 1
  rw [zpow_neg_one, ← hs, e] at k
  push_cast at k
  exact ⟨by linear_combination -k, by linear_combination k⟩

/-- The spin^c form: with `Θ_det = 2 Θ + κ`, the curvature of the determinant line `E² ⊗ K⁻¹`,
twice the two zeroth-order terms are `κ - Θ_det` and `κ + Θ_det`. -/
theorem spinc_terms (ρ h : Aˣ) :
    meanCurv d d' ρ (h * h * ρ) = 2 * meanCurv d d' ρ h + gaussCurv d d' ρ ∧
    2 * -meanCurv d d' ρ h = gaussCurv d d' ρ - meanCurv d d' ρ (h * h * ρ) ∧
    2 * (gaussCurv d d' ρ + meanCurv d d' ρ h) =
      gaussCurv d d' ρ + meanCurv d d' ρ (h * h * ρ) := by
  have k : meanCurv d d' ρ ρ = gaussCurv d d' ρ := rfl
  simp only [meanCurv_mul, k]
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- The hyperbolic metric `ρ = y⁻²` of the upper half-plane: if `d y` is a constant, then
`κ = -4 (d y) (d' y)`, which is `-1` for `d y = -i/2` and `d' y = i/2`. -/
theorem gaussCurv_halfPlane (y : Aˣ) (hy : d' (d (y : A)) = 0) :
    gaussCurv d d' (y ^ (-2 : ℤ)) = -(4 * (d (y : A) * d' (y : A))) := by
  have h2 : d' (((-2 : ℤ) : A)) = 0 := d'.map_intCast (-2)
  have e : (↑(y ^ (-2 : ℤ))⁻¹ : A) = y * y := by
    rw [zpow_neg, inv_inv]; exact_mod_cast congrArg Units.val (pow_two y)
  have i := y.mul_inv
  simp only [gaussCurv, logD_zpow, Derivation.leibniz, smul_eq_mul, h2, e]
  simp only [logD, Derivation.leibniz, smul_eq_mul, deriv_inv, hy]
  push_cast
  linear_combination (-(4 * (d (y : A) * d' (y : A))) * (y * ↑y⁻¹ + 1)) * i

/-! ### The adjoints -/

section Adjoint

variable [StarRing A]

variable {d d'}

theorem star_d' (hstar : ∀ f, star (d f) = d' (star f)) (f : A) : star (d' f) = d (star f) := by
  rw [← star_star (d (star f)), hstar, star_star]

theorem mul_star_logD (hstar : ∀ f, star (d f) = d' (star f)) {h : Aˣ}
    (hh : star (h : A) = h) : (h : A) * star (logD d h) = d' h := by
  have e := congrArg star (mul_logD d h)
  rwa [star_mul, hh, hstar, hh, mul_comm] at e

/-- `∂̄*` is the formal adjoint of `∂̄`: for the area form `ρ` and the squared lengths `h` of the
frame of `E` and `2 h ρ⁻¹` of the frame of `E ⊗ K̄`, the difference of the two inner products is
the derivative `d' (2 h s t̄)`. -/
theorem dbarStar_adjoint (hstar : ∀ f, star (d f) = d' (star f)) {ρ h : Aˣ}
    (hρ : star (ρ : A) = ρ) (hh : star (h : A) = h) (s t : A) :
    ρ * (2 * h * ↑ρ⁻¹ * (d' s * star t)) - ρ * (h * (s * star (dbarStar d ρ h t))) =
      d' (2 * (h * (s * star t))) := by
  have h2 : d' (2 : A) = 0 := by simpa using d'.map_natCast 2
  have hi : star (↑ρ⁻¹ : A) = ↑ρ⁻¹ := by
    have := congrArg star ρ.mul_inv
    rw [star_mul, hρ, star_one, mul_comm] at this
    exact (Units.eq_inv_of_mul_eq_one_left this)
  have hl := mul_star_logD hstar hh
  simp only [dbarStar, conn, star_neg, star_mul, star_add, star_ofNat, hi, hstar,
    Derivation.leibniz, smul_eq_mul, h2]
  linear_combination (2 * h * (d' s * star t) + 2 * h * s * d' (star t) +
    2 * h * s * star t * star (logD d h)) * ρ.mul_inv + (2 * s * star t) * hl

/-- `∇*∇` is `∇` followed by its formal adjoint: let `H` be the squared length of the frame of a
line bundle and `(a, b)` a connection that preserves it, `d H = (a + b̄) H`.  Then
`⟨∇*∇ s, t⟩ - ⟨∇ s, ∇ t⟩`, with the area form, is a sum of a `d`- and a `d'`-derivative. -/
theorem roughLap_adjoint (hstar : ∀ f, star (d f) = d' (star f)) {ρ : Aˣ} {H a b : A}
    (hH : star H = H) (hm : d H = (a + star b) * H) (s t : A) :
    ρ * (H * (roughLap d d' ρ a b s * star t)) -
        2 * (H * (conn d a s * star (conn d a t) + conn d' b s * star (conn d' b t))) =
      -(d (2 * (H * (conn d' b s * star t))) + d' (2 * (H * (conn d a s * star t)))) := by
  have h2 : d (2 : A) = 0 := by simpa using d.map_natCast 2
  have h2' : d' (2 : A) = 0 := by simpa using d'.map_natCast 2
  have hm' : d' H = (star a + b) * H := by
    have e := congrArg star hm
    rw [hstar, hH, star_mul, hH, star_add, star_star] at e
    linear_combination e
  rw [roughLap]
  generalize hu : conn d a s = u
  generalize hv : conn d' b s = v
  simp only [conn, star_add, star_mul, hstar, star_d' hstar, Derivation.leibniz, smul_eq_mul, h2,
    h2']
  linear_combination (-(2 * H * star t * (d v + a * v + d' u + b * u))) * ρ.mul_inv +
    (2 * v * star t) * hm + (2 * u * star t) * hm'

/-- The Chern connection of `E` preserves the metric. -/
theorem metric_E (h : Aˣ) : d (h : A) = (logD d h + star 0) * h := by
  rw [star_zero, add_zero, mul_comm, mul_logD]

/-- The connection on `E ⊗ K̄` preserves the metric `2 h ρ⁻¹`. -/
theorem metric_EKbar (hstar : ∀ f, star (d f) = d' (star f)) {ρ : Aˣ} (hρ : star (ρ : A) = ρ)
    (h : Aˣ) :
    d (2 * h * ↑ρ⁻¹ : A) = (logD d h + star (-logD d' ρ)) * (2 * h * ↑ρ⁻¹) := by
  have h2 : d (2 : A) = 0 := by simpa using d.map_natCast 2
  have e : star (logD d' ρ) = logD d ρ := by
    have e := congrArg star (mul_logD d' ρ)
    rw [star_mul, hρ, star_d' hstar, hρ] at e
    rw [show logD d ρ = ↑ρ⁻¹ * d ρ from rfl, ← e, mul_comm _ (ρ : A), ← mul_assoc, Units.inv_mul, one_mul]
  rw [star_neg, e]
  simp only [Derivation.leibniz, smul_eq_mul, h2, deriv_inv]
  linear_combination (-(2 * ↑ρ⁻¹)) * mul_logD d h

/-- **The curvature term of a twisted Dolbeault operator on a surface**, every item of
`prop:twisted-dolbeault-square`, for two commuting derivations of a commutative ring exchanged by an
involution, a real unit `ρ` (the metric) and a real unit `h` (the squared length of a frame of `E`).
(1) The square of the Dolbeault operator. (2) The curvature of products and of powers of `K`, and the two
terms for `Kⁿ ⊗ L`. (3) The spin^c form, and the case `h² = ρ⁻¹`. (4) The two adjoints.
(5) The metric `y⁻²`, in general and with the values of the upper half-plane. -/
theorem twisted_dolbeault_square (hc : ∀ f, d (d' f) = d' (d f))
    (hstar : ∀ f, star (d f) = d' (star f)) {ρ h : Aˣ} (hρ : star (ρ : A) = ρ)
    (hh : star (h : A) = h) :
    (∀ x : A × A, (2 : A) • dolbeaultDirac d d' ρ h (dolbeaultDirac d d' ρ h x) =
      (lapE d d' ρ h x.1 - meanCurv d d' ρ h * x.1,
        lapEKbar d d' ρ h x.2 + (gaussCurv d d' ρ + meanCurv d d' ρ h) * x.2)) ∧
    ((∀ k l : Aˣ, meanCurv d d' ρ (k * l) = meanCurv d d' ρ k + meanCurv d d' ρ l) ∧
      (∀ n : ℤ, meanCurv d d' ρ (ρ ^ (-n)) = -(n * gaussCurv d d' ρ)) ∧
      ∀ (l : Aˣ) (n : ℤ),
        -meanCurv d d' ρ (ρ ^ (-n) * l) = n * gaussCurv d d' ρ - meanCurv d d' ρ l ∧
        gaussCurv d d' ρ + meanCurv d d' ρ (ρ ^ (-n) * l) =
          (1 - n) * gaussCurv d d' ρ + meanCurv d d' ρ l) ∧
    ((meanCurv d d' ρ (h * h * ρ) = 2 * meanCurv d d' ρ h + gaussCurv d d' ρ ∧
        2 * -meanCurv d d' ρ h = gaussCurv d d' ρ - meanCurv d d' ρ (h * h * ρ) ∧
        2 * (gaussCurv d d' ρ + meanCurv d d' ρ h) =
          gaussCurv d d' ρ + meanCurv d d' ρ (h * h * ρ)) ∧
      (h * h = ρ⁻¹ → 2 * -meanCurv d d' ρ h = gaussCurv d d' ρ ∧
        2 * (gaussCurv d d' ρ + meanCurv d d' ρ h) = gaussCurv d d' ρ)) ∧
    ((∀ s t : A, ρ * (2 * h * ↑ρ⁻¹ * (d' s * star t)) - ρ * (h * (s * star (dbarStar d ρ h t))) =
        d' (2 * (h * (s * star t)))) ∧
      (∀ s t : A, ρ * (h * (lapE d d' ρ h s * star t)) -
          2 * (h * (conn d (logD d h) s * star (conn d (logD d h) t) +
            conn d' 0 s * star (conn d' 0 t))) =
        -(d (2 * (h * (conn d' 0 s * star t))) + d' (2 * (h * (conn d (logD d h) s * star t))))) ∧
      ∀ s t : A, ρ * (2 * h * ↑ρ⁻¹ * (lapEKbar d d' ρ h s * star t)) -
          2 * (2 * h * ↑ρ⁻¹ * (conn d (logD d h) s * star (conn d (logD d h) t) +
            conn d' (-logD d' ρ) s * star (conn d' (-logD d' ρ) t))) =
        -(d (2 * (2 * h * ↑ρ⁻¹ * (conn d' (-logD d' ρ) s * star t))) +
          d' (2 * (2 * h * ↑ρ⁻¹ * (conn d (logD d h) s * star t))))) ∧
    ∀ y : Aˣ, d' (d (y : A)) = 0 →
      gaussCurv d d' (y ^ (-2 : ℤ)) = -(4 * (d (y : A) * d' (y : A))) ∧
      ∀ i : A, i * i = -1 → 2 * d (y : A) = -i → 2 * d' (y : A) = i →
        gaussCurv d d' (y ^ (-2 : ℤ)) = -1 := by
  have hr : star (2 * h * ↑ρ⁻¹ : A) = 2 * h * ↑ρ⁻¹ := by
    have h1 : star (↑ρ⁻¹ : A) = ↑ρ⁻¹ := by
      have h2 : star (↑ρ⁻¹ : A) * ρ = 1 := by
        rw [← hρ, ← star_mul', Units.inv_mul, star_one]
      calc star (↑ρ⁻¹ : A) = star (↑ρ⁻¹ : A) * (ρ * ↑ρ⁻¹) := by rw [Units.mul_inv, mul_one]
        _ = ↑ρ⁻¹ := by rw [← mul_assoc, h2, one_mul]
    rw [star_mul', star_mul', h1, hh, star_ofNat]
  refine ⟨two_dolbeaultDirac_sq d d' hc ρ h, ⟨meanCurv_mul d d' ρ, meanCurv_canonical d d' ρ,
    fun l n => ?_⟩, ⟨spinc_terms d d' ρ h, spin_terms d d'⟩,
    ⟨dbarStar_adjoint hstar hρ hh, fun s t => ?_, fun s t => ?_⟩, fun y hy => ?_⟩
  · rw [meanCurv_mul, meanCurv_canonical]
    constructor <;> ring
  · exact roughLap_adjoint hstar hh (metric_E h) s t
  · exact roughLap_adjoint hstar hr (metric_EKbar hstar hρ h) s t
  · refine ⟨gaussCurv_halfPlane d d' y hy, fun i hi h1 h2 => ?_⟩
    rw [gaussCurv_halfPlane d d' y hy]
    linear_combination (-(2 * d' (y : A))) * h1 + i * h2 + hi

end Adjoint

end MathlibExt.DolbeaultTwist
