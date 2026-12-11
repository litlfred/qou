import Mathlib.Tactic

/-!
# One nuclear density, one nuclear length: the three radius readings on the one site spacing

Audit `docs/audits/2026-12-07-one-density-one-length.md` (bean qou-djv9, structural gaps 3 and 6).
No measured value appears in this file. `π` and `√2` are named constants `p` and `s` with the
hypotheses they need (`s² = 2`; for the orderings `3 < p < 4`); nothing else is assumed about them.

The binding row reads a radius `R = c·ℓ·A^{1/3}` (`ℓ = λ̄_π`) with three coefficients: Coulomb
`c = q₀²`, shell term `c = 1`, ladder `c = c_fcc`. The ruled FCC nearest-neighbour spacing is
`2d = 3ℓ` (`SitePackedCharge.spacing`, `NuclearLengthReduction.one_length_ruled`). Cubes are used
throughout, so `A^{1/3}` never appears: a reading with coefficient `c` is a ball of volume
`(4π/3)·c³ℓ³` per nucleon, `4p·R³ = 3·A·(volume per nucleon)`.

* `cell_reading` (any commutative ring): a ball whose volume is `A` FCC cells of spacing `d`
  (cell volume `v`, `v·√2 = d³`) has `32·π·√2·R³ = 81·A·ℓ³`, i.e. `c = c_fcc`.
* `fcc_packing_fraction` (integral domain): the touching-ball packing fraction of that cell is
  `6η = π·√2`, i.e. `η = π/(3√2)`.
* `cell_coeff_of_packing` (integral domain, any lattice): the cell coefficient and the packing fraction
  obey `64·η·c³ = 27`, i.e. `c_cell = (3/4)·η^{-1/3}`, where `3/4 = (d/2)/ℓ` is the touching-ball
  radius. **`π` enters the cell reading only through `η`.**
* `density_mul_cube`, `site_density`: a reading `c` has density `n` with `4π·c³ℓ³·n = 3`, so
  `n·c³` does not depend on `c`; the cell reading's density is the site density `√2/d³`.
* `coulomb_ratio_cube`: the Coulomb factor between the `q²` and the cell reading has cube
  `32·π·√2·q⁶/81`; it carries `π` (from the cell volume), so no `q`-identity alone produces it.
* `cfcc_lt_one`, `three_lt_four_mul_cfcc`, `not_cell_of_one_le` (ordered ring): `3/4 < c_fcc < 1`;
  every reading `c ≥ 1` (so `c = 1` and `c = q²` for `q > 1`) is **not** the FCC cell reading.
* `OneSiteDensity` (class, **no instance**): every radius-reading term reads the one FCC site density.
  `OneSiteDensity.coulomb_coeff` etc. (proved under the class): each term's coefficient is `c_fcc`,
  and the three radii agree (`shared_radius_cube`).
* `NamedNuclearLength` (class) and `NamedNuclearLength.exists_for_any_ratio` (proved): the
  "declared named length" option for `m_π`. The class fixes every nuclear length as a pure multiple of
  one length `ℓ` with `ℓ·m_π = ħc` and asserts **no** relation between `m_π/m_e` and `q`: an instance
  exists for every invertible ratio. `term_grading`: a term of power `k` in `1/ℓ` equals
  `m_e·μ^k·X` with `μ = m_π/m_e`, so the declared option leaves exactly one dimensionless datum.
-/

namespace QOU.Nuclear.OneDensityOneLength

section Readings

variable {K : Type*} [CommRing K]

/-- **The cell reading.** If a ball of radius `R` has the volume of `A` FCC cells of spacing `d`
(`4p·R³ = 3·A·v`, cell volume `v` with `v·s = d³`) and `2d = 3ℓ`, then `32·p·s·R³ = 81·A·ℓ³`.
With `p = π`, `s = √2` and `R³ = c³ℓ³A` this is `c³ = 81/(32π√2)`: the coefficient `c_fcc`. -/
theorem cell_reading (p s ℓ d v R A : K) (hd : 2 * d = 3 * ℓ) (hv : v * s = d ^ 3)
    (hR : 4 * p * R ^ 3 = 3 * A * v) :
    32 * p * s * R ^ 3 = 81 * A * ℓ ^ 3 := by
  linear_combination (8 * s) * hR + (24 * A) * hv + (3 * A * (4 * d ^ 2 + 6 * d * ℓ + 9 * ℓ ^ 2)) * hd

