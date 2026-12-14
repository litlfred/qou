import QOU.Nuclear.AlphaPreformationBound
import QOU.Nuclear.AlphaQInheritance
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Self-Consistent Radial-Star `Q_α^⋆` Decomposition & Fröman Prolate Actinide WKB Barrier Thinning

Bean `qou-ac5a` (parent milestone `qou-10v9`).

This pre-fibre Stage-`T2` module establishes — purely over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, and `ℤ` (`0` `ℝ`/`ℂ` imports, `0` `[Field]`
binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `classical`,
`0 sorry`, `0` custom axioms, `outside boundary: 0`) — two unified algebraic results for
heavy `α`-decay:

1. **Exact Self-Consistent `4`-Nucleon Radial-Star `Q_α^⋆` Decomposition & Step-Jump Cancellation:**
   - `unpairedNucleons_alpha_invariant` & `kramersSign_alpha_invariant`: proves that the unpaired
     nucleon count `(Z % 2) + (N % 2) ∈ {0, 1, 2}` and Kramers pairing sign `ε_pair(Z, N) ∈ {-1, 0, 1}`
     are strictly invariant along every `α`-decay step `(Z + 2, N + 2) → (Z, N)`.
   - `kramersPairing_const_alpha_cancel`, `kramersPairing_alpha_envelope_factor`, &
     `kramersPairing_even_beta_stagger`: proves that constant-scale Kramers odd-even pairing
     cancels identically between `(Z + 2, N + 2)` and `(Z, N)`, while mass-scaled pairing
     `ε_pair(Z, N) · δ_A` telescopes smoothly to `ε_pair(Z, N) · (δ_{A+4} - δ_A)` with zero `2 δ`
     staggering jump (in contrast to even-`A` `β⁻`-steps `(2k + 1, 2m + 1) → (2k + 2, 2m)`, which
     jump by `+2 δ`).
   - `radialStarPoly4_two_step_cleared`: clears `g⁴` on the degree-`4` radial-star homogenized
     strong-binding polynomial `P_s(u / g)` (`#13272`), proving that a `2`-proton or `2`-neutron
     step `u ↦ u + 2` telescopes to an explicit smooth cubic polynomial in `u` with zero single-site
     step discontinuities.
   - `pionSphereKinetic_alpha_slope_cleared`: proves neutron-excess invariance `(N + 2) - (Z + 2) = N - Z`
     and clears `A(A + 4)(E_kin(Z, N) - E_kin(Z + 2, N + 2)) = 4 a_kin (N - Z)² ≥ 0` (`> 0` for
     `a_kin > 0` and `N ≠ Z`).
   - `selfConsistentQAlpha_step_artifact_cancellation` & `selfConsistentQAlpha_five_channel_kink`:
     proves that passing from a discrete site-ordered table `B_disc = B^⋆ + η_step` (`η_step(2, 2) = 0`
     on the closed `K₄` `⁴He` star) to the radial-star homogenized law `B^⋆` removes the `4`-nucleon
     site-step jump `η_step(Z, N) - η_step(Z - 2, N - 2)`, decomposes `Q_α^⋆(Z, N)` into its five
     physical channels, and certifies the post-magic equatorial-hoop `Q_α^⋆` peak `+ΔB_hoop > 0` at
     `(Z^⋆ + 2, N^⋆ + 2)` (`²¹²Po`) alongside closed-core suppression `-ΔB_hoop < 0` at `(Z^⋆, N^⋆)`
     (`²⁰⁸Pb`, total magic kink jump `+2 ΔB_hoop > 0`).

2. **Deterministic `Λ_FCC` Cluster Inertia Quadrupole & Fröman / Jensen Prolate Barrier Thinning
   (Resolving `seniority_cannot_close_barrier_excess`):**
   - `clusterInertia_quadrupole_identity`, `centralK4_quadrupole_zero`, &
     `polarValencePair_prolate_pos`: proves over `[CommRing R]` that for centred axial second
     moments `(M_x, M_y, M_z)`, the moments of inertia `I_x = M_y + M_z`, `I_y = M_x + M_z`,
     `I_z = M_x + M_y` satisfy `(I_x + I_y) - 2 I_z = 2 M_z - M_x - M_y = Q₂₀` and
     `I_x + I_y + I_z = 2(M_x + M_y + M_z)` identically (`Q₂₀ = 0` on the isotropic `T_d` central
     `K₄` `⁴He` cluster, and `Q₂₀ > 0`, `2 I_z < I_x + I_y` on any polar-elongated open valence cap).
   - `froman_jet2_solid_angle_excess_pos` & `froman_jet4_solid_angle_sos_pos`: for the `3D`
     `P₂(cos θ)` solid-angle quadrature `(1` polar tip weight at `u₀ + 2 b₂`, `2` equatorial belt
     weights at `u₀ - b₂`, whose mean `(u₀ + 2 b₂) + 2(u₀ - b₂) = 3 u₀` vanishes at first order
     just like `∫₀¹ P₂(x) dx = 0`), proves unconditionally over `[CommRing R] [LinearOrder R]
     [IsStrictOrderedRing R]` that both cleared exponential transmission jets
     `J₂(u) = 2 + 2 u + u²` and `J₄(u) = 24 + 24 u + 12 u² + 4 u³ + u⁴` satisfy strict Jensen
     enhancement for every `u₀ ∈ R` and every `b₂ ≠ 0`, via the global sum-of-squares certificates
     `J₂(u₀ + 2 b₂) + 2 J₂(u₀ - b₂) - 3 J₂(u₀) = 6 b₂² > 0` and
     `3(J₄(u₀ + 2 b₂) + 2 J₄(u₀ - b₂) - 3 J₄(u₀)) = 6 b₂² (2(3 u₀ + b₂ + 3)² + 7 b₂² + 18) > 0`.
   - `froman_prolate_shortens_halflife_and_unblocks_seniority`: proves that whenever angle-averaged
     prolate transmission strictly exceeds spherical transmission (`3 T_sphere_trans < T_pole + 2 T_eq`)
     under reciprocal half-life balance `T_half_sphere · T_sphere_trans = C₀ > 0` and
     `T_half_prolate · (T_pole + 2 T_eq) = 3 C₀`, the prolate half-life is strictly shorter
     (`T_half_prolate < T_half_sphere`), and whenever prolate barrier thinning crosses below the
     experimental target (`T_half_prolate ≤ T_ref < T_half_sphere`), scalar seniority preformation
     `0 < S_α ≤ 1` — which was algebraically impossible on the spherical barrier
     (`T_ref < T_half_sphere · S_α⁻¹`) — becomes admissible (`0 < S_req ≤ 1` with
     `T_half_prolate · S_req⁻¹ = T_ref`).

