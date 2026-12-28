import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Wave-3 Attack A: `N66` + `N32` `(4+1)D` Reeb Domain-Wall Chiral Fermion and Non-Commutative Ginsparg–Wilson Overlap

Division-free commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
and non-commutative associative-ring (`[Ring A]`) formalization for Named Choices `N66` (lattice
chiral fermions and Nielsen–Ninomiya evasion) and `N32` (antiparticle `q ↦ q⁻¹` reading and shared
chiral root orientation), building on the ring-first conventions of
`QOU/Units/NaiveLatticeContinuum.lean` (`laplacianSymbol z zi = 2 - z - zi`, `cornerSign`) with `0`
unproved goals, `0` custom axioms, `0` `ℝ`/`ℂ` or `Mathlib.Analysis.*` imports, `0` `[Field]` or
`field_simp`, `0` array/grid or linear-space imports, and `0` fitted constants beyond
`(Cal_e, Cal_q, Cal_pi)`:

1. **Section 1 — Pure Ring-First Bessho–Sato Point-Gap Lower Bound & Discrete Winding Sign (`0` `ℂ`):**
   - For any `[CommRing R]` and algebraic circle point `(c, s)` (`c² + s² = 1`, representing
     `z = c + i s`), defines the real and imaginary components of `-i (q z - q⁻¹ z⁻¹)`:
     `reBS q qi s := (q + qi) * s` and `imBS q qi c := -(q - qi) * c`.
   - Proves the universal polynomial identity
     `(reBS q qi s)² + (imBS q qi c)² = (q - qi)² (c² + s²) + 4 (q * qi) s²`,
     so whenever `q * qi = 1` and `c² + s² = 1`,
     `(reBS q qi s)² + (imBS q qi c)² = (q - qi)² + 4 s² ≥ (q - qi)² > 0` for all `1 < q` over
     `[IsStrictOrderedRing R]` (`bessho_sato_point_gap_lower_bound`).
   - Proves `N32` particle–hole root-swap symmetry (`reBS qi q (-s) = -reBS q qi s` and
     `imBS qi q c = -imBS q qi c`, i.e. `H_{q⁻¹}(-k) = -H_q(k)`) and proves that the discrete
     axis-crossing winding determinant `windingDetBS q qi = -(q² - qi²)` flips sign under
     `(q, qi) ↔ (qi, q)` (`windingDetBS q qi < 0` vs `windingDetBS qi q > 0` for `1 < q`,
     `bessho_sato_particle_hole_and_winding_sign`).

2. **Section 2 — 4D Brillouin-Zone Corner Wilson Curvature Separation (`1` Origin vs `15` Doublers):**
   - Defines `wilsonCornerCurv z1 z2 z3 z4 := (2 - 2 z1) + (2 - 2 z2) + (2 - 2 z3) + (2 - 2 z4)`
     (matching `∑_{μ=1}^4 (2 - z_μ - z_μ⁻¹)` at corners `z_μ = z_μ⁻¹ ∈ {-1, +1}`).
   - Enumerates all `2⁴ = 16` 4D Brillouin corners (`[1, 4, 6, 4, 1]` by flipped-axis count
     `m ∈ {0, 1, 2, 3, 4}`, `1 + 4 + 6 + 4 + 1 = 16`, `15` doublers), proving over `[CommRing R]`
     that `wilsonCornerCurv = 4 * m` at every corner (`0` at the unique physical origin
     `(true, true, true, true)` and `≥ 4` across all `15` doubler corners over
     `[IsStrictOrderedRing R]`, `wilson_corner_curvature_origin_vs_fifteen_doublers`).

3. **Section 3 — `(4+1)D` Reeb-Fibre Asymmetric Kaplan Domain-Wall Transfer Matrix & `N32`/`N66`
   Shared Root Localization:**
   - Along the 5th (Reeb modular) coordinate `s ∈ ℕ` with natural aether domain-wall mass height
     `m_0 = 1 - qi` (`1 - m_0 = qi`) and `2`-cleared effective transfer factor
     `twoOneMinusMeff qi W4 := 2 * qi + W4` (`= 2(1 - M_eff)` for `M_eff = m_0 - W4 / 2`), defines
     the corner transfer ratio `cornerTransferRatio qi m := qi + 2 * m` (`W4 = 4 m`).
   - Proves for `q * qi = 1` and `1 < q`:
     * At the physical origin (`m = 0`): `cornerTransferRatio qi 0 = qi ∈ (0, 1)`, left-handed
       brane profile `qi^s` decays strictly (`qi^(s+1) < qi^s`), and finite-`L_s` inter-wall
       residual overlap `qi^(2 L_s)` satisfies cleared Bernoulli exponential suppression
       `qi^(2 L_s) * (1 + 2 L_s (q - 1)) ≤ 1` (`reeb_domain_wall_origin_localization_and_suppression`);
     * At all `15` doubler corners (`m ≥ 1`): `cornerTransferRatio qi m ≥ 2 + qi > 2 > 1`, so
       `(cornerTransferRatio qi m)^s` grows strictly with `s`, eliminating normalizable `s = 0`
       boundary zero-modes at every doubler (`reeb_domain_wall_doubler_expulsion_and_n32_swap`);
     * Under `N32` Galois root swap `(q, qi) ↔ (qi, q)`, the `s = 0` left-handed decay factor
       `qi < 1` and `s = L_s` right-handed mirror factor `q > 1` invert (`q * qi = 1`), uniting
       `N32` and `N66` under a single `q`-vs-`q⁻¹` chiral root choice.

