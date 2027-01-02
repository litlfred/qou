import QOU.Confinement.NucleonPhotonColourWeights

/-!
# The two-dimensional character of the confined proton and neutron words

The confined words of `four-term-pair-nucleon.md` are

  `𝔭 = 𝓑₃ · C(u,u;σ₀) · C(u,d;σ₀) · C(u,d;σ₁)`,
  `𝔫 = 𝓑₃ · C(u,d;σ₀) · C(u,d;σ₀) · C(d,d;σ₁)`,

in `H₃(q)`, with `𝓑₃ = (σ₀σ₁⁻¹)³`, an up pair entering as `σᵢ`, a down pair as `σᵢ - h`, a mixed
pair as `σᵢ - h/2`, and `h = q - q⁻¹`. The file `four_term_pair_nucleon` treats the two
one-dimensional characters. Here is the remaining one, `χ_(2,1)`, for the doubled mixed letter
`2σᵢ - h`, so the elements below are `4𝔭` and `4𝔫`:

* `4 χ_(2,1)(𝔭) = h (h² + 2) (h⁶ + 4h⁴ + 3h² - 1)`;
* `4 χ_(2,1)(𝔫) = h (h² + 4) (h⁶ + 4h⁴ + 3h² - 1)`;
* hence `(h² + 4) χ_(2,1)(𝔭) = (h² + 2) χ_(2,1)(𝔫)`.

Since `h² + 4 = (q + q⁻¹)²` and `h² + 2 = q² + q⁻²`, the ratio of the two characters is
`(q² + q⁻²) / (q + q⁻¹)²`. Everything holds over every commutative ring, for every `h`; the
parameter `q` enters only through `h`. Coordinates are those of `PhotonPairNormalForm`.
-/

set_option autoImplicit false

namespace QOU.Confinement.TwoDimCharacter

open QOU.Machinery.H3 QOU.QuarkState QOU.QuarkState.NucleonPhotonColourWeights

variable {R : Type*} [CommRing R]

/-- The confinement word `𝓑₃ = (σ₀σ₁⁻¹)³`, with `σ₁⁻¹ = σ₁ - h`. -/
def borromean (h : R) : Fin 6 → R :=
  let w := mulNF h s0 (s1 - h • e0)
  mulNF h (mulNF h w w) w

/-- The doubled mixed-pair letter `2σ - h`. -/
def mixed2 (h : R) (s : Fin 6 → R) : Fin 6 → R := (2 : R) • s - h • e0

/-- Four times the proton word: `𝓑₃ · σ₀ · (2σ₀ - h) · (2σ₁ - h)`. -/
def proton4 (h : R) : Fin 6 → R :=
  mulNF h (mulNF h (mulNF h (borromean h) s0) (mixed2 h s0)) (mixed2 h s1)

/-- Four times the neutron word: `𝓑₃ · (2σ₀ - h) · (2σ₀ - h) · (σ₁ - h)`. -/
def neutron4 (h : R) : Fin 6 → R :=
  mulNF h (mulNF h (mulNF h (borromean h) (mixed2 h s0)) (mixed2 h s0)) (s1 - h • e0)

/-- `4 χ_(2,1)(𝔭) = h (h² + 2) (h⁶ + 4h⁴ + 3h² - 1)`. -/
theorem chi21_proton4 (h : R) :
    chi21 h (proton4 h) = h * (h ^ 2 + 2) * (h ^ 6 + 4 * h ^ 4 + 3 * h ^ 2 - 1) := by
  simp [proton4, borromean, mixed2, chi21, mulNF, mulσ₀, mulσ₁, e0, s0, s1]
  ring

/-- `4 χ_(2,1)(𝔫) = h (h² + 4) (h⁶ + 4h⁴ + 3h² - 1)`. -/
theorem chi21_neutron4 (h : R) :
    chi21 h (neutron4 h) = h * (h ^ 2 + 4) * (h ^ 6 + 4 * h ^ 4 + 3 * h ^ 2 - 1) := by
  simp [neutron4, borromean, mixed2, chi21, mulNF, mulσ₀, mulσ₁, e0, s0, s1]
  ring

/-- **The two-dimensional characters of the confined proton and neutron words.** Both have a
product form with a common factor, and their ratio is `(q² + q⁻²) / (q + q⁻¹)²`, stated without
division. -/
theorem two_dim_characters (q q' : R) (hq : q * q' = 1) :
    chi21 (q - q') (proton4 (q - q')) =
      (q - q') * (q ^ 2 + q' ^ 2) *
        ((q - q') ^ 6 + 4 * (q - q') ^ 4 + 3 * (q - q') ^ 2 - 1) ∧
    chi21 (q - q') (neutron4 (q - q')) =
      (q - q') * (q + q') ^ 2 *
        ((q - q') ^ 6 + 4 * (q - q') ^ 4 + 3 * (q - q') ^ 2 - 1) ∧
    (q + q') ^ 2 * chi21 (q - q') (proton4 (q - q')) =
      (q ^ 2 + q' ^ 2) * chi21 (q - q') (neutron4 (q - q')) := by
  have h2 : (q - q') ^ 2 + 2 = q ^ 2 + q' ^ 2 := by linear_combination (-2) * hq
  have h4 : (q - q') ^ 2 + 4 = (q + q') ^ 2 := by linear_combination (-4) * hq
  rw [chi21_proton4, chi21_neutron4, h2, h4]
  exact ⟨rfl, rfl, by ring⟩

end QOU.Confinement.TwoDimCharacter