-- Ref: [gamow1928]
-- Ref: [mayer1949]
-- Ref: [nilsson1955]
-- Ref: [rasmussen-segall1956]
-- Ref: [froman1957]
-/

set_option autoImplicit false

namespace QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb

/-! ## 1. Parity, Kramers Pairing Cancellation, & Radial-Star `Q_α^⋆` Decomposition -/

/-- Number of unpaired proton and neutron species `(Z % 2) + (N % 2) ∈ {0, 1, 2}`. -/
def unpairedNucleons (Z N : ℕ) : ℕ :=
  Z % 2 + N % 2

/-- **Parity Invariance Along Every `α`-Decay Line:**
`(Z + 2, N + 2)` and `(Z, N)` carry the exact same number of unpaired species. -/
theorem unpairedNucleons_alpha_invariant (Z N : ℕ) :
    unpairedNucleons (Z + 2) (N + 2) = unpairedNucleons Z N := by
  unfold unpairedNucleons
  rw [Nat.add_mod_right, Nat.add_mod_right]

section CommRingRadialStarQAlpha

variable {R : Type*} [CommRing R]

/-- Self-consistent `α`-decay `Q`-value `B(Z - 2, N - 2) + B(2, 2) - B(Z, N)` evaluated inside a
single binding functional `B : ℤ → ℤ → R`. -/
def selfConsistentQAlpha (B : ℤ → ℤ → R) (Z N : ℤ) : R :=
  AlphaQInheritance.Q B (B 2 2) Z N

/-- Kramers odd-even pairing sign `+1` on even-even (`u = 0`), `-1` on odd-odd (`u = 2`), and `0`
on odd-`A` (`u = 1`) nuclides (`#13272`). -/
def kramersSign (Z N : ℕ) : R :=
  if unpairedNucleons Z N = 0 then 1
  else if unpairedNucleons Z N = 2 then -1
  else 0

/-- **Kramers Pairing Sign Invariance Along the `α`-Line (`[CommRing R]`):**
`kramersSign (Z + 2) (N + 2) = kramersSign Z N` for all `Z, N : ℕ`. -/
theorem kramersSign_alpha_invariant (Z N : ℕ) :
    kramersSign (R := R) (Z + 2) (N + 2) = kramersSign (R := R) Z N := by
  unfold kramersSign
  rw [unpairedNucleons_alpha_invariant]

/-- **Exact Cancellation of Constant-Scale Kramers Pairing in `Q_α^⋆` (`[CommRing R]`):**
At fixed pairing gap `δ`, the Kramers odd-even pairing difference between `(Z + 2, N + 2)` and
`(Z, N)` vanishes identically. -/
theorem kramersPairing_const_alpha_cancel (Z N : ℕ) (δ : R) :
    kramersSign (R := R) (Z + 2) (N + 2) * δ - kramersSign (R := R) Z N * δ = 0 := by
  rw [kramersSign_alpha_invariant]
  ring

/-- **Smooth Mass-Envelope Factorization vs. Even-`A` `β⁻` Staggering (`[CommRing R]`):**
1. With mass-dependent pairing scales `δ_parent` (`A + 4`) and `δ_daughter` (`A`), the `4`-nucleon
   `α`-line pairing difference factors cleanly as `kramersSign Z N · (δ_parent - δ_daughter)`
   (vanishing identically on odd-`A` emitters and carrying zero `2 δ` odd-even jump);
2. By contrast, an even-`A` `β⁻`-transition `(2k + 1, 2m + 1) → (2k + 2, 2m)` flips odd-odd to
   even-even and jumps by `+2 δ`. -/
theorem kramersPairing_alpha_envelope_vs_beta_stagger (Z N k m : ℕ)
    (δ_parent δ_daughter δ : R) :
    (kramersSign (R := R) (Z + 2) (N + 2) * δ_parent -
        kramersSign (R := R) Z N * δ_daughter =
      kramersSign (R := R) Z N * (δ_parent - δ_daughter)) ∧
      (kramersSign (R := R) (2 * k + 2) (2 * m) * δ -
        kramersSign (R := R) (2 * k + 1) (2 * m + 1) * δ = 2 * δ) := by
  refine ⟨?_, ?_⟩
  · rw [kramersSign_alpha_invariant]
    ring
  · have hu_even : unpairedNucleons (2 * k + 2) (2 * m) = 0 := by
      unfold unpairedNucleons
      omega
    have hu_odd : unpairedNucleons (2 * k + 1) (2 * m + 1) = 2 := by
      unfold unpairedNucleons
      omega
    unfold kramersSign
    rw [hu_even, hu_odd]
    norm_num
    ring

