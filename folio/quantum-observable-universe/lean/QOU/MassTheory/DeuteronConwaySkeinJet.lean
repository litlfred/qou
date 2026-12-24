import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The deuteron bar-even quadratic gap `h²` as an exact skein jet

**Context.** The deuteron first-order binding (the canonical rotational tier) is
`E_rot = E⁺ · (1 − t)` with `E⁺ = m_e [3]_q [4]_q / 3` bar-even and `t = (q − 1)/(q + 1)` bar-odd
(`docs/audits/2026-07-24-eunit-magnus-order2.md`). The bar-even remainder was measured against
`1 + g₂ h²`, `h = q − q⁻¹`, with `g₂ ≈ 1.0087` **underived** (`FourDilogFirstOrder.lean`, the
"shared remaining open" of the octahedral and Magnus routes).

**Method** (the 4₁ exact-jet method of `FourOneShapeDilogJet`, PR #11408): (i) inversion parity
fixes which orders a single factor can carry; (ii) every coefficient is a closed form; (iii) the
remainder obeys a difference recursion, so it is either bounded or, here, **identically zero**.

**What this file proves** (generic `CommRing`; `q⁻¹` is carried as a witness `qi` with `q·qi = 1`, so no `Field`, no `ℝ`, no limits):

* `hecke_cube`: in the Hecke algebra `σ² = h σ + 1` (the counit skein `σ − σ⁻¹ = h`, the same
  relation that defines the first-order tier), the deuteron channel word `σ³` resolves exactly as
  `σ³ = h · 1 + (1 + h²) · σ`. The constant `h` is bar-odd and the one-crossing coefficient
  `1 + h²` is bar-even.
* `conwayT2` (Fibonacci polynomials) and `conwayT2_three`: the skein recursion
  `∇ₙ₊₂ = ∇ₙ + z ∇ₙ₊₁` gives the Conway polynomial of the torus link `T(2,n)`; for the trefoil
  (closure of `σ³`) it is `1 + z²`. The recursion **terminates**: `∇ₙ` is a polynomial, so the jet
  has no remainder (`hecke_pow_eq`, the closed form of `σⁿ` in the skein basis).
* `conwayT2_neg`: `∇ₙ(−z) = (−1)^(n+1) ∇ₙ(z)`; odd `n` (knots) are bar-even. So the bar-odd
  linear term the first-order tier carries cannot appear in `∇₃`: `g₁ = 0` exactly.
* `one_add_h_sq`: at `z = h = q − q⁻¹`, `1 + h² = q² − 1 + q⁻²`, the balanced Alexander polynomial
  of the trefoil at `t = q²`.
* `bar_even_part_mul_even`: the bar-even projection commutes with multiplication by a bar-even
  factor, so `E⁺ · ∇₃(h)` is the bar-even part of `E_rot · ∇₃(h)`, whichever order one applies
  them in.

**Result.** If the deuteron binding is the counit skein evaluated through the whole channel word
(not only its first-order tier), the bar-even gap coefficient is `g₂ = 1` **exactly**, with
`g₄ = g₆ = … = 0`. Numerically (probe, not used in any proof):
`E⁺ (1 + h²) = 2.223761 MeV` against AME `2.2245662 MeV`, `−0.036 %`; that residual is now a
model miss, not a truncation error. The reading `E⁺ / ∇₃(h)` (the Melvin–Morton–Rozansky
large-colour form) belongs to another regime (colour `N → ∞`, `N ħ` fixed) and is recorded as the
alternative, `−8.23 %`; neither was chosen by its miss.

**Single tetrahedra carry no `h²`.** By Faddeev inversion parity (`FourOneShapeDilogJet`,
`inversion_parity`) one quantum dilogarithm has only odd `ħ` orders. The bar-even quadratic is
therefore a cross term (`FourDilogFirstOrder.e2_bar_even`) — here the product `z · ∇(Hopf)` of the
skein step.

**Centre average.** The mass tower now evaluates on `E_Z` (PR #11420). `H₂(q)` is commutative, so
`E_Z` is the identity on the deuteron channel word, and `[j]_q[j+1]_q` is central; nothing here
changes under `E_Z`.

Ref: [conway1970] J. H. Conway, An enumeration of knots and links (Conway skein, 1970).
Ref: [kauffman1983] L. H. Kauffman, Formal Knot Theory (Conway polynomial of torus links).
Ref: [melvin-morton1995] P. Melvin, H. Morton, The coloured Jones function, CMP 169 (1995).
-/

namespace QOU.MassTheory.DeuteronConwaySkeinJet

/-! ## The skein recursion in the Hecke algebra -/

section Hecke

variable {A : Type*} [CommRing A] {h s : A}

/-- **The deuteron channel word in the skein basis.** With `σ² = h σ + 1`,
`σ³ = h + (1 + h²) σ`. -/
theorem hecke_cube (hs : s ^ 2 = h * s + 1) : s ^ 3 = h + (1 + h ^ 2) * s := by
  linear_combination (s + h) * hs

end Hecke

/-! ## Conway polynomials of `T(2,n)`: the Fibonacci polynomials -/

section Conway

variable {R : Type*} [CommRing R]

/-- `∇_{T(2,n)}(z)`: `∇₀ = 0` (the 2-component unlink), `∇₁ = 1` (the unknot), and the Conway
skein `∇ₙ₊₂ = ∇ₙ + z ∇ₙ₊₁`. -/
def conwayT2 (z : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => conwayT2 z n + z * conwayT2 z (n + 1)

@[simp] theorem conwayT2_zero (z : R) : conwayT2 z 0 = 0 := rfl
@[simp] theorem conwayT2_one (z : R) : conwayT2 z 1 = 1 := rfl
theorem conwayT2_succ_succ (z : R) (n : ℕ) :
    conwayT2 z (n + 2) = conwayT2 z n + z * conwayT2 z (n + 1) := rfl

/-- The Hopf link `T(2,2)`: `∇ = z`. -/
theorem conwayT2_two (z : R) : conwayT2 z 2 = z := by
  simp [conwayT2_succ_succ]

/-- **The trefoil `T(2,3)`** (closure of the deuteron word `σ³`): `∇ = 1 + z²`. -/
theorem conwayT2_three (z : R) : conwayT2 z 3 = 1 + z ^ 2 := by
  rw [conwayT2_succ_succ, conwayT2_two]; simp; ring

theorem conwayT2_four (z : R) : conwayT2 z 4 = 2 * z + z ^ 3 := by
  rw [conwayT2_succ_succ, conwayT2_three, conwayT2_two]; ring

theorem conwayT2_five (z : R) : conwayT2 z 5 = 1 + 3 * z ^ 2 + z ^ 4 := by
  rw [conwayT2_succ_succ, conwayT2_four, conwayT2_three]; ring

/-- **Parity.** `∇ₙ(−z) = (−1)^(n+1) ∇ₙ(z)`: knots (`n` odd) are even in `z`, so bar-even. -/
theorem conwayT2_neg (z : R) : ∀ n : ℕ, conwayT2 (-z) n = (-1) ^ (n + 1) * conwayT2 z n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    rw [conwayT2_succ_succ, conwayT2_succ_succ, conwayT2_neg z n, conwayT2_neg z (n + 1)]
    ring

/-- **The skein jet closes.** In `σ² = z σ + 1`, `σⁿ⁺¹ = ∇ₙ + ∇ₙ₊₁ σ` for every `n`: the whole
power is a polynomial in `z` with Conway coefficients, so there is no remainder series. -/
theorem hecke_pow_eq {A : Type*} [CommRing A] {z s : A} (hs : s ^ 2 = z * s + 1) :
    ∀ n : ℕ, s ^ (n + 1) = conwayT2 z n + conwayT2 z (n + 1) * s
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ, hecke_pow_eq hs n, conwayT2_succ_succ]
    linear_combination (conwayT2 z (n + 1)) * hs

/-- The deuteron word again, now read off the general closed form: the `σ`-coefficient of `σ³`
is the trefoil Conway polynomial. -/
theorem hecke_cube_coeff {A : Type*} [CommRing A] {z s : A} (hs : s ^ 2 = z * s + 1) :
    s ^ 3 = z + conwayT2 z 3 * s := by
  have := hecke_pow_eq hs 2
  rw [conwayT2_two] at this
  simpa using this

/-- Conway polynomials commute with ring maps. -/
theorem conwayT2_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (z : R) :
    ∀ n : ℕ, f (conwayT2 z n) = conwayT2 (f z) n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    rw [conwayT2_succ_succ, conwayT2_succ_succ, map_add, map_mul, conwayT2_map f z n,
      conwayT2_map f z (n + 1)]

end Conway

/-! ## The value at `z = h = q − q⁻¹` -/

section Value

variable {K : Type*} [CommRing K]

/-- `1 + (q − q⁻¹)² = q² − 1 + q⁻²`: the trefoil's balanced Alexander polynomial at `t = q²`.
Here `qi` is the inverse of `q` (`q·qi = 1`). -/
theorem one_add_h_sq {q qi : K} (hq : q * qi = 1) :
    1 + (q - qi) ^ 2 = q ^ 2 - 1 + qi ^ 2 := by
  linear_combination (-2) * hq

/-- The same, as the Conway value: `∇₃(q − q⁻¹) = q² − 1 + q⁻²`. -/
theorem conway_trefoil_at_h {q qi : K} (hq : q * qi = 1) :
    conwayT2 (q - qi) 3 = q ^ 2 - 1 + qi ^ 2 := by
  rw [conwayT2_three, one_add_h_sq hq]

/-- The quadratic coefficient is exactly one and nothing follows it:
`∇₃(h) − 1 − 1·h² = 0`. This is `g₂ = 1`, `g_{2k} = 0` for `k ≥ 2`. -/
theorem trefoil_jet_exact (z : K) : conwayT2 z 3 - 1 - 1 * z ^ 2 = 0 := by
  rw [conwayT2_three]; ring

end Value

/-! ## Bar-even projection and even factors -/

section Projection

variable {R : Type*} [CommRing R]

/-- Twice the bar-even part of `g` for a ring involution `σ`. -/
def twiceEven (σ : R →+* R) (g : R) : R := g + σ g

/-- **The projection commutes with even factors.** If `σ f = f`, then the bar-even part of `g · f`
is (bar-even part of `g`) · `f`. -/
theorem bar_even_part_mul_even (σ : R →+* R) {f : R} (hf : σ f = f) (g : R) :
    twiceEven σ (g * f) = twiceEven σ g * f := by
  unfold twiceEven; rw [map_mul, hf]; ring

/-- **The first-order form, split.** With `σ E⁺ = E⁺`, `σ t = −t` and `σ ∇ = ∇`, the bar-even
part of `E⁺ (1 − t) ∇` is `E⁺ ∇`: the impurity `t` drops out and the skein factor survives. -/
theorem even_part_rot_times_conway (σ : R →+* R) {E t c : R} (hE : σ E = E) (ht : σ t = -t)
    (hc : σ c = c) : twiceEven σ (E * (1 - t) * c) = 2 * (E * c) := by
  unfold twiceEven
  simp only [map_mul, map_sub, map_one, hE, ht, hc]
  ring

end Projection

/-! ## Markov traces: which ones return the Conway factor

An Ocneanu–Markov trace with parameter `w` (`tr 1 = 1`, `tr σ = w`) gives, on the deuteron
word, `tr(σ³)/tr(σ) = h/w + ∇₃(h)`. If `w` is bar-invariant (convention C, `w = √q/(q+1)`),
the term `h/w` is bar-odd and the bar-even part is exactly `∇₃(h)`. For `w = q` or
`w = q³/(q²+1)` (convention D) the bar-even part picks up an extra piece. -/

section Markov

variable {R : Type*} [CommRing R]

/-- Normalised Markov trace of `σ³`: `tr(σ³)·w⁻¹ = h w⁻¹ + ∇₃(h)` (from `hecke_cube`); `wi` is the
inverse of `w`. -/
theorem markov_cube_ratio {h w wi : R} (hw : w * wi = 1) :
    (h * 1 + (1 + h ^ 2) * w) * wi = h * wi + conwayT2 h 3 := by
  rw [conwayT2_three]; linear_combination (1 + h ^ 2) * hw

/-- **Bar-invariant Markov parameter ⇒ Conway factor.** If `σ h = −h` and `σ w⁻¹ = w⁻¹`, then the
bar-even part of `h w⁻¹ + ∇₃(h)` is `∇₃(h)`. -/
theorem even_part_markov_barinvariant (σ : R →+* R) {h wi : R} (hh : σ h = -h)
    (hw : σ wi = wi) :
    twiceEven σ (h * wi + conwayT2 h 3) = 2 * conwayT2 h 3 := by
  unfold twiceEven
  rw [conwayT2_three]
  simp only [map_add, map_mul, map_one, map_pow, hh, hw]
  ring

/-- `σ` acts on Conway values by the parity sign. -/
theorem sigma_conwayT2 (σ : R →+* R) {h : R} (hh : σ h = -h) (m : ℕ) :
    σ (conwayT2 h m) = (-1) ^ (m + 1) * conwayT2 h m := by
  rw [conwayT2_map, hh, conwayT2_neg]

/-- **Every two-strand knot.** For `σ^(2k+1)` (closure `T(2,2k+1)`), with a bar-invariant Markov
parameter, the bar-even part of `tr(σ^(2k+1))·w⁻¹ = ∇_{2k} w⁻¹ + ∇_{2k+1}` is `∇_{2k+1}(h)`. -/
theorem even_part_markov_knot (σ : R →+* R) {h wi : R} (hh : σ h = -h) (hw : σ wi = wi)
    (k : ℕ) :
    twiceEven σ (conwayT2 h (2 * k) * wi + conwayT2 h (2 * k + 1))
      = 2 * conwayT2 h (2 * k + 1) := by
  unfold twiceEven
  rw [map_add, map_mul, sigma_conwayT2 σ hh, sigma_conwayT2 σ hh, hw]
  have e1 : (-1 : R) ^ (2 * k + 1) = -1 := by rw [pow_succ, pow_mul]; norm_num
  have e2 : (-1 : R) ^ (2 * k + 1 + 1) = 1 := by rw [pow_succ, e1]; norm_num
  rw [e1, e2]; ring

/-- **Every two-strand link.** For `σ^(2k+2)` (closure `T(2,2k+2)`), the bar-even part of
`∇_{2k+1} w⁻¹ + ∇_{2k+2}` is `∇_{2k+1}(h) w⁻¹`. -/
theorem even_part_markov_link (σ : R →+* R) {h wi : R} (hh : σ h = -h) (hw : σ wi = wi)
    (k : ℕ) :
    twiceEven σ (conwayT2 h (2 * k + 1) * wi + conwayT2 h (2 * k + 2))
      = 2 * (conwayT2 h (2 * k + 1) * wi) := by
  unfold twiceEven
  rw [map_add, map_mul, sigma_conwayT2 σ hh, sigma_conwayT2 σ hh, hw]
  have e1 : (-1 : R) ^ (2 * k + 1 + 1) = 1 := by
    rw [show 2 * k + 1 + 1 = 2 * (k + 1) by ring, pow_mul]; norm_num
  have e2 : (-1 : R) ^ (2 * k + 2 + 1) = -1 := by
    rw [show 2 * k + 2 + 1 = 2 * (k + 1) + 1 by ring, pow_succ, pow_mul]; norm_num
  rw [e1, e2]; ring

end Markov

/-! ## Invariance under the centre average `E_Z` (PR #11420)

`E_Z` is linear and unital. The skein resolution is a linear identity with scalar
coefficients, so it passes through any such map unchanged; and the Conway coefficient is a
quotient of the two channel characters (Binet form), which `E_Z` keeps exactly. -/

section CentreAverage

/-- **The skein resolution passes through any scalar-linear map** (in particular the centre
conditional expectation `E_Z`, linear over the coefficient ring `R ∋ h`):
`E(σⁿ⁺¹) = ∇ₙ(h) • E(1) + ∇ₙ₊₁(h) • E(σ)`. For `E_Z`, `E(1) = 1`. -/
theorem centre_avg_pow {R A M : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [AddCommGroup M] [Module R M] {z : R} {s : A} (hs : s ^ 2 = algebraMap R A z * s + 1)
    (E : A →ₗ[R] M) (n : ℕ) :
    E (s ^ (n + 1)) = conwayT2 z n • E 1 + conwayT2 z (n + 1) • E s := by
  rw [hecke_pow_eq hs n, ← conwayT2_map (algebraMap R A), ← conwayT2_map (algebraMap R A)]
  have key : algebraMap R A (conwayT2 z n) + algebraMap R A (conwayT2 z (n + 1)) * s
      = conwayT2 z n • (1 : A) + conwayT2 z (n + 1) • s := by
    simp [Algebra.smul_def]
  rw [key, map_add, map_smul, map_smul]

/-- The deuteron word under `E_Z`: `E(σ³) = h • E(1) + (1 + h²) • E(σ)`, the same `∇₃`. -/
theorem centre_avg_cube {R A M : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [AddCommGroup M] [Module R M] {z : R} {s : A} (hs : s ^ 2 = algebraMap R A z * s + 1)
    (E : A →ₗ[R] M) :
    E (s ^ 3) = z • E 1 + (1 + z ^ 2) • E s := by
  have := centre_avg_pow hs E 2
  rwa [conwayT2_two, conwayT2_three] at this

variable {K : Type*} [CommRing K]

/-- **Binet form.** The channel characters of `σ` are `q` and `−q⁻¹`, and
`(q + q⁻¹) ∇ₙ(q − q⁻¹) = qⁿ − (−q⁻¹)ⁿ`. So `∇ₙ(h)` is the quotient of the two central
character differences, the data `E_Z` keeps (`t_J/d_J` on each channel). -/
theorem conwayT2_binet {q qi : K} (hq : q * qi = 1) :
    ∀ n : ℕ, (q + qi) * conwayT2 (q - qi) n = q ^ n - (-qi) ^ n
  | 0 => by simp
  | 1 => by simp
  | n + 2 => by
    rw [conwayT2_succ_succ, mul_add, conwayT2_binet hq n, mul_left_comm,
      conwayT2_binet hq (n + 1)]
    linear_combination (-(q ^ n - (-qi) ^ n)) * hq

/-- The trefoil at `σ`'s two channels: `(q + q⁻¹)(1 + h²) = q³ + q⁻³`. -/
theorem trefoil_channel_quotient {q qi : K} (hq : q * qi = 1) :
    (q + qi) * (1 + (q - qi) ^ 2) = q ^ 3 + qi ^ 3 := by
  linear_combination (-(q + qi)) * hq

/-- The Markov trace of `σ^(n+1)` from the skein: `tr 1 = 1`, `tr σ = w` give
`tr(σ^(n+1)) = ∇ₙ + ∇ₙ₊₁ w` (any `R`-linear trace on a commutative `R`-algebra). -/
theorem markov_pow {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] {z : R} {s : A}
    (hs : s ^ 2 = algebraMap R A z * s + 1) (tr : A →ₗ[R] R) (h1 : tr 1 = 1) {w : R}
    (hw : tr s = w) (n : ℕ) :
    tr (s ^ (n + 1)) = conwayT2 z n + conwayT2 z (n + 1) * w := by
  rw [centre_avg_pow hs tr n, h1, hw, smul_eq_mul, smul_eq_mul, mul_one]

end CentreAverage


/-! ## Under convention D: the row is the connected part of the D trace

Convention D is the Markov trace with `tr 1 = 1`, `tr σ = z_D = q³/(q² + 1)`. The skein gives
`σ³ = h·1 + ∇₃·σ`. The term `h·1` closes to the **split** two-component unlink (two free nucleons,
no bond); the term `∇₃·σ` closes to the **connected** one-crossing unknot. The D trace weighs the
split channel with the unlink value `δ_D = tr 1/tr σ = 1/z_D`. Removing it leaves `∇₃(h)` for
**every** Markov parameter, D included. So the row reads the connected part of the D trace of the
deuteron word: the convention is D throughout, and only the unbound split channel is dropped.

As a check that `z_D` is the Jones point: with the Markov-II framing factor `λ = (z − h)/z`
(`λ_D = q⁻⁴`), the D invariant of the closure of `σ³` is the Jones polynomial of the trefoil
at `t = q²`, `q⁻² + q⁻⁶ − q⁻⁸`. The Conway value `∇₃` is the same HOMFLY polynomial at `a = 1`. -/

section ConventionD

/-- **Connected part, any Markov parameter.** With `tr 1 = 1`, `tr σ = w` and `w·wi = 1`, the
normalised trace of `σ^(n+1)` minus its split-channel term `∇ₙ · (tr 1 · w⁻¹)` is `∇ₙ₊₁(h)`. -/
theorem connected_part_markov_pow {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] {z : R}
    {s : A} (hs : s ^ 2 = algebraMap R A z * s + 1) (tr : A →ₗ[R] R) (h1 : tr 1 = 1) {w wi : R}
    (hwi : w * wi = 1) (hw : tr s = w) (n : ℕ) :
    tr (s ^ (n + 1)) * wi - conwayT2 z n * (tr 1 * wi) = conwayT2 z (n + 1) := by
  rw [markov_pow hs tr h1 hw n, h1]
  linear_combination (conwayT2 z (n + 1)) * hwi

/-- The deuteron word under any Markov trace, in particular convention D:
`tr(σ³)·w⁻¹ − h·δ = ∇₃(h) = 1 + h²`, with `δ = tr 1 · w⁻¹` the unlink value. -/
theorem connected_part_cube {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] {z : R}
    {s : A} (hs : s ^ 2 = algebraMap R A z * s + 1) (tr : A →ₗ[R] R) (h1 : tr 1 = 1) {w wi : R}
    (hwi : w * wi = 1) (hw : tr s = w) :
    tr (s ^ 3) * wi - z * (tr 1 * wi) = 1 + z ^ 2 := by
  have := connected_part_markov_pow hs tr h1 hwi hw 2
  rwa [conwayT2_two, conwayT2_three] at this

variable {K : Type*} [CommRing K] {q qi z : K}

/-- The convention-D parameter `z = q³/(q² + 1)`, cleared: `z (q² + 1) = q³`. With `q·qi = 1`,
`(z − h) q⁴ = z`, i.e. the Markov-II framing factor is `λ_D = (z − h)/z = q⁻⁴`. -/
theorem zD_framing (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (z - (q - qi)) * q ^ 4 = z := by
  linear_combination (q ^ 2 - 1) * hz + q ^ 3 * hq

/-- **Convention D is the Jones point.** The framed D invariant of the closure of `σ³`,
`λ_D · (h/z + ∇₃(h))`, is the Jones polynomial of the trefoil at `t = q²`,
`q⁻² + q⁻⁶ − q⁻⁸` (stated multiplied through by `z`). -/
theorem zD_trefoil_jones (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    qi ^ 4 * ((q - qi) + conwayT2 (q - qi) 3 * z) = z * (qi ^ 2 + qi ^ 6 - qi ^ 8) := by
  rw [conwayT2_three]
  linear_combination (qi ^ 6 * (qi - 1) * (qi + 1)) * hz
    + (-qi ^ 2 * (-q ^ 2 * qi ^ 5 + q ^ 2 * qi ^ 3 + q * qi ^ 5 * z - q * qi ^ 4
      - q * qi ^ 3 * z + q * qi ^ 2 - q * qi * z + qi ^ 4 * z - qi ^ 3 + qi ^ 2 * z - z)) * hq

/-- The split-channel term under D: `h = z (1 − q⁻⁴)`, i.e. `h/z_D = 1 − q⁻⁴` (the `1 − a²` of
HOMFLY at `a = q⁻²`). -/
theorem zD_split_term (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q - qi = z * (1 - qi ^ 4) := by
  linear_combination (qi ^ 2 * (qi - 1) * (qi + 1)) * hz
    + (q ^ 2 * qi ^ 3 - q ^ 2 * qi - q * qi ^ 3 * z + q * qi ^ 2 + q * qi * z - q - qi ^ 2 * z
      + qi + z) * hq

end ConventionD

/-! ## The conditional row: deuteron binding on the counit skein

Owner, 2026-12-04 (23:50Z): *"Lean proven wire up"*. The scorecard row `deuteron_counit_skein`
is wired on the hypothesis below (`conj:deuteron-counit-skein-binding`). It is a class with no
instance: the step from the first-order rotational tier to the connected skein channel is the
conjecture; everything after it is proved above. -/

section Conditional

variable {K : Type*} [CommRing K]

/-- Balanced quantum integer `[n]_q = qⁿ⁻¹ + qⁿ⁻³ + ⋯ + q¹⁻ⁿ` by its Chebyshev recursion
`[n+2] = (q + q⁻¹)[n+1] − [n]` (`qi = q⁻¹`). -/
def qBal (q qi : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + qi) * qBal q qi (n + 1) - qBal q qi n

theorem qBal_three {q qi : K} (hq : q * qi = 1) : qBal q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
  simp only [qBal]; linear_combination 2 * hq

/-- **Conjecture (no instance).** The deuteron binding is the bar-even rotational tier times the
connected part of the convention-D trace of the channel word `σ³` (the split unlink channel,
two unbound nucleons, removed; `connected_part_cube`), which is `∇_{3₁}(h)`:
`3·B_d = m_e·[3]_q[4]_q·∇_{3₁}(q − q⁻¹)`. `mE` is the CAL-1 electron mass, a symbol here. -/
class DeuteronCounitSkeinBinding (q qi mE binding : K) : Prop where
  binding_eq : 3 * binding = mE * qBal q qi 3 * qBal q qi 4 * conwayT2 (q - qi) 3

/-- Under the conjecture the binding is a Laurent polynomial times `m_e`, with no tail:
`3·B_d = m_e[3][4](q² − 1 + q⁻²)`. -/
theorem deuteron_binding_closed_form {q qi mE binding : K} (hq : q * qi = 1)
    [h : DeuteronCounitSkeinBinding q qi mE binding] :
    3 * binding = mE * qBal q qi 3 * qBal q qi 4 * (q ^ 2 - 1 + qi ^ 2) := by
  rw [h.binding_eq, conway_trefoil_at_h hq]

/-- Under the conjecture the binding is the first-order bar-even value `E⁺` times `1 + h²`. -/
theorem deuteron_binding_eq_Eplus_mul {q qi mE binding : K}
    [h : DeuteronCounitSkeinBinding q qi mE binding] :
    3 * binding = mE * qBal q qi 3 * qBal q qi 4 * (1 + (q - qi) ^ 2) := by
  rw [h.binding_eq, conwayT2_three]

end Conditional

end QOU.MassTheory.DeuteronConwaySkeinJet