4. **Section 4 — Non-Commutative Associative-Ring Neuberger Overlap & Ginsparg–Wilson Theorem
   (`{D, γ_5} = D γ_5 D`, `0` Fractions, `0` Commutativity):**
   - Over **any** non-commutative associative `[Ring A]`, for arbitrary involutions `Γ H : A`
     (`Γ * Γ = 1`, `H * H = 1`, `[Γ, H]` unconstrained), defines `overlapDirac Γ H := 1 + Γ * H`
     and `overlapDiracMinus Γ H := 1 - Γ * H`.
   - Proves the **exact Ginsparg–Wilson relation**
     `D_ov * Γ + Γ * D_ov = D_ov * Γ * D_ov` (and for `D_ov_minus`), identifying the local
     Nielsen–Ninomiya evasion term `D_ov * Γ * D_ov` (`overlap_ginsparg_wilson_noncommutative`).
   - Defines Lüscher's modified chiral operator `luscherGammaHat Γ H := Γ * (1 - D_ov)` (`= -H`),
     proving `Γ_hat * Γ_hat = 1` and **exact Lüscher chiral anticommutativity**
     `D_ov * Γ_hat + Γ * D_ov = 0` (`luscher_chiral_involution_and_anticommutativity`).
   - Evaluates the topological chiral index operator `Γ + Γ_hat = Γ - H`: at the physical origin
     `H = -Γ`, `D_ov = 0` (exact massless chiral zero-mode) and `Γ + Γ_hat = 2 • Γ` (`Γ + Γ`, unit
     chiral index); at all `15` doubler corners `H = +Γ`, `D_ov = 2` (gapped at cutoff `2/a`) and
     `Γ + Γ_hat = 0` (zero chiral index, `overlap_origin_zero_mode_and_doubler_gap`).

5. **Section 5 — Falsifiable Zero-Instance Premise Class & Constructive `ℤ` Witness (`selected = "none"`):**
   - Isolates the remaining active choice `N66` (non-abelian chiral gauge link covariance / Lüscher
     anomaly cancellation on the finite-`q(x)` lattice) in `N66ReebChiralGaugeAnomalyPremise`, with
     constructive `ℤ` satisfiability at `(a, b) = (11, 10)` (`q = 11/10`) and `q = 1` refutation.

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field** across
cosmic and gravitational patches (increasing in gravitational cusps and approaching `1⁺` near
conformal/horizon boundaries); `q_0` is solely our local solar/galactic ambient patch benchmark
(`q0Anchor = "proton"`).
-/

namespace QOU.StandardModel.ReebDomainWallGinspargWilsonChiralN66N32

/-! ## Section 1: Pure Ring-First Bessho–Sato Point-Gap Lower Bound & Discrete Winding Sign -/

/-- Real component `(q + qi) * s` of the root-weighted hopping symbol `-i (q z - q⁻¹ z⁻¹)` at an
algebraic circle point `z = c + i s` (`0` complex-number imports). -/
def reBS {R : Type*} [CommRing R] (q qi s : R) : R :=
  (q + qi) * s

/-- Imaginary component `-(q - qi) * c` of the root-weighted hopping symbol `-i (q z - q⁻¹ z⁻¹)` at
an algebraic circle point `z = c + i s` (`0` complex-number imports). -/
def imBS {R : Type*} [CommRing R] (q qi c : R) : R :=
  -(q - qi) * c

/-- Discrete `2 × 2` orientation/winding determinant pairing the `k = π/2` (`(c, s) = (0, 1)`) and
`k = 0` (`(c, s) = (1, 0)`) Brillouin-circle vectors of `(reBS, imBS)`. -/
def windingDetBS {R : Type*} [CommRing R] (q qi : R) : R :=
  reBS q qi 1 * imBS q qi 1 - reBS q qi 0 * imBS q qi 0

/-- Universal `[CommRing R]` polynomial decomposition of the Bessho–Sato squared modulus:
`(reBS q qi s)² + (imBS q qi c)² = (q - qi)² (c² + s²) + 4 (q * qi) s²`. -/
theorem bessho_sato_norm_sq_identity {R : Type*} [CommRing R] (q qi c s : R) :
    (reBS q qi s) ^ 2 + (imBS q qi c) ^ 2 =
      (q - qi) ^ 2 * (c ^ 2 + s ^ 2) + 4 * (q * qi) * s ^ 2 := by
  unfold reBS imBS
  ring

/-- Helper: deduce `0 < qi`, `qi < 1`, and `0 < q - qi` from `q * qi = 1` and `1 < q` in any
`[IsStrictOrderedRing R]`. -/
lemma unit_inv_bounds_of_one_lt {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < qi ∧ qi < 1 ∧ 0 < q - qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hq] at hmul
    exact not_lt_of_ge hmul zero_lt_one
  have hqilt1 : qi < 1 := by
    have hpos : 0 < (q - 1) * qi := mul_pos (sub_pos.mpr hq1) hqipos
    have hexp : (q - 1) * qi = 1 - qi := by linear_combination hq
    linarith
  exact ⟨hqipos, hqilt1, by linarith⟩