/-- Cleared-denominator degree-`4` radial-star strong-binding polynomial
`g⁴ P_s(u / g) = g⁴ c₀ + g³ c₁ u + g² c₂ u² + g c₃ u³ + c₄ u⁴` (`#13272`) for star multiplicity `g`
and intra-star valence count `u = z_lab - z_start`. -/
def radialStarPoly4Cleared (g c₀ c₁ c₂ c₃ c₄ u : R) : R :=
  g ^ 4 * c₀ + g ^ 3 * c₁ * u + g ^ 2 * c₂ * u ^ 2 + g * c₃ * u ^ 3 + c₄ * u ^ 4

/-- **Smooth Intra-Star `2`-Nucleon Polynomial Difference (`[CommRing R]`):**
Advancing `u ↦ u + 2` inside a radial star of multiplicity `g` eliminates `c₀` and telescopes
`g⁴ (P_s((u + 2) / g) - P_s(u / g))` into an explicit smooth cubic polynomial in `u` with zero
discrete single-site step jumps. -/
theorem radialStarPoly4_two_step_cleared (g c₀ c₁ c₂ c₃ c₄ u : R) :
    radialStarPoly4Cleared g c₀ c₁ c₂ c₃ c₄ (u + 2) -
        radialStarPoly4Cleared g c₀ c₁ c₂ c₃ c₄ u =
      2 * g ^ 3 * c₁ +
        4 * (u + 1) * g ^ 2 * c₂ +
        2 * (3 * u ^ 2 + 6 * u + 4) * g * c₃ +
        4 * (u + 1) * (2 * u ^ 2 + 4 * u + 4) * c₄ := by
  unfold radialStarPoly4Cleared
  ring

/-- **Isobaric Neutron-Excess Invariance & Cleared Pauli Kinetic `α`-Line Slope (`[CommRing R]`):**
Along `(Z, N) → (Z + 2, N + 2)`, neutron excess `(N + 2) - (Z + 2) = N - Z` is invariant, so
for cleared kinetic symmetry energies `A · E_kin_d = a_kin (N - Z)²` and
`(A + 4) · E_kin_p = a_kin ((N + 2) - (Z + 2))²`, the cleared `4`-nucleon difference satisfies
`A (A + 4) (E_kin_d - E_kin_p) = 4 a_kin (N - Z)²`. -/
theorem pionSphereKinetic_alpha_slope_cleared {A a_kin E_kin_d E_kin_p : R} (Z N : ℤ)
    (hd : A * E_kin_d = a_kin * ((N : R) - (Z : R)) ^ 2)
    (hp : (A + 4) * E_kin_p = a_kin * (((N + 2 : ℤ) : R) - ((Z + 2 : ℤ) : R)) ^ 2) :
    (((N + 2 : ℤ) : R) - ((Z + 2 : ℤ) : R) = (N : R) - (Z : R)) ∧
      A * (A + 4) * (E_kin_d - E_kin_p) = 4 * a_kin * ((N : R) - (Z : R)) ^ 2 := by
  have hex : (((N + 2 : ℤ) : R) - ((Z + 2 : ℤ) : R)) = (N : R) - (Z : R) := by
    push_cast
    ring
  refine ⟨hex, ?_⟩
  rw [hex] at hp
  linear_combination (A + 4) * hd - A * hp

/-- **Exact Cancellation of Single-Site Step Artifacts in `selfConsistentQAlpha` (`[CommRing R]`):**
When a discrete site-ordered binding table decomposes as `B_disc(Z, N) = B_star(Z, N) + η_step(Z, N)`
around the radial-star homogenized law `B_star`, with `η_step(2, 2) = 0` on the closed `4`-site
central `K₄` `⁴He` star, passing from `B_disc` to `B_star` cancels the `4`-nucleon discrete step
jump `η_step(Z, N) - η_step(Z - 2, N - 2)` identically. -/
theorem selfConsistentQAlpha_step_artifact_cancellation
    (B_star η_step : ℤ → ℤ → R) (h_he4_closed : η_step 2 2 = 0) (Z N : ℤ) :
    let B_disc := fun z n => B_star z n + η_step z n
    selfConsistentQAlpha B_star Z N - selfConsistentQAlpha B_disc Z N =
      η_step Z N - η_step (Z - 2) (N - 2) := by
  dsimp only
  unfold selfConsistentQAlpha AlphaQInheritance.Q
  dsimp only
  rw [h_he4_closed]
  ring

/-- Five-channel radial-star binding functional
`B^⋆(Z, N) = S_star(Z, N) + Δ_pair(Z, N) - E_kin(Z, N) - E_C(Z, N) + B_hoop(Z, N)`. -/
def radialStarFiveChannelBinding (S_star Δ_pair E_kin E_C B_hoop : ℤ → ℤ → R) (Z N : ℤ) : R :=
  S_star Z N + Δ_pair Z N - E_kin Z N - E_C Z N + B_hoop Z N

