import QCalculus.ThomaeJacksonCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Thomae–Jackson Proper-Time Scaling, Mirror Coulomb Pairs, and Gamow–Geiger–Nuttall Tunneling

This module connects discrete Thomae–Jackson `q`-calculus on the proper-time lattice
`τ_j = τ₀ * (q²)^j` to nuclear Coulomb pair counting and heavy-nucleus `α`-decay Gamow
tunneling (§7c generic + `_real` archimedean specialization pattern):

1. **Telescoping Thomae–Jackson `q`-Calculus & `q⁻²` Proper-Time Prefactor:**
   Instantiates forward/backward Fundamental Theorems of `q`-Calculus on `t_k = t₀ * r^k` and
   proves `jackson_bwd_eq_q_inv_sq_mul_fwd`: on `τ_j = τ₀ * (q²)^j`, backward step weights
   satisfy `(1 - (q²)⁻¹) * τ_j = q⁻¹ ^ 2 * ((q² - 1) * τ_j)`, so every backward Jackson sum
   carries the exact horizontal `q⁻²` Hodge diffusion prefactor of `d_q = q⁻¹ d + ...`.
2. **Mirror Pair-Count Identity (`mirror_pair_count_diff`):**
   `(Z + 1) * Z / 2 - Z * (Z - 1) / 2 = Z`, giving `1` unordered proton–proton pair for
   `Z = 1` (`³H`–`³He`).
3. **`α`-Decay Conservation, Coulomb Pair Drop, and Geiger–Nuttall Law:**
   - `alpha_decay_Q_value_identity`: `Q_α = B_daughter + B_α - B_parent` (`B_parent + Q_α = B_daughter + B_α`),
     `(Z - 2) + 2 = Z`, `(A - 4) + 4 = A`, and exact proton-pair release
     `Z * (Z - 1) / 2 - (Z - 2) * (Z - 3) / 2 - 1 = 2 * (Z - 2) = Z_α * Z_daughter`.
   - `geigerNuttallSubbarrier` & `geigerNuttallSubbarrier_real` (`geiger_nuttall_linear_in_inv_sqrt_Q`):
     `2 * G_leading(Z_d, Q) = C_GN * Z_d / √Q - D_GN * √(Z_d * R_touch)` together with strict
     monotonicity `0 < Q₁ < Q₂ → C / √Q₂ < C / √Q₁` (`geiger_nuttall_monotone_in_Q_real`).

Historical credits:
- Johannes Thomae (1869), *Beiträge zur Theorie der durch die Heinesche Reihe darstellbaren Functionen*
- Frank Hilton Jackson (1910), *On q-definite integrals*
- Hans Geiger & John Mitchell Nuttall (1911), *The ranges of the α particles from various radioactive substances and a relation between range and period of transformation*
- George Gamow (1928), *Zur Quantentheorie des Atomkernes*
- Ronald W. Gurney & Edward U. Condon (1928), *Wave mechanics and radioactive disintegration*

-- Ref: [gamow1928]
-/

namespace QOU.Nuclear.ThomaeJacksonCoulombAndAlphaTunneling

open BigOperators
open QOU.MathlibInfra.ThomaeJacksonCalculus

/-! ## 1. Mirror Coulomb Pair Difference and `α`-Decay Pair Release (ring form)

Over any commutative ring in which `2` is a unit, with `Ring.inverse 2` in place of `/ 2`. The
field statements `mirror_pair_count_diff` and `alpha_decay_Q_value_identity` (§3) are their
corollaries. -/

section NuclearPairAlgebra

variable {R : Type*} [CommRing R]

/-- **Mirror Nucleus Proton-Pair Difference (ring form):**
`(Z + 1) Z · 2⁻¹ - Z (Z - 1) · 2⁻¹ = Z` when `2` is a unit. -/
theorem mirror_pair_count_diffR (h2 : IsUnit (2 : R)) (Z : R) :
    (Z + 1) * Z * Ring.inverse 2 - Z * (Z - 1) * Ring.inverse 2 = Z ∧
      ((1 : R) + 1) * 1 * Ring.inverse 2 - (1 : R) * (1 - 1) * Ring.inverse 2 = 1 := by
  have e := Ring.mul_inverse_cancel _ h2
  exact ⟨by linear_combination Z * e, by linear_combination e⟩

