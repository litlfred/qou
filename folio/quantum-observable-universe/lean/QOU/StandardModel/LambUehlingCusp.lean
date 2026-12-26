/-
  The vacuum-polarisation term `5π/48` of the Lamb shift at order `α(Zα)⁵`, ring-first.

  Standard route (Uehling 1935; Baranger–Dyson–Salpeter 1952; Eides–Grotch–Shelyuto 2001 §3.3;
  CODATA 2022 eq. (39), `V₅₀ = 5π/48`). The Uehling potential in spectral form is
  `V_U(r) = −(Zα/r)(2α/3π) ∫₁^∞ du e^{−2mur} w(u)/u²`, `w(u) = (1 + 1/(2u²))√(u² − 1)`.
  In an S state the density is `|ψ(0)|²(1 − 2Zαm r + O(r²))` (the Kato cusp). The constant
  term gives the contact piece `−1/5` of `LambUehling`; the linear term gives this one.

  What is proved here, with no division and no analysis:

  * `inv_derivation`: under `u s = 1`, `D u = −u² D s`, the Jacobian of `u = 1/s`;
  * `integrand_substitution`: under `u s = 1` and `v s = t` (with `v = √(u² − 1)`,
    `t = √(1 − s²)`), `(2u² + 1) v s⁵ = (2 + s²) s² t`: so `w(u)/u⁵ du` becomes
    `(1 + s²/2) s² √(1 − s²) ds`;
  * `sin_sq_cos_sq_certificate`, `sin_four_cos_sq_certificate`: with a derivation `D`,
    `D θ = 1`, `D s = c`, `D c = −s` and `s² + c² = 1`, the brackets
    `4θ − 4(sc³ − s³c)` and `24θ + 64s⁵c − 32sc + 8(sc³ − s³c)` have derivatives `32 s²c²` and
    `384 s⁴c²`; at `θ = π/2` (`s = 1`, `c = 0`) they are `2π` and `12π`, at `θ = 0` they are `0`
    (`bracket_endpoints`). With `s = sin θ` these give `∫₀¹ s²√(1 − s²) = π/16` and
    `∫₀¹ s⁴√(1 − s²) = π/32`;
  * `cusp_chain`: from `16 A = π`, `32 B = π`, `2 J = 2A + B` (so `J = 5π/64`) and the cusp shift
    `3 ΔE = 4 J` (units `α(Zα)⁵ m/(π n³)`: the `2/3π` of the spectral form, the `2` of the cusp,
    the `π/(m³u³)` of the radial moment and the `1/π` of the S-state density), `48 ΔE = 5π`.

  Each step is certified separately; the fundamental theorem of calculus between a certificate and
  its integral, the radial moment `∫₀^∞ r² e^{−ar} dr = 2/a³` and the substitution `s = sin θ`
  are the informal steps between them, as in `LambUehling`.

  Premises not derived here (named, not measured): the spectral form (U-a), the spin-½ pair
  weight (U-b), the S-state density at the origin (U-c), and the Kato cusp (U-d).
  Preregistration and exact probe: `computations/probes/lamb_uehling_a50/`.

  Ring-first: any commutative ring; `π` is any element `p` of it.
-/
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.LambUehlingCusp

variable {A : Type*} [CommRing A]

/-- A derivation over `ℤ` kills every numeral. -/
theorem derivation_ofNat (D : Derivation ℤ A A) (n : ℕ) [n.AtLeastTwo] :
    D (OfNat.ofNat n : A) = 0 := by
  have h : (OfNat.ofNat n : A) = algebraMap ℤ A (n : ℤ) := by
    rw [eq_intCast, Int.cast_natCast]; exact (Nat.cast_ofNat).symm
  rw [h, Derivation.map_algebraMap]

/-- **The Jacobian of `u = 1/s`.** If `u s = 1` then `D u = −u² D s`. -/
theorem inv_derivation (D : Derivation ℤ A A) (u s : A) (h : u * s = 1) :
    D u = -(u ^ 2 * D s) := by
  have hD : D (u * s) = 0 := by rw [h, Derivation.map_one_eq_zero]
  rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul] at hD
  linear_combination u * hD - D u * h