/-- **Exact Five-Channel Self-Consistent `Q_α^⋆` Decomposition (`[CommRing R]`):**
Telescopes `selfConsistentQAlpha B^⋆ Z N` into `⁴He` internal cluster binding minus strong
radial-star slope, minus Kramers pairing envelope shift, minus daughter-vs-parent kinetic excess
`E_kin(Z - 2, N - 2) - E_kin(Z, N)`, plus Coulomb repulsion release `E_C(Z, N) - E_C(Z - 2, N - 2) - E_C(2, 2)`
(with `E_C(2, 2)` already inside `B^⋆(2, 2)`), plus equatorial-hoop shell kink. -/
theorem selfConsistentQAlpha_five_channel_decomposition
    (S_star Δ_pair E_kin E_C B_hoop : ℤ → ℤ → R) (Z N : ℤ) :
    let B_tot := radialStarFiveChannelBinding S_star Δ_pair E_kin E_C B_hoop
    selfConsistentQAlpha B_tot Z N =
      (S_star 2 2 + Δ_pair 2 2 - E_kin 2 2 - E_C 2 2 + B_hoop 2 2) -
        (S_star Z N - S_star (Z - 2) (N - 2)) -
        (Δ_pair Z N - Δ_pair (Z - 2) (N - 2)) -
        (E_kin (Z - 2) (N - 2) - E_kin Z N) +
        (E_C Z N - E_C (Z - 2) (N - 2)) +
        (B_hoop (Z - 2) (N - 2) - B_hoop Z N) := by
  dsimp only
  unfold selfConsistentQAlpha AlphaQInheritance.Q radialStarFiveChannelBinding
  ring

end CommRingRadialStarQAlpha

section OrderedRadialStarKink

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Pauli Kinetic `α`-Stabilization & Equatorial-Hoop Post-Magic Peak (`²¹²Po` vs `²⁰⁸Pb`):**
1. Whenever `a_kin > 0` and `N ≠ Z` (`(N : R) ≠ (Z : R)`), the cleared kinetic asymmetry shift
   `A (A + 4) (E_kin(Z, N) - E_kin(Z + 2, N + 2)) = 4 a_kin (N - Z)²` is strictly positive,
   suppressing neutron-rich `Q_α^⋆`;
2. Adding an equatorial-hoop closure bonus `B_hoop` that takes value `ΔB_hoop > 0` at a magic
   closure `(Z_star, N_star)` (`(82, 126)`, `²⁰⁸Pb`) and `0` on open `±2` neighbours and `(2, 2)`
   strictly lowers closed-core `Q_α^⋆(Z_star, N_star)` by `-ΔB_hoop < 0`, strictly raises
   post-closure `Q_α^⋆(Z_star + 2, N_star + 2)` (`²¹²Po`) by `+ΔB_hoop > 0`, and produces a
   magic-crossing kink jump of `2 ΔB_hoop > 0`. -/
theorem radialStar_kinetic_stabilization_and_magic_hoop_kink
    {A a_kin E_kin_d E_kin_p ΔB_hoop : R} (Z N Z_star N_star : ℤ)
    (B_smooth B_hoop : ℤ → ℤ → R)
    (ha : 0 < a_kin) (hNZ : (N : R) ≠ (Z : R))
    (hd : A * E_kin_d = a_kin * ((N : R) - (Z : R)) ^ 2)
    (hp : (A + 4) * E_kin_p = a_kin * (((N + 2 : ℤ) : R) - ((Z + 2 : ℤ) : R)) ^ 2)
    (hHoopPos : 0 < ΔB_hoop)
    (hClosed : B_hoop Z_star N_star = ΔB_hoop)
    (hPost : B_hoop (Z_star + 2) (N_star + 2) = 0)
    (hPre : B_hoop (Z_star - 2) (N_star - 2) = 0)
    (hHe4 : B_hoop 2 2 = 0) :
    let B_with_hoop := fun z n => B_smooth z n + B_hoop z n
    0 < A * (A + 4) * (E_kin_d - E_kin_p) ∧
      selfConsistentQAlpha B_with_hoop Z_star N_star -
          selfConsistentQAlpha B_smooth Z_star N_star = -ΔB_hoop ∧
      selfConsistentQAlpha B_with_hoop (Z_star + 2) (N_star + 2) -
          selfConsistentQAlpha B_smooth (Z_star + 2) (N_star + 2) = ΔB_hoop ∧
      0 < selfConsistentQAlpha B_with_hoop (Z_star + 2) (N_star + 2) -
          selfConsistentQAlpha B_smooth (Z_star + 2) (N_star + 2) ∧
      (selfConsistentQAlpha B_with_hoop (Z_star + 2) (N_star + 2) -
          selfConsistentQAlpha B_with_hoop Z_star N_star) -
        (selfConsistentQAlpha B_smooth (Z_star + 2) (N_star + 2) -
          selfConsistentQAlpha B_smooth Z_star N_star) = 2 * ΔB_hoop := by
  dsimp only
  have hkin := (pionSphereKinetic_alpha_slope_cleared Z N hd hp).2
  have hdiff_ne : (N : R) - (Z : R) ≠ 0 := sub_ne_zero.mpr hNZ
  have hsq_pos : 0 < ((N : R) - (Z : R)) ^ 2 := sq_pos_of_ne_zero hdiff_ne
  have h4pos : (0 : R) < 4 := by norm_num
  have hkin_pos : 0 < A * (A + 4) * (E_kin_d - E_kin_p) := by
    rw [hkin]
    exact mul_pos (mul_pos h4pos ha) hsq_pos
  have hsub_z : (Z_star + 2) - 2 = Z_star := by ring
  have hsub_n : (N_star + 2) - 2 = N_star := by ring
  have hQ_closed :
      selfConsistentQAlpha (fun z n => B_smooth z n + B_hoop z n) Z_star N_star -
        selfConsistentQAlpha B_smooth Z_star N_star = -ΔB_hoop := by
    unfold selfConsistentQAlpha AlphaQInheritance.Q
    dsimp only
    rw [hClosed, hPre, hHe4]
    ring
  have hQ_post :
      selfConsistentQAlpha (fun z n => B_smooth z n + B_hoop z n) (Z_star + 2) (N_star + 2) -
        selfConsistentQAlpha B_smooth (Z_star + 2) (N_star + 2) = ΔB_hoop := by
    unfold selfConsistentQAlpha AlphaQInheritance.Q
    dsimp only
    rw [hsub_z, hsub_n, hClosed, hPost, hHe4]
    ring
  refine ⟨hkin_pos, hQ_closed, hQ_post, ?_, ?_⟩
  · rw [hQ_post]
    exact hHoopPos
  · linear_combination hQ_post - hQ_closed