/-- **`α`-Decay `Q`-Value, Conservation, and `2 (Z - 2)` Coulomb Pair Drop (ring form):**
the statements of `alpha_decay_Q_value_identity` with `/ 2` read as `· 2⁻¹`, when `2` is a unit. -/
theorem alpha_decay_Q_value_identityR (h2 : IsUnit (2 : R)) (B_parent B_daughter B_alpha Z A : R) :
    let Q_alpha := B_daughter + B_alpha - B_parent
    B_parent + Q_alpha = B_daughter + B_alpha ∧
      (Z - 2) + 2 = Z ∧
      (A - 4) + 4 = A ∧
      Z * (Z - 1) * Ring.inverse 2 - (Z - 2) * (Z - 3) * Ring.inverse 2 - 1 = 2 * (Z - 2) := by
  have e := Ring.mul_inverse_cancel _ h2
  refine ⟨by ring, by ring, by ring, by linear_combination (2 * Z - 3) * e⟩

end NuclearPairAlgebra

/-! ## 2. Sub-Barrier Gamow Exponent and Affine Geiger–Nuttall Law (`§7c` Generic + `_real`) -/

section GeigerNuttall

/-- Generic field form of the sub-barrier Gamow–Gurney–Condon WKB exponent `G_leading` in terms
of square-root witnesses `sqrtQ` and `sqrtZR`. -/
def geigerNuttallSubbarrier {K : Type*} [Field K] (C_GN D_GN Z_d sqrtQ sqrtZR : K) : K :=
  (C_GN * Z_d / sqrtQ - D_GN * sqrtZR) / 2

/-- Ring form of `geigerNuttallSubbarrier`, with `Ring.inverse` in place of division. At a field
it is `geigerNuttallSubbarrier` (`geigerNuttallSubbarrier_eq_R`). The field form's fourth argument
is the square root of the α-decay Q-value (an energy, not the aether parameter `q`); the ring form
takes it as a plain element `w`, used only through `Ring.inverse w`, and adjoins no root. -/
noncomputable def geigerNuttallSubbarrierR {R : Type*} [CommRing R]
    (C_GN D_GN Z_d w sqrtZR : R) : R :=
  (C_GN * Z_d * Ring.inverse w - D_GN * sqrtZR) * Ring.inverse 2

/-- Affine Geiger–Nuttall relation over any commutative ring in which `2` is a unit:
`2 * geigerNuttallSubbarrierR = C_GN * Z_d * w⁻¹ - D_GN * sqrtZR` (`Ring.inverse`). -/
theorem geiger_nuttall_linear_genericR {R : Type*} [CommRing R] (h2 : IsUnit (2 : R))
    (C_GN D_GN Z_d w sqrtZR : R) :
    2 * geigerNuttallSubbarrierR C_GN D_GN Z_d w sqrtZR =
      C_GN * Z_d * Ring.inverse w - D_GN * sqrtZR := by
  unfold geigerNuttallSubbarrierR
  linear_combination (C_GN * Z_d * Ring.inverse w - D_GN * sqrtZR) * Ring.mul_inverse_cancel _ h2

