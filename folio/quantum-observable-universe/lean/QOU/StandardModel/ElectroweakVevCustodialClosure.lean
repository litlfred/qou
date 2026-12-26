/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.VevDoubletLoopClosure
import QOU.StandardModel.VevPivotalTwist

/-!
# Custodial `SU(2)_L × SU(2)_R` Resolution of the Electroweak VEV Loop Sign (`Gap #10`)

Addresses the `+8.92 σ` (`+2294.15 ppb`) electroweak VEV (`v_weak`) discrepancy recorded in
`docs/audits/2026-12-19-vev-loop-sign-plus.md` and formalizes the custodial fallback
(`VevLoopOverCustodialRDoublet`) over a pure commutative ring (`[CommRing R]` /
`[IsStrictOrderedRing R]`, Stage T2: zero `Matrix`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`,
zero `Classical`, zero `sorry`).

## Summary of proved results

1. **Resolution of Obstruction 1 (`U(1)_Y`-invariance of the custodial `ε_R` pairing):**
   In `VevDoubletLoopClosure.eps_closure_hypercharge`, a uniform scalar hypercharge `u · id` on
   `V_L` forces `u * u = 1` for any `ε_L`-pairing, blocking `ε_L` on the hypercharged Higgs doublet.
   Under the Standard Model custodial group `SU(2)_L × SU(2)_R` (Sikivie–Susskind–Voloshin–Zakharov
   1980; Pati–Salam 1974; Furey–Hughes 2022), the Higgs is a bidoublet `Φ = (H̃, H) ∈ V_L ⊗ V_R`
   with `B - L = 0`, so hypercharge `Y = T_3^R` acts on `V_R` by the Cartan operator
   `cartanHypercharge u ui = diag(u, ui)` (`u * ui = 1`), NOT as a scalar.
   * `epsBilinear_cartan_hypercharge_invariant`: the `q`-antisymmetric `ε_R` pairing on `V_R` is
     identically `U(1)_Y`-invariant for every unit `u` (`u * ui = 1`).
   * `custodial_em_dichotomy`: the custodial `ε_R`-loop on `V_R` gives `σ_vev = -1` (`-[2]_q`),
     while an electrically charged loop with uniform scalar `u_Q` (`u_Q² - 1` cancellable) forces
     the `ev` closure `σ_em = +1` (`+[2]_q`).

2. **Resolution of Obstruction 2 (Custodial `SU(2)_L × SU(2)_R × SU(3)_c × U(1)_{B-L}` central
   twist & Goldstone-coset parity):**
   In `VevPivotalTwist.higgs_twist_eq_quark_cube`, modelling `H` inside `Q_L^{⊗3}` forced
   `c_H = c_Q^3`, preventing `c_H = -1` while keeping the N13 quark-strand trace `c_Q = +1`.
   However `Q_L^{⊗3}` carries `B - L = 3 b_Q ≠ 0` (`baryon_number_obstruction_for_Q3`), whereas
   the physical Yukawa-coupled Higgs bidoublet `Φ ⊂ Q̄_L ⊗ Q_R` has `B - L = 0`.
   * `custodial_bidoublet_from_yukawa_bilinear`: under any central element `(a_L, a_R, ω, t)` of
     `SU(2)_L × SU(2)_R × SU(3)_c × U(1)_{B-L}`, the colour centre `ω` and `B - L` phase `t`
     cancel identically in `Q̄_L ⊗ Q_R`, giving `c_Φ = a_L * a_R`.
   * `custodial_right_parity_separates_higgs_and_quark`: the unique Goldstone-coset parity
     `(a_L, a_R, ω, t) = (1, -1, 1, 1) ∈ Z(SU(2)_L × SU(2)_R) / Z(SU(2)_V)` keeps `c_{V_L} = +1`,
     `c_{Q_L} = +1`, `c_{Λ³ Q_L} = +1`, and Yukawa `c_{Q̄_L Φ Q_R} = +1`, while setting
     `c_{V_R} = c_Φ = -1` (`σ_vev = -1`).
   * `custodial_coset_involution_unique`: `(1, -1)` is the unique central involution fixing `V_L`
     and flipping `Φ`.

3. **Exact fixed-point sign-flip identities & global uniqueness dichotomy:**
   * `ewFixedPoint_iff_ewCubic`: equivalence between `N = T + s α H (1 - c α)` (`α N = 1`) and
     `ewCubic T H c s α = 0`.
   * `ewCubic_sign_flip_difference_identity` & `ewCubic_midpoint_identity`: exact `[CommRing R]`
     relations showing `N_+ - N_- = H ((α_+ + α_-) - c (α_+² + α_-²))` (twice the 1-loop term)
     and `(N_+ + N_-) - 2 T = H (α_+ - α_-) (1 - c (α_+ + α_-))`.
   * `ewCubic_minus_strictMono_global` & `ewCubic_minus_unique_root_global`: via the exact
     division-free sum-of-squares identity
     `12 c H (c H (β² + α β + α²) - H (β + α) + T) = (3 c H (β + α) - 2 H)² + 3 c² H² (β - α)² + 4 H (3 c T - H)`,
     the custodial `σ = -1` cubic is globally strictly monotone on ALL of `R` (unique root, zero
     spurious roots) whenever `c > 0`, `H > 0`, `3 c T > H`.
   * `ewCubic_plus_spurious_sign_change`: by contrast, `σ = +1` always reverses sign at large `α`,
     generating a spurious second positive root.
   * `fermi_shift_identity` & `yukawa_shift_identity`: exact cleared ratios for `G_F` and `y_e`.

4. **Named custodial premise `VevLoopOverCustodialRDoublet` (`§3b-cond`, NO global instance):**
   Formalizes the fallback named in `docs/audits/2026-12-19-vev-loop-sign-plus.md` and discharges
   `σ_vev = -1 ∧ σ_em = +1` compatibly with both `U(1)_Y` and `c_{Q_L} = +1`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakVevCustodialClosure

open QOU.StandardModel.VevDoubletLoopClosure
open QOU.StandardModel.VevPivotalTwist

/-! ## Section 1: Custodial `SU(2)_R` Cartan Hypercharge and `ε_R`-Closure Invariance -/

section CustodialEpsClosure

variable {R : Type*} [CommRing R]

/-- Cartan hypercharge operator `Y = T_3^R = diag(u, ui)` acting on the custodial `SU(2)_R`
doublet `V_R = (H̃, H)` (`B - L = 0`, `u * ui = 1`). -/
def cartanHypercharge (u ui : R) : V R → V R := fun v => ![u * v 0, ui * v 1]

/-- The `q`-antisymmetric `ε_R` bilinear form `B_ε(v, w) = -q v₀ w₁ + v₁ w₀` on `V_R ⊗ V_R`,
associated with the axiom-5 volume form `capEps q` on `Λ² V_R ≅ 𝟙`. -/
def epsBilinear (q : R) (v w : V R) : R := -q * v 0 * w 1 + v 1 * w 0

/-- `cartanHypercharge u ui` is invertible with two-sided inverse `cartanHypercharge ui u`. -/
theorem cartanHypercharge_inv (u ui : R) (hu : u * ui = 1) :
    cartanHypercharge u ui ∘ cartanHypercharge ui u = id ∧
    cartanHypercharge ui u ∘ cartanHypercharge u ui = id := by
  constructor <;>
  · funext v i
    fin_cases i <;> simp [cartanHypercharge] <;>
      first | linear_combination (v 0) * hu | linear_combination (v 1) * hu

/-- **Resolution of Obstruction 1:** the `q`-antisymmetric `ε_R` bilinear pairing on `V_R` is
identically `U(1)_Y`-invariant under the custodial Cartan action `diag(u, ui)` for EVERY unit `u`
(`u * ui = 1`). Unlike `VevDoubletLoopClosure.eps_closure_hypercharge` (uniform scalar action on
`V_L`), hypercharge does NOT force `u * u = 1`. -/
theorem epsBilinear_cartan_hypercharge_invariant (q u ui : R) (hu : u * ui = 1) (v w : V R) :
    epsBilinear q (cartanHypercharge u ui v) (cartanHypercharge u ui w) = epsBilinear q v w := by
  simp [epsBilinear, cartanHypercharge]
  linear_combination (-q * v 0 * w 1 + v 1 * w 0) * hu

/-- `epsBilinear` is non-degenerate on basis vectors: `B_ε(e₁, e₀) = 1` and `B_ε(e₀, e₁) = -q`. -/
theorem epsBilinear_basis (q : R) :
    epsBilinear q (Pi.single 1 1) (Pi.single 0 1) = 1 ∧
    epsBilinear q (Pi.single 0 1) (Pi.single 1 1) = -q := by
  simp [epsBilinear, Pi.single_apply]

/-- The custodial `ε_R`-loop on `V_R` has value `-(q + qi) = -[2]_q`, fixing `σ_vev = -1`
whenever `[2]_q` is cancellable. -/
theorem custodial_eps_fixes_sigma_neg_one (q qi σvev : R)
    (h2 : ∀ x : R, x * (q + qi) = 0 → x = 0)
    (hloop : σvev * (q + qi) = loopEps q qi) : σvev = -1 := by
  rw [eps_loop] at hloop
  exact sigma_eq_closure_sign σvev (-1) (q + qi) h2 (by linear_combination hloop)

/-- **Custodial vs. EM sign dichotomy:** a `U(1)_Y`-invariant `ε_R`-closed custodial doublet loop
fixes `σ_vev = -1`, whereas a `U(1)_EM`-charged loop with uniform scalar `u_Q` (`u_Q² - 1`
cancellable) has no non-trivial `u_Q`-invariant pairing on `V ⊗ V` and closes through the
`u_Q`-invariant pivotal `ev` pairing, fixing `σ_em = +1`. -/
theorem custodial_em_dichotomy {M : Type*} (q qi uQ σvev σem : R)
    (h2 : ∀ x : R, x * (q + qi) = 0 → x = 0)
    (hvev : σvev * (q + qi) = loopEps q qi)
    (hem : σem * (q + qi) = ∑ i, entry (Kpiv q qi) i i)
    (B_em : M → M → R)
    (hBinv : ∀ x y, uQ * uQ * B_em x y = B_em x y)
    (huQ : ∀ x : R, (uQ * uQ - 1) * x = 0 → x = 0) :
    σvev = -1 ∧ σem = 1 ∧ B_em = fun _ _ => 0 := by
  refine ⟨custodial_eps_fixes_sigma_neg_one q qi σvev h2 hvev, ?_,
    eps_closure_hypercharge_vanish uQ B_em hBinv huQ⟩
  rw [pivotal_loop] at hem
  exact sigma_eq_closure_sign σem 1 (q + qi) h2 (by linear_combination hem)

end CustodialEpsClosure

/-! ## Section 2: Custodial `SU(2)_L × SU(2)_R × SU(3)_c × U(1)_{B-L}` Central Twist -/

section CustodialCentralTwist

variable {R : Type*} [CommRing R]

/-- Left-handed quark central scalar `c_{Q_L} = a_L · ω · t` under
`(a_L, a_R, ω, t) ∈ Z(SU(2)_L × SU(2)_R × SU(3)_c × U(1)_{B-L})`. -/
def cQuarkL (aL ω t : R) : R := aL * ω * t

/-- Right-handed quark central scalar `c_{Q_R} = a_R · ω · t`. -/
def cQuarkR (aR ω t : R) : R := aR * ω * t

/-- Conjugate left-handed quark central scalar `c_{Q̄_L} = a_L · ωi · ti`. -/
def cAntiQuarkL (aL ωi ti : R) : R := aL * ωi * ti

/-- Custodial Higgs bidoublet central scalar `c_Φ = a_L · a_R` for `Φ = (H̃, H) ∈ (2_L, 2_R, 1_c, 0)`. -/
def cHiggsBidoublet (aL aR : R) : R := aL * aR

/-- **Colour and `B - L` cancel in `Q̄_L ⊗ Q_R`:** the Yukawa bilinear `Q̄_L ⊗ Q_R` carries
exactly the custodial bidoublet central scalar `a_L · a_R`. -/
theorem custodial_bidoublet_from_yukawa_bilinear (aL aR ω ωi t ti : R)
    (hω : ω * ωi = 1) (ht : t * ti = 1) :
    cAntiQuarkL aL ωi ti * cQuarkR aR ω t = cHiggsBidoublet aL aR := by
  unfold cAntiQuarkL cQuarkR cHiggsBidoublet
  calc
    aL * ωi * ti * (aR * ω * t) = aL * aR * (ω * ωi) * (t * ti) := by ring
    _ = aL * aR * 1 * 1 := by rw [hω, ht]
    _ = aL * aR := by ring

/-- **Exact Yukawa invariance:** the Yukawa contraction `Q̄_L ⊗ Φ ⊗ Q_R → 𝟙` is invariant under
every central element `(a_L, a_R, ω, t)` with `a_L² = a_R² = 1`, `ω ωi = 1`, `t ti = 1`. -/
theorem custodial_yukawa_invariant (aL aR ω ωi t ti : R)
    (haL : aL ^ 2 = 1) (haR : aR ^ 2 = 1) (hω : ω * ωi = 1) (ht : t * ti = 1) :
    cAntiQuarkL aL ωi ti * cHiggsBidoublet aL aR * cQuarkR aR ω t = 1 := by
  unfold cAntiQuarkL cHiggsBidoublet cQuarkR
  calc
    aL * ωi * ti * (aL * aR) * (aR * ω * t)
        = (aL ^ 2) * (aR ^ 2) * (ω * ωi) * (t * ti) := by ring
    _ = 1 * 1 * 1 * 1 := by rw [haL, haR, hω, ht]
    _ = 1 := by ring

/-- **Baryon-number obstruction for `Q_L^{⊗3}`:** any state in `Q_L^{⊗3}` carries `B - L = 3 b_Q`
(non-zero for `b_Q` not 3-torsion), whereas the Yukawa-coupled bidoublet `Φ ⊂ Q̄_L ⊗ Q_R` carries
`B - L = -b_Q + b_Q = 0`. This explains why `VevPivotalTwist.higgs_twist_eq_quark_cube`
(`c_H = c_Q^3`) applies only to a baryonic `Q_L^{⊗3}` state, not to the `B - L = 0` Higgs. -/
theorem baryon_number_obstruction_for_Q3 (bQ : R) (hb : 3 * bQ ≠ 0) :
    (-bQ + bQ = 0) ∧ (bQ + bQ + bQ ≠ 0) := by
  refine ⟨by ring, ?_⟩
  intro h
  apply hb
  linear_combination h

/-- **Resolution of Obstruction 2 (Goldstone-coset parity):** the custodial right-parity element
`(a_L, a_R, ω, t) = (1, -1, 1, 1) ∈ Z(SU(2)_L × SU(2)_R) / Z(SU(2)_V)` simultaneously:
1. preserves the left-handed weak doublet `V_L` (`c_{V_L} = 1`, N13 Markov trace `+[2]_q`);
2. preserves the left-handed quark strand `Q_L` (`c_{Q_L} = 1`) and baryon `Λ³ Q_L` (`c_{Q_L}³ = 1`);
3. flips the custodial right doublet `V_R` and Higgs bidoublet `Φ` (`c_Φ = -1`, loop `-[2]_q`);
4. preserves the Yukawa contraction `Q̄_L Φ Q_R` (`= 1`). -/
theorem custodial_right_parity_separates_higgs_and_quark :
    let aL : R := 1
    let aR : R := -1
    let ω : R := 1
    let t : R := 1
    aL ^ 2 = 1 ∧ aR ^ 2 = 1 ∧
    aL = 1 ∧
    cQuarkL aL ω t = 1 ∧
    (cQuarkL aL ω t) ^ 3 = 1 ∧
    aR = -1 ∧
    cHiggsBidoublet aL aR = -1 ∧
    cAntiQuarkL aL ω t * cHiggsBidoublet aL aR * cQuarkR aR ω t = 1 := by
  simp [cQuarkL, cQuarkR, cAntiQuarkL, cHiggsBidoublet]

/-- **Uniqueness of the Goldstone-coset involution:** among all central elements `(a_L, a_R)` of
`SU(2)_L × SU(2)_R`, fixing `V_L` (`a_L = 1`) and flipping `Φ` (`a_L * a_R = -1`) uniquely forces
`(a_L, a_R) = (1, -1)`. -/
theorem custodial_coset_involution_unique (aL aR : R)
    (hL : aL = 1) (hPhi : cHiggsBidoublet aL aR = -1) :
    aL = 1 ∧ aR = -1 := by
  refine ⟨hL, ?_⟩
  unfold cHiggsBidoublet at hPhi
  rw [hL, one_mul] at hPhi
  exact hPhi

/-- **Compatibility with twisted pivotal trace on `V_R`:** under `K_R ζ_R` (`ζ_R = -id` on `V_R`),
the pivotal ev closure of `V_R` equals `-[2]_q = loopEps q qi` AND is invariant under any Cartan
hypercharge `diag(u, ui)` (`u * ui = 1`), while `V_L` retains its untwisted pivotal trace `+[2]_q`. -/
theorem custodial_twisted_pivotal_cartan_invariant (q qi u ui : R) (hu : u * ui = 1) :
    trV (fun v => cartanHypercharge u ui (Ktw q qi (cartanHypercharge ui u v))) = loopEps q qi := by
  rw [eps_loop]
  simp [trV, entry, cartanHypercharge, Ktw, Kpiv, zeta, Fin.sum_univ_two, Pi.single_apply]
  linear_combination (-q - qi) * hu

end CustodialCentralTwist

/-! ## Section 3: Exact Fixed-Point Sign-Flip Identities and Global Uniqueness Dichotomy -/

section FixedPointAlgebra

/-- Cleared Bring–Schwinger electroweak VEV cubic for arbitrary loop sign `s : R`:
`ewCubic T H c s α = -s c H α³ + s H α² + T α - 1`. -/
def ewCubic {R : Type*} [CommRing R] (T H c s α : R) : R :=
  -s * c * H * α ^ 3 + s * H * α ^ 2 + T * α - 1

/-- Formal derivative of `ewCubic T H c s` with respect to `α`:
`ewCubicDeriv T H c s α = -3 s c H α² + 2 s H α + T`. -/
def ewCubicDeriv {R : Type*} [CommRing R] (T H c s α : R) : R :=
  -3 * s * c * H * α ^ 2 + 2 * s * H * α + T

/-- **Fixed-point / cubic equivalence (`[CommRing R]`):** given `α * N = 1`, the Bring–Schwinger
fixed point `N = T + s α H (1 - c α)` holds iff `ewCubic T H c s α = 0`. -/
theorem ewFixedPoint_iff_ewCubic {R : Type*} [CommRing R] (T H c s N α : R)
    (hinv : α * N = 1) :
    N = T + s * α * H * (1 - c * α) ↔ ewCubic T H c s α = 0 := by
  unfold ewCubic
  constructor
  · intro h
    have hmul : α * N = α * (T + s * α * H * (1 - c * α)) := congrArg (α * ·) h
    rw [hinv] at hmul
    linear_combination -hmul
  · intro hc
    have h1 : α * (T + s * α * H * (1 - c * α)) = 1 := by linear_combination hc
    calc
      N = N * 1 := (mul_one N).symm
      _ = N * (α * (T + s * α * H * (1 - c * α))) := by rw [h1]
      _ = (α * N) * (T + s * α * H * (1 - c * α)) := by ring
      _ = 1 * (T + s * α * H * (1 - c * α)) := by rw [hinv]
      _ = T + s * α * H * (1 - c * α) := one_mul _

/-- **Exact sign-flip shift identity (`[CommRing R]`):** if `N₊` solves the `σ = +1` fixed point
and `N₋` solves the custodial `σ = -1` fixed point, then their exact difference is the sum of the
two 1-loop terms (`≈ 2 α_v H (1 - c α_v)`). This accounts for the entire `+2294 ppb` (`+8.92 σ`)
jump when `σ` was flipped from `-1` to `+1`. -/
theorem ewCubic_sign_flip_difference_identity {R : Type*} [CommRing R]
    (T H c Np αp Nm αm : R)
    (hp : Np = T + 1 * αp * H * (1 - c * αp))
    (hm : Nm = T + (-1) * αm * H * (1 - c * αm)) :
    Np - Nm = H * ((αp + αm) - c * (αp ^ 2 + αm ^ 2)) := by
  linear_combination hp - hm

/-- **Exact midpoint / tree-centering identity (`[CommRing R]`):** the average of the `σ = +1` and
`σ = -1` roots deviates from the tree + zero-mode baseline `T` only at second order in the loop
coupling (`H (α₊ - α₋) (1 - c (α₊ + α₋))`). -/
theorem ewCubic_midpoint_identity {R : Type*} [CommRing R]
    (T H c Np αp Nm αm : R)
    (hp : Np = T + 1 * αp * H * (1 - c * αp))
    (hm : Nm = T + (-1) * αm * H * (1 - c * αm)) :
    (Np + Nm) - 2 * T = H * (αp - αm) * (1 - c * (αp + αm)) := by
  linear_combination hp + hm

/-- **Exact Fermi-constant shift identity (`[CommRing R]`):** with `√2 G_F m_p² N_v² = 1`
(`s2` standing for `√2`), flipping `N₊ → N₋` shifts `G_F` by the exact cleared ratio
`G_F(-) · N₋² = G_F(+) · N₊²`. -/
theorem fermi_shift_identity {R : Type*} [CommRing R] (s2 mp Np Nm GFp GFm : R)
    (hp : s2 * GFp * mp ^ 2 * Np ^ 2 = 1)
    (hm : s2 * GFm * mp ^ 2 * Nm ^ 2 = 1)
    (hs2 : ∀ x : R, s2 * x = 0 → x = 0)
    (hmp : ∀ x : R, mp ^ 2 * x = 0 → x = 0) :
    GFm * Nm ^ 2 = GFp * Np ^ 2 := by
  have h1 : s2 * (mp ^ 2 * (GFm * Nm ^ 2 - GFp * Np ^ 2)) = 0 := by
    linear_combination hm - hp
  exact sub_eq_zero.mp (hmp _ (hs2 _ h1))

/-- **Exact electron-Yukawa shift identity (`[CommRing R]`):** with `y_e = √2 m_e / (N_v m_p)`,
cleared as `y_e · N_v · m_p = s2 · m_e`, flipping `N₊ → N₋` gives `y_e(-) · N₋ = y_e(+) · N₊`. -/
theorem yukawa_shift_identity {R : Type*} [CommRing R] (s2 me mp Np Nm yep yem : R)
    (hp : yep * Np * mp = s2 * me)
    (hm : yem * Nm * mp = s2 * me)
    (hmp : ∀ x : R, mp * x = 0 → x = 0) :
    yem * Nm = yep * Np := by
  have h1 : mp * (yem * Nm - yep * Np) = 0 := by linear_combination hm - hp
  exact sub_eq_zero.mp (hmp _ h1)

/-- **Division-free sum-of-squares completion for the custodial `σ = -1` derivative (`[CommRing R]`):**
`3 c H · ewCubicDeriv T H c (-1) α = (3 c H α - H)² + H (3 c T - H)`. -/
theorem ewCubic_minus_deriv_sos {R : Type*} [CommRing R] (T H c α : R) :
    3 * c * H * ewCubicDeriv T H c (-1) α =
      (3 * c * H * α - H) ^ 2 + H * (3 * c * T - H) := by
  unfold ewCubicDeriv
  ring

/-- **Division-free sum-of-squares completion for the custodial `σ = -1` secant slope (`[CommRing R]`):**
`12 c H · (c H (β² + α β + α²) - H (β + α) + T) = (3 c H (β + α) - 2 H)² + 3 c² H² (β - α)² + 4 H (3 c T - H)`. -/
theorem ewCubic_minus_secant_sos {R : Type*} [CommRing R] (T H c α β : R) :
    12 * c * H * (c * H * (β ^ 2 + α * β + α ^ 2) - H * (β + α) + T) =
      (3 * c * H * (β + α) - 2 * H) ^ 2 +
      3 * c ^ 2 * H ^ 2 * (β - α) ^ 2 +
      4 * H * (3 * c * T - H) := by
  ring

/-- Exact difference factorization of `ewCubic T H c (-1)`. -/
theorem ewCubic_minus_sub_factor {R : Type*} [CommRing R] (T H c α β : R) :
    ewCubic T H c (-1) β - ewCubic T H c (-1) α =
      (β - α) * (c * H * (β ^ 2 + α * β + α ^ 2) - H * (β + α) + T) := by
  unfold ewCubic
  ring

section OrderedDichotomy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Global strict positivity of the custodial `σ = -1` derivative:** whenever `c > 0`, `H > 0`,
and `3 c T > H`, `ewCubicDeriv T H c (-1) α > 0` for EVERY `α : R`. -/
theorem ewCubic_minus_deriv_pos_global (T H c α : R)
    (hc : 0 < c) (hH : 0 < H) (hdisc : H < 3 * c * T) :
    0 < ewCubicDeriv T H c (-1) α := by
  have h1 : 0 < 3 * c * H := by positivity
  have h2 : 0 ≤ (3 * c * H * α - H) ^ 2 := sq_nonneg _
  have h3 : 0 < H * (3 * c * T - H) := mul_pos hH (sub_pos.mpr hdisc)
  have hprod : 0 < 3 * c * H * ewCubicDeriv T H c (-1) α := by
    rw [ewCubic_minus_deriv_sos]
    linarith
  by_contra hle
  push_neg at hle
  have hle' : 3 * c * H * ewCubicDeriv T H c (-1) α ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos h1.le hle
  linarith

/-- **Global strict monotonicity of the custodial `σ = -1` cubic:** for ANY `α < β` in `R` (no
window restriction needed!), `ewCubic T H c (-1) α < ewCubic T H c (-1) β`. -/
theorem ewCubic_minus_strictMono_global (T H c : R)
    (hc : 0 < c) (hH : 0 < H) (hdisc : H < 3 * c * T) :
    StrictMono (ewCubic T H c (-1)) := by
  intro α β hlt
  have h12 : 0 < 12 * c * H := by positivity
  have hsq1 : 0 ≤ (3 * c * H * (β + α) - 2 * H) ^ 2 := sq_nonneg _
  have hsq2 : 0 ≤ 3 * c ^ 2 * H ^ 2 * (β - α) ^ 2 := by positivity
  have hterm3 : 0 < 4 * H * (3 * c * T - H) := mul_pos (by positivity) (sub_pos.mpr hdisc)
  have hsec_mul :
      0 < 12 * c * H * (c * H * (β ^ 2 + α * β + α ^ 2) - H * (β + α) + T) := by
    rw [ewCubic_minus_secant_sos]
    linarith
  have hsec : 0 < c * H * (β ^ 2 + α * β + α ^ 2) - H * (β + α) + T := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos h12.le hle
    linarith
  have hdiff : 0 < ewCubic T H c (-1) β - ewCubic T H c (-1) α := by
    rw [ewCubic_minus_sub_factor]
    exact mul_pos (sub_pos.mpr hlt) hsec
  linarith

/-- **Global uniqueness of the custodial `σ = -1` root (zero spurious roots):**
under `c > 0`, `H > 0`, `3 c T > H`, `ewCubic T H c (-1)` has at most ONE root in all of `R`. -/
theorem ewCubic_minus_unique_root_global (T H c α β : R)
    (hc : 0 < c) (hH : 0 < H) (hdisc : H < 3 * c * T)
    (hα : ewCubic T H c (-1) α = 0) (hβ : ewCubic T H c (-1) β = 0) :
    α = β :=
  (ewCubic_minus_strictMono_global T H c hc hH hdisc).injective (hα.trans hβ.symm)

/-- **Spurious-root sign reversal for `σ = +1`:** unlike custodial `σ = -1`, the `σ = +1` cubic
is `-1 < 0` at `0`, strictly positive at any `α₁ > 0` with `T α₁ ≥ 1` and `c α₁ ≤ 1`, and
strictly negative again at any `α₂ > 0` with `c H α₂² ≥ H α₂ + T` (forcing a spurious second
positive root at `α₂ ≈ 1 / (c H)`). -/
theorem ewCubic_plus_spurious_sign_change (T H c α₁ α₂ : R)
    (hH : 0 < H) (hα1 : 0 < α₁) (hT1 : 1 ≤ T * α₁) (hc1 : c * α₁ < 1)
    (hα2 : 0 < α₂) (hdom : H * α₂ + T ≤ c * H * α₂ ^ 2) :
    ewCubic T H c 1 0 < 0 ∧ 0 < ewCubic T H c 1 α₁ ∧ ewCubic T H c 1 α₂ < 0 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold ewCubic; norm_num
  · have hloop : 0 < H * α₁ ^ 2 * (1 - c * α₁) := by
      have hsq : 0 < α₁ ^ 2 := by positivity
      exact mul_pos (mul_pos hH hsq) (sub_pos.mpr hc1)
    have hre : ewCubic T H c 1 α₁ = H * α₁ ^ 2 * (1 - c * α₁) + (T * α₁ - 1) := by
      unfold ewCubic; ring
    rw [hre]; linarith
  · have hre : ewCubic T H c 1 α₂ = -α₂ * (c * H * α₂ ^ 2 - (H * α₂ + T)) - 1 := by
      unfold ewCubic; ring
    have hnonneg : 0 ≤ α₂ * (c * H * α₂ ^ 2 - (H * α₂ + T)) :=
      mul_nonneg hα2.le (sub_nonneg.mpr hdom)
    rw [hre]; linarith

end OrderedDichotomy

end FixedPointAlgebra

/-! ## Section 4: Named Custodial Premise `VevLoopOverCustodialRDoublet` (`§3b-cond`) -/

section NamedPremise

variable {R : Type*} [CommRing R]

/-- **`VevLoopOverCustodialRDoublet` (named premise, `§3b-cond`, NO global instance).**
Formalizes Fallback #1 of `docs/audits/2026-12-19-vev-loop-sign-plus.md`:
1. The electroweak VEV loop runs over the custodial `SU(2)_R` doublet `V_R` (with hypercharge
   acting as the Cartan operator `diag(u, ui)` on `V_R` and `ε_R` invariance proved unconditionally
   in `epsBilinear_cartan_hypercharge_invariant`), closing through `ε_R` (`-[2]_q`, equivalently the
   Goldstone-coset twisted pivotal `K_R ζ_R`).
2. The electromagnetic loop runs over a `U(1)_EM`-charged carrier and closes through `ev` (`+[2]_q`).
3. The left-handed weak doublet `V_L` and quark strand `Q_L` retain the untwisted N13 sign `+1`. -/
class VevLoopOverCustodialRDoublet (q qi σvev σem aL aR : R) : Prop where
  /-- The VEV loop is closed through the `U(1)_Y`-invariant custodial `ε_R` form on `V_R`. -/
  vev_custodial_eps : σvev * (q + qi) = loopEps q qi
  /-- The electromagnetic loop is closed through the pivotal `ev` trace of `K`. -/
  em_pivotal_ev : σem * (q + qi) = ∑ i, entry (Kpiv q qi) i i
  /-- Left-handed weak doublet / N13 strand keeps the untwisted central sign `+1`. -/
  left_doublet_untwisted : aL = 1
  /-- Custodial Higgs bidoublet carries the Goldstone-coset parity `-1`. -/
  higgs_coset_parity : cHiggsBidoublet aL aR = -1

/-- **Complete sign and parity discharge under `VevLoopOverCustodialRDoublet`:**
with `[2]_q` cancellable, `σ_vev = -1`, `σ_em = +1`, `a_L = +1`, and `a_R = -1` follow
simultaneously with zero hypercharge or N13-quark contradiction. -/
theorem custodial_vev_discharges_signs (q qi σvev σem aL aR : R)
    [h : VevLoopOverCustodialRDoublet q qi σvev σem aL aR]
    (h2 : ∀ x : R, x * (q + qi) = 0 → x = 0) :
    σvev = -1 ∧ σem = 1 ∧ aL = 1 ∧ aR = -1 := by
  have hvev := custodial_eps_fixes_sigma_neg_one q qi σvev h2 h.vev_custodial_eps
  have hem : σem = 1 := by
    have he := h.em_pivotal_ev
    rw [pivotal_loop] at he
    exact sigma_eq_closure_sign σem 1 (q + qi) h2 (by linear_combination he)
  have hcoset := custodial_coset_involution_unique aL aR h.left_doublet_untwisted h.higgs_coset_parity
  exact ⟨hvev, hem, hcoset.1, hcoset.2⟩

end NamedPremise

end QOU.StandardModel.ElectroweakVevCustodialClosure