end OrderedRadialStarKink

/-! ## 2. `Λ_FCC` Cluster Inertia Quadrupole & Fröman / Jensen Prolate Barrier Thinning -/

section ClusterInertiaQuadrupole

variable {R : Type*} [CommRing R]

/-- Principal-axis moments of inertia `(I_x, I_y, I_z) = (M_y + M_z, M_x + M_z, M_x + M_y)` from
centred axial second moments `(M_x, M_y, M_z)`. -/
def inertiaX (My Mz : R) : R := My + Mz
def inertiaY (Mx Mz : R) : R := Mx + Mz
def inertiaZ (Mx My : R) : R := Mx + My

/-- Axial mass quadrupole moment `Q₂₀ = 2 M_z - M_x - M_y`. -/
def massQuadrupole20 (Mx My Mz : R) : R :=
  2 * Mz - Mx - My

/-- **Exact `Λ_FCC` Cluster Inertia–Quadrupole Identity (`[CommRing R]`, Zero Fractions):**
For any centred cluster second moments `(M_x, M_y, M_z) ∈ R³`:
1. `(I_x + I_y) - 2 I_z = Q₂₀` (the cleared numerator of `(I_⊥ - I_z) / (I_z + 2 I_⊥)`);
2. `I_z + (I_x + I_y) = 2 (M_x + M_y + M_z)` (the cleared trace denominator `I_z + 2 I_⊥ = 2 R_sq`);
3. On any `T_d` / `O_h` isotropic cluster (`M_x = M_y = M_z`), `Q₂₀ = 0` and `I_x + I_y = 2 I_z`. -/
theorem clusterInertia_quadrupole_identity (Mx My Mz : R) :
    ((inertiaX My Mz + inertiaY Mx Mz) - 2 * inertiaZ Mx My = massQuadrupole20 Mx My Mz) ∧
      (inertiaZ Mx My + (inertiaX My Mz + inertiaY Mx Mz) = 2 * (Mx + My + Mz)) ∧
      (Mx = Mz → My = Mz →
        massQuadrupole20 Mx My Mz = 0 ∧ inertiaX My Mz + inertiaY Mx Mz = 2 * inertiaZ Mx My) := by
  unfold inertiaX inertiaY inertiaZ massQuadrupole20
  refine ⟨by ring, by ring, ?_⟩
  intro hxz hyz
  rw [hxz, hyz]
  exact ⟨by ring, by ring⟩

/-- **Exact Spherical Isotropy of the Central `K₄` `⁴He` Tetrahedron on `Λ_FCC` (`[CommRing R]`):**
In doubled coordinates relative to the tetrahedral hole `(1/2, 1/2, 1/2)`, the four vertices
`(-1, -1, -1), (1, 1, -1), (1, -1, 1), (-1, 1, 1)` of `⁴He` have `M_x = M_y = M_z = 4`,
vanishing quadrupole `Q₂₀ = 0`, and isotropic inertia `(I_x, I_y, I_z) = (8, 8, 8)`. -/
theorem centralK4_quadrupole_zero :
    let Mx : R := (-1) ^ 2 + 1 ^ 2 + 1 ^ 2 + (-1) ^ 2
    let My : R := (-1) ^ 2 + 1 ^ 2 + (-1) ^ 2 + 1 ^ 2
    let Mz : R := (-1) ^ 2 + (-1) ^ 2 + 1 ^ 2 + 1 ^ 2
    Mx = 4 ∧ My = 4 ∧ Mz = 4 ∧
      massQuadrupole20 Mx My Mz = 0 ∧
      inertiaX My Mz = 8 ∧ inertiaY Mx Mz = 8 ∧ inertiaZ Mx My = 8 := by
  dsimp only
  unfold massQuadrupole20 inertiaX inertiaY inertiaZ
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end ClusterInertiaQuadrupole