/-- **Monotonicity in `Q`, square-root-free (ordered-ring form).**  Over a strict ordered
commutative ring, for positive unit symbols `s₁, s₂` with `s₁² = Q₁ < Q₂ = s₂²` and `0 < C`,
`C · s₂⁻¹ < C · s₁⁻¹` (`Ring.inverse`). The ordered-field statement
`geiger_nuttall_monotone_of_sq` (§3) is its corollary. -/
theorem geiger_nuttall_monotone_of_sqR {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {C Q1 Q2 s1 s2 : R}
    (hC : 0 < C) (hs1 : 0 < s1) (hs2 : 0 < s2) (hu1 : IsUnit s1) (hu2 : IsUnit s2)
    (h1 : s1 ^ 2 = Q1) (h2 : s2 ^ 2 = Q2) (hQ12 : Q1 < Q2) :
    C * Ring.inverse s2 < C * Ring.inverse s1 := by
  have hslt : s1 < s2 := by nlinarith
  have hinv_pos : ∀ x : R, IsUnit x → 0 < x → 0 < Ring.inverse x := by
    intro x hx hpos
    refine lt_of_not_ge fun hneg => ?_
    have hle : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hpos.le hneg
    rw [Ring.mul_inverse_cancel x hx] at hle
    exact absurd hle (not_le.mpr one_pos)
  have e1 := Ring.mul_inverse_cancel _ hu1
  have e2 := Ring.mul_inverse_cancel _ hu2
  have p1 := hinv_pos _ hu1 hs1
  have p2 := hinv_pos _ hu2 hs2
  have hd : Ring.inverse s1 - Ring.inverse s2 = (s2 - s1) * Ring.inverse s1 * Ring.inverse s2 := by
    linear_combination (-Ring.inverse s1) * e2 + Ring.inverse s2 * e1
  have hlt : Ring.inverse s2 < Ring.inverse s1 := by
    have := mul_pos (mul_pos (sub_pos.mpr hslt) p1) p2
    linarith
  exact mul_lt_mul_of_pos_left hlt hC

end GeigerNuttall

/-! ## 3. Thomae–Jackson Fundamental Theorems, `q⁻²` Proper-Time Scaling, and Field Forms

The field statements of §1–§2 close this section: each is the corollary of the ring statement
with suffix `R`, since `Ring.inverse x = x⁻¹` in a field. -/

section ProperTimeJackson

section Ring

variable {K : Type*} [CommRing K]

/-- Telescoping Fundamental Theorems of `q`-Calculus on `geomGrid t0 r k = t0 * r^k` for both
forward step `(r - 1) * t_k` and backward step `(1 - r⁻¹) * t_k`, over any commutative ring in
which `t0`, `r` and `r - 1` are units. -/
theorem thomae_jackson_ftc_fwd_and_bwd {t0 : K} {r : Kˣ} (ht0 : IsUnit t0)
    (hr1 : IsUnit ((r : K) - 1)) (N : ℕ) (F : K → K) :
    qIntegralFwd t0 (r : K) N (qDerivFwd (r : K) F) = F (t0 * (r : K) ^ N) - F t0 ∧
      qIntegralBwd (r * t0) r N (qDerivBwd r F) = F (t0 * (r : K) ^ N) - F t0 :=
  ⟨qIntegral_fwd_qDeriv_fwd ht0 hr1 N F, qIntegral_bwd_qDeriv_bwd ht0 hr1 N F⟩

/-- **Backward-to-Forward `q⁻²` Proper-Time Lattice Scaling:**
On the proper-time lattice `τ_j = τ₀ * (q²)^j` (`q` a unit), each backward Jackson step weight
equals `q⁻²` times the forward step weight, and every finite backward Thomae–Jackson sum
satisfies `I_bwd = q⁻² * I_fwd`. -/
theorem jackson_bwd_eq_q_inv_sq_mul_fwd (τ0 : K) (q : Kˣ) (j N : ℕ) (f : K → K) :
    (1 - (↑q⁻¹ : K) ^ 2) * (τ0 * ((q : K) ^ 2) ^ j) =
        (↑q⁻¹ : K) ^ 2 * (((q : K) ^ 2 - 1) * (τ0 * ((q : K) ^ 2) ^ j)) ∧
      qIntegralBwd τ0 (q ^ 2) N f = (↑q⁻¹ : K) ^ 2 * qIntegralFwd τ0 ((q : K) ^ 2) N f := by
  refine ⟨?_, qIntegral_bwd_qSq_eq_q_inv_sq_mul_fwd τ0 q N f⟩
  linear_combination (-τ0 * (q * ↑q⁻¹ + 1) * ((q : K) ^ 2) ^ j) * q.mul_inv

end Ring

variable {K : Type*} [Field K]

theorem geigerNuttallSubbarrier_eq_R (C_GN D_GN Z_d w sqrtZR : K) :
    geigerNuttallSubbarrier C_GN D_GN Z_d w sqrtZR =
      geigerNuttallSubbarrierR C_GN D_GN Z_d w sqrtZR := by
  simp only [geigerNuttallSubbarrier, geigerNuttallSubbarrierR, Ring.inverse_eq_inv, div_eq_mul_inv]

/-- **Mirror Nucleus Proton-Pair Difference:**
`(Z + 1) * Z / 2 - Z * (Z - 1) / 2 = Z` (giving `1` unordered proton–proton pair at `Z = 1`
for the `³H`–`³He` mirror pair). -/
theorem mirror_pair_count_diff [CharZero K] (Z : K) :
    (Z + 1) * Z / 2 - Z * (Z - 1) / 2 = Z ∧
      ((1 : K) + 1) * 1 / 2 - (1 : K) * (1 - 1) / 2 = 1 := by
  simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using
    mirror_pair_count_diffR (show (2 : K) ≠ 0 by norm_num).isUnit Z

/-- **`α`-Decay `Q`-Value, Nucleon/Charge Conservation, and `2 (Z - 2)` Coulomb Pair Drop:**
In parent `(Z, A) →` daughter `(Z - 2, A - 4) + α (2, 4)`:
1. `Q_α = B_daughter + B_α - B_parent` satisfies `B_parent + Q_α = B_daughter + B_α`,
2. `(Z - 2) + 2 = Z` and `(A - 4) + 4 = A`,
3. Subtracting the internal daughter pairs `(Z - 2)(Z - 3)/2` and internal `⁴He` pair `1` from
   the parent proton pairs `Z(Z - 1)/2` leaves **exact** inter-fragment Coulomb pair count
   `2 * (Z - 2) = Z_α * Z_daughter`. -/
theorem alpha_decay_Q_value_identity [CharZero K] (B_parent B_daughter B_alpha Z A : K) :
    let Q_alpha := B_daughter + B_alpha - B_parent
    B_parent + Q_alpha = B_daughter + B_alpha ∧
      (Z - 2) + 2 = Z ∧
      (A - 4) + 4 = A ∧
      Z * (Z - 1) / 2 - (Z - 2) * (Z - 3) / 2 - 1 = 2 * (Z - 2) := by
  simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using
    alpha_decay_Q_value_identityR (show (2 : K) ≠ 0 by norm_num).isUnit B_parent B_daughter B_alpha Z A

/-- Generic affine Geiger–Nuttall relation over any `[Field K]` (`CharZero K`):
`2 * geigerNuttallSubbarrier = C_GN * Z_d / sqrtQ - D_GN * sqrtZR`. -/
theorem geiger_nuttall_linear_generic [CharZero K]
    (C_GN D_GN Z_d sqrtQ sqrtZR : K) :
    2 * geigerNuttallSubbarrier C_GN D_GN Z_d sqrtQ sqrtZR =
      C_GN * Z_d / sqrtQ - D_GN * sqrtZR := by
  simpa only [geigerNuttallSubbarrier_eq_R, div_eq_mul_inv, Ring.inverse_eq_inv] using
    geiger_nuttall_linear_genericR (show (2 : K) ≠ 0 by norm_num).isUnit C_GN D_GN Z_d _ sqrtZR

/-- **Monotonicity in `Q`, square-root-free.**  For positive symbols
`s₁, s₂` with `s₁² = Q₁ < Q₂ = s₂²` and `0 < C`, `C / s₂ < C / s₁`: a larger
`Q_α` strictly decreases the Gamow barrier term.  The `Real.sqrt` forms are in
`QOU.Transcendental.Nuclear.ThomaeJacksonCoulombAndAlphaTunnelingReal`
(transcendental-boundary strangler, bean `qou-dk7p`). -/
theorem geiger_nuttall_monotone_of_sq [LinearOrder K]
    [IsStrictOrderedRing K] {C Q1 Q2 s1 s2 : K}
    (hC : 0 < C) (hs1 : 0 < s1) (hs2 : 0 < s2)
    (h1 : s1 ^ 2 = Q1) (h2 : s2 ^ 2 = Q2) (hQ12 : Q1 < Q2) :
    C / s2 < C / s1 := by
  simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using
    geiger_nuttall_monotone_of_sqR hC hs1 hs2 hs1.ne'.isUnit hs2.ne'.isUnit h1 h2 hQ12

end ProperTimeJackson

end QOU.Nuclear.ThomaeJacksonCoulombAndAlphaTunneling