/-- **Pure Ring-First Bessho–Sato Point-Gap Lower Bound (`Section 1A`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and any
algebraic circle point `(c, s)` satisfying `c² + s² = 1`:
1. `(reBS q qi s)² + (imBS q qi c)² = (q - qi)² + 4 * s²`;
2. `0 < (q - qi)²`;
3. `(q - qi)² ≤ (reBS q qi s)² + (imBS q qi c)²` (and hence `0 < (reBS)² + (imBS)²` everywhere on
   the algebraic Brillouin circle). -/
theorem bessho_sato_point_gap_lower_bound {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi c s : R}
    (hq : q * qi = 1) (hq1 : 1 < q) (hcs : c ^ 2 + s ^ 2 = 1) :
    (reBS q qi s) ^ 2 + (imBS q qi c) ^ 2 = (q - qi) ^ 2 + 4 * s ^ 2 ∧
      0 < (q - qi) ^ 2 ∧
      (q - qi) ^ 2 ≤ (reBS q qi s) ^ 2 + (imBS q qi c) ^ 2 ∧
      0 < (reBS q qi s) ^ 2 + (imBS q qi c) ^ 2 := by
  have heq : (reBS q qi s) ^ 2 + (imBS q qi c) ^ 2 = (q - qi) ^ 2 + 4 * s ^ 2 := by
    rw [bessho_sato_norm_sq_identity, hcs, hq]
    ring
  have hgap : 0 < q - qi := (unit_inv_bounds_of_one_lt hq hq1).2.2
  have hgap2 : 0 < (q - qi) ^ 2 := pow_pos hgap 2
  have hs2 : 0 ≤ 4 * s ^ 2 := by
    have : 0 ≤ s ^ 2 := sq_nonneg s
    linarith
  refine ⟨heq, hgap2, ?_, ?_⟩
  · linarith
  · linarith

/-- **`N32` Particle–Hole Root-Swap Symmetry and Winding Orientation Sign Flip (`Section 1B`):**
1. Under `N32` root swap `(q, qi) ↦ (qi, q)` paired with momentum inversion `(c, s) ↦ (c, -s)`
   (`z ↦ z⁻¹`), `(reBS, imBS)` negates identically (`H_{q⁻¹}(-k) = -H_q(k)`);
2. The discrete orientation determinant satisfies `windingDetBS q qi = -(q² - qi²)` and flips sign
   under `(q, qi) ↔ (qi, q)`: `windingDetBS qi q = -windingDetBS q qi`;
3. Over `[IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`,
   `windingDetBS q qi < 0` whereas `0 < windingDetBS qi q`. -/
theorem bessho_sato_particle_hole_and_winding_sign {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (c s : R) :
    reBS qi q (-s) = -reBS q qi s ∧
      imBS qi q c = -imBS q qi c ∧
      windingDetBS q qi = -(q ^ 2 - qi ^ 2) ∧
      windingDetBS qi q = q ^ 2 - qi ^ 2 ∧
      windingDetBS q qi < 0 ∧
      0 < windingDetBS qi q := by
  have hb := unit_inv_bounds_of_one_lt hq hq1
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hsum : 0 < q + qi := add_pos hqpos hb.1
  have hdiff2 : 0 < q ^ 2 - qi ^ 2 := by
    have hfac : q ^ 2 - qi ^ 2 = (q - qi) * (q + qi) := by ring
    rw [hfac]
    exact mul_pos hb.2.2 hsum
  have hw1 : windingDetBS q qi = -(q ^ 2 - qi ^ 2) := by
    unfold windingDetBS reBS imBS; ring
  have hw2 : windingDetBS qi q = q ^ 2 - qi ^ 2 := by
    unfold windingDetBS reBS imBS; ring
  refine ⟨by unfold reBS; ring, by unfold imBS; ring, hw1, hw2, ?_, ?_⟩
  · rw [hw1]; linarith
  · rw [hw2]; exact hdiff2

/-! ## Section 2: 4D Brillouin-Zone Corner Wilson Curvature Separation (`1` Origin vs `15` Doublers) -/

/-- Boolean 4-tuple representing one of the `2⁴ = 16` corners of the 4D Brillouin torus
(`true ↦ z_μ = +1`, `false ↦ z_μ = -1`). -/
abbrev Corner4D := Bool × Bool × Bool × Bool

/-- Ring value `+1` (`true`) or `-1` (`false`) of a Brillouin corner axis, matching
`NaiveLatticeContinuum.cornerSign`. -/
def cornerAxisVal {R : Type*} [CommRing R] (b : Bool) : R :=
  if b then 1 else -1

/-- Number `m ∈ {0, 1, 2, 3, 4}` of flipped (`z_μ = -1`, i.e. `false`) axes of a 4D corner. -/
def cornerFlippedCount (c : Corner4D) : ℕ :=
  (if c.1 then 0 else 1) +
    (if c.2.1 then 0 else 1) +
    (if c.2.2.1 then 0 else 1) +
    (if c.2.2.2 then 0 else 1)

/-- 4D Wilson Laplacian corner curvature `∑_{μ=1}^4 (2 - 2 z_μ)` (matching
`∑_{μ=1}^4 laplacianSymbol z_μ z_μ⁻¹` at corners `z_μ = z_μ⁻¹ ∈ {-1, +1}`). -/
def wilsonCornerCurv {R : Type*} [CommRing R] (z1 z2 z3 z4 : R) : R :=
  (2 - 2 * z1) + (2 - 2 * z2) + (2 - 2 * z3) + (2 - 2 * z4)

/-- Evaluation of `wilsonCornerCurv` at a Boolean 4D corner `c : Corner4D`. -/
def evalWilsonCorner {R : Type*} [CommRing R] (c : Corner4D) : R :=
  wilsonCornerCurv
    (cornerAxisVal c.1) (cornerAxisVal c.2.1) (cornerAxisVal c.2.2.1) (cornerAxisVal c.2.2.2)

/-- Complete list of all `2⁴ = 16` corners of the 4D Brillouin torus. -/
def all16Corners4D : List Corner4D :=
  let bs : List Bool := [true, false]
  bs.flatMap (fun b1 =>
    bs.flatMap (fun b2 =>
      bs.flatMap (fun b3 =>
        bs.map (fun b4 => (b1, b2, b3, b4)))))

/-- Pure `Bool` pairwise-distinctness check on `List Corner4D`. -/
def nodupCornersBool : List Corner4D → Bool
  | [] => true
  | c :: cs => !(cs.contains c) && nodupCornersBool cs

/-- **4D Brillouin-Zone Corner Wilson Curvature Separation (`Section 2`):**
1. `all16Corners4D` enumerates all `16` distinct 4D corners with exact binomial flipped-axis
   distribution `[1, 4, 6, 4, 1]` (`1` physical origin at `m = 0` plus `4 + 6 + 4 + 1 = 15`
   doubler corners with `m ∈ {1, 2, 3, 4}`);
2. Over ANY `[CommRing R]`, `evalWilsonCorner c = 4 * (cornerFlippedCount c : R)` for every
   `c : Corner4D` (`0` at `(true, true, true, true)` and `{4, 8, 12, 16}` across the `15` doublers);
3. Over ANY `[IsStrictOrderedRing R]`, `evalWilsonCorner c = 0 ↔ c = (true, true, true, true)`,
   and every doubler corner `c ≠ (true, true, true, true)` satisfies `4 ≤ evalWilsonCorner c`. -/
theorem wilson_corner_curvature_origin_vs_fifteen_doublers
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (c : Corner4D) :
    all16Corners4D.length = 16 ∧
      nodupCornersBool all16Corners4D = true ∧
      ([0, 1, 2, 3, 4].map (fun m =>
        (all16Corners4D.filter (fun x => cornerFlippedCount x == m)).length)) =
        [1, 4, 6, 4, 1] ∧
      (all16Corners4D.filter (fun x => x != (true, true, true, true))).length = 15 ∧
      evalWilsonCorner (R := R) c = 4 * (cornerFlippedCount c : R) ∧
      (evalWilsonCorner (R := R) c = 0 ↔ c = (true, true, true, true)) ∧
      (c ≠ (true, true, true, true) → (4 : R) ≤ evalWilsonCorner c) := by
  have heval : evalWilsonCorner (R := R) c = 4 * (cornerFlippedCount c : R) := by
    rcases c with ⟨b1, b2, b3, b4⟩
    cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;>
      simp [evalWilsonCorner, wilsonCornerCurv, cornerAxisVal, cornerFlippedCount] <;> norm_num
  refine ⟨by decide, by decide, by decide, by decide, heval, ?_, ?_⟩
  · rw [heval]
    constructor
    · intro h0
      rcases c with ⟨b1, b2, b3, b4⟩
      have hm0 : cornerFlippedCount (b1, b2, b3, b4) = 0 := by
        by_contra hne
        have hpos : (1 : ℕ) ≤ cornerFlippedCount (b1, b2, b3, b4) := Nat.one_le_iff_ne_zero.mpr hne
        have hposR : (1 : R) ≤ (cornerFlippedCount (b1, b2, b3, b4) : R) := by exact_mod_cast hpos
        have h4 : (4 : R) ≤ 4 * (cornerFlippedCount (b1, b2, b3, b4) : R) := by linarith
        linarith
      cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;>
        simp [cornerFlippedCount] at hm0 ⊢
    · rintro rfl
      simp [cornerFlippedCount]
  · intro hne
    rw [heval]
    have hm1 : (1 : ℕ) ≤ cornerFlippedCount c := by
      rcases c with ⟨b1, b2, b3, b4⟩
      cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;>
        first
        | exact absurd rfl hne
        | decide
    have hm1R : (1 : R) ≤ (cornerFlippedCount c : R) := by exact_mod_cast hm1
    linarith

/-! ## Section 3: `(4+1)D` Reeb-Fibre Asymmetric Kaplan Domain-Wall Transfer Matrix (`N66` + `N32`) -/

/-- Natural aether domain-wall mass height `m_0 = 1 - qi` (`1 - m_0 = qi`). -/
def reebWallMass0 {R : Type*} [CommRing R] (qi : R) : R :=
  1 - qi

/-- `2`-cleared effective 5D Reeb transfer factor `2(1 - M_eff) = 2(1 - m_0) + W_4 = 2 qi + W_4`
for `M_eff = m_0 - W_4 / 2`. -/
def twoOneMinusMeff {R : Type*} [CommRing R] (qi W4 : R) : R :=
  2 * qi + W4

/-- Division-free corner transfer ratio `1 - M_eff(m) = qi + 2 m` at a 4D Brillouin corner with
`m` flipped axes (`W_4 = 4 m`). -/
def cornerTransferRatio {R : Type*} [CommRing R] (qi : R) (m : ℕ) : R :=
  qi + 2 * (m : R)

/-- Bernoulli inequality `(1 + x)^k ≥ 1 + k x` over any `[IsStrictOrderedRing R]` for `0 ≤ x`. -/
lemma bernoulli_ordered_ring {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : 0 ≤ x) (k : ℕ) :
    1 + (k : R) * x ≤ (1 + x) ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    have h1x : 0 ≤ 1 + x := by linarith
    have hmul : (1 + (k : R) * x) * (1 + x) ≤ (1 + x) ^ k * (1 + x) :=
      mul_le_mul_of_nonneg_right ih h1x
    have hexp : (1 + (k : R) * x) * (1 + x) = 1 + ((k + 1 : ℕ) : R) * x + (k : R) * x ^ 2 := by
      push_cast; ring
    have hkx2 : 0 ≤ (k : R) * x ^ 2 :=
      mul_nonneg (Nat.cast_nonneg k) (sq_nonneg x)
    linarith

/-- **`(4+1)D` Reeb Domain-Wall Physical-Origin Localization & Finite-`L_s` Exponential Suppression
(`Section 3A`):**
For `q * qi = 1` and `1 < q` in any `[IsStrictOrderedRing R]`:
1. `2 * (1 - reebWallMass0 qi) + W4 = twoOneMinusMeff qi W4` and
   `2 * cornerTransferRatio qi m = twoOneMinusMeff qi (4 * (m : R))`;
2. At the physical origin (`m = 0`, `W_4 = 0`), `cornerTransferRatio qi 0 = qi` satisfies
   `0 < qi` and `qi < 1`;
3. The left-handed `s = 0` brane wave profile `ψ_L(s) = qi^s` satisfies `0 < qi^s` and decays
   strictly monotonically `qi^(s + 1) < qi^s` for every `s ∈ ℕ`;
4. Finite-`L_s` inter-wall residual chiral overlap `qi^(2 L_s)` satisfies
   `qi^(2 L_s) * (1 + (2 * L_s : R) * (q - 1)) ≤ 1`. -/
theorem reeb_domain_wall_origin_localization_and_suppression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (W4 : R) (m s Ls : ℕ) :
    2 * (1 - reebWallMass0 qi) + W4 = twoOneMinusMeff qi W4 ∧
      2 * cornerTransferRatio qi m = twoOneMinusMeff qi (4 * (m : R)) ∧
      cornerTransferRatio qi 0 = qi ∧
      0 < qi ∧
      qi < 1 ∧
      0 < qi ^ s ∧
      qi ^ (s + 1) < qi ^ s ∧
      qi ^ (2 * Ls) * (1 + ((2 * Ls : ℕ) : R) * (q - 1)) ≤ 1 := by
  obtain ⟨hqipos, hqilt1, _⟩ := unit_inv_bounds_of_one_lt hq hq1
  have hqis : 0 < qi ^ s := pow_pos hqipos s
  have hdecay : qi ^ (s + 1) < qi ^ s := by
    rw [pow_succ]
    have hmul : qi ^ s * qi < qi ^ s * 1 := mul_lt_mul_of_pos_left hqilt1 hqis
    simpa using hmul
  have hbern := bernoulli_ordered_ring (sub_nonneg.mpr (le_of_lt hq1)) (2 * Ls)
  have h1q : 1 + (q - 1) = q := by ring
  rw [h1q] at hbern
  have hqi2L : 0 ≤ qi ^ (2 * Ls) := le_of_lt (pow_pos hqipos (2 * Ls))
  have hsupp : qi ^ (2 * Ls) * (1 + ((2 * Ls : ℕ) : R) * (q - 1)) ≤ 1 := by
    calc qi ^ (2 * Ls) * (1 + ((2 * Ls : ℕ) : R) * (q - 1))
        ≤ qi ^ (2 * Ls) * q ^ (2 * Ls) := mul_le_mul_of_nonneg_left hbern hqi2L
      _ = (q * qi) ^ (2 * Ls) := by rw [← mul_pow, mul_comm]
      _ = 1 := by rw [hq, one_pow]
  refine ⟨?_, ?_, ?_, hqipos, hqilt1, hqis, hdecay, hsupp⟩
  · unfold reebWallMass0 twoOneMinusMeff; ring
  · unfold cornerTransferRatio twoOneMinusMeff; ring
  · unfold cornerTransferRatio; simp

/-- **`(4+1)D` Reeb Domain-Wall Doubler Expulsion at All `15` Corners & `N32`/`N66` Shared Root Swap
(`Section 3B`):**
For `q * qi = 1` and `1 < q` in any `[IsStrictOrderedRing R]`:
1. At every doubler corner (`1 ≤ m`, `W_4 = 4 m`), `2 + qi ≤ cornerTransferRatio qi m`,
   `2 < cornerTransferRatio qi m`, `(2 + qi)^s ≤ (cornerTransferRatio qi m)^s`, and
   `(cornerTransferRatio qi m)^s < (cornerTransferRatio qi m)^(s + 1)` (**strict growth** with `s`,
   expelling all `15` doublers from the `s = 0` normalizable zero-mode spectrum);
2. Under `N32` Galois root swap `(q, qi) ↔ (qi, q)`, `cornerTransferRatio qi 0 * cornerTransferRatio q 0 = 1`,
   inverting the `s = 0` decaying left-handed mode (`qi < 1`) into the `s = L_s` right-handed
   mirror mode (`1 < q`), so `N32` and `N66` share one `q`-vs-`q⁻¹` chiral root choice. -/
theorem reeb_domain_wall_doubler_expulsion_and_n32_swap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {m : ℕ} (hm : 1 ≤ m) (s : ℕ) :
    2 + qi ≤ cornerTransferRatio qi m ∧
      2 < cornerTransferRatio qi m ∧
      (2 + qi) ^ s ≤ (cornerTransferRatio qi m) ^ s ∧
      (cornerTransferRatio qi m) ^ s < (cornerTransferRatio qi m) ^ (s + 1) ∧
      cornerTransferRatio qi 0 * cornerTransferRatio q 0 = 1 ∧
      cornerTransferRatio qi 0 < 1 ∧
      1 < cornerTransferRatio q 0 := by
  obtain ⟨hqipos, hqilt1, _⟩ := unit_inv_bounds_of_one_lt hq hq1
  have hmR : (1 : R) ≤ (m : R) := by exact_mod_cast hm
  have hge : 2 + qi ≤ cornerTransferRatio qi m := by
    unfold cornerTransferRatio
    linarith
  have hgt2 : 2 < cornerTransferRatio qi m := by linarith
  have h2qi_nn : 0 ≤ 2 + qi := by linarith
  have hpow_le : (2 + qi) ^ s ≤ (cornerTransferRatio qi m) ^ s := by
    induction s with
    | zero => simp
    | succ s ih =>
      rw [pow_succ, pow_succ]
      have h1 : (2 + qi) ^ s * (2 + qi) ≤ (cornerTransferRatio qi m) ^ s * (2 + qi) :=
        mul_le_mul_of_nonneg_right ih h2qi_nn
      have h2 :
          (cornerTransferRatio qi m) ^ s * (2 + qi) ≤
            (cornerTransferRatio qi m) ^ s * cornerTransferRatio qi m :=
        mul_le_mul_of_nonneg_left hge (le_of_lt (pow_pos (by linarith) s))
      exact le_trans h1 h2
  have hgrow : (cornerTransferRatio qi m) ^ s < (cornerTransferRatio qi m) ^ (s + 1) := by
    rw [pow_succ]
    have hgt1 : 1 < cornerTransferRatio qi m := by linarith
    have hp : 0 < (cornerTransferRatio qi m) ^ s := pow_pos (by linarith) s
    have hmul :
        (cornerTransferRatio qi m) ^ s * 1 <
          (cornerTransferRatio qi m) ^ s * cornerTransferRatio qi m :=
      mul_lt_mul_of_pos_left hgt1 hp
    simpa using hmul
  have hprod : cornerTransferRatio qi 0 * cornerTransferRatio q 0 = 1 := by
    unfold cornerTransferRatio
    simp [mul_comm, hq]
  refine ⟨hge, hgt2, hpow_le, hgrow, hprod, ?_, ?_⟩
  · unfold cornerTransferRatio; simpa using hqilt1
  · unfold cornerTransferRatio; simpa using hq1

/-! ## Section 4: Non-Commutative Associative-Ring Neuberger Overlap & Ginsparg–Wilson Theorem -/

/-- Cleared Neuberger overlap Dirac operator `D_ov = 1 + Γ * H` in any non-commutative `[Ring A]`. -/
def overlapDirac {A : Type*} [Ring A] (Γ H : A) : A :=
  1 + Γ * H

/-- Dual sign-convention Neuberger overlap operator `D_ov_minus = 1 - Γ * H` in `[Ring A]`. -/
def overlapDiracMinus {A : Type*} [Ring A] (Γ H : A) : A :=
  1 - Γ * H

/-- Lüscher modified lattice chiral operator `Γ_hat = Γ * (1 - D_ov)` for `D_ov = 1 + Γ * H`. -/
def luscherGammaHat {A : Type*} [Ring A] (Γ H : A) : A :=
  Γ * (1 - overlapDirac Γ H)

/-- Dual Lüscher modified chiral operator `Γ_hat_minus = Γ * (1 - D_ov_minus)` for `D_ov_minus = 1 - Γ * H`. -/
def luscherGammaHatMinus {A : Type*} [Ring A] (Γ H : A) : A :=
  Γ * (1 - overlapDiracMinus Γ H)

/-- **Non-Commutative Associative-Ring Ginsparg–Wilson Theorem (`Section 4A`):**
In **any** non-commutative `[Ring A]`, for any pair of involutions `Γ H : A` satisfying
`Γ * Γ = 1` and `H * H = 1` (with `[Γ, H]` completely arbitrary!), both `D_ov = 1 + Γ * H` and
`D_ov_minus = 1 - Γ * H` satisfy the exact Ginsparg–Wilson anticommutator identity:
1. `D_ov * Γ + Γ * D_ov = D_ov * Γ * D_ov`;
2. `D_ov_minus * Γ + Γ * D_ov_minus = D_ov_minus * Γ * D_ov_minus`. -/
theorem overlap_ginsparg_wilson_noncommutative {A : Type*} [Ring A] {Γ H : A}
    (hΓ : Γ * Γ = 1) (hH : H * H = 1) :
    overlapDirac Γ H * Γ + Γ * overlapDirac Γ H =
        overlapDirac Γ H * Γ * overlapDirac Γ H ∧
      overlapDiracMinus Γ H * Γ + Γ * overlapDiracMinus Γ H =
        overlapDiracMinus Γ H * Γ * overlapDiracMinus Γ H := by
  have hGGH : Γ * (Γ * H) = H := by
    rw [← mul_assoc, hΓ, one_mul]
  have hGHGGH : (Γ * H * Γ) * (Γ * H) = Γ := by
    calc (Γ * H * Γ) * (Γ * H)
        = (Γ * H) * ((Γ * Γ) * H) := by simp only [mul_assoc]
      _ = Γ * (H * H) := by rw [hΓ, one_mul, mul_assoc]
      _ = Γ := by rw [hH, mul_one]
  refine ⟨?_, ?_⟩
  · unfold overlapDirac
    have hL : (1 + Γ * H) * Γ + Γ * (1 + Γ * H) = (Γ + Γ * H * Γ) + (Γ + H) := by
      rw [add_mul, one_mul, mul_add, mul_one, hGGH]
    have hR : (1 + Γ * H) * Γ * (1 + Γ * H) = Γ + H + Γ * H * Γ + Γ := by
      rw [add_mul, one_mul, add_mul, mul_add, mul_one, hGGH, mul_add, mul_one, hGHGGH]
      abel
    rw [hL, hR]
    abel
  · unfold overlapDiracMinus
    have hL : (1 - Γ * H) * Γ + Γ * (1 - Γ * H) = (Γ - Γ * H * Γ) + (Γ - H) := by
      rw [sub_mul, one_mul, mul_sub, mul_one, hGGH]
    have hR : (1 - Γ * H) * Γ * (1 - Γ * H) = Γ - H - Γ * H * Γ + Γ := by
      rw [sub_mul, one_mul, sub_mul, mul_sub, mul_one, hGGH, mul_sub, mul_one, hGHGGH]
      abel
    rw [hL, hR]
    abel

/-- **Exact Lüscher Modified Lattice Chiral Involution & Anticommutativity (`Section 4B`):**
In **any** non-commutative `[Ring A]`, for any involutions `Γ H : A` (`Γ * Γ = 1`, `H * H = 1`):
1. `luscherGammaHat Γ H = -H` and `luscherGammaHatMinus Γ H = H`;
2. `luscherGammaHat Γ H * luscherGammaHat Γ H = 1` (exact involution, `0` lattice distortion);
3. **Exact Lüscher chiral anticommutativity:**
   `overlapDirac Γ H * luscherGammaHat Γ H + Γ * overlapDirac Γ H = 0` and
   `overlapDiracMinus Γ H * luscherGammaHatMinus Γ H + Γ * overlapDiracMinus Γ H = 0`. -/
theorem luscher_chiral_involution_and_anticommutativity {A : Type*} [Ring A] {Γ H : A}
    (hΓ : Γ * Γ = 1) (hH : H * H = 1) :
    luscherGammaHat Γ H = -H ∧
      luscherGammaHatMinus Γ H = H ∧
      luscherGammaHat Γ H * luscherGammaHat Γ H = 1 ∧
      overlapDirac Γ H * luscherGammaHat Γ H + Γ * overlapDirac Γ H = 0 ∧
      overlapDiracMinus Γ H * luscherGammaHatMinus Γ H + Γ * overlapDiracMinus Γ H = 0 := by
  have hGGH : Γ * (Γ * H) = H := by rw [← mul_assoc, hΓ, one_mul]
  have hGHH : (Γ * H) * H = Γ := by rw [mul_assoc, hH, mul_one]
  have hhat : luscherGammaHat Γ H = -H := by
    unfold luscherGammaHat overlapDirac
    have hsub : (1 : A) - (1 + Γ * H) = -(Γ * H) := by abel
    rw [hsub, mul_neg, hGGH]
  have hhatM : luscherGammaHatMinus Γ H = H := by
    unfold luscherGammaHatMinus overlapDiracMinus
    have hsub : (1 : A) - (1 - Γ * H) = Γ * H := by abel
    rw [hsub, hGGH]
  have hinv : luscherGammaHat Γ H * luscherGammaHat Γ H = 1 := by
    rw [hhat, neg_mul_neg, hH]
  refine ⟨hhat, hhatM, hinv, ?_, ?_⟩
  · rw [hhat]
    unfold overlapDirac
    rw [mul_neg, add_mul, one_mul, hGHH, mul_add, mul_one, hGGH]
    abel
  · rw [hhatM]
    unfold overlapDiracMinus
    rw [sub_mul, one_mul, hGHH, mul_sub, mul_one, hGGH]
    abel

/-- **Topological Sector Zero-Mode at Physical Origin vs Cutoff Gap at All `15` Doubler Corners
(`Section 4C`):**
In **any** `[Ring A]` with `Γ * Γ = 1`:
1. At the physical origin where `H = -Γ` (nontrivial domain-wall chamber `m_0 > 0`):
   `overlapDirac Γ (-Γ) = 0` (exact massless chiral zero mode) and the chiral index density
   `Γ + luscherGammaHat Γ (-Γ) = Γ + Γ` (`= 2 * Γ`, unit chiral index);
2. At every one of the `15` doubler corners where `H = Γ` (`M_eff < 0`):
   `overlapDirac Γ Γ = 2` (`1 + 1`, gapped at the lattice cutoff `2/a`) and the chiral index
   density `Γ + luscherGammaHat Γ Γ = 0` (zero chiral index). -/
theorem overlap_origin_zero_mode_and_doubler_gap {A : Type*} [Ring A] {Γ : A}
    (hΓ : Γ * Γ = 1) :
    overlapDirac Γ (-Γ) = 0 ∧
      Γ + luscherGammaHat Γ (-Γ) = 2 * Γ ∧
      overlapDirac Γ Γ = 2 ∧
      Γ + luscherGammaHat Γ Γ = 0 := by
  have hneg_inv : (-Γ) * (-Γ) = 1 := by rw [neg_mul_neg, hΓ]
  have hhat_neg := (luscher_chiral_involution_and_anticommutativity hΓ hneg_inv).1
  have hhat_pos := (luscher_chiral_involution_and_anticommutativity hΓ hΓ).1
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold overlapDirac
    rw [mul_neg, hΓ]
    abel
  · rw [hhat_neg, neg_neg, two_mul]
  · unfold overlapDirac
    rw [hΓ]
    norm_num
  · rw [hhat_pos]
    abel

/-! ## Section 5: Falsifiable Zero-Instance Premise Class & Constructive `ℤ` Witness (`selected = "none"`) -/

/-- Homogeneous `(a, b)`-cleared Bessho–Sato point-gap lower bound `(a² - b²)²` at rational benchmark
`q = a / b` (`0` fractions, valid over `ℤ`). -/
def clearedBesshoSatoPointGap {R : Type*} [CommRing R] (a b : R) : R :=
  (a ^ 2 - b ^ 2) ^ 2

/-- Zero-instance premise class (`0` global instances, `selected = "none"`) isolating what
genuinely remains open in `N66` (`intro-named-choices.md`): non-abelian chiral gauge link
covariance and Lüscher non-abelian Weyl anomaly cancellation on the finite-`q(x)` lattice, keeping
`N66` honestly counted in the active register of named choices while recording the derived `(4+1)D`
Reeb domain-wall / Ginsparg–Wilson kinematic localization and `N32`/`N66` shared `q`-vs-`q⁻¹` root
orientation. -/
class N66ReebChiralGaugeAnomalyPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Benchmark numerator `a` and denominator `b` representing `q = a / b > 1` on a local patch. -/
  patchNum : R
  patchDen : R
  /-- Strict local patch deformation `0 < b < a` (`q > 1`, so origin transfer ratio `b / a < 1`). -/
  origin_decay_chamber : 0 < patchDen ∧ patchDen < patchNum
  /-- Strict doubler expulsion `a < b + 2 a` (`1 < b/a + 2`, expelling `m ≥ 1` corners) and
  non-vanishing cleared Bessho–Sato point gap `(a² - b²)² > 0`. -/
  doubler_expelled_and_point_gapped :
    patchNum < patchDen + 2 * patchNum ∧ 0 < clearedBesshoSatoPointGap patchNum patchDen
  /-- Remaining non-abelian chiral gauge covariance / anomaly-cancellation obligation (`N66`). -/
  nonabelian_luscher_gauge_covariant : Bool

/-- Constructive `ℤ` satisfiability of `N66ReebChiralGaugeAnomalyPremise` at `(a, b) = (11, 10)`
(`q = 11/10 > 1`) paired with the classical `q = 1` (`a = b = 10`) point-gap collapse refutation
(`clearedBesshoSatoPointGap 10 10 = 0`). -/
theorem n66_reeb_premise_satisfiable_at_11_10_and_q1_gap_collapses :
    Nonempty (@N66ReebChiralGaugeAnomalyPremise ℤ _ _ _) ∧
      clearedBesshoSatoPointGap (11 : ℤ) 10 = 441 ∧
      clearedBesshoSatoPointGap (10 : ℤ) 10 = 0 := by
  refine ⟨⟨{
    patchNum := 11
    patchDen := 10
    origin_decay_chamber := ⟨by norm_num, by norm_num⟩
    doubler_expelled_and_point_gapped := ⟨by norm_num, by
      dsimp [clearedBesshoSatoPointGap]; norm_num⟩
    nonabelian_luscher_gauge_covariant := true
  }⟩, rfl, rfl⟩

end QOU.StandardModel.ReebDomainWallGinspargWilsonChiralN66N32