section FromanJensenProlateWkb

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Prolate Polar-Cap Inertia Elongation (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
Adding a time-reversed polar valence pair with `x_v² + y_v² < 2 z_v²` onto an isotropic core
(`M_x = M_y = M_z = M₀`) yields strictly prolate mass quadrupole `Q₂₀ > 0` and strictly lowered
axial moment of inertia `2 I_z < I_x + I_y`. -/
theorem polarValencePair_prolate_pos {M₀ xv yv zv : R}
    (h_polar : xv ^ 2 + yv ^ 2 < 2 * zv ^ 2) :
    let Mx := M₀ + 2 * xv ^ 2
    let My := M₀ + 2 * yv ^ 2
    let Mz := M₀ + 2 * zv ^ 2
    0 < massQuadrupole20 Mx My Mz ∧ 2 * inertiaZ Mx My < inertiaX My Mz + inertiaY Mx Mz := by
  dsimp only
  have hq : massQuadrupole20 (M₀ + 2 * xv ^ 2) (M₀ + 2 * yv ^ 2) (M₀ + 2 * zv ^ 2) =
      2 * (2 * zv ^ 2 - (xv ^ 2 + yv ^ 2)) := by
    unfold massQuadrupole20
    ring
  have hpos : 0 < massQuadrupole20 (M₀ + 2 * xv ^ 2) (M₀ + 2 * yv ^ 2) (M₀ + 2 * zv ^ 2) := by
    rw [hq]
    linarith
  have hid := (clusterInertia_quadrupole_identity
    (M₀ + 2 * xv ^ 2) (M₀ + 2 * yv ^ 2) (M₀ + 2 * zv ^ 2)).1
  exact ⟨hpos, by linarith⟩

/-- Cleared-denominator quadratic exponential transmission jet `J₂(u) = 2 + 2 u + u² = 1 + (1 + u)²`
(representing `2 (1 + u + u² / 2)` with zero fractions). -/
def clearedExpJet2 (u : R) : R :=
  2 + 2 * u + u ^ 2

/-- Cleared-denominator quartic exponential transmission jet
`J₄(u) = 24 + 24 u + 12 u² + 4 u³ + u⁴` (representing `24 ∑_{k=0}^4 u^k / k!` with zero fractions). -/
def clearedExpJet4 (u : R) : R :=
  24 + 24 * u + 12 * u ^ 2 + 4 * u ^ 3 + u ^ 4

/-- **Unconditional Positivity & `3D` `P₂(cos θ)` Solid-Angle Jensen Excess of `J₂`:**
Under the `3D` quadrupole solid-angle weights (`1` polar axis weight at `u_pole = u₀ + 2 b₂` where
`P₂(±1) = 1`, and `2` equatorial plane weights at `u_eq = u₀ - b₂` where `P₂(0) = -1/2`),
the first-order mean exponent equals the spherical exponent `(u₀ + 2 b₂) + 2 (u₀ - b₂) = 3 u₀`,
while `J₂(u) > 0` everywhere and `J₂(u₀ + 2 b₂) + 2 J₂(u₀ - b₂) - 3 J₂(u₀) = 6 b₂² > 0`
for every `u₀ ∈ R` and every nonzero deformation `b₂ ≠ 0`.
-- Ref: [rasmussen-segall1956], [froman1957] -/
theorem froman_jet2_solid_angle_excess_pos (u₀ b₂ : R) (hb : b₂ ≠ 0) :
    ((u₀ + 2 * b₂) + 2 * (u₀ - b₂) = 3 * u₀) ∧
      0 < clearedExpJet2 u₀ ∧
      clearedExpJet2 (u₀ + 2 * b₂) + 2 * clearedExpJet2 (u₀ - b₂) - 3 * clearedExpJet2 u₀ =
        6 * b₂ ^ 2 ∧
      3 * clearedExpJet2 u₀ < clearedExpJet2 (u₀ + 2 * b₂) + 2 * clearedExpJet2 (u₀ - b₂) := by
  have hmean : (u₀ + 2 * b₂) + 2 * (u₀ - b₂) = 3 * u₀ := by ring
  have hpos : 0 < clearedExpJet2 u₀ := by
    have hsos : clearedExpJet2 u₀ = 1 + (1 + u₀) ^ 2 := by
      unfold clearedExpJet2
      ring
    rw [hsos]
    have hsq : 0 ≤ (1 + u₀) ^ 2 := sq_nonneg (1 + u₀)
    linarith
  have hex :
      clearedExpJet2 (u₀ + 2 * b₂) + 2 * clearedExpJet2 (u₀ - b₂) - 3 * clearedExpJet2 u₀ =
        6 * b₂ ^ 2 := by
    unfold clearedExpJet2
    ring
  have hb2 : 0 < b₂ ^ 2 := sq_pos_of_ne_zero hb
  refine ⟨hmean, hpos, hex, by linarith⟩

/-- **Global Sum-of-Squares `3D` `P₂(cos θ)` Solid-Angle Jensen Excess of Quartic Jet `J₄`:**
Over any strict linearly ordered commutative ring, `4 J₄(u) > 0` for all `u ∈ R`, and for every
`u₀ ∈ R` and every nonzero quadrupole barrier amplitude `b₂ ≠ 0`,
`3 (J₄(u₀ + 2 b₂) + 2 J₄(u₀ - b₂) - 3 J₄(u₀)) = 6 b₂² (2 (3 u₀ + b₂ + 3)² + 7 b₂² + 18) > 0`,
so `3 J₄(u₀) < J₄(u₀ + 2 b₂) + 2 J₄(u₀ - b₂)` holds globally without domain truncation.
-- Ref: [froman1957] -/
theorem froman_jet4_solid_angle_sos_pos (u₀ b₂ : R) (hb : b₂ ≠ 0) :
    0 < clearedExpJet4 u₀ ∧
      3 * (clearedExpJet4 (u₀ + 2 * b₂) + 2 * clearedExpJet4 (u₀ - b₂) -
          3 * clearedExpJet4 u₀) =
        6 * b₂ ^ 2 * (2 * (3 * u₀ + b₂ + 3) ^ 2 + 7 * b₂ ^ 2 + 18) ∧
      3 * clearedExpJet4 u₀ < clearedExpJet4 (u₀ + 2 * b₂) + 2 * clearedExpJet4 (u₀ - b₂) := by
  have h4pos_jet : 0 < 4 * clearedExpJet4 u₀ := by
    have hsos4 : 4 * clearedExpJet4 u₀ =
        (2 * u₀ ^ 2 + 4 * u₀ + 4) ^ 2 + 16 * (u₀ + 2) ^ 2 + 16 := by
      unfold clearedExpJet4
      ring
    rw [hsos4]
    have hs1 : 0 ≤ (2 * u₀ ^ 2 + 4 * u₀ + 4) ^ 2 := sq_nonneg _
    have hs2 : 0 ≤ (u₀ + 2) ^ 2 := sq_nonneg _
    linarith
  have hjet_pos : 0 < clearedExpJet4 u₀ := by linarith
  have hsos_diff :
      3 * (clearedExpJet4 (u₀ + 2 * b₂) + 2 * clearedExpJet4 (u₀ - b₂) -
          3 * clearedExpJet4 u₀) =
        6 * b₂ ^ 2 * (2 * (3 * u₀ + b₂ + 3) ^ 2 + 7 * b₂ ^ 2 + 18) := by
    unfold clearedExpJet4
    ring
  have hb2 : 0 < b₂ ^ 2 := sq_pos_of_ne_zero hb
  have hinner_pos : 0 < 2 * (3 * u₀ + b₂ + 3) ^ 2 + 7 * b₂ ^ 2 + 18 := by
    have hsq1 : 0 ≤ (3 * u₀ + b₂ + 3) ^ 2 := sq_nonneg _
    linarith
  have h6b2 : 0 < 6 * b₂ ^ 2 := by linarith
  have hprod_pos : 0 < 6 * b₂ ^ 2 * (2 * (3 * u₀ + b₂ + 3) ^ 2 + 7 * b₂ ^ 2 + 18) :=
    mul_pos h6b2 hinner_pos
  refine ⟨hjet_pos, hsos_diff, by linarith⟩

/-- **Fröman Prolate Half-Life Shortening & Resolution of `seniority_cannot_close_barrier_excess`:**
Suppose spherical WKB has positive transmission `T_trans_sph > 0` and half-life `T_half_sph > 0`
with reciprocal product `T_half_sph · T_trans_sph = C₀`, while prolate angle-averaged WKB has
`3 T_trans_sph < T_pole + 2 T_eq` and cleared reciprocal balance
`T_half_prol · (T_pole + 2 T_eq) = 3 C₀` (`T_half_prol > 0`). Then:
1. **Strict Prolate Barrier Shortening:** `T_half_prol < T_half_sph` (cleared with zero division);
2. **Spherical Seniority No-Go vs. Prolate Seniority Resolution:** In the open-shell actinide
   regime `T_ref < T_half_sph` (`²²²Rn, ²²⁶Ra, ²³⁸U`), no admissible scalar preformation
   `0 < S_α ≤ 1` (`IsUnit S_α`) can close the spherical excess (`T_ref < T_half_sph * S_α⁻¹`),
   whereas whenever Fröman prolate barrier thinning lowers `T_half_prol ≤ T_ref` (`IsUnit T_half_prol`,
   `IsUnit T_ref`), the required prolate preformation `S_req = T_half_prol * T_ref⁻¹` is strictly
   admissible (`0 < S_req ≤ 1`) and closes `T_half_prol * S_req⁻¹ = T_ref` identically.
-- Ref: [froman1957], [rasmussen-segall1956], [mayer1949] -/
theorem froman_prolate_shortens_halflife_and_unblocks_seniority
    {T_trans_sph T_pole T_eq T_half_sph T_half_prol T_ref C₀ S_α : R}
    (hTransPos : 0 < T_trans_sph)
    (hHalfSphPos : 0 < T_half_sph)
    (hHalfProlPos : 0 < T_half_prol)
    (hSphBal : T_half_sph * T_trans_sph = C₀)
    (hProlBal : T_half_prol * (T_pole + 2 * T_eq) = 3 * C₀)
    (hJensen : 3 * T_trans_sph < T_pole + 2 * T_eq)
    (hSphExcess : T_ref < T_half_sph)
    (hS0 : 0 < S_α) (hS1 : S_α ≤ 1) (hSu : IsUnit S_α)
    (hProlCross : T_half_prol ≤ T_ref)
    (hProlUnit : IsUnit T_half_prol) (hRefUnit : IsUnit T_ref) :
    T_half_prol < T_half_sph ∧
      T_ref < T_half_sph * Ring.inverse S_α ∧
      (0 < T_half_prol * Ring.inverse T_ref ∧
        T_half_prol * Ring.inverse T_ref ≤ 1 ∧
        T_half_prol * Ring.inverse (T_half_prol * Ring.inverse T_ref) = T_ref) := by
  have hDiff : (T_half_sph - T_half_prol) * (T_pole + 2 * T_eq) =
      T_half_sph * ((T_pole + 2 * T_eq) - 3 * T_trans_sph) := by
    linear_combination 3 * hSphBal - hProlBal
  have hSumPos : 0 < T_pole + 2 * T_eq := by linarith
  have hRhsPos : 0 < T_half_sph * ((T_pole + 2 * T_eq) - 3 * T_trans_sph) :=
    mul_pos hHalfSphPos (by linarith)
  have hProdPos : 0 < (T_half_sph - T_half_prol) * (T_pole + 2 * T_eq) := by
    rw [hDiff]
    exact hRhsPos
  have hSubPos : 0 < T_half_sph - T_half_prol :=
    pos_of_mul_pos_left hProdPos hSumPos.le
  refine ⟨by linarith, ?_, ?_⟩
  · exact AlphaPreformationBound.preformation_cannot_close_of_lt
      hHalfSphPos.le hS0 hS1 hSu hSphExcess
  · exact AlphaPreformationBound.required_preformation_admissible
      hHalfProlPos hProlCross hProlUnit hRefUnit

end FromanJensenProlateWkb

/-! ## 3. `[Conditional]` Hypothesis Carrier (`0` Global Instances) & Master Package -/

/-- **`[Conditional]` Hypothesis Carrier `ProlateFccQuadrupoleWkbClass` (`0` global instances):**
records the physical reading coupling a nuclide's zero-fit `Λ_FCC` polar-valence cluster inertia
quadrupole `Q₂₀ = (I_x + I_y) - 2 I_z > 0` above the closed `(82, 126)` core to Fröman's
three-dimensional spheroidal WKB barrier transmission (`conj:prolate-fcc-quadrupole-wkb`). -/
class ProlateFccQuadrupoleWkbClass (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Mx My Mz T_trans_sph T_pole T_eq : R) : Prop where
  prolate_quadrupole_pos : 0 < massQuadrupole20 Mx My Mz
  froman_solid_angle_gain : 3 * T_trans_sph < T_pole + 2 * T_eq

/-- Concrete `ℤ` consistency witness for `ProlateFccQuadrupoleWkbClass` (`0` global instances). -/
theorem prolateFccQuadrupoleWkbClass_consistent_int :
    ∃ T_pole : ℤ, ProlateFccQuadrupoleWkbClass ℤ 4 4 6 11 T_pole 8 := by
  refine ⟨19, ⟨?_, ?_⟩⟩
  · unfold massQuadrupole20
    norm_num
  · norm_num

/-- **Master Stage-`T2` Package (`thm:radial-star-self-consistent-qalpha-and-prolate-wkb`):**
bundles (1) Kramers pairing cancellation & smooth envelope factorization along the `α`-line,
(2) smooth degree-`4` radial-star `2`-nucleon polynomial telescoping and discrete step-artifact
cancellation in `selfConsistentQAlpha`, (3) exact `Λ_FCC` inertia-to-quadrupole identity
`(I_x + I_y) - 2 I_z = Q₂₀` (`0` on `K₄` `⁴He`), and (4) the global sum-of-squares `3D` `P₂(cos θ)`
Fröman / Jensen quartic-jet barrier-thinning inequality + actinide half-life shortening. -/
theorem radial_star_qalpha_and_prolate_wkb_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z N : ℕ) (δ g c₀ c₁ c₂ c₃ c₄ u : R)
    (B_star η_step : ℤ → ℤ → R) (h_he4_closed : η_step 2 2 = 0) (Zi Ni : ℤ)
    (Mx My Mz u₀ b₂ : R) (hb : b₂ ≠ 0) :
    (kramersSign (R := R) (Z + 2) (N + 2) * δ - kramersSign (R := R) Z N * δ = 0) ∧
      (radialStarPoly4Cleared g c₀ c₁ c₂ c₃ c₄ (u + 2) -
          radialStarPoly4Cleared g c₀ c₁ c₂ c₃ c₄ u =
        2 * g ^ 3 * c₁ +
          4 * (u + 1) * g ^ 2 * c₂ +
          2 * (3 * u ^ 2 + 6 * u + 4) * g * c₃ +
          4 * (u + 1) * (2 * u ^ 2 + 4 * u + 4) * c₄) ∧
      (selfConsistentQAlpha B_star Zi Ni -
          selfConsistentQAlpha (fun z n => B_star z n + η_step z n) Zi Ni =
        η_step Zi Ni - η_step (Zi - 2) (Ni - 2)) ∧
      ((inertiaX My Mz + inertiaY Mx Mz) - 2 * inertiaZ Mx My = massQuadrupole20 Mx My Mz ∧
        inertiaZ Mx My + (inertiaX My Mz + inertiaY Mx Mz) = 2 * (Mx + My + Mz)) ∧
      (3 * clearedExpJet4 u₀ <
        clearedExpJet4 (u₀ + 2 * b₂) + 2 * clearedExpJet4 (u₀ - b₂)) :=
  ⟨kramersPairing_const_alpha_cancel Z N δ,
   radialStarPoly4_two_step_cleared g c₀ c₁ c₂ c₃ c₄ u,
   selfConsistentQAlpha_step_artifact_cancellation B_star η_step h_he4_closed Zi Ni,
   ⟨(clusterInertia_quadrupole_identity Mx My Mz).1,
    (clusterInertia_quadrupole_identity Mx My Mz).2.1⟩,
   (froman_jet4_solid_angle_sos_pos u₀ b₂ hb).2.2⟩

end QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb
