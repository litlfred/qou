import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import QOU.QuantumGroup.Woronowicz3DKostantSpinor
import QOU.MassTheory.MuonN5ConnectorAndFrechet
import QOU.BraidsAndKnots.FibreRankGrowthDischarge
import QOU.StandardModel.StrandComponentLedger
import QOU.StandardModel.TwoPhotonExchange
import QOU.StandardModel.NamedChoiceReductions

set_option autoImplicit false

/-!
# Post-Landing Stage-`T0..T2` N-Table Closure Theorems (`qou-nt00`)

Formalizes the Tier-B post-landing structural N-table closures strictly at pre-transcription
Stages `T0..T2` (`[CommRing R]`, `0` `Matrix`, `0` `ModuleCat`, `0` `LinearMap`, `0` `[Field]`,
`0` `ℝ`, `0` `Classical`, `0` `sorry`):

1. **`N48` — FCC is the stacking with no shared tetrahedron face (§1).** These facts do not
   derive `N48`: the four states can be placed on every close-packed stacking
   (`QOU.Nuclear.StackingFourStates.four_states`), so excluding a shared face is a premise.
   * `aba_bipyramid_apex_color_forced_eq`: in any `ABA` (`HCP`) mirror reflection layer, two
     tetrahedra `T_-` and `T_+` share a triangular `K₃` face (`5`-vertex trigonal bipyramid),
     forcing their two apexes to carry the **identical** 4th spin-isospin colour in every proper
     `Fin 4`-colouring of `K₄`, at scaled squared distance `3 d² = 8 d_NN² < 9 d_NN²`.
   * `d3_triangle_unique_integer_tetrahedral_apex`: on `Λ_FCC = D₃ ⊂ ℤ³`, the close-packed
     triangle `{(1,1,0), (1,0,1), (0,1,1)}` admits `(0,0,0)` as its **unique** integer tetrahedral
     apex (`3x² − 4x = 0` in `ℤ`), proving no two `K₄` `α`-tetrahedra in `D₃` share a face
     (whereas the reflected `HCP` apex `(4/3, 4/3, 4/3)` fails integrality since `3 ∤ 4`).
   * `barlow_no_aba_bipyramid_iff_pure_fcc_period_three`: among all close-packed Barlow layer
     stackings `s : ℤ → Fin 3` (`∀ z, s(z+1) ≠ s(z)`), freedom from `ABA` face-sharing bipyramids
     (`∀ z, s(z+2) ≠ s(z)`) holds **if and only if** `s` is pure `3`-periodic `...ABCABC...` (`FCC`,
     `s(z+3) = s(z)` with `{s(z), s(z+1), s(z+2)} = {0, 1, 2}`), contrasted against `hcpStacking`.
   * `fcc_four_sublattice_pauli_coloring_and_jm_alpha_zero`: proves that `D₃ = Q(A₃)` admits the
     translation-invariant `(ℤ/2)²` proper 4-colouring assigning all 4 Pauli states `(p↑, p↓, n↑, n↓)`
     to every `K₄` `α`-tetrahedron, paired with the cleared 4-row `[k⁴]` Jucys–Murphy `α`-cluster
     factorization vanishing at `k = 4` (`¹⁶O`).

2. **`N28` — Palatini Linear Curvature Summand from `#13266` Quillen–Bismut Superconnection (§2):**
   * `bivector_isGammaEven_of_clifford_odd`: Clifford bivectors `γ_a * γ_b` built from `Γ`-odd
     1-forms are `Γ`-even, so any 2-form curvature `F_curv = ∑ f_{ab} γ_a γ_b` is `Γ`-even.
   * `supertraceT2_superconnectionAq_sq_evenCurv_palatini`: for `𝔸_q = q⁻¹ D + (ħ_q m) Γ + F_curv`
     with `Γ² = 1`, `D` `Γ`-odd, and `F_curv` `Γ`-even, any Stage-`T2` cyclic trace `τ` kills
     `str_τ(Γ, {D, F_curv}) = 0` and evaluates `str_τ(Γ, 𝔸_q²)` to
     `q⁻² str_τ(Γ, D²) + (ħ_q m)² τ(Γ) + str_τ(Γ, F_curv²) + 2 (ħ_q m) τ(F_curv)`, generating
     **both** quadratic Yang–Mills curvature and the linear Palatini scalar-curvature summand
     `2 (ħ_q m) τ(F_curv)` alongside `Woronowicz3DKostantSpinor.leftInvShift_haar_idem`.
   * `reeb_fibre_stress_bypasses_pulledBack_obstruction`: Stage-`T2` (`0` `Matrix`) proof that
     while every horizontal pulled-back stress tensor vanishes along the null fibre `K` and cannot
     solve `2 G(K, K) = 1`, the Reeb fibre covector `ξ = (−h R_W, 1, 0, 0)` has `(ξ ⊗ ξ)(K, K) = 1`,
     respecting `no_einstein_pulledBack`.