/-- **The integrand after `u = 1/s`.** With `u s = 1` and `v s = t`,
`(2u² + 1) v s⁵ = (2 + s²) s² t`: the spinor weight over `u⁵`, times the Jacobian `1/s²`,
is `(1 + s²/2) s² t`. -/
theorem integrand_substitution (u s v t : A) (hu : u * s = 1) (hv : v * s = t) :
    (2 * u ^ 2 + 1) * v * s ^ 5 = (2 + s ^ 2) * s ^ 2 * t := by
  linear_combination 2 * s ^ 3 * v * (u * s + 1) * hu + (2 + s ^ 2) * s ^ 2 * hv

/-- **`∫ s² c²`.** `D(4θ − 4(sc³ − s³c)) = 32 s²c²` on the circle `s² + c² = 1`. -/
theorem sin_sq_cos_sq_certificate (D : Derivation ℤ A A) (θ s c : A)
    (hθ : D θ = 1) (hs : D s = c) (hc : D c = -s) (hcirc : s ^ 2 + c ^ 2 = 1) :
    D (4 * θ - 4 * (s * c ^ 3 - s ^ 3 * c)) = 32 * (s ^ 2 * c ^ 2) := by
  have h4 : D (4 : A) = 0 := derivation_ofNat D 4
  simp only [map_sub, Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul,
    h4, hθ, hs, hc]
  linear_combination (-4 * (s ^ 2 + c ^ 2 + 1)) * hcirc

/-- **`∫ s⁴ c²`.** `D(24θ + 64s⁵c − 32sc + 8(sc³ − s³c)) = 384 s⁴c²` on the circle. -/
theorem sin_four_cos_sq_certificate (D : Derivation ℤ A A) (θ s c : A)
    (hθ : D θ = 1) (hs : D s = c) (hc : D c = -s) (hcirc : s ^ 2 + c ^ 2 = 1) :
    D (24 * θ + 64 * (s ^ 5 * c) - 32 * (s * c) + 8 * (s * c ^ 3 - s ^ 3 * c))
      = 384 * (s ^ 4 * c ^ 2) := by
  have h8 : D (8 : A) = 0 := derivation_ofNat D 8
  have h24 : D (24 : A) = 0 := derivation_ofNat D 24
  have h32 : D (32 : A) = 0 := derivation_ofNat D 32
  have h64 : D (64 : A) = 0 := derivation_ofNat D 64
  simp only [map_add, map_sub, Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul,
    nsmul_eq_mul, h8, h24, h32, h64, hθ, hs, hc]
  linear_combination (-8 * (-c ^ 2 + 8 * s ^ 4 + 7 * s ^ 2 + 3)) * hcirc

/-- **The endpoints.** At `θ = 0` (`s = 0`, `c = 1`) both brackets vanish; at `θ = p/2`
(`s = 1`, `c = 0`, `2θ = p`) they are `2p` and `12p`. -/
theorem bracket_endpoints (θ p : A) (hθ : 2 * θ = p) :
    (4 * θ - 4 * ((1 : A) * 0 ^ 3 - 1 ^ 3 * 0) = 2 * p) ∧
    (24 * θ + 64 * ((1 : A) ^ 5 * 0) - 32 * (1 * 0) + 8 * (1 * 0 ^ 3 - 1 ^ 3 * 0) = 12 * p) ∧
    (4 * (0 : A) - 4 * ((0 : A) * 1 ^ 3 - 0 ^ 3 * 1) = 0) ∧
    (24 * (0 : A) + 64 * ((0 : A) ^ 5 * 1) - 32 * (0 * 1) + 8 * (0 * 1 ^ 3 - 0 ^ 3 * 1) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination 2 * hθ
  · linear_combination 12 * hθ
  · ring
  · ring

/-- **The chain to `5π/48`.** `16 A = p`, `32 B = p`, `2 J = 2A + B` give `64 J = 5p`; with the
cusp shift `3 ΔE = 4 J` this is `48 ΔE = 5p`. -/
theorem cusp_chain (I₂ I₄ J ΔE p : A) (hA : 16 * I₂ = p) (hB : 32 * I₄ = p)
    (hJ : 2 * J = 2 * I₂ + I₄) (hΔ : 3 * ΔE = 4 * J) :
    64 * J = 5 * p ∧ 48 * ΔE = 5 * p := by
  have h64 : 64 * J = 5 * p := by linear_combination 32 * hJ + 4 * hA + hB
  exact ⟨h64, by linear_combination 16 * hΔ + h64⟩

end QOU.StandardModel.LambUehlingCusp