end Readings

section Domain

variable {K : Type*} [CommRing K] [IsDomain K]

/-- **FCC packing fraction.** The touching balls (radius `d/2`) fill the fraction `η` of the cell,
`6·η·v = p·d³` (that is, `η·v = (4p/3)(d/2)³`). With `v·s = d³` and `d ≠ 0`: `6η = p·s`,
i.e. `η = π√2/6 = π/(3√2)`. -/
theorem fcc_packing_fraction (p s d v η : K) (hv : v * s = d ^ 3) (hd0 : d ≠ 0)
    (hη : 6 * η * v = p * d ^ 3) : 6 * η = p * s := by
  have hv0 : v ≠ 0 := by
    rintro rfl
    exact pow_ne_zero 3 hd0 (by rw [← hv]; ring)
  have key : v * (6 * η - p * s) = 0 := by linear_combination hη - p * hv
  linear_combination (mul_eq_zero.mp key).resolve_left hv0

/-- **The cell coefficient is the touching radius over the cube root of the packing fraction**, for
any lattice with nearest-neighbour distance `d = (3/2)ℓ`: if one cell of volume `v` is a ball of radius
`cℓ` (`4p·(cℓ)³ = 3v`) and the touching balls fill `η` (`6ηv = p·d³`), then `64·η·c³ = 27`. -/
theorem cell_coeff_of_packing (p ℓ d v η c : K) (hd : 2 * d = 3 * ℓ) (hp : p ≠ 0) (hℓ : ℓ ≠ 0)
    (hcell : 4 * p * (c * ℓ) ^ 3 = 3 * v) (hη : 6 * η * v = p * d ^ 3) :
    64 * η * c ^ 3 = 27 := by
  have h1 : p * (8 * η * c ^ 3 * ℓ ^ 3 - d ^ 3) = 0 := by
    linear_combination (2 * η) * hcell + hη
  have h2 := (mul_eq_zero.mp h1).resolve_left hp
  have h4 : ℓ ^ 3 * (64 * η * c ^ 3 - 27) = 0 := by
    linear_combination 8 * h2 + (4 * d ^ 2 + 6 * d * ℓ + 9 * ℓ ^ 2) * hd
  exact sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_left (pow_ne_zero 3 hℓ))

/-- **Density times cube is reading-independent.** A reading `c` has density `n` with
`4p·(cℓ)³·n = 3`. Two readings `c, c'` of the one length have `n·c³ = n'·c'³`: the density
scales as `c⁻³`. -/
theorem density_mul_cube (p ℓ c c' n n' : K) (hp : p ≠ 0) (hℓ : ℓ ≠ 0)
    (hn : 4 * p * (c * ℓ) ^ 3 * n = 3) (hn' : 4 * p * (c' * ℓ) ^ 3 * n' = 3) :
    n * c ^ 3 = n' * c' ^ 3 := by
  have h : (4 * p * ℓ ^ 3) * (n * c ^ 3 - n' * c' ^ 3) = 0 := by linear_combination hn - hn'
  have h4 : (4 : K) * p * ℓ ^ 3 ≠ 0 := by
    refine mul_ne_zero (mul_ne_zero ?_ hp) (pow_ne_zero 3 hℓ)
    intro h4
    have h3 : (3 : K) = 0 := by rw [← hn, h4]; ring
    exact one_ne_zero (by linear_combination h4 - h3 : (1 : K) = 0)
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left h4)

end Domain

section Ring

variable {K : Type*} [CommRing K]

/-- **The cell density is the site density** `√2/d³`: one nucleon per cell, `n·v = 1`, `v·s = d³`. -/
theorem site_density (s d v n : K) (hv : v * s = d ^ 3) (hn : n * v = 1) : n * d ^ 3 = s := by
  linear_combination (-n) * hv + s * hn

/-- **The Coulomb factor between the `q²` reading and the cell reading carries `π`.** With
`E_cell·c = κ`, `E_q·q² = κ` (a `1/R` term) and `32·p·s·c³ = 81`: `81·E_cell³ = 32·p·s·q⁶·E_q³`. -/
theorem coulomb_ratio_cube (p s q c κ Ef Eq : K) (hc : 32 * p * s * c ^ 3 = 81)
    (hEf : Ef * c = κ) (hEq : Eq * q ^ 2 = κ) :
    81 * Ef ^ 3 = 32 * p * s * q ^ 6 * Eq ^ 3 := by
  linear_combination (-Ef ^ 3) * hc + (32 * p * s * ((Ef * c) ^ 2 + Ef * c * κ + κ ^ 2)) * hEf
    - (32 * p * s * ((Eq * q ^ 2) ^ 2 + Eq * q ^ 2 * κ + κ ^ 2)) * hEq

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

lemma one_lt_of_sq_two {s : K} (hs0 : 0 < s) (hs : s ^ 2 = 2) : 1 < s := by nlinarith

lemma two_mul_lt_three_of_sq_two {s : K} (hs0 : 0 < s) (hs : s ^ 2 = 2) : 2 * s < 3 := by nlinarith

/-- **A reading `c ≥ 1` is not the FCC cell reading** (`3 < π`, `s = √2`). In particular `c = 1`
(the shell term) and `c = q²` for `q > 1` (the Coulomb term) are not packing conventions of the
FCC cell. -/
theorem not_cell_of_one_le (p s c : K) (hp : 3 < p) (hs0 : 0 < s) (hs : s ^ 2 = 2) (hc : 1 ≤ c) :
    32 * p * s * c ^ 3 ≠ 81 := by
  have h1 := one_lt_of_sq_two hs0 hs
  have hc3 : 1 ≤ c ^ 3 := one_le_pow₀ hc
  have hps : 3 < p * s := by nlinarith
  intro h
  nlinarith

/-- `c_fcc < 1`. -/
theorem cfcc_lt_one (p s c : K) (hp : 3 < p) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (hc : 32 * p * s * c ^ 3 = 81) : c < 1 := by
  by_contra h
  exact not_cell_of_one_le p s c hp hs0 hs (not_lt.mp h) hc

/-- `3/4 < c_fcc` (with `π < 4`): the cell radius exceeds the touching radius `d/2 = (3/4)ℓ`,
because the packing fraction is below one. Stated without fractions: `3 < 4·c`. -/
theorem three_lt_four_mul_cfcc (p s c : K) (hp : 3 < p) (hp4 : p < 4) (hs0 : 0 < s)
    (hs : s ^ 2 = 2) (hc0 : 0 < c) (hc : 32 * p * s * c ^ 3 = 81) : 3 < 4 * c := by
  have h2 := two_mul_lt_three_of_sq_two hs0 hs
  have hps : p * s * 2 < 12 := by nlinarith
  by_contra h
  have h4 : 4 * c ≤ 3 := not_lt.mp h
  have hc3 : 64 * c ^ 3 ≤ 27 := by
    have : (4 * c) ^ 3 ≤ 3 ^ 3 := pow_le_pow_left₀ (by linarith) h4 3
    nlinarith
  have hpos : 0 < p * s := by nlinarith
  nlinarith

end Order

section Premises

variable {K : Type*} [CommRing K]

/-- **Conjecture (no instance).** Every radius-reading term (Coulomb, shell term, ladder) reads the
one FCC site density of spacing `d`, `2d = 3ℓ`: its radius `R A` is the ball of `A` cells. The FCC
spacing is the premise of `SitePackedCharge` and of the ladder's Fermi density; no premise of the
corpus fixes a density for `c = 1` or `c = q²`. The radii are parameters, so an instance is a claim
about the terms, not a choice. -/
class OneSiteDensity (K : Type*) [CommRing K] (p s ℓ d v : K) (Rc Rs Rl : ℕ → K) : Prop where
  spacing : 2 * d = 3 * ℓ
  cell : v * s = d ^ 3
  coulomb_reads : ∀ A : ℕ, 4 * p * Rc A ^ 3 = 3 * A * v
  shell_reads : ∀ A : ℕ, 4 * p * Rs A ^ 3 = 3 * A * v
  ladder_reads : ∀ A : ℕ, 4 * p * Rl A ^ 3 = 3 * A * v

variable {p s ℓ d v : K} {Rc Rs Rl : ℕ → K}