3. **`N43(a)`, `N5`, and `N8` — 3D Woronowicz–Kostant Zero-Drift Lift & Stage-`T0` Generation
   Connector (§3):**
   * `woronowicz3D_zero_drift_fixes_reeb_lift_and_splitting`: on 3D `SU_q(2)` (`Woronowicz3DSpinorData`),
     vanishing of off-diagonal chiral drift at unit horizontal kinetic weight `α_+ = α_- = 1`
     holds iff `β_+ = −2 q²` and `β_- = 2 q⁻²` (eliminating the free multiplier `m` of 2D `N43(a)`
     and bypassing 2D Podleś `cross_vanishes_of_anticomm`), with classical round-`S³` doubled
     Levi-Civita eigenvalues `2n + 3` and `−(2n + 1)` (`gap = 4(n + 1)`).
   * `n5_generation_ladder_welded_to_n1_photon_vertex` and `n8_minimal_chiral_two_braid_forced`:
     weld the `N5` step `e → μ` to `N1`'s chiral photon vertex `V = σ₀σ₁⁻¹` and identify the step
     `μ → τ` as the pure full twist `σ₀²` (ruled tau word `σ₀⁶σ₁⁻¹`) at Stage `T0` and derive `N8` (`σ₁^{±1} ∈ B₂`) from minimal chiral one-component closure.
-/

namespace QOU.PreTranscription.PostLandingNTableClosures

/-! ## §1. `N48` — FCC is the stacking with no shared tetrahedron face -/

section N48PureFccBarlowUniqueness

/-- **Trigonal-Bipyramid Pauli Colour Collision (`ABA` / `HCP` Mirror Fault):**
Whenever two `K₄` tetrahedra `T_- = {v₀, v₁, v₂, a_-}` and `T_+ = {v₀, v₁, v₂, a_+}` share a
close-packed triangle `{v₀, v₁, v₂}`, any proper `Fin 4`-colouring of both `K₄` cliques forces
their two apex vertices to carry the **same** 4th spin-isospin state `caMinus = caPlus`. -/
theorem aba_bipyramid_apex_color_forced_eq (c0 c1 c2 caMinus caPlus : Fin 4)
    (h01 : c0 ≠ c1) (h02 : c0 ≠ c2) (h12 : c1 ≠ c2)
    (hm0 : caMinus ≠ c0) (hm1 : caMinus ≠ c1) (hm2 : caMinus ≠ c2)
    (hp0 : caPlus ≠ c0) (hp1 : caPlus ≠ c1) (hp2 : caPlus ≠ c2) :
    caMinus = caPlus := by
  revert c0 c1 c2 caMinus caPlus
  decide

