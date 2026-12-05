import Mathlib.Tactic

/-!
# QOU.Nuclear.OddEvenSignatureCurvature — what the odd-even signature of Δ⁽³⁾ measures

Bean `qou-r6r0` (light-band odd-even staggering). Exact algebra over a generic commutative ring;
no energy map and no measured value.

For a binding function `B : ℤ → R` along one nucleon number `x`, write the second difference
`κ B x = 2·B x − B (x−1) − B (x+1)`. The three-point filter is
`Δ⁽³⁾(x) = (−1)^x · κ B x / 2` (Satuła–Dobaczewski–Nazarewicz, PRL 81 (1998) 3599), so on an
adjacent pair of centres `2m`, `2m+1`

`2·(Δ⁽³⁾(2m) − Δ⁽³⁾(2m+1)) = κ B (2m) + κ B (2m+1) =: sig B m`.

`sig` is the "odd-even signature" compared in the shell thread (D17) and in D18. Results:

* `sig_add`: the signature is additive in `B`;
* `sig_pairing`: a pure parity term (`δ` on even `x`, `0` on odd `x`) contributes **nothing**:
  the signature cannot see a pairing gap;
* `sig_quadratic`: a smooth term `c₀ + c₁·x − a·x²` contributes `4a` (that is, `2a` to the
  difference of Δ⁽³⁾ means): a symmetry energy `a_sym·(N−Z)²/A` gives `2·a_sym/A`, a Coulomb
  energy `a_C·Z²/A^{1/3}` gives `2·a_C/A^{1/3}` along `Z`;
* `sig_ladder`: a term with the second differences of the spin-paired ladder of
  `PauliLadderSymmetry` (`d` at even centres, `0` at odd ones; `delta3_even_centre`,
  `delta3_odd_centre`) contributes `d` (that is, `d/2`);
* `sig_decomposition`: for `B = −ladder + quadratic + pairing` the signature is `d + 4a`.

So the even-minus-odd difference of Δ⁽³⁾ is level spacing plus smooth curvature, and never
pairing. Which curvature (`a`) and which spacing (`d`) a nucleus has are separate, unproved steps.
-/

namespace QOU.Nuclear.OddEvenSignatureCurvature

variable {R : Type*} [CommRing R]

/-- Second difference `2·B x − B (x−1) − B (x+1)`. -/
def kappa (B : ℤ → R) (x : ℤ) : R := 2 * B x - B (x - 1) - B (x + 1)

/-- Odd-even signature on the centre pair `2m`, `2m+1`: twice `Δ⁽³⁾(2m) − Δ⁽³⁾(2m+1)`. -/
def sig (B : ℤ → R) (m : ℤ) : R := kappa B (2 * m) + kappa B (2 * m + 1)

/-- The three-point filter itself, doubled: `2·Δ⁽³⁾` at an even and at an odd centre. -/
theorem sig_eq_delta3_difference (B : ℤ → R) (m : ℤ) :
    sig B m = kappa B (2 * m) - (-(kappa B (2 * m + 1))) := by
  unfold sig; ring

theorem sig_add (B C : ℤ → R) (m : ℤ) : sig (B + C) m = sig B m + sig C m := by
  unfold sig kappa; simp only [Pi.add_apply]; ring

/-- A pure parity (pairing) term: `δ` at even `x`, `0` at odd `x`. -/
def pairingTerm (δ : R) (x : ℤ) : R := if Even x then δ else 0

/-- The signature is blind to a pure pairing term. -/
theorem sig_pairing (δ : R) (m : ℤ) : sig (pairingTerm δ) m = 0 := by
  have h0 : Even (2 * m) := even_two_mul m
  have h1 : ¬ Even (2 * m - 1) := by
    rw [Int.not_even_iff_odd]; exact ⟨m - 1, by ring⟩
  have h2 : ¬ Even (2 * m + 1) := by
    rw [Int.not_even_iff_odd]; exact ⟨m, rfl⟩
  have h3 : Even (2 * m + 1 + 1) := ⟨m + 1, by ring⟩
  have h4 : (2 * m + 1 - 1) = 2 * m := by ring
  unfold sig kappa pairingTerm
  rw [h4]
  simp only [h0, h1, h2, h3, if_true, if_false]
  ring

/-- A smooth quadratic term `c₀ + c₁·x − a·x²`. -/
def quadTerm (c₀ c₁ a : R) (x : ℤ) : R := c₀ + c₁ * (x : R) - a * (x : R) ^ 2

theorem kappa_quadratic (c₀ c₁ a : R) (x : ℤ) : kappa (quadTerm c₀ c₁ a) x = 2 * a := by
  unfold kappa quadTerm; push_cast; ring

/-- A smooth quadratic term contributes `4a` to the signature (`2a` to the Δ⁽³⁾ difference). -/
theorem sig_quadratic (c₀ c₁ a : R) (m : ℤ) : sig (quadTerm c₀ c₁ a) m = 4 * a := by
  unfold sig; rw [kappa_quadratic, kappa_quadratic]; ring

/-- The ladder's binding contribution: any `L` whose second differences are those of the
spin-paired ladder (`d` at even centres, `0` at odd ones) contributes `d`. -/
theorem sig_ladder (L : ℤ → R) (d : R) (m : ℤ)
    (he : kappa L (2 * m) = d) (ho : kappa L (2 * m + 1) = 0) : sig L m = d := by
  unfold sig; rw [he, ho]; ring

/-- Decomposition: ladder (`d`) plus smooth curvature (`4a`) plus pairing (`0`). -/
theorem sig_decomposition (L : ℤ → R) (d c₀ c₁ a δ : R) (m : ℤ)
    (he : kappa L (2 * m) = d) (ho : kappa L (2 * m + 1) = 0) :
    sig (L + quadTerm c₀ c₁ a + pairingTerm δ) m = d + 4 * a := by
  rw [sig_add, sig_add, sig_ladder L d m he ho, sig_quadratic, sig_pairing]; ring

end QOU.Nuclear.OddEvenSignatureCurvature