/-- Under the conjecture each term has the cell coefficient: `32·π·√2·R³ = 81·A·ℓ³`. -/
theorem OneSiteDensity.coeffs [h : OneSiteDensity K p s ℓ d v Rc Rs Rl] (A : ℕ) :
    32 * p * s * Rc A ^ 3 = 81 * A * ℓ ^ 3 ∧ 32 * p * s * Rs A ^ 3 = 81 * A * ℓ ^ 3 ∧
      32 * p * s * Rl A ^ 3 = 81 * A * ℓ ^ 3 :=
  ⟨cell_reading p s ℓ d v _ _ h.spacing h.cell (h.coulomb_reads A),
    cell_reading p s ℓ d v _ _ h.spacing h.cell (h.shell_reads A),
    cell_reading p s ℓ d v _ _ h.spacing h.cell (h.ladder_reads A)⟩

/-- Under the conjecture the three terms read one radius (cubes; a domain with `4p ≠ 0`). -/
theorem OneSiteDensity.shared_radius_cube [IsDomain K] [h : OneSiteDensity K p s ℓ d v Rc Rs Rl]
    (h4p : 4 * p ≠ 0) (A : ℕ) : Rc A ^ 3 = Rs A ^ 3 ∧ Rs A ^ 3 = Rl A ^ 3 := by
  have e1 : 4 * p * (Rc A ^ 3 - Rs A ^ 3) = 0 := by
    linear_combination h.coulomb_reads A - h.shell_reads A
  have e2 : 4 * p * (Rs A ^ 3 - Rl A ^ 3) = 0 := by
    linear_combination h.shell_reads A - h.ladder_reads A
  exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp e1).resolve_left h4p),
    sub_eq_zero.mp ((mul_eq_zero.mp e2).resolve_left h4p)⟩

end Premises

section NamedLength

/-- **Option "declared named length" for `m_π`.** One nuclear length `ℓ`, the pion length
`ℓ·m_π = ħc` (the CAL-3 proxy), with the ruled FCC spacing `2d = 3ℓ` and strand-pair range `2a = ℓ`.
The class asserts nothing about `m_π/m_e` or `q`. -/
class NamedNuclearLength (K : Type*) [CommRing K] (hc ℓ d a mpi : K) : Prop where
  compton : ℓ * mpi = hc
  spacing : 2 * d = 3 * ℓ
  range : 2 * a = ℓ

/-- **The declared option fixes no ratio.** For every `m_e`, every ratio `μ` with `μ·m_e` a unit
(inverse `u`), every `ħc`, and `2` a unit (inverse `t`), there are lengths making `NamedNuclearLength`
hold with `m_π = μ·m_e`. So declaring the length adds no relation between `m_π/m_e` and `q`: the
ratio stays the one dimensionless datum (CAL-3). -/
theorem NamedNuclearLength.exists_for_any_ratio {K : Type*} [CommRing K] (hc me μ u t : K)
    (hu : μ * me * u = 1) (ht : 2 * t = 1) :
    ∃ ℓ d a : K, NamedNuclearLength K hc ℓ d a (μ * me) :=
  ⟨hc * u, 3 * hc * u * t, hc * u * t,
    { compton := by linear_combination hc * hu
      spacing := by linear_combination (3 * hc * u) * ht
      range := by linear_combination (hc * u) * ht }⟩

/-- **Grading.** Under a declared length, a term with `k` powers of `1/ℓ`, `E·ℓᵏ·m_eᵏ = X·m_e·ħcᵏ`,
equals `X·m_e·μᵏ` with `m_π = μ·m_e`: every term is `m_e` times a pure number times a power of the one
datum `μ`. -/
theorem NamedNuclearLength.term_grading {K : Type*} [CommRing K] [IsDomain K]
    {hc ℓ d a mpi : K} [h : NamedNuclearLength K hc ℓ d a mpi] (me μ E X : K) (k : ℕ)
    (hℓ : ℓ ≠ 0) (hme : me ≠ 0) (hμ : mpi = μ * me)
    (hE : E * ℓ ^ k * me ^ k = X * me * hc ^ k) : E = X * me * μ ^ k := by
  have hhc : hc ^ k = ℓ ^ k * μ ^ k * me ^ k := by
    rw [← h.compton, hμ]; ring
  have key : (ℓ * me) ^ k * (E - X * me * μ ^ k) = 0 := by
    rw [hhc] at hE; linear_combination hE
  exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_left (pow_ne_zero k (mul_ne_zero hℓ hme)))

end NamedLength

end QOU.Nuclear.OneDensityOneLength
