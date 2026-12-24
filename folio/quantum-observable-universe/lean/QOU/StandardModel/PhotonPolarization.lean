import Mathlib.Tactic
import QOU.StandardModel.PhotonElectronDuality

/-!
# The polarization of a photon: the eigenlines on the two-dimensional block

`prop:photon-polarization` (owner card 2026-12-24, "Prove it and add it"; bean `qou-tvrx`). No
dictionary `[φ₁ : λφ₀]` and no free constant is used.

For `X` in the `(2,1)` block of `H₃(q)`, with trace `τ`, put `disc X = 2 τ(X²) - τ(X)²`, which is
`τ(X)² - 4 det X`. For the photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` and `h = q - q⁻¹`:

1. `disc_conj`: `disc` is unchanged by conjugation, so it belongs to the photon and not to its
   representative. `eigen_conj`: conjugation carries eigenvectors to eigenvectors.
2. `disc_photon`: `disc γ = (φ₀ + φ₁)² + (h² + 3) ((φ₀ - φ₁ - h φ₀₁)² - φ₀₁²)`.
3. `photon_sq`: `(2γ - τ(γ))² = disc γ`. So an eigenvalue `l` satisfies `(2l - τ(γ))² = disc γ`
   (`eigenvalue_sq`), there is no eigenvector over an ordered ring when `disc γ < 0`
   (`no_eigenvector`), and when `disc γ = r²` with `4r ≠ 0` the elements `2γ - τ(γ) ± r` are nonzero
   and consist of eigenvectors for the two values `(τ(γ) ± r)/2` (`eigenlines`).
4. `linear_of_no_vertex`: without the vertex term `disc γ > 0` unless `γ = 1`.
5. `circular_iff`: `disc γ < 0` exactly when
   `(φ₀ + φ₁)² + (h² + 3)(φ₀ - φ₁ - hφ₀₁)² < (h² + 3) φ₀₁²`; `circular_exists` gives a photon with
   `disc γ < 0` for every `h`.
6. `disc_vertex`: for `φ₀ = φ₁ = 0`, `disc γ = (h² + 3)(h² - 1) φ₀₁²`.

Everything is over a commutative ring, ordered where a sign is used; no division, no matrix, no
measured value. `quaternion_isBlock` in the imported file gives a model of the block.

-- Ref: [leitner2026] def:photon, prop:photon-vertex-class, prop:photon-cartan-split
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonPolarization

open QOU.StandardModel.PhotonElectronDuality

section Trace

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The discriminant `2 τ(X²) - τ(X)²` of an element of the block. -/
def disc (τ : A → R) (X : A) : R := 2 * τ (X * X) - τ X ^ 2

omit [Algebra R A] in
/-- **The discriminant is a class function.** -/
theorem disc_conj {τ : A → R} (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) (u : Aˣ) (X : A) :
    disc τ ((u : A) * X * ((u⁻¹ : Aˣ) : A)) = disc τ X := by
  have t : ∀ Y : A, τ ((u : A) * Y * ((u⁻¹ : Aˣ) : A)) = τ Y := by
    intro Y; rw [hτ, ← mul_assoc, Units.inv_mul, one_mul]
  have e : ((u : A) * X * ((u⁻¹ : Aˣ) : A)) * ((u : A) * X * ((u⁻¹ : Aˣ) : A))
      = (u : A) * (X * X) * ((u⁻¹ : Aˣ) : A) := by
    simp only [mul_assoc, Units.inv_mul_cancel_left]
  simp only [disc, e, t]

/-- **Conjugation moves the eigenlines along**: if `X v = l v` then `u v` is an eigenvector of
`u X u⁻¹` for the same `l`. -/
theorem eigen_conj {M : Type*} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]
    [SMulCommClass A R M] (u : Aˣ) {X : A} {l : R} {v : M} (hv : X • v = l • v) :
    ((u : A) * X * ((u⁻¹ : Aˣ) : A)) • ((u : A) • v) = l • ((u : A) • v) := by
  rw [smul_smul, mul_assoc, Units.inv_mul, mul_one, mul_smul, hv, smul_comm]

end Trace

section Block

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R} {a b : A} {τ : A → R}

/-- The trace of the photon on the block. -/
theorem trace_photon (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    τ (photon h a b φ0 φ1 φ01) = 2 + h * (φ0 + φ1) - (1 + h ^ 2) * φ01 := by
  simp only [photon, H.add, H.smul, H.one, H.ta, H.tb, H.trace_V]; ring

/-- The traceless double `2γ - τ(γ)` in the basis `1, a, b, ab`. -/
theorem double_eq (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    (2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A)
      = ((1 + h ^ 2) * φ01 - h * (φ0 + φ1)) • (1 : A) + (2 * (φ0 - h * φ01)) • a
        + (2 * φ1) • b + (2 * φ01) • (a * b) := by
  rw [trace_photon H, photon, IsBlock.V_eq]
  module

/-- **The square of the traceless double is a scalar**, given by the quadratic form of the photon. -/
theorem photon_sq (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    ((2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A))
        * ((2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A))
      = ((φ0 + φ1) ^ 2 + (h ^ 2 + 3) * ((φ0 - φ1 - h * φ01) ^ 2 - φ01 ^ 2)) • (1 : A) := by
  have r1 := H.aa
  have r2 := H.bb
  have r3 := H.ba
  have r4 : a * (a * b) = h • (a * b) + b := H.aab
  have r5 : (a * b) * b = h • (a * b) + a := by
    rw [mul_assoc, r2, mul_add, mul_smul_comm, mul_one]
  have r6 : (a * b) * a = h • (1 : A) - a - b := by rw [mul_assoc]; exact H.electron_eq
  have r7 : b * (a * b) = h • (1 : A) - a - b := H.bab
  have r8 : (a * b) * (a * b) = -a * a - a * b + h • a := by
    rw [mul_assoc, r7]; simp only [mul_sub, mul_smul_comm, mul_one, neg_mul]; abel
  rw [double_eq H]
  simp only [add_mul, mul_add, smul_mul_smul_comm, mul_one, one_mul, r1, r2, r3, r4, r5, r6, r7, r8,
    neg_mul]
  module

/-- **The discriminant of the photon.** -/
theorem disc_photon (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    disc τ (photon h a b φ0 φ1 φ01)
      = (φ0 + φ1) ^ 2 + (h ^ 2 + 3) * ((φ0 - φ1 - h * φ01) ^ 2 - φ01 ^ 2) := by
  have e : photon h a b φ0 φ1 φ01 = (1 : R) • (1 : A) + (φ0 - h * φ01) • a + φ1 • b
      + φ01 • (a * b) := by rw [photon, IsBlock.V_eq]; module
  have t1 : τ (a * a) = h ^ 2 + 2 := by rw [H.aa, H.add, H.smul, H.ta, H.one]; ring
  have t2 : τ (b * b) = h ^ 2 + 2 := by rw [H.bb, H.add, H.smul, H.tb, H.one]; ring
  have t3 : τ (b * a) = -1 := by rw [H.comm, H.tab]
  have t4 : τ (a * (a * b)) = 0 := by rw [H.aab, H.add, H.smul, H.tab, H.tb]; ring
  have t5 : τ ((a * b) * b) = 0 := by
    rw [mul_assoc, H.bb, mul_add, mul_smul_comm, mul_one, H.add, H.smul, H.tab, H.ta]; ring
  have t6 : τ ((a * b) * a) = 0 := by rw [H.comm]; exact t4
  have t7 : τ (b * (a * b)) = 0 := by rw [H.comm]; exact t5
  have t8 : τ ((a * b) * (a * b)) = -1 := by
    rw [mul_assoc, H.bab]
    simp only [mul_sub, mul_smul_comm, mul_one, H.sub, H.smul, H.ta, t1, H.tab]; ring
  have t : τ (photon h a b φ0 φ1 φ01) = _ := trace_photon H φ0 φ1 φ01
  rw [disc, t, e]
  simp only [add_mul, mul_add, smul_mul_smul_comm, mul_one, one_mul, H.add, H.smul, H.one, H.ta,
    H.tb, H.tab, t1, t2, t3, t4, t5, t6, t7, t8]
  ring

/-- `photon_sq`, with the scalar read as the discriminant. -/
theorem photon_sq_disc (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    ((2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A))
        * ((2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A))
      = disc τ (photon h a b φ0 φ1 φ01) • (1 : A) := by
  rw [photon_sq H, disc_photon H]

/-- **An eigenvalue is a square root of the discriminant**: if `γ v = l v` then
`(2l - τ(γ))² v = disc γ · v`. -/
theorem eigenvalue_sq (H : IsBlock h a b τ) {M : Type*} [AddCommGroup M] [Module R M] [Module A M]
    [IsScalarTower R A M] (φ0 φ1 φ01 : R) {l : R} {v : M}
    (hv : photon h a b φ0 φ1 φ01 • v = l • v) :
    ((2 * l - τ (photon h a b φ0 φ1 φ01)) ^ 2) • v = disc τ (photon h a b φ0 φ1 φ01) • v := by
  have hY : ∀ c : R, ((2 : R) • photon h a b φ0 φ1 φ01 - τ (photon h a b φ0 φ1 φ01) • (1 : A))
      • (c • v) = (c * (2 * l - τ (photon h a b φ0 φ1 φ01))) • v := by
    intro c
    have hc : photon h a b φ0 φ1 φ01 • (c • v) = (c * l) • v := by
      rw [← algebraMap_smul A c v, smul_smul, ← Algebra.commutes, ← smul_smul, hv,
        algebraMap_smul, smul_smul]
    rw [sub_smul, smul_assoc, smul_assoc, one_smul, hc]
    module
  have key := congrArg (fun Z : A => Z • v) (photon_sq_disc H φ0 φ1 φ01)
  simp only [mul_smul, smul_assoc, one_smul] at key
  have h1 := hY 1
  rw [one_smul, one_mul] at h1
  rw [h1, hY] at key
  rw [← key, sq]

/-- **The two eigenlines when the discriminant is a square.** If `disc γ = r²` and `4r ≠ 0`, the
elements `P = 2γ - τ(γ) + r` and `Q = 2γ - τ(γ) - r` are nonzero, `2γ P = (τ(γ) + r) P` and
`2γ Q = (τ(γ) - r) Q`. So every vector `P v` is an eigenvector for `(τ(γ) + r)/2`, and every `Q v`
for `(τ(γ) - r)/2`. -/
theorem eigenlines (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) {r : R}
    (hr : disc τ (photon h a b φ0 φ1 φ01) = r ^ 2) (hr0 : 2 * r ≠ 0) :
    ∃ P Q : A, P ≠ 0 ∧ Q ≠ 0 ∧ P - Q = (2 * r) • (1 : A) ∧
      (2 : R) • photon h a b φ0 φ1 φ01 * P = (τ (photon h a b φ0 φ1 φ01) + r) • P ∧
      (2 : R) • photon h a b φ0 φ1 φ01 * Q = (τ (photon h a b φ0 φ1 φ01) - r) • Q := by
  have hs := photon_sq_disc H φ0 φ1 φ01
  rw [hr] at hs
  set g := photon h a b φ0 φ1 φ01
  set t := τ g
  have tr : ∀ c : R, τ ((2 : R) • g - t • (1 : A) + c • (1 : A)) = 2 * c := by
    intro c; rw [H.add, H.sub, H.smul, H.smul, H.smul, H.one]; ring
  have t0 : τ 0 = 0 := by simpa using H.smul 0 0
  have mk : ∀ c : R, c ^ 2 = r ^ 2 →
      (2 : R) • g * ((2 : R) • g - t • (1 : A) + c • (1 : A))
        = (t + c) • ((2 : R) • g - t • (1 : A) + c • (1 : A)) := by
    intro c hc
    have e : (2 : R) • g = ((2 : R) • g - t • (1 : A)) + t • (1 : A) := by abel
    set Y := (2 : R) • g - t • (1 : A)
    rw [e, add_mul, mul_add, hs, mul_smul_comm, mul_one, smul_mul_assoc, one_mul, ← hc]
    module
  refine ⟨(2 : R) • g - t • (1 : A) + r • (1 : A), (2 : R) • g - t • (1 : A) + (-r) • (1 : A),
    ?_, ?_, ?_, mk r rfl, ?_⟩
  · intro h0; have := tr r; rw [h0, t0] at this; exact hr0 this.symm
  · intro h0; have := tr (-r); rw [h0, t0] at this; exact hr0 (by linear_combination this)
  · module
  · have := mk (-r) (by ring); rwa [← sub_eq_add_neg] at this

/-- For the bare vertex term, `disc (1 + φ₀₁V) = (h² + 3)(h² - 1) φ₀₁²`. -/
theorem disc_vertex (H : IsBlock h a b τ) (φ01 : R) :
    disc τ (photon h a b 0 0 φ01) = (h ^ 2 + 3) * (h ^ 2 - 1) * φ01 ^ 2 := by
  rw [disc_photon H]; ring

end Block

section Ordered

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
  {h : R} {a b : A} {τ : A → R}

/-- **Without the vertex term a photon is linear**: `disc > 0` unless both weights vanish. -/
theorem linear_of_no_vertex (H : IsBlock h a b τ) {φ0 φ1 : R} (hφ : ¬(φ0 = 0 ∧ φ1 = 0)) :
    0 < disc τ (photon h a b φ0 φ1 0) := by
  rw [disc_photon H]
  have e : (φ0 + φ1) ^ 2 + (h ^ 2 + 3) * ((φ0 - φ1 - h * 0) ^ 2 - 0 ^ 2)
      = 2 * (φ0 ^ 2 + φ1 ^ 2) + (h ^ 2 + 2) * (φ0 - φ1) ^ 2 := by ring
  rw [e]
  have h1 : 0 < φ0 ^ 2 + φ1 ^ 2 := by
    rcases not_and_or.mp hφ with h0 | h0 <;> positivity
  positivity

/-- **The circular photons are the inside of a cone.** -/
theorem circular_iff (H : IsBlock h a b τ) (φ0 φ1 φ01 : R) :
    disc τ (photon h a b φ0 φ1 φ01) < 0 ↔
      (φ0 + φ1) ^ 2 + (h ^ 2 + 3) * (φ0 - φ1 - h * φ01) ^ 2 < (h ^ 2 + 3) * φ01 ^ 2 := by
  rw [disc_photon H]
  constructor <;> intro hlt <;> linarith

/-- **Circular photons exist for every `h`**: the weights `(h, -h, 2)` have `disc = -4(h² + 3)`. -/
theorem circular_exists (H : IsBlock h a b τ) :
    disc τ (photon h a b h (-h) 2) = -4 * (h ^ 2 + 3) ∧ disc τ (photon h a b h (-h) 2) < 0 := by
  have e : disc τ (photon h a b h (-h) 2) = -4 * (h ^ 2 + 3) := by rw [disc_photon H]; ring
  refine ⟨e, ?_⟩
  rw [e]; nlinarith [sq_nonneg h]

/-- **A circular photon has no eigenvector over the ordered ring**, in any torsion-free module. -/
theorem no_eigenvector (H : IsBlock h a b τ) {M : Type*} [AddCommGroup M] [Module R M] [Module A M]
    [IsScalarTower R A M] (hM : ∀ (c : R) (v : M), c • v = 0 → c = 0 ∨ v = 0) {φ0 φ1 φ01 : R}
    (hd : disc τ (photon h a b φ0 φ1 φ01) < 0) {l : R} {v : M}
    (hv : photon h a b φ0 φ1 φ01 • v = l • v) : v = 0 := by
  have e := eigenvalue_sq H φ0 φ1 φ01 hv
  rcases hM _ v (by rw [sub_smul, e, sub_self] :
    ((2 * l - τ (photon h a b φ0 φ1 φ01)) ^ 2 - disc τ (photon h a b φ0 φ1 φ01)) • v = 0) with h0 | h0
  · exact absurd h0 (by nlinarith [sq_nonneg (2 * l - τ (photon h a b φ0 φ1 φ01))])
  · exact h0

end Ordered

/-! ### The statement of `prop:photon-polarization` -/

/-- **The polarization of a photon**, bundled: (1) the discriminant is a class function; (2) its
formula; (3) a negative one excludes eigenvectors, a nonzero square gives two eigenlines; (4) photons
without the vertex term are linear; (5) circular photons exist; (6) the pure vertex. -/
theorem photon_polarization {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Ring A] [Algebra R A] {h : R} {a b : A} {τ : A → R} (H : IsBlock h a b τ) :
    (∀ (u : Aˣ) (X : A), disc τ ((u : A) * X * ((u⁻¹ : Aˣ) : A)) = disc τ X) ∧
    (∀ φ0 φ1 φ01 : R, disc τ (photon h a b φ0 φ1 φ01)
      = (φ0 + φ1) ^ 2 + (h ^ 2 + 3) * ((φ0 - φ1 - h * φ01) ^ 2 - φ01 ^ 2)) ∧
    (∀ φ0 φ1 φ01 l : R, disc τ (photon h a b φ0 φ1 φ01) < 0 →
      (∀ (c : R) (x : A), c • x = 0 → c = 0 ∨ x = 0) →
      ∀ x : A, photon h a b φ0 φ1 φ01 * x = l • x → x = 0) ∧
    (∀ φ0 φ1 φ01 r : R, disc τ (photon h a b φ0 φ1 φ01) = r ^ 2 → r ≠ 0 →
      ∃ P Q : A, P ≠ 0 ∧ Q ≠ 0 ∧ P - Q = (2 * r) • (1 : A) ∧
        (2 : R) • photon h a b φ0 φ1 φ01 * P = (τ (photon h a b φ0 φ1 φ01) + r) • P ∧
        (2 : R) • photon h a b φ0 φ1 φ01 * Q = (τ (photon h a b φ0 φ1 φ01) - r) • Q) ∧
    (∀ φ0 φ1 : R, ¬(φ0 = 0 ∧ φ1 = 0) → 0 < disc τ (photon h a b φ0 φ1 0)) ∧
    disc τ (photon h a b h (-h) 2) < 0 ∧
    (∀ φ01 : R, disc τ (photon h a b 0 0 φ01) = (h ^ 2 + 3) * (h ^ 2 - 1) * φ01 ^ 2) :=
  ⟨disc_conj H.comm, disc_photon H,
    fun _ _ _ l hd hA x hx => no_eigenvector H (M := A) hA hd (l := l) (v := x) hx,
    fun φ0 φ1 φ01 _ hr h0 => eigenlines H φ0 φ1 φ01 hr (mul_ne_zero two_ne_zero h0),
    fun _ _ hφ => linear_of_no_vertex H hφ, (circular_exists H).2, disc_vertex H⟩

end QOU.StandardModel.PhotonPolarization