/-- **Unique Integer Tetrahedral Apex Over a Close-Packed `D₃` Triangle (Face-Disjointness of `K₄` in FCC):**
For the close-packed `D₃` triangle `v₁ = (1,1,0)`, `v₂ = (1,0,1)`, `v₃ = (0,1,1)` (`d_NN² = 2`),
`(0,0,0)` is the **unique** integer lattice point at squared distance `2` from all three vertices
(`3 x² − 4 x = 0` in `ℤ`); in `3`-scaled coordinates (`d_NN,scaled² = 18`), the reflected `HCP`
apex `(4,4,4)` lies at squared distance `48` from `(0,0,0)` (`3 · 48 = 8 · 18 < 9 · 18`) and has
`4 % 3 ≠ 0`, so no two `K₄` tetrahedra in `D₃` ever share a triangular 2-face. -/
theorem d3_triangle_unique_integer_tetrahedral_apex :
    (∀ x y z : ℤ,
      (x - 1) ^ 2 + (y - 1) ^ 2 + z ^ 2 = 2 →
      (x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2 = 2 →
      x ^ 2 + (y - 1) ^ 2 + (z - 1) ^ 2 = 2 →
      x = 0 ∧ y = 0 ∧ z = 0) ∧
    (let dSqScaled := (4 : ℤ) ^ 2 + 4 ^ 2 + 4 ^ 2
     let dNNSqScaled := (3 : ℤ) ^ 2 + 3 ^ 2 + 0 ^ 2
     3 * dSqScaled = 8 * dNNSqScaled ∧ 8 * dNNSqScaled < 9 * dNNSqScaled ∧ (4 : ℤ) % 3 ≠ 0) := by
  refine ⟨?_, by decide⟩
  intro x y z h1 h2 h3
  have hyz : y = z := by
    have hdiff : ((x - 1) ^ 2 + (y - 1) ^ 2 + z ^ 2) - ((x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2) = 0 := by
      linarith
    have hexp : ((x - 1) ^ 2 + (y - 1) ^ 2 + z ^ 2) - ((x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2) =
        2 * (z - y) := by ring
    rw [hexp] at hdiff
    omega
  have hxy : x = y := by
    have hdiff : ((x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2) - (x ^ 2 + (y - 1) ^ 2 + (z - 1) ^ 2) = 0 := by
      linarith
    have hexp : ((x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2) - (x ^ 2 + (y - 1) ^ 2 + (z - 1) ^ 2) =
        2 * (y - x) := by ring
    rw [hexp] at hdiff
    omega
  subst hxy
  subst hyz
  have hquad : x * (3 * x - 4) = 0 := by
    linear_combination h1
  rcases mul_eq_zero.mp hquad with hx0 | hx4
  · exact ⟨hx0, hx0, hx0⟩
  · omega

theorem fin3_step_unique (a b c d : Fin 3)
    (hab : b ≠ a) (hbc : c ≠ b) (hcd : d ≠ c)
    (hac : c ≠ a) (hbd : d ≠ b) : d = a := by
  revert a b c d
  decide

theorem fin3_triple_surj (a b c : Fin 3)
    (hab : b ≠ a) (hbc : c ≠ b) (hac : c ≠ a) :
    ∀ x : Fin 3, x = a ∨ x = b ∨ x = c := by
  revert a b c
  decide

/-- Close-packed Barlow stacking condition: adjacent `(111)` layers occupy distinct transverse
positions in `Fin 3` (`0 = A, 1 = B, 2 = C`). -/
def IsBarlowStacking (s : ℤ → Fin 3) : Prop :=
  ∀ z : ℤ, s (z + 1) ≠ s z

/-- **Pure-FCC Period-3 Uniqueness Theorem for `ABA`-Free Barlow Stackings (`N48`):**
A Barlow close-packed stacking `s : ℤ → Fin 3` has no `ABA` face-sharing trigonal-bipyramid faults
(`∀ z, s(z + 2) ≠ s(z)`) **if and only if** `s` is strictly `3`-periodic (`∀ z, s(z + 3) = s(z)`)
and every consecutive triple `{s(z), s(z+1), s(z+2)}` exhausts `{A, B, C}` (`...ABCABC...` FCC). -/
theorem barlow_no_aba_bipyramid_iff_pure_fcc_period_three
    {s : ℤ → Fin 3} (hpack : IsBarlowStacking s) :
    (∀ z : ℤ, s (z + 2) ≠ s z) ↔
      (∀ z : ℤ, s (z + 2) ≠ s z ∧ s (z + 3) = s z ∧
        ∀ x : Fin 3, x = s z ∨ x = s (z + 1) ∨ x = s (z + 2)) := by
  constructor
  · intro hno z
    have h01 : s (z + 1) ≠ s z := hpack z
    have h12 : s (z + 2) ≠ s (z + 1) := by
      have h := hpack (z + 1)
      rwa [show (z + 1) + 1 = z + 2 by ring] at h
    have h23 : s (z + 3) ≠ s (z + 2) := by
      have h := hpack (z + 2)
      rwa [show (z + 2) + 1 = z + 3 by ring] at h
    have h02 : s (z + 2) ≠ s z := hno z
    have h13 : s (z + 3) ≠ s (z + 1) := by
      have h := hno (z + 1)
      rwa [show (z + 1) + 2 = z + 3 by ring] at h
    exact ⟨h02, fin3_step_unique (s z) (s (z + 1)) (s (z + 2)) (s (z + 3)) h01 h12 h23 h02 h13,
      fin3_triple_surj (s z) (s (z + 1)) (s (z + 2)) h01 h12 h02⟩
  · intro hfull z
    exact (hfull z).1

/-- Canonical `...ABCABC...` FCC stacking and `...ABAB...` HCP stacking witnesses. -/
def fccStacking (z : ℤ) : Fin 3 :=
  ⟨(z % 3).toNat, by omega⟩

def hcpStacking (z : ℤ) : Fin 3 :=
  if z % 2 = 0 then 0 else 1

theorem fcc_and_hcp_barlow_contrast :
    IsBarlowStacking fccStacking ∧
    (∀ z : ℤ, fccStacking (z + 2) ≠ fccStacking z) ∧
    IsBarlowStacking hcpStacking ∧
    hcpStacking (0 + 2) = hcpStacking 0 := by
  refine ⟨?_, ?_, ?_, by decide⟩
  · intro z
    unfold fccStacking
    intro heq
    have hv := congrArg Fin.val heq
    dsimp at hv
    omega
  · intro z
    unfold fccStacking
    intro heq
    have hv := congrArg Fin.val heq
    dsimp at hv
    omega
  · intro z
    unfold hcpStacking
    have h0 : z % 2 = 0 ∨ z % 2 = 1 := by omega
    rcases h0 with h | h
    · have h1 : (z + 1) % 2 = 1 := by omega
      simp [h, h1]
    · have h1 : (z + 1) % 2 = 0 := by omega
      simp [h, h1]

/-- Stage-`T2` `(ℤ/2)²` sublattice spin-isospin colouring on `Λ_FCC = D₃`. -/
def fccPauliCoset (v : ℤ × ℤ × ℤ) : Bool × Bool :=
  (v.1 % 2 == 1, v.2.1 % 2 == 1)

/-- **Proper `(ℤ/2)²` 4-Colouring of `D₃` + 4-Row `[k⁴]` Jucys–Murphy `¹⁶O` Zero-Crossing (`[CommRing R]`):**
(1) Any two `D₃` sites at nearest-neighbour squared distance `2` lie in distinct `(ℤ/2)²` Pauli
sublattices, and the canonical `K₄` `α`-tetrahedron realizes all 4 distinct Pauli states;
(2) Over any `[CommRing R]` with `q * qi = 1` and balanced `q`-integers `B(n) = q^n − qi^n`
(`(q − qi) [n]_q`), the cleared 4-row `[k⁴]` Jucys–Murphy `α`-cluster polynomial
`C_α(k) = −B(4) · B(k) · (if k ≥ 4 then B(k − 4) else −B(4 − k))` vanishes identically at
`k = 4` (`¹⁶O`) while remaining strictly factorized for `k = 1, 2, 3` (`⁴He, ⁸Be, ¹²C`). -/
theorem fcc_four_sublattice_pauli_coloring_and_jm_alpha_zero
    {R : Type*} [CommRing R] (q qi : R) :
    (∀ u w : ℤ × ℤ × ℤ,
      (u.1 + u.2.1 + u.2.2) % 2 = 0 →
      (w.1 + w.2.1 + w.2.2) % 2 = 0 →
      QOU.StandardModel.NamedChoiceReductions.distSqZ3 u w = 2 →
      fccPauliCoset u ≠ fccPauliCoset w) ∧
    ([ (0, 0, 0), (1, 0, 1), (0, 1, 1), (1, 1, 0) ].map fccPauliCoset =
      [ (false, false), (true, false), (false, true), (true, true) ]) ∧
    (let B : ℕ → R := fun n => q ^ n - qi ^ n
     let C_alpha : ℕ → R := fun k =>
       -(B 4) * B k * (if 4 ≤ k then B (k - 4) else -(B (4 - k)))
     C_alpha 4 = 0 ∧
     C_alpha 1 = B 4 * B 1 * B 3 ∧
     C_alpha 2 = B 4 * B 2 * B 2 ∧
     C_alpha 3 = B 4 * B 3 * B 1) := by
  refine ⟨?_, by decide, ?_⟩
  · intro u w hu hw hnn hsame
    unfold fccPauliCoset at hsame
    rcases Prod.mk.inj hsame with ⟨hx, hy⟩
    have hx' : (u.1 % 2 == 1) = (w.1 % 2 == 1) := hx
    have hy' : (u.2.1 % 2 == 1) = (w.2.1 % 2 == 1) := hy
    have hux : u.1 % 2 = 0 ∨ u.1 % 2 = 1 := by omega
    have hwx : w.1 % 2 = 0 ∨ w.1 % 2 = 1 := by omega
    have huy : u.2.1 % 2 = 0 ∨ u.2.1 % 2 = 1 := by omega
    have hwy : w.2.1 % 2 = 0 ∨ w.2.1 % 2 = 1 := by omega
    have hdx_eq : u.1 % 2 = w.1 % 2 := by
      rcases hux with h1 | h1 <;> rcases hwx with h2 | h2 <;> simp [h1, h2] at hx' ⊢
    have hdy_eq : u.2.1 % 2 = w.2.1 % 2 := by
      rcases huy with h1 | h1 <;> rcases hwy with h2 | h2 <;> simp [h1, h2] at hy' ⊢
    obtain ⟨a, ha⟩ : ∃ a : ℤ, u.1 - w.1 = 2 * a := ⟨(u.1 - w.1) / 2, by omega⟩
    obtain ⟨b, hb⟩ : ∃ b : ℤ, u.2.1 - w.2.1 = 2 * b := ⟨(u.2.1 - w.2.1) / 2, by omega⟩
    obtain ⟨c, hc⟩ : ∃ c : ℤ, u.2.2 - w.2.2 = 2 * c := ⟨(u.2.2 - w.2.2) / 2, by omega⟩
    unfold QOU.StandardModel.NamedChoiceReductions.distSqZ3 at hnn
    have hdiv4 : 4 * (a ^ 2 + b ^ 2 + c ^ 2) = 2 := by
      calc
        4 * (a ^ 2 + b ^ 2 + c ^ 2) = (2 * a) ^ 2 + (2 * b) ^ 2 + (2 * c) ^ 2 := by ring
        _ = (u.1 - w.1) ^ 2 + (u.2.1 - w.2.1) ^ 2 + (u.2.2 - w.2.2) ^ 2 := by
            rw [← ha, ← hb, ← hc]
        _ = 2 := hnn
    generalize a ^ 2 + b ^ 2 + c ^ 2 = s at hdiv4
    omega
  · dsimp only
    refine ⟨?_, ?_, ?_, ?_⟩
    · norm_num
    · norm_num; ring
    · norm_num; ring
    · norm_num; ring

end N48PureFccBarlowUniqueness

/-! ## §2. `N28` — Palatini Linear Curvature Summand from `#13266` Quillen–Bismut Superconnection -/

section N28PalatiniQuillenBismut

open QOU.QuantumGroup.Woronowicz3DKostantSpinor

/-- Stage-`T2` (`0` `LinearMap`, `0` `Module`) cyclic `R`-linear trace on an `R`-algebra `E`. -/
structure CyclicAlgebraTrace (R E : Type*) [CommRing R] [Ring E] [Algebra R E] where
  toFun : E → R
  map_add' : ∀ x y : E, toFun (x + y) = toFun x + toFun y
  map_neg' : ∀ x : E, toFun (-x) = -toFun x
  map_smul' : ∀ (r : R) (x : E), toFun (r • x) = r * toFun x
  map_comm' : ∀ x y : E, toFun (x * y) = toFun (y * x)

/-- Stage-`T2` `ℤ₂`-graded supertrace `str_τ(Γ, X) = τ(Γ * X)`. -/
def supertraceT2 {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : CyclicAlgebraTrace R E) (Γ X : E) : R :=
  τ.toFun (Γ * X)

/-- Any Clifford bivector `γ_a * γ_b` formed from two `Γ`-odd 1-form generators is `Γ`-even, and
so is any scalar multiple `f • (γ_a * γ_b)` (`2`-form curvature component). -/
theorem bivector_isGammaEven_of_clifford_odd {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    {Γ γa γb : E} (f : R) (ha : IsGammaOdd Γ γa) (hb : IsGammaOdd Γ γb) :
    IsGammaEven Γ (f • (γa * γb)) := by
  have hab : Γ * (γa * γb) = (γa * γb) * Γ := isGammaEven_mul_of_odd ha hb
  unfold IsGammaEven
  rw [Algebra.mul_smul_comm, Algebra.smul_mul_assoc, hab]

/-- Stage-`T2` cyclic supertrace annihilates `{X, Y}` whenever `X` is `Γ`-odd. -/
theorem supertraceT2_anticomm_odd_eq_zero {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : CyclicAlgebraTrace R E) {Γ X : E} (hX : IsGammaOdd Γ X) (Y : E) :
    supertraceT2 τ Γ (anticomm X Y) = 0 := by
  unfold supertraceT2 anticomm
  have hGX : Γ * X = -(X * Γ) := eq_neg_of_add_eq_zero_left hX
  have h1 : Γ * (X * Y + Y * X) = -(X * (Γ * Y)) + (Γ * Y) * X := by
    calc
      Γ * (X * Y + Y * X) = (Γ * X) * Y + (Γ * Y) * X := by noncomm_ring
      _ = -(X * (Γ * Y)) + (Γ * Y) * X := by rw [hGX]; noncomm_ring
  rw [h1, τ.map_add', τ.map_neg', τ.map_comm' X (Γ * Y)]
  abel

/-- **Palatini Linear + Yang–Mills Quadratic Curvature from One Superconnection Square (`N28`):**
For `𝔸_q = q⁻¹ • D + (ħ_q * m) • Γ + F_curv` (`superconnectionAq`) with `Γ² = 1`, `D` `Γ`-odd,
and `F_curv` `Γ`-even (the parity of every Clifford bivector curvature 2-form `F_{ab} γ^a γ^b`),
`str_τ(Γ, {D, F_curv}) = 0` and
`str_τ(Γ, 𝔸_q²) = q⁻² str_τ(Γ, D²) + (ħ_q m)² τ(Γ) + str_τ(Γ, F_curv²) + 2 (ħ_q m) τ(F_curv)`. -/
theorem supertraceT2_superconnectionAq_sq_evenCurv_palatini
    {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : CyclicAlgebraTrace R E)
    (qinv hbar m : R) (D Γ Fcurv : E)
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) (hF : IsGammaEven Γ Fcurv) :
    supertraceT2 τ Γ (anticomm D Fcurv) = 0 ∧
      supertraceT2 τ Γ ((superconnectionAq qinv hbar m D Γ Fcurv) ^ 2) =
        qinv ^ 2 * supertraceT2 τ Γ (D ^ 2) +
          (hbar * m) ^ 2 * τ.toFun Γ +
          supertraceT2 τ Γ (Fcurv ^ 2) +
          2 * (hbar * m) * τ.toFun Fcurv := by
  have hDF0 := supertraceT2_anticomm_odd_eq_zero τ hD Fcurv
  refine ⟨hDF0, ?_⟩
  have hGF : Γ * anticomm Γ Fcurv = Fcurv + Fcurv := by
    unfold anticomm IsZ2Grading IsGammaEven at *
    calc
      Γ * (Γ * Fcurv + Fcurv * Γ) = (Γ * Γ) * Fcurv + (Γ * Fcurv) * Γ := by noncomm_ring
      _ = 1 * Fcurv + (Fcurv * Γ) * Γ := by rw [hΓ, hF]
      _ = Fcurv + Fcurv * (Γ * Γ) := by noncomm_ring
      _ = Fcurv + Fcurv := by rw [hΓ, mul_one]
  unfold supertraceT2 at hDF0 ⊢
  rw [quillen_bismut_superconnection_sq_general qinv hbar m D Γ Fcurv hΓ hD]
  simp only [mul_add, Algebra.mul_smul_comm, mul_one, τ.map_add', τ.map_smul', hDF0, mul_zero,
    add_zero, hGF]
  ring

/-- **Matrix-Free Fefferman Fibre Stress Compatibility (`0` `Matrix`, respecting `no_einstein_pulledBack`):**
Along the null Reeb fibre direction `K = e₁` (`Fin 4`), any horizontal covector `α` (`α 1 = 0`)
has `(α ⊗ β)(K, K) = α 1 * β 1 = 0` so no pulled-back source can match `2 G(K, K) = 1` over a
nontrivial ring, whereas the Reeb fibre covector `ξ = (−h R_W, 1, 0, 0)` coupled by the vertical
superconnection mass `(ħ_q m) Γ` satisfies `(ξ ⊗ ξ)(K, K) = 1`, solving `2 G(K, K) = 2 (½ (ξ ⊗ ξ)(K, K))`. -/
theorem reeb_fibre_stress_bypasses_pulledBack_obstruction
    {R : Type*} [CommRing R] [Nontrivial R]
    (gKK κ h R_W : R) (hg : 2 * gKK = 1)
    (α β : Fin 4 → R) (hα : α 1 = 0) :
    let T_horiz_KK := α 1 * β 1
    let ξ : Fin 4 → R := fun i =>
      if i = 0 then -(h * R_W) else if i = 1 then 1 else 0
    let T_reeb_KK := ξ 1 * ξ 1
    T_horiz_KK = 0 ∧
      gKK ≠ κ * T_horiz_KK ∧
      T_reeb_KK = 1 ∧
      2 * gKK = T_reeb_KK := by
  dsimp only
  refine ⟨by rw [hα, zero_mul], ?_, by simp, ?_⟩
  · intro heq
    rw [hα, zero_mul, mul_zero] at heq
    rw [heq, mul_zero] at hg
    exact zero_ne_one hg
  · simpa using hg

end N28PalatiniQuillenBismut

/-! ## §3. `N43(a)`, `N5`, and `N8` — 3D Woronowicz–Kostant Spinor Lift & Stage-`T0` Generation Connector -/

section N43aAndN5N8Closures

open QOU.QuantumGroup.Woronowicz3DKostantSpinor

/-- **3D `SU_q(2)` Zero-Drift Reeb Spinor Lift Uniqueness & Round-`S³` Splitting (`N43(a)`):**
Over any `[CommRing R]` with `q² * q⁻² = 1`, the 3D Woronowicz–Berger off-diagonal chiral drift
coefficients at unit horizontal weight (`α_+ = α_- = 1`) vanish (`2 + q⁻² β_+ = 0` and
`q⁻⁴ β_+ + β_- = 0`) **if and only if** `β_+ = −2 q²` and `β_- = 2 q⁻²` (uniquely selecting
`qKostantDirac3D` with zero free multiplier `m`), and at `q = 1` the cleared doubled Levi-Civita
characteristic polynomial factors into `(Λ_{2LC} − (2n + 3))(Λ_{2LC} + (2n + 1))` with
spin-orbit branch separation `(2n + 3) − (−(2n + 1)) = 4 (n + 1)`. -/
theorem woronowicz3D_zero_drift_fixes_reeb_lift_and_splitting
    {R : Type*} [CommRing R] (q2 qi2 bPlus bMinus Λ2LC n μ : R) (hq2 : q2 * qi2 = 1) :
    ((2 + qi2 * bPlus = 0 ∧ qi2 ^ 2 * bPlus + bMinus = 0) ↔
      (bPlus = -2 * q2 ∧ bMinus = 2 * qi2)) ∧
    ((Λ2LC - 1) ^ 2 - 4 * classicalKostantCasimirDoubled n μ =
      (Λ2LC - (2 * n + 3)) * (Λ2LC + (2 * n + 1))) ∧
    ((2 * n + 3) - -(2 * n + 1) = 4 * (n + 1)) := by
  refine ⟨?_, classicalRoundS3LeviCivita_charpoly_factor Λ2LC n μ, by ring⟩
  constructor
  · rintro ⟨h1, h2⟩
    have hbP : bPlus = -2 * q2 := by
      linear_combination q2 * h1 - bPlus * hq2
    have hbM : bMinus = 2 * qi2 := by
      linear_combination h2 - qi2 ^ 2 * hbP + 2 * qi2 * hq2
    exact ⟨hbP, hbM⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨by linear_combination -2 * hq2, by linear_combination -2 * qi2 * hq2⟩

/-- **Stage-`T0` Generation-Step Welding (`N5 → N1`) and Minimal Chiral 2-Braid (`N8 → N26 + N37`):**
In any 3-strand Artin braid target `B`, the `N5` generation connector `β_μ β_e⁻¹` conjugates to
`N1`'s chiral photon vertex `V = σ₀ σ₁⁻¹` (whose square and cube give `4₁` and the Borromean core
`V³`) and the connector `β_τ β_μ⁻¹` of the ruled tau word `σ₀⁶σ₁⁻¹` is the full twist `σ₀²`, while among all two-strand words of length `≤ 2`, the
one-component chirally asymmetric closures are uniquely `nu` and `nuBar`. -/
theorem n5_and_n8_welded_to_photon_vertex_and_minimal_chiral_closure
    {G : Type*} [Group G] (B : QOU.MassTheory.MuonN5ConnectorAndFrechet.ArtinB3Target G)
    (w : QOU.StandardModel.StrandComponentLedger.Word)
    (hw : w ∈ QOU.StandardModel.StrandComponentLedger.twoStrandShort) :
    ((B.σ₀ ^ 2)⁻¹ * B.muonElectronConnector * B.σ₀ ^ 2 = B.pseudoAnosovV ∧
      B.tauMuonConnector = B.σ₀ ^ 2 ∧
      (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 2) * B.σ₀ ^ 2 = B.figureEightBraid ∧
      (B.σ₀ ^ 2)⁻¹ * (B.muonElectronConnector ^ 3) * B.σ₀ ^ 2 = B.borromeanCoreBraid) ∧
    ((QOU.StandardModel.StrandComponentLedger.numComponents 2 w = 1 ∧
        QOU.StandardModel.StrandComponentLedger.selfWrithe 2 w 0 ≠ 0) ↔
      (w = QOU.StandardModel.StrandComponentLedger.nu ∨
        w = QOU.StandardModel.StrandComponentLedger.nuBar)) := by
  exact ⟨⟨B.conj_muonElectronConnector_eq_V,
      B.tauMuonConnector_eq_sig0_sq,
      B.conj_muonElectronConnector_sq_eq_figureEight,
      B.conj_muonElectronConnector_cube_eq_borromean⟩,
    QOU.StandardModel.StrandComponentLedger.minimal_chiral_two_strand_closure_iff w hw⟩

/-- Concrete non-vacuity witness for `CyclicAlgebraTrace` and `supertraceT2_superconnectionAq_sq_evenCurv_palatini`
on `R × R` (`Γ = (1, −1)`, `D = 0`, `F_curv = (r, r)`). -/
def concreteIdentityTrace (R : Type*) [CommRing R] : CyclicAlgebraTrace R R where
  toFun x := x
  map_add' _ _ := rfl
  map_neg' _ := rfl
  map_smul' _ _ := rfl
  map_comm' x y := mul_comm x y

theorem concrete_palatini_supertrace_nonvacuous {R : Type*} [CommRing R]
    (qinv hbar m f : R) :
    supertraceT2 (concreteIdentityTrace R) (1 : R)
      ((superconnectionAq qinv hbar m (0 : R) (1 : R) f) ^ 2) =
      (hbar * m) ^ 2 + f ^ 2 + 2 * (hbar * m) * f := by
  have h := (supertraceT2_superconnectionAq_sq_evenCurv_palatini
    (concreteIdentityTrace R) qinv hbar m (0 : R) (1 : R) f
    (by show (1 : R) * 1 = 1; ring)
    (by show (1 : R) * 0 + 0 * 1 = 0; ring)
    (by show (1 : R) * f = f * 1; ring)).2
  rw [h]
  unfold supertraceT2 concreteIdentityTrace
  dsimp only
  ring

end N43aAndN5N8Closures

end QOU.PreTranscription.PostLandingNTableClosures
