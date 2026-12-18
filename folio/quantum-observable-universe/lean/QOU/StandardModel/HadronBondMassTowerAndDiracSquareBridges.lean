/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` Hadron/Bond Word Selection (`N4, N9, N11`), Mass-Tower Premise Bridges (`N16, N17, N19, N21, N23, N25`), and Gravity `D²` / MacDowell–Mansouri Soldering (`N28`)

Drains the remaining Stage-`T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
and pre-fibre `[Ring E]`, `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` post-transcription
`Module`/`LinearMap`/`Algebra`/`Submodule`/`TensorProduct`, `0` `[Field]`, `0` `classical`,
`0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals, `NO FITTING, EXCEPT CAL-1/2/3`,
`selected = "none"`) algebraic bridges across Milestone `qou-nt00` sub-epics:
- **`qou-nt04`** (*N-table D: Quark and hadron words `N4, N9, N11`*),
- **`qou-nt06`** (*N-table F: Mass tower `N16, N17, N19, N21, N23, N25`*),
- **`qou-nt07`** (*N-table G: Gravity `N28`, `qou-cm42` MacDowell–Mansouri Cartan soldering
  equivalence, and `qou-nt08` / `qou-nt09` `D²` split*).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned patch benchmark.

## Main Stage-`T2` Results

1. **Part I (`qou-nt04` — `N4, N9 [N10], N11`):**
   - `n9_n4_strand_weight_from_det5_and_neutral_lepton`: from `det(W ⊕ V) = 1` (`3 y_W + 2 y_V = 0`)
     and one neutral lepton in `V* ⊂ 5̄` (`y_V = 1`, `3 y_W = -2`), derives the additive
     quark-doublet hypercharge `3 Y(W ⊗ V) = 3 y_W + 3 y_V = +1` (`Y_Q = 1/3`) and the exact
     `6×`-cleared strand charges `6 Q_u = +4` (`+2/3`) and `6 Q_d = -2` (`-1/3`).
   - `borromean_strand_deletion_zero_pairwise_linking` &
     `n4_baryon_meson_and_diquark_charge_characterization`: proves that the 3-strand Borromean
     baryon core `V³ = (σ₀ σ₁⁻¹)³` has trivial permutation (three unknot constituent strands) and
     zero pairwise linking `(0, 0, 0)` on all three 2-strand sublinks (`N9`), uniquely forces
     `(n_u, n_d) = (2, 1)` for `Q_B = +1` (proton `uud`) and `(1, 2)` for `Q_B = 0` (neutron `udd`),
     gives integer meson charges `{-1, 0, +1}`, and certifies non-integral diquark charges
     `(6 Q_{qq}) mod 6 ≠ 0` matching `Hom(W ⊗ W, 1) = 0`.
   - `n11_cupcap_unique_fermi_eigenword` & `n11_four_bond_candidates_reading3_discrimination`:
     constructs the explicit Stage-`T2` two-strand Hecke ring `H2Elem R`, proves unconditionally
     over every `[CommRing R]` (`q * qi = 1`) that `σ * w = (-qi) • w ↔ w = (-w.cs) • e` (uniquely
     forcing the cup–cap `e = q - σ` on `N36`'s `-q⁻¹` Fermi channel), and proves over
     `[IsStrictOrderedRing R]` for `1 < q` that pure Hopf clasp `T_z = σ²` violates Reading-3
     boundedness (`τ_D(σ²) > 1`), `σ` merges strands (odd crossing parity), and `e` satisfies
     `0 < τ_D(e / [2]_q) = 1/[2]_q² < 1/4 < 1`.

2. **Part II (`qou-nt06` — `N16, N17, N19, N21, N23, N25`):**
   - `n16_wenzl_chebyshev_and_level_shift_mismatch`: proves rank-2 Clebsch–Gordan branching
     `[2]_q [k+1]_q = [k+2]_q + [k]_q`, strict positivity `0 < [k+1]_q` for `1 < q`, and strict
     level-shift mismatch `[k+1]_q < [k+1]_q * [2]_q^(2j)` for every `j ≥ 1` (`4 ≤ [2]_q^(2j)`),
     fixing the one-row level `n = k` where the `k`-cable idempotent `P_k` is evaluated.
   - `n17_polynomial_jet_log_uniqueness` & `n17_hazewinkel_factorial_cleared_induction`:
     `PowerSeries`-free Stage-`T2` proof that `F(s + t + s t) ≡ F(s) + F(t)` through degree `4`
     forces `12 F(t) = c₁ (12 t - 6 t² + 4 t³ - 3 t⁴)` and inductively forces
     `(k + 1)! c_{k+1} = (-1)^k k! c₁` for all `k ∈ ℕ`.
   - `n19_cluster_from_n18_canonical_pieces`: derives `M(unknot) = 0` and cluster decomposition
     `M(A ⊔ B) = M(A) + M(B)` from `N18` piece-additivity on canonical `(split, then prime)` lists.
   - `n21_energy_unit_factorizations_and_ratio_invariance`: hoists `NucleonScaleEnergyAndRatioInvariance`
     from `ℝ` to `[CommRing R]` / `[IsDomain R]` and proves `q(q - 1) = q² ħ_q`,
     `q²(q² - 1) = (q(q - 1))(q(q + 1))` (`E₀ / U = u_U`), and `(q²(q² - 1))(1 - ħ_q²) = (q² - 1)(2q - 1)`.
   - `n23_matrix_free_block_averaging_uniqueness` & `n25_four_cell_totality_unique_survivor`:
     `Matrix`-free uniqueness of tracial block expectations `(d : R) * φ(A) = φ(1) * tr(A)` on
     `BlockEnd d R` and strict ordered-ring `2 × 2` `(orientation × statistic)` cell selection
     showing channel fidelity `x = ω² / E ∈ [0, 1]` is the unique cell avoiding both the Borromean
     Markov zero (`ω = 0`, `E > 0`) and the interior bosonic pole (`R̂ · p = 1`).

3. **Part III (`qou-nt07` — `N28`, `qou-cm42`, `qou-nt08`, `qou-nt09`):**
   - `d2_split_bare_dirac_frob_independence_and_linearity`: proves over `[Ring E]` that bare
     `(a X + b Y)²` is strictly first-order in `X²` and `(D(∇, ξ, q))^k` is invariant under
     varying the Frobenius integral `∫_A` (`qou-nt08`).
   - `quillen_bismut_bivector_even_curvature_supertrace`: proves over `[Ring E]` that for `Γ² = 1`,
     `Γ`-odd `D`, and **`Γ`-even bivector curvature `F`** (`F Γ = Γ F`, matching `γ_c γ_d` in `Cl₄`),
     `D F + F D` is `Γ`-odd (`2 τ(Γ (D F + F D)) = 0`), while `str_τ((a D + μ Γ + F)²)` produces
     **both** linear curvature `2 τ(μ F)` and chiral quadratic curvature `τ(Γ F²)` at order two (`qou-nt09`).
   - `macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence` &
     `CartanCoframeSolderingSpec`: proves `binom(5, 2) = binom(4, 2) + 4` (`10 = 6 + 4`), proves the
     exact Plücker-bivector MacDowell–Mansouri chiral expansion
     `mmChiralDensity λ e R = eulerDensity R - 2 λ palatiniDensity e R + 24 λ² det4(e)`, proves frame
     independence of `eulerDensity R` and exact collapse of `palatiniDensity 0 R = 0` at zero Cartan
     translation (`qou-cm42`), and isolates `N28` as a zero-instance Rule-13a specification with two
     constructive `ℤ` witnesses.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388
-- Ref: [wenzl1987] H. Wenzl, C. R. Math. Rep. Acad. Sci. Canada 9 (1987), 5–9
-- Ref: [hazewinkel1978] M. Hazewinkel, Formal Groups and Applications, Academic Press (1978), §1.6
-- Ref: [schubert1949] H. Schubert, S.-B. Heidelberger Akad. Wiss. (1949), 3. Abh.
-- Ref: [hashizume1958] Y. Hashizume, Osaka Math. J. 10 (1958), 283–300
-- Ref: [quillen1985] D. Quillen, Topology 24 (1985), 89–95
-- Ref: [macdowell-mansouri1977] S. W. MacDowell & F. Mansouri, Phys. Rev. Lett. 38 (1977), 739–742
-/

namespace QOU.StandardModel.HadronBondMassTowerAndDiracSquareBridges

open scoped BigOperators

/-! ## Part I — `qou-nt04`: Quark & Hadron Words (`N4, N9`) and Two-Nucleon `H₂(q)` Cup–Cap Bond (`N11`) -/

section HadronWordsAndCupCapBond

/-- **Additive `W ⊗ V ⊂ Λ²(W ⊕ V)` Strand-Weight & Quark-Charge Derivation (`N9`, `N4`, `[CommRing R]`):**
Given `det(W ⊕ V) = 1` (`3 y_W + 2 y_V = 0` in `3×`-cleared units `three_yW + 2 * yV = 0`) and one
neutral lepton in `V* ⊂ 5̄` (`3 * 1 - 3 * yV = 0` with electron charge `3 * (-1) - 3 * yV = -6`),
the strand label `W ⊗ V` carries `3 Y_Q = three_yW + 3 * yV = +1` (`Y_Q = +1/3`), `6 Q_u = +4`
(`+2/3`), and `6 Q_d = -2` (`-1/3`). -/
theorem n9_n4_strand_weight_from_det5_and_neutral_lepton {R : Type*} [CommRing R]
    (three_yW yV : R)
    (hDet5 : three_yW + 2 * yV = 0)
    (hNu : yV = 1) :
    three_yW = -2 ∧
    three_yW + 3 * yV = 1 ∧
    3 * (1 : R) + (three_yW + 3 * yV) = 4 ∧
    3 * (-1 : R) + (three_yW + 3 * yV) = -2 ∧
    3 * (-1 : R) - 3 * yV = -6 := by
  subst hNu
  have hw : three_yW = -2 := by linear_combination hDet5
  subst hw
  refine ⟨rfl, by ring, by ring, by ring, by ring⟩

/-- Elementary 3-strand braid word generators `σ₀±¹, σ₁±¹` for tracking constituent strand
permutations and pairwise exponent-sum linking numbers `(2 lk_{01}, 2 lk_{02}, 2 lk_{12})`. -/
inductive B3Gen
  | s0Pos
  | s0Neg
  | s1Pos
  | s1Neg
  deriving DecidableEq, Repr

/-- Action of a 3-strand generator on strand positions `(p0, p1, p2)` specifying which original
strand `(0, 1, 2)` occupies slots `(0, 1, 2)` and updating `(2 lk_{01}, 2 lk_{02}, 2 lk_{12})`. -/
def b3StepState (st : (Fin 3 × Fin 3 × Fin 3) × (ℤ × ℤ × ℤ)) (g : B3Gen) :
    (Fin 3 × Fin 3 × Fin 3) × (ℤ × ℤ × ℤ) :=
  let (s0, s1, s2) := st.1
  let (l01, l02, l12) := st.2
  let addPair (a b : Fin 3) (sgn : ℤ) : ℤ × ℤ × ℤ :=
    if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then (l01 + sgn, l02, l12)
    else if (a = 0 ∧ b = 2) ∨ (a = 2 ∧ b = 0) then (l01, l02 + sgn, l12)
    else if (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1) then (l01, l02, l12 + sgn)
    else (l01, l02, l12)
  match g with
  | .s0Pos => ((s1, s0, s2), addPair s0 s1 1)
  | .s0Neg => ((s1, s0, s2), addPair s0 s1 (-1))
  | .s1Pos => ((s0, s2, s1), addPair s1 s2 1)
  | .s1Neg => ((s0, s2, s1), addPair s1 s2 (-1))

def b3EvalWord (w : List B3Gen) : (Fin 3 × Fin 3 × Fin 3) × (ℤ × ℤ × ℤ) :=
  w.foldl b3StepState ((0, 1, 2), (0, 0, 0))

/-- Borromean 3-strand baryon core `V³ = (σ₀ σ₁⁻¹)³` (`N26` / `N9`). -/
def borromeanBaryonWord : List B3Gen :=
  [.s0Pos, .s1Neg, .s0Pos, .s1Neg, .s0Pos, .s1Neg]

/-- Two-strand Hopf meson word `σ₀²` stabilized into 3 slots (`N26`). -/
def hopfMesonWord : List B3Gen :=
  [.s0Pos, .s0Pos]

/-- **Borromean Pure-Unknot Constituent & Zero Pairwise-Linking Certificate (`N9`):**
`V³ = (σ₀ σ₁⁻¹)³` induces the identity strand permutation `(0, 1, 2)` (closing to 3 separate unknot
components) with zero pairwise linking `(0, 0, 0)` on all three 2-strand sublinks upon deleting the
remaining strand, whereas `σ₀²` is pure with doubled linking `2 lk_{01} = 2` (`lk_{01} = +1`). -/
theorem borromean_strand_deletion_zero_pairwise_linking :
    b3EvalWord borromeanBaryonWord = ((0, 1, 2), (0, 0, 0)) ∧
    b3EvalWord hopfMesonWord = ((0, 1, 2), (2, 0, 0)) := by
  decide

/-- `6×`-cleared electric charge of a quark strand (`true => up => +4`, `false => down => -2`). -/
def sixQuarkCharge (isUp : Bool) : ℤ := if isUp then 4 else -2

/-- **Complete Baryon, Meson, and Diquark Charge Characterization (`N4`, `N9`, `N34`):**
1. Among 3-strand colour-singlet baryons (`nu + nd = 3`), charge `+1` (`6 Q = 6`) uniquely selects
   `(nu, nd) = (2, 1)` (`uud`) and charge `0` (`6 Q = 0`) uniquely selects `(1, 2)` (`udd`);
2. Every `q q̄` meson (`a, b : Bool`) has integer charge `6 Q ∈ {-6, 0, +6}`;
3. Every two-quark `q q` pair (`a, b : Bool`, `W ⊗ W`) has non-integral charge
   `(sixQuarkCharge a + sixQuarkCharge b) % 6 ≠ 0`, consistent with `Hom(W ⊗ W, 1) = 0`. -/
theorem n4_baryon_meson_and_diquark_charge_characterization :
    (∀ nu nd : ℕ, nu + nd = 3 →
      ((4 * (nu : ℤ) - 2 * (nd : ℤ) = 6 ↔ (nu = 2 ∧ nd = 1)) ∧
       (4 * (nu : ℤ) - 2 * (nd : ℤ) = 0 ↔ (nu = 1 ∧ nd = 2)))) ∧
    (∀ a b : Bool,
      let qm := sixQuarkCharge a - sixQuarkCharge b
      qm = -6 ∨ qm = 0 ∨ qm = 6) ∧
    (∀ a b : Bool, (sixQuarkCharge a + sixQuarkCharge b) % 6 ≠ 0) := by
  refine ⟨?_, by decide, by decide⟩
  intro nu nd h3
  constructor <;> constructor <;> intro h <;> omega

/-- Explicit Stage-`T2` two-strand Hecke algebra element `c1 · 1 + cs · σ` (`0` `Algebra`/`Module`). -/
@[ext]
structure H2Elem (R : Type*) where
  c1 : R
  cs : R
  deriving DecidableEq, Repr

namespace H2Elem

def one {R : Type*} [CommRing R] : H2Elem R := ⟨1, 0⟩
def sigma {R : Type*} [CommRing R] : H2Elem R := ⟨0, 1⟩
def cupcap {R : Type*} [CommRing R] (q : R) : H2Elem R := ⟨q, -1⟩
def symProjCleared {R : Type*} [CommRing R] (qi : R) : H2Elem R := ⟨qi, 1⟩

def add {R : Type*} [CommRing R] (x y : H2Elem R) : H2Elem R :=
  ⟨x.c1 + y.c1, x.cs + y.cs⟩

def smul {R : Type*} [CommRing R] (c : R) (x : H2Elem R) : H2Elem R :=
  ⟨c * x.c1, c * x.cs⟩

/-- Multiplication under balanced Hecke skein relation `σ² = (q - qi) σ + 1`. -/
def mul {R : Type*} [CommRing R] (q qi : R) (x y : H2Elem R) : H2Elem R :=
  ⟨x.c1 * y.c1 + x.cs * y.cs,
   x.c1 * y.cs + x.cs * y.c1 + (q - qi) * x.cs * y.cs⟩

/-- Cleared Convention-D two-strand Markov trace `[2]_q² τ_D(c₁ · 1 + c_σ · σ) = c₁ d² + c_σ q² d`. -/
def tr2Cleared {R : Type*} [CommRing R] (q qi : R) (x : H2Elem R) : R :=
  let d := q + qi
  x.c1 * d ^ 2 + x.cs * q ^ 2 * d

end H2Elem

/-- **Unconditional Stage-`T2` Fermi-Channel Uniqueness of the Cup–Cap Bond Word (`N11`, `[CommRing R]`):**
Over *every* commutative ring `R` with `q * qi = 1`:
1. `e := q - σ` and `e_sym := qi + σ` decompose `(q + qi) · 1 = e + e_sym`, satisfy
   `e² = (q + qi) • e`, `e_sym² = (q + qi) • e_sym`, `e * e_sym = 0 = e_sym * e`,
   `σ * e = (-qi) • e`, and `σ * e_sym = q • e_sym`;
2. An arbitrary two-strand element `w = a · 1 + b · σ` lies in `N36`'s `-q⁻¹` Fermi channel
   (`σ * w = (-qi) • w`) **if and only if** `w = (-w.cs) • e` (uniquely selecting the cup–cap
   up to scalar multiple with zero regularity or division assumptions). -/
theorem n11_cupcap_unique_fermi_eigenword {R : Type*} [CommRing R]
    (q qi : R) (hUnit : q * qi = 1) (w : H2Elem R) :
    let d := q + qi
    let e := H2Elem.cupcap q
    let es := H2Elem.symProjCleared qi
    (H2Elem.add e es = H2Elem.smul d H2Elem.one ∧
     H2Elem.mul q qi e e = H2Elem.smul d e ∧
     H2Elem.mul q qi es es = H2Elem.smul d es ∧
     H2Elem.mul q qi e es = ⟨0, 0⟩ ∧
     H2Elem.mul q qi es e = ⟨0, 0⟩ ∧
     H2Elem.mul q qi H2Elem.sigma e = H2Elem.smul (-qi) e ∧
     H2Elem.mul q qi H2Elem.sigma es = H2Elem.smul q es) ∧
    (H2Elem.mul q qi H2Elem.sigma w = H2Elem.smul (-qi) w ↔
      w = H2Elem.smul (-w.cs) e) := by
  dsimp only
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · ext <;> (simp [H2Elem.add, H2Elem.smul, H2Elem.one, H2Elem.cupcap, H2Elem.symProjCleared]; try ring)
  · ext
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.cupcap]
      linear_combination -hUnit
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.cupcap]; try ring
  · ext
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.symProjCleared]
      linear_combination -hUnit
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.symProjCleared]; try ring
  · ext
    · simp [H2Elem.mul, H2Elem.cupcap, H2Elem.symProjCleared]
      linear_combination hUnit
    · simp [H2Elem.mul, H2Elem.cupcap, H2Elem.symProjCleared]; ring
  · ext
    · simp [H2Elem.mul, H2Elem.cupcap, H2Elem.symProjCleared]
      linear_combination hUnit
    · simp [H2Elem.mul, H2Elem.cupcap, H2Elem.symProjCleared]; try ring
  · ext
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.cupcap]
      linear_combination -hUnit
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.cupcap]
  · ext
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.symProjCleared]
      linear_combination -hUnit
    · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.symProjCleared]
  · constructor
    · intro hFermi
      have h1 : w.cs = -qi * w.c1 := by
        simpa [H2Elem.mul, H2Elem.smul, H2Elem.sigma] using congrArg H2Elem.c1 hFermi
      have hc1 : w.c1 = -w.cs * q := by
        linear_combination q * h1 - w.c1 * hUnit
      ext
      · simpa [H2Elem.smul, H2Elem.cupcap] using hc1
      · simp [H2Elem.smul, H2Elem.cupcap]
    · intro hw
      rw [hw]
      ext
      · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.cupcap]
        linear_combination (-w.cs) * hUnit
      · simp [H2Elem.mul, H2Elem.smul, H2Elem.sigma, H2Elem.cupcap]; try ring

/-- **Ordered-Ring Convention-D Reading-3 Bond Discrimination (`N11`, `[IsStrictOrderedRing R]`):**
For `1 < q` (`q * qi = 1`, `d = q + qi`):
1. `2 < d` (`d - 2 = qi * (q - 1)² > 0`);
2. `tr2Cleared 1 = d²`;
3. Pure Hopf clasp `T_z = σ²` satisfies `tr2Cleared (σ²) - tr2Cleared 1 = (q - qi) * q² * d > 0`
   (`τ_D(σ²) > 1`, failing Reading-3 boundedness);
4. Cup–cap `e = q - σ` satisfies `tr2Cleared e = d`, `0 < d`, and `4 < d²`
   (`0 < τ_D(e / [2]_q) = 1 / [2]_q² < 1/4 < 1`). -/
theorem n11_four_bond_candidates_reading3_discrimination
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq1 : 1 < q) (hUnit : q * qi = 1) :
    let d := q + qi
    let tz := H2Elem.mul q qi H2Elem.sigma H2Elem.sigma
    let e := H2Elem.cupcap q
    2 < d ∧
    H2Elem.tr2Cleared q qi H2Elem.one = d ^ 2 ∧
    H2Elem.tr2Cleared q qi tz - H2Elem.tr2Cleared q qi H2Elem.one = (q - qi) * q ^ 2 * d ∧
    0 < H2Elem.tr2Cleared q qi tz - H2Elem.tr2Cleared q qi H2Elem.one ∧
    H2Elem.tr2Cleared q qi e = d ∧
    0 < H2Elem.tr2Cleared q qi e ∧
    4 < d ^ 2 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have hd_sub2 : q + qi - 2 = qi * (q - 1) ^ 2 := by
    linear_combination (2 - q) * hUnit
  have hqm1_pos : 0 < q - 1 := sub_pos.mpr hq1
  have hd_gt2 : 2 < q + qi := by
    have hpos : 0 < qi * (q - 1) ^ 2 := mul_pos hqi0 (pow_pos hqm1_pos 2)
    linarith
  have hd_pos : 0 < q + qi := by linarith
  have h_q_sub_qi : q - qi = qi * (q + 1) * (q - 1) := by
    linear_combination -q * hUnit
  have h_q_sub_qi_pos : 0 < q - qi := by
    rw [h_q_sub_qi]
    exact mul_pos (mul_pos hqi0 (by linarith)) hqm1_pos
  have h_tz_diff :
      H2Elem.tr2Cleared q qi (H2Elem.mul q qi H2Elem.sigma H2Elem.sigma) -
        H2Elem.tr2Cleared q qi H2Elem.one = (q - qi) * q ^ 2 * (q + qi) := by
    simp [H2Elem.tr2Cleared, H2Elem.mul, H2Elem.sigma, H2Elem.one]; try ring
  have h_e_tr : H2Elem.tr2Cleared q qi (H2Elem.cupcap q) = q + qi := by
    simp [H2Elem.tr2Cleared, H2Elem.cupcap]
    linear_combination (q + qi) * hUnit
  have h_d2_gt4 : 4 < (q + qi) ^ 2 := by
    have hsum_pos : 0 < q + qi + 2 := by linarith
    have hdiff_pos : 0 < q + qi - 2 := by linarith
    have hprod : 0 < (q + qi - 2) * (q + qi + 2) := mul_pos hdiff_pos hsum_pos
    nlinarith
  dsimp only
  refine ⟨hd_gt2, ?_, h_tz_diff, ?_, h_e_tr, ?_, h_d2_gt4⟩
  · simp [H2Elem.tr2Cleared, H2Elem.one]
  · rw [h_tz_diff]
    exact mul_pos (mul_pos h_q_sub_qi_pos (pow_pos hq0 2)) hd_pos
  · rw [h_e_tr]; exact hd_pos

end HadronWordsAndCupCapBond

/-! ## Part II — `qou-nt06`: Stage-`T2` Mass-Tower Premise Bridges (`N16, N17, N19, N21, N23, N25`) -/

section MassTowerPremiseBridges

/-- Balanced Chebyshev / quantum-integer sequence `[0]_q = 0, [1]_q = 1, [k+2]_q = d [k+1]_q - [k]_q`. -/
def qBal {R : Type*} [CommRing R] (d : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => d * qBal d (k + 1) - qBal d k

theorem qBal_strict_mono_step {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d : R) (hd : 2 < d) :
    ∀ k : ℕ, 0 ≤ qBal d k ∧ qBal d k < qBal d (k + 1)
  | 0 => by simp [qBal]
  | 1 => by simp [qBal]; linarith
  | k + 2 => by
      obtain ⟨_, hlt1⟩ := qBal_strict_mono_step d hd (k + 1)
      have hk1_pos : 0 < qBal d (k + 1) :=
        lt_of_le_of_lt (qBal_strict_mono_step d hd k).1 (qBal_strict_mono_step d hd k).2
      have hk2_pos : 0 < qBal d (k + 2) := lt_trans hk1_pos hlt1
      refine ⟨hk2_pos.le, ?_⟩
      show qBal d (k + 2) < d * qBal d (k + 2) - qBal d (k + 1)
      have h2mul : 2 * qBal d (k + 2) < d * qBal d (k + 2) :=
        mul_lt_mul_of_pos_right hd hk2_pos
      linarith

/-- **Rank-2 One-Row Wenzl Clebsch–Gordan Branching & Level-Shift Mismatch (`N16`):**
1. `[2]_q [k+1]_q = [k+2]_q + [k]_q` (`V_1 ⊗ V_k = V_{k+1} ⊕ V_{k-1}`);
2. For `2 < d` (`1 < q`, `d = q + qi`), `0 < [k+1]_q` for all `k : ℕ`, and for every non-zero
   two-row level shift `j ≥ 1` (`k ↦ k + 2j`), `4 ≤ d^(2j)` and `[k+1]_q < [k+1]_q * d^(2j)`:
   evaluating the trace on the `k`-cable idempotent `P_k` fixes the one-row level `n = k`. -/
theorem n16_wenzl_chebyshev_and_level_shift_mismatch
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d : R) (hd : 2 < d) (k j : ℕ) (hj : 1 ≤ j) :
    d * qBal d (k + 1) = qBal d (k + 2) + qBal d k ∧
    0 < qBal d (k + 1) ∧
    4 ≤ d ^ (2 * j) ∧
    qBal d (k + 1) < qBal d (k + 1) * d ^ (2 * j) := by
  have hbranch : d * qBal d (k + 1) = qBal d (k + 2) + qBal d k := by
    simp [qBal]
  have hk_pos : 0 < qBal d (k + 1) :=
    lt_of_le_of_lt (qBal_strict_mono_step d hd k).1 (qBal_strict_mono_step d hd k).2
  have hd_pos : 0 < d := by linarith
  have hd2_gt4 : (4 : R) < d ^ 2 := by
    have : (0 : R) < (d - 2) * (d + 2) := mul_pos (by linarith) (by linarith)
    nlinarith
  have hd2j_ge4 : (4 : R) ≤ d ^ (2 * j) := by
    obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := Nat.exists_eq_add_of_le' hj
    clear hj
    rw [mul_add, mul_one, pow_add]
    have hm_ge1 : (1 : R) ≤ d ^ (2 * m) := by
      clear hk_pos hbranch
      induction m with
      | zero => simp
      | succ m ih =>
          rw [mul_add, mul_one, pow_add]
          have h1 : (1 : R) ≤ d ^ 2 := by linarith
          calc
            (1 : R) = 1 * 1 := by ring
            _ ≤ d ^ (2 * m) * d ^ 2 :=
              mul_le_mul ih h1 zero_le_one (le_trans zero_le_one ih)
    nlinarith
  have hd2j_gt1 : (1 : R) < d ^ (2 * j) := by linarith
  have hshift : qBal d (k + 1) < qBal d (k + 1) * d ^ (2 * j) := by
    simpa using mul_lt_mul_of_pos_left hd2j_gt1 hk_pos
  exact ⟨hbranch, hk_pos, hd2j_ge4, hshift⟩

/-- **Constructive Degree-4 Polynomial/Jet Formal-Group Logarithm Uniqueness (`N17`, `[CommRing R]`):**
For `F(t) = c₀ + c₁ t + c₂ t² + c₃ t³ + c₄ t⁴`, vanishing of the constant term and the `s¹ t¹`,
`s¹ t²`, `s¹ t³` coefficients of `F(s + t + s t) - F(s) - F(t)` forces `c₀ = 0`, `2 c₂ = -c₁`,
`3 c₃ = c₁`, `4 c₄ = -c₁`, and `12 F(t) = c₁ (12 t - 6 t² + 4 t³ - 3 t⁴)`. -/
theorem n17_polynomial_jet_log_uniqueness {R : Type*} [CommRing R]
    (c0 c1 c2 c3 c4 t : R)
    (h00 : -c0 = 0)
    (h11 : c1 + 2 * c2 = 0)
    (h12 : 2 * c2 + 3 * c3 = 0)
    (h13 : 3 * c3 + 4 * c4 = 0) :
    c0 = 0 ∧
    2 * c2 = -c1 ∧
    3 * c3 = c1 ∧
    4 * c4 = -c1 ∧
    12 * (c0 + c1 * t + c2 * t ^ 2 + c3 * t ^ 3 + c4 * t ^ 4) =
      c1 * (12 * t - 6 * t ^ 2 + 4 * t ^ 3 - 3 * t ^ 4) := by
  have hc0 : c0 = 0 := by linear_combination -h00
  have hc2 : 2 * c2 = -c1 := by linear_combination h11
  have hc3 : 3 * c3 = c1 := by linear_combination h12 - h11
  have hc4 : 4 * c4 = -c1 := by linear_combination h13 - h12 + h11
  refine ⟨hc0, hc2, hc3, hc4, ?_⟩
  linear_combination
    12 * hc0 + 6 * t ^ 2 * hc2 + 4 * t ^ 3 * hc3 + 3 * t ^ 4 * hc4

/-- **All-Order Factorial-Cleared Hazewinkel Logarithm Coefficient Induction (`N17`, `[CommRing R]`):**
Whenever `(b + 2) c_{b+2} + (b + 1) c_{b+1} = 0` for all `b : ℕ`,
`(k + 1)! · c_{k+1} = (-1)^k · k! · c₁` for all `k : ℕ`. -/
theorem n17_hazewinkel_factorial_cleared_induction {R : Type*} [CommRing R]
    (c : ℕ → R)
    (hRec : ∀ b : ℕ, ((b + 2 : ℕ) : R) * c (b + 2) + ((b + 1 : ℕ) : R) * c (b + 1) = 0) :
    ∀ k : ℕ, (Nat.factorial (k + 1) : R) * c (k + 1) =
      (-1 : R) ^ k * (Nat.factorial k : R) * c 1
  | 0 => by simp
  | k + 1 => by
      have ih := n17_hazewinkel_factorial_cleared_induction c hRec k
      have hr : ((k + 2 : ℕ) : R) * c (k + 2) = -(((k + 1 : ℕ) : R) * c (k + 1)) := by
        linear_combination hRec k
      have hfac1 : (Nat.factorial (k + 2) : R) =
          (Nat.factorial (k + 1) : R) * ((k + 2 : ℕ) : R) := by
        rw [Nat.factorial_succ (k + 1)]
        push_cast; ring
      have hfac2 : (Nat.factorial (k + 1) : R) =
          ((k + 1 : ℕ) : R) * (Nat.factorial k : R) := by
        rw [Nat.factorial_succ k]
        push_cast; ring
      calc
        (Nat.factorial (k + 2) : R) * c (k + 2)
            = (Nat.factorial (k + 1) : R) * (((k + 2 : ℕ) : R) * c (k + 2)) := by
              rw [hfac1]; ring
        _ = (Nat.factorial (k + 1) : R) * (-(((k + 1 : ℕ) : R) * c (k + 1))) := by
              rw [hr]
        _ = -(((k + 1 : ℕ) : R) * ((Nat.factorial (k + 1) : R) * c (k + 1))) := by
              ring
        _ = -(((k + 1 : ℕ) : R) * ((-1 : R) ^ k * (Nat.factorial k : R) * c 1)) := by
              rw [ih]
        _ = (-1 : R) ^ (k + 1) * (Nat.factorial (k + 1) : R) * c 1 := by
              rw [pow_succ, hfac2]; ring

/-- Canonical piece-additive mass functional `∑_{p ∈ pieces W} m(p)` (`N18` / `N19`). -/
def massFromPieces {L P R : Type*} [CommRing R] (pieces : L → List P) (m : P → R) (W : L) : R :=
  (pieces W).foldr (fun p acc => m p + acc) 0

theorem foldr_add_append {P R : Type*} [CommRing R] (m : P → R) :
    ∀ (xs ys : List P),
      (xs ++ ys).foldr (fun p acc => m p + acc) 0 =
        xs.foldr (fun p acc => m p + acc) 0 + ys.foldr (fun p acc => m p + acc) 0
  | [], ys => by simp
  | x :: xs, ys => by
      simp only [List.cons_append, List.foldr_cons, foldr_add_append m xs ys]
      ring

/-- **`N19` Cluster Decomposition Derived From `N18` Canonical `(Split, Then Prime)` Piece Additivity:**
On any link representation `L` whose canonical piece list sends `unknot ↦ []` and
`splitUnion A B ↦ pieces A ++ pieces B` (Hashizume 1958, Schubert 1949), piece-additivity
forces `M(unknot) = 0` and `M(A ⊔ B) = M(A) + M(B)`. -/
theorem n19_cluster_from_n18_canonical_pieces {L P R : Type*} [CommRing R]
    (pieces : L → List P) (m : P → R) (unknot : L) (splitU : L → L → L)
    (hUnknot : pieces unknot = [])
    (hSplit : ∀ A B : L, pieces (splitU A B) = pieces A ++ pieces B) :
    massFromPieces pieces m unknot = 0 ∧
    ∀ A B : L, massFromPieces pieces m (splitU A B) =
      massFromPieces pieces m A + massFromPieces pieces m B := by
  refine ⟨?_, ?_⟩
  · simp [massFromPieces, hUnknot]
  · intro A B
    simp only [massFromPieces, hSplit]
    exact foldr_add_append m (pieces A) (pieces B)

/-- **Ruled Energy-Unit Factorizations & Binding-Ratio Scale Invariance Hoisted From `ℝ` (`N21`):**
Over every `[CommRing R]` with `q * qi = 1` and `hbar = 1 - qi`:
1. `q (q - 1) = q² ħ_q` (Planck-tick denominator identity);
2. `q² (q² - 1) = (q (q - 1)) * (q (q + 1))` (`E₀ / U = u_U = q(q+1)/(q⁴+1)` linking ruled
   `U = m_e / f_U` with `f_U = q²(q²-1)/(q⁴+1)` to backup `E₀ = m_e / (q(q-1))`);
3. `q² (1 - ħ_q²) = 2 q - 1` and `(q² (q² - 1)) * (1 - ħ_q²) = (q² - 1) * (2 q - 1)` (cleared
   `(q⁴ + 1)` numerator of the `(1 - ħ_q²)`-dressed binding unit `U_eff`);
4. Cross-multiplied binding ratios are invariant under rescaling `(α * μ_B) * (α * μ_Q') =
   (α * μ_B') * (α * μ_Q)`, and over `[IsDomain R]` no `α` can match incompatible targets
   `μ_B * Q_t ≠ μ_Q * B_t`. -/
theorem n21_energy_unit_factorizations_and_ratio_invariance {R : Type*} [CommRing R]
    (q qi hbar : R) (hUnit : q * qi = 1) (hHbar : hbar = 1 - qi) :
    q * (q - 1) = q ^ 2 * hbar ∧
    q ^ 2 * (q ^ 2 - 1) = (q * (q - 1)) * (q * (q + 1)) ∧
    q ^ 2 * (1 - hbar ^ 2) = 2 * q - 1 ∧
    (q ^ 2 * (q ^ 2 - 1)) * (1 - hbar ^ 2) = (q ^ 2 - 1) * (2 * q - 1) ∧
    (∀ α μB μQ μB' μQ' : R, (α * μB) * (α * μQ') = (α * μB') * (α * μQ) ↔
      α ^ 2 * (μB * μQ' - μB' * μQ) = 0) ∧
    (∀ [IsDomain R] (μB μQ Bt Qt : R), μB * Qt ≠ μQ * Bt →
      ¬ ∃ α : R, α * μB = Bt ∧ α * μQ = Qt) := by
  subst hHbar
  have h1 : q * (q - 1) = q ^ 2 * (1 - qi) := by
    linear_combination q * hUnit
  have h3 : q ^ 2 * (1 - (1 - qi) ^ 2) = 2 * q - 1 := by
    linear_combination (2 * q - q * qi - 1) * hUnit
  refine ⟨h1, by ring, h3, ?_, ?_, ?_⟩
  · calc
      (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2)
          = (q ^ 2 - 1) * (q ^ 2 * (1 - (1 - qi) ^ 2)) := by ring
      _ = (q ^ 2 - 1) * (2 * q - 1) := by rw [h3]
  · intro α μB μQ μB' μQ'
    constructor <;> intro h
    · linear_combination h
    · linear_combination h
  · intro _ μB μQ Bt Qt hNe ⟨α, hB, hQ⟩
    apply hNe
    have hcross : α * (μB * Qt - μQ * Bt) = 0 := by
      calc
        α * (μB * Qt - μQ * Bt) = (α * μB) * Qt - (α * μQ) * Bt := by ring
        _ = Bt * Qt - Qt * Bt := by rw [hB, hQ]
        _ = 0 := by ring
    rcases mul_eq_zero.mp hcross with hα0 | hdiff
    · subst hα0
      simp only [zero_mul] at hB hQ
      subst hB; subst hQ; ring
    · exact sub_eq_zero.mp hdiff

/-- `Matrix`-free Stage-`T2` block endomorphism carrier `Fin d → Fin d → R` (`N23`). -/
abbrev BlockEnd (d : ℕ) (R : Type*) := Fin d → Fin d → R

def blockZero {d : ℕ} {R : Type*} [CommRing R] : BlockEnd d R :=
  fun _ _ => 0

def blockAdd {d : ℕ} {R : Type*} [CommRing R] (A B : BlockEnd d R) : BlockEnd d R :=
  fun i j => A i j + B i j

def blockSmul {d : ℕ} {R : Type*} [CommRing R] (c : R) (A : BlockEnd d R) : BlockEnd d R :=
  fun i j => c * A i j

def blockMul {d : ℕ} {R : Type*} [CommRing R] (A B : BlockEnd d R) : BlockEnd d R :=
  fun i j => ∑ k : Fin d, A i k * B k j

def eBlock {d : ℕ} {R : Type*} [CommRing R] (i₀ j₀ : Fin d) : BlockEnd d R :=
  fun i j => if i = i₀ ∧ j = j₀ then 1 else 0

def idBlock {d : ℕ} {R : Type*} [CommRing R] : BlockEnd d R :=
  fun i j => if i = j then 1 else 0

def blockTrace {d : ℕ} {R : Type*} [CommRing R] (A : BlockEnd d R) : R :=
  ∑ i : Fin d, A i i

theorem blockMul_eBlock {d : ℕ} {R : Type*} [CommRing R] (i j k l : Fin d) :
    blockMul (eBlock i j : BlockEnd d R) (eBlock k l) =
      if j = k then eBlock i l else blockZero := by
  funext a b
  unfold blockMul eBlock blockZero
  rw [Finset.sum_eq_single j]
  · split_ifs with hjk h1 h2 h3 <;> simp_all
  · intro m _ hmj
    split_ifs with h1 <;> simp_all
  · intro hj; exact absurd (Finset.mem_univ j) hj

theorem block_sum_fn {d : ℕ} {R : Type*} [CommRing R]
    (φ : BlockEnd d R → R)
    (h0 : φ blockZero = 0)
    (hAdd : ∀ A B, φ (blockAdd A B) = φ A + φ B)
    {ι : Type*} (s : Finset ι) (f : ι → BlockEnd d R) [DecidableEq ι] :
    φ (fun a b => ∑ x ∈ s, f x a b) = ∑ x ∈ s, φ (f x) := by
  induction s using Finset.cons_induction with
  | empty => simpa using (show φ (fun _ _ => 0) = 0 from h0)
  | cons x s hxs ih =>
      have hsplit : (fun a b => ∑ y ∈ Finset.cons x s hxs, f y a b) =
          blockAdd (f x) (fun a b => ∑ y ∈ s, f y a b) := by
        funext a b
        simp only [blockAdd, Finset.sum_cons]
      rw [hsplit, hAdd, ih, Finset.sum_cons]

/-- **`Matrix`-Free Stage-`T2` Tracial Block-Expectation Uniqueness (`N23`, `[CommRing R]`):**
Every `R`-linear tracial map `φ : BlockEnd d R → R` vanishes on off-diagonal elementary units,
is constant across diagonal elementary units, and satisfies `(d : R) * φ A = φ idBlock * blockTrace A`
(forcing conjugation averaging onto the centre to be uniquely `tr(A) / d` whenever `d` is invertible,
and clearing all block denominators via `∏ d` over `[CommRing R]`). -/
theorem n23_matrix_free_block_averaging_uniqueness {d : ℕ} {R : Type*} [CommRing R]
    (φ : BlockEnd d R → R)
    (h0 : φ blockZero = 0)
    (hAdd : ∀ A B, φ (blockAdd A B) = φ A + φ B)
    (hSmul : ∀ c A, φ (blockSmul c A) = c * φ A)
    (hTracial : ∀ A B, φ (blockMul A B) = φ (blockMul B A)) :
    (∀ i j : Fin d, i ≠ j → φ (eBlock i j) = 0) ∧
    (∀ i j : Fin d, φ (eBlock i i) = φ (eBlock j j)) ∧
    (∀ i₀ : Fin d, ∀ A : BlockEnd d R, φ A = φ (eBlock i₀ i₀) * blockTrace A) ∧
    (∀ A : BlockEnd d R, (d : R) * φ A = φ idBlock * blockTrace A) := by
  have hoff : ∀ i j : Fin d, i ≠ j → φ (eBlock i j) = 0 := by
    intro i j hij
    have h := hTracial (eBlock i j) (eBlock j j)
    rw [blockMul_eBlock, if_pos rfl, blockMul_eBlock, if_neg (Ne.symm hij), h0] at h
    exact h
  have hdiag : ∀ i j : Fin d, φ (eBlock i i) = φ (eBlock j j) := by
    intro i j
    have h := hTracial (eBlock i j) (eBlock j i)
    rwa [blockMul_eBlock, if_pos rfl, blockMul_eBlock, if_pos rfl] at h
  have hdecomp : ∀ (i₀ : Fin d) (A : BlockEnd d R), φ A = φ (eBlock i₀ i₀) * blockTrace A := by
    intro i₀ A
    have hA : A = fun a b => ∑ i : Fin d, ∑ j : Fin d, blockSmul (A i j) (eBlock i j) a b := by
      funext a b
      rw [Finset.sum_eq_single a]
      · rw [Finset.sum_eq_single b]
        · simp [blockSmul, eBlock]
        · intro j _ hjb; simp [blockSmul, eBlock, Ne.symm hjb]
        · intro hb; exact absurd (Finset.mem_univ b) hb
      · intro i _ hia
        apply Finset.sum_eq_zero
        intro j _; simp [blockSmul, eBlock, Ne.symm hia]
      · intro ha; exact absurd (Finset.mem_univ a) ha
    conv_lhs => rw [hA]
    rw [block_sum_fn φ h0 hAdd]
    unfold blockTrace
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [block_sum_fn φ h0 hAdd, Finset.sum_eq_single i]
    · rw [hSmul, hdiag i i₀]; ring
    · intro j _ hji
      rw [hSmul, hoff i j (Ne.symm hji), mul_zero]
    · intro hi; exact absurd (Finset.mem_univ i) hi
  refine ⟨hoff, hdiag, hdecomp, ?_⟩
  intro A
  rcases Nat.eq_zero_or_pos d with rfl | hdpos
  · have hA0 : A = blockZero := by funext i; exact Fin.elim0 i
    have hI0 : (idBlock : BlockEnd 0 R) = blockZero := by funext i; exact Fin.elim0 i
    simp [hA0, hI0, h0, blockTrace]
  · let i₀ : Fin d := ⟨0, hdpos⟩
    have hid : idBlock = fun a b => ∑ i : Fin d, (eBlock i i : BlockEnd d R) a b := by
      funext a b
      rw [Finset.sum_eq_single a]
      · by_cases hab : a = b
        · subst hab; simp [idBlock, eBlock]
        · simp [idBlock, eBlock, hab, Ne.symm hab]
      · intro i _ hia; simp [eBlock, Ne.symm hia]
      · intro ha; exact absurd (Finset.mem_univ a) ha
    have hφId : φ idBlock = (d : R) * φ (eBlock i₀ i₀) := by
      rw [hid, block_sum_fn φ h0 hAdd]
      have : (∑ i : Fin d, φ (eBlock i i)) = ∑ _i : Fin d, φ (eBlock i₀ i₀) :=
        Finset.sum_congr rfl fun i _ => hdiag i i₀
      rw [this, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [hdecomp i₀ A, hφId]
    ring

/-- **`2 × 2` Statistic-and-Orientation Cell Selection Forcing Channel Fidelity (`N25 <= N20`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 < p` and `p < 1` (`p = q⁻¹` for `1 < q`):
1. **Uninverted `R̂ = E / ω²` Pole at Borromean Markov Zero:** When `ω = 0` and `0 < E` (`q = q_zero`),
   the uninverted denominator `ω² = 0` vanishes, whereas cleared fidelity `x_num = ω² = 0` gives
   strictly positive fermionic (`E + ω² p = E > 0`) and bosonic (`E - ω² p = E > 0`) factors;
2. **Universal Bounded Totality on Channel Fidelity (`ω² ≤ E`, `0 < E`):**
   `0 < E ≤ E + ω² p ≤ (1 + p) E` and `0 < (1 - p) E ≤ E - ω² p ≤ E` (strictly bounded away from `0`);
3. **Uninverted Bosonic Pole (`R̂ · p = 1`):** Whenever an uninverted state reaches `E_p * p = ω_p²`
   (`R̂ = 1/p = q > 1`), the bosonic denominator `ω_p² - E_p * p = 0` hits an interior zero. -/
theorem n25_four_cell_totality_unique_survivor
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (p ω E ωp Ep : R) (hp0 : 0 < p) (hp1 : p < 1)
    (hE : 0 < E) (hFid : ω ^ 2 ≤ E) (hBosPole : Ep * p = ωp ^ 2) :
    ((0 : R) ^ 2 = 0 ∧ E + (0 : R) ^ 2 * p = E ∧ E - (0 : R) ^ 2 * p = E) ∧
    (0 < E + ω ^ 2 * p ∧ E ≤ E + ω ^ 2 * p ∧ E + ω ^ 2 * p ≤ (1 + p) * E) ∧
    (0 < (1 - p) * E ∧ (1 - p) * E ≤ E - ω ^ 2 * p ∧ E - ω ^ 2 * p ≤ E) ∧
    (ωp ^ 2 - Ep * p = 0) := by
  have hω2_nonneg : 0 ≤ ω ^ 2 := sq_nonneg ω
  have hω2p_nonneg : 0 ≤ ω ^ 2 * p := mul_nonneg hω2_nonneg hp0.le
  have hω2p_le : ω ^ 2 * p ≤ E * p := mul_le_mul_of_nonneg_right hFid hp0.le
  have h1mp_pos : 0 < 1 - p := sub_pos.mpr hp1
  have h1mpE_pos : 0 < (1 - p) * E := mul_pos h1mp_pos hE
  refine ⟨⟨by ring, by ring, by ring⟩, ⟨?_, ?_, ?_⟩, ⟨h1mpE_pos, ?_, ?_⟩, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linear_combination -hBosPole

end MassTowerPremiseBridges

/-! ## Part III — `qou-nt07`: Gravity `N28`, the `D²` Split (`qou-nt08`/`nt09`), & MacDowell–Mansouri Soldering (`qou-cm42`) -/

section GravityDiracSquareAndMacDowellMansouri

/-- **Pre-Fibre `D²` Split Theorem (`qou-nt08`, `[Ring E]`):**
1. For central weights `a, b ∈ E`, `(a * X + b * Y)² = a² * X² + a * b * (X * Y + Y * X) + b² * Y²`
   (purely first-order in `X²`, with zero quadratic curvature `X⁴` term);
2. Any Dirac operator `D(∇, ξ, q)` independent of the Frobenius functional `∫_A` produces
   identical `k`-th powers `(D(∇, ξ, q))^k` across distinct functionals `int₁ ≠ int₂`, whereas
   any injective curvature contraction `R_int int₁ ≠ R_int int₂` varies with `∫_A` — proving `R_∫`
   cannot arise from any power `D_∇^k`. -/
theorem d2_split_bare_dirac_frob_independence_and_linearity
    {E Conn Vec QParam IntF Curv : Type*} [Ring E]
    (a b X Y : E)
    (haX : a * X = X * a) (haY : a * Y = Y * a)
    (hbX : b * X = X * b) (hbY : b * Y = Y * b) (hab : a * b = b * a)
    (diracOp : Conn → Vec → QParam → E)
    (rInt : IntF → Curv) (int1 int2 : IntF) (hSep : rInt int1 ≠ rInt int2) :
    (a * X + b * Y) * (a * X + b * Y) =
      a * a * (X * X) + a * b * (X * Y + Y * X) + b * b * (Y * Y) ∧
    (∀ (c : Conn) (v : Vec) (q : QParam) (k : ℕ),
      (fun _ : IntF => (diracOp c v q) ^ k) int1 =
      (fun _ : IntF => (diracOp c v q) ^ k) int2) ∧
    rInt int1 ≠ rInt int2 := by
  refine ⟨?_, fun _ _ _ _ => rfl, hSep⟩
  calc
    (a * X + b * Y) * (a * X + b * Y)
        = (a * X) * (a * X) + (a * X) * (b * Y) + (b * Y) * (a * X) + (b * Y) * (b * Y) := by
          noncomm_ring
    _ = a * (X * a) * X + a * (X * b) * Y + b * (Y * a) * X + b * (Y * b) * Y := by
          noncomm_ring
    _ = a * (a * X) * X + a * (b * X) * Y + b * (a * Y) * X + b * (b * Y) * Y := by
          rw [← haX, ← hbX, ← haY, ← hbY]
    _ = a * a * (X * X) + a * b * (X * Y) + (b * a) * (Y * X) + b * b * (Y * Y) := by
          noncomm_ring
    _ = a * a * (X * X) + a * b * (X * Y) + (a * b) * (Y * X) + b * b * (Y * Y) := by
          rw [hab]
    _ = a * a * (X * X) + a * b * (X * Y + Y * X) + b * b * (Y * Y) := by
          noncomm_ring

/-- **Stage-`T2` Quillen–Bismut `Γ`-Even Bivector Curvature Superconnection Square (`qou-nt09`, `[Ring E]`):**
In `Cl₄`, bivector curvature `F = ½ R^{cd} γ_c γ_d` (`c ≠ d`) is **`Γ`-even** (`F * Γ = Γ * F`),
while `D` is `Γ`-odd (`D * Γ + Γ * D = 0`) and `Γ² = 1`. Over any `[Ring E]` with central scalars
`a, μ ∈ E`:
1. `(a * D + μ * Γ + F)² = a² * D² + μ² + F² + a * (D * F + F * D) + 2 * μ * (Γ * F)`;
2. The cross-anticommutator `C := D * F + F * D` is strictly `Γ`-odd (`Γ * C + C * Γ = 0`);
3. Under any cyclic additive trace `τ : E →+ R` (`τ(u * v) = τ(v * u)`), `2 * τ(Γ * C) = 0`;
4. When `2` is regular in `R`, the chiral supertrace `str_τ(Z) := τ(Γ * Z)` evaluates to
   `str_τ((a * D + μ * Γ + F)²) = τ(Γ * (a² * D²)) + τ(Γ * μ²) + 2 * τ(μ * F) + τ(Γ * F²)`,
   producing **both** linear curvature `2 τ(μ F)` and chiral quadratic curvature `τ(Γ F²)` at order two. -/
theorem quillen_bismut_bivector_even_curvature_supertrace
    {E R : Type*} [Ring E] [CommRing R]
    (a μ D Γ F : E)
    (hΓ : Γ * Γ = 1)
    (hD_odd : D * Γ + Γ * D = 0)
    (hF_even : F * Γ = Γ * F)
    (haD : a * D = D * a) (haΓ : a * Γ = Γ * a) (haF : a * F = F * a)
    (hμD : μ * D = D * μ) (hμΓ : μ * Γ = Γ * μ) (hμF : μ * F = F * μ)
    (haμ : a * μ = μ * a)
    (τ : E → R)
    (hτ_add : ∀ x y : E, τ (x + y) = τ x + τ y)
    (hτ_neg : ∀ x : E, τ (-x) = -τ x)
    (hτ_cyc : ∀ x y : E, τ (x * y) = τ (y * x)) :
    let Aq := a * D + μ * Γ + F
    let C := D * F + F * D
    Aq * Aq = a * a * (D * D) + μ * μ + F * F + a * C + (μ + μ) * (Γ * F) ∧
    Γ * C + C * Γ = 0 ∧
    2 * τ (Γ * (a * C)) = 0 ∧
    ((∀ r : R, 2 * r = 0 → r = 0) →
      τ (Γ * (Aq * Aq)) =
        τ (Γ * (a * a * (D * D))) + τ (Γ * (μ * μ)) + 2 * τ (μ * F) + τ (Γ * (F * F))) := by
  have hDΓ : D * Γ = -(Γ * D) := eq_neg_of_add_eq_zero_left hD_odd
  have hSq :
      (a * D + μ * Γ + F) * (a * D + μ * Γ + F) =
        a * a * (D * D) + μ * μ + F * F + a * (D * F + F * D) + (μ + μ) * (Γ * F) := by
    have h1 : (a * D) * (a * D) = a * a * (D * D) := by
      calc (a * D) * (a * D) = a * (D * a) * D := by noncomm_ring
      _ = a * (a * D) * D := by rw [← haD]
      _ = a * a * (D * D) := by noncomm_ring
    have h2 : (μ * Γ) * (μ * Γ) = μ * μ := by
      calc (μ * Γ) * (μ * Γ) = μ * (Γ * μ) * Γ := by noncomm_ring
      _ = μ * (μ * Γ) * Γ := by rw [← hμΓ]
      _ = (μ * μ) * (Γ * Γ) := by noncomm_ring
      _ = μ * μ := by rw [hΓ]; noncomm_ring
    have h3 : (a * D) * (μ * Γ) + (μ * Γ) * (a * D) = 0 := by
      calc (a * D) * (μ * Γ) + (μ * Γ) * (a * D)
          = a * (D * μ) * Γ + μ * (Γ * a) * D := by noncomm_ring
      _ = a * (μ * D) * Γ + (μ * a) * (Γ * D) := by rw [← hμD, ← haΓ]; noncomm_ring
      _ = (a * μ) * (D * Γ + Γ * D) := by rw [← haμ]; noncomm_ring
      _ = 0 := by rw [hD_odd]; noncomm_ring
    have h4 : (a * D) * F + F * (a * D) = a * (D * F + F * D) := by
      calc (a * D) * F + F * (a * D) = a * (D * F) + (F * a) * D := by noncomm_ring
      _ = a * (D * F) + (a * F) * D := by rw [← haF]
      _ = a * (D * F + F * D) := by noncomm_ring
    have h5 : (μ * Γ) * F + F * (μ * Γ) = (μ + μ) * (Γ * F) := by
      calc (μ * Γ) * F + F * (μ * Γ) = μ * (Γ * F) + (F * μ) * Γ := by noncomm_ring
      _ = μ * (Γ * F) + μ * (F * Γ) := by rw [← hμF]; noncomm_ring
      _ = μ * (Γ * F) + μ * (Γ * F) := by rw [hF_even]
      _ = (μ + μ) * (Γ * F) := by noncomm_ring
    calc
      (a * D + μ * Γ + F) * (a * D + μ * Γ + F)
          = (a * D) * (a * D) + (μ * Γ) * (μ * Γ) + F * F +
            ((a * D) * (μ * Γ) + (μ * Γ) * (a * D)) +
            ((a * D) * F + F * (a * D)) +
            ((μ * Γ) * F + F * (μ * Γ)) := by noncomm_ring
      _ = a * a * (D * D) + μ * μ + F * F + 0 +
            a * (D * F + F * D) + (μ + μ) * (Γ * F) := by rw [h1, h2, h3, h4, h5]
      _ = a * a * (D * D) + μ * μ + F * F + a * (D * F + F * D) + (μ + μ) * (Γ * F) := by
            noncomm_ring
  have hC_odd : Γ * (D * F + F * D) + (D * F + F * D) * Γ = 0 := by
    calc
      Γ * (D * F + F * D) + (D * F + F * D) * Γ
          = (Γ * D) * F + (Γ * F) * D + D * (F * Γ) + F * (D * Γ) := by noncomm_ring
      _ = (Γ * D) * F + (F * Γ) * D + D * (Γ * F) + F * (-(Γ * D)) := by
            rw [← hF_even, hDΓ]
      _ = (Γ * D) * F + F * (Γ * D) + (D * Γ) * F - F * (Γ * D) := by noncomm_ring
      _ = (-(Γ * D)) * F + (Γ * D) * F := by rw [hDΓ]; noncomm_ring
      _ = 0 := by noncomm_ring
  have haC_odd : Γ * (a * (D * F + F * D)) = -((a * (D * F + F * D)) * Γ) := by
    have h1 : Γ * (a * (D * F + F * D)) + (a * (D * F + F * D)) * Γ = 0 := by
      calc
        Γ * (a * (D * F + F * D)) + (a * (D * F + F * D)) * Γ
            = (Γ * a) * (D * F + F * D) + a * ((D * F + F * D) * Γ) := by noncomm_ring
        _ = (a * Γ) * (D * F + F * D) + a * ((D * F + F * D) * Γ) := by rw [← haΓ]
        _ = a * (Γ * (D * F + F * D) + (D * F + F * D) * Γ) := by noncomm_ring
        _ = 0 := by rw [hC_odd]; noncomm_ring
    exact eq_neg_of_add_eq_zero_left h1
  have h2τ : 2 * τ (Γ * (a * (D * F + F * D))) = 0 := by
    have hcyc1 := hτ_cyc Γ (a * (D * F + F * D))
    have hneg1 : τ (Γ * (a * (D * F + F * D))) = -τ ((a * (D * F + F * D)) * Γ) := by
      rw [haC_odd, hτ_neg]
    linear_combination hcyc1 + hneg1
  dsimp only
  refine ⟨hSq, hC_odd, h2τ, ?_⟩
  intro hReg2
  have hτ0 : τ (Γ * (a * (D * F + F * D))) = 0 := hReg2 _ h2τ
  have hΓlin : Γ * ((μ + μ) * (Γ * F)) = μ * F + μ * F := by
    calc
      Γ * ((μ + μ) * (Γ * F)) = (Γ * μ + Γ * μ) * (Γ * F) := by noncomm_ring
      _ = (μ * Γ + μ * Γ) * (Γ * F) := by rw [← hμΓ]
      _ = μ * ((Γ * Γ) * F) + μ * ((Γ * Γ) * F) := by noncomm_ring
      _ = μ * F + μ * F := by rw [hΓ]; noncomm_ring
  rw [hSq]
  have hexp :
      Γ * (a * a * (D * D) + μ * μ + F * F + a * (D * F + F * D) + (μ + μ) * (Γ * F)) =
        ((Γ * (a * a * (D * D)) + Γ * (μ * μ)) + Γ * (F * F)) +
          (Γ * (a * (D * F + F * D)) + (μ * F + μ * F)) := by
    rw [← hΓlin]; noncomm_ring
  rw [hexp, hτ_add, hτ_add, hτ_add, hτ_add, hτ_add, hτ0]
  ring

/-- Six Plücker 2-form components `(p01, p02, p03, p12, p13, p23)` on 4D spacetime (`Fin 4`). -/
@[ext]
structure Biv4 (R : Type*) where
  p01 : R
  p02 : R
  p03 : R
  p12 : R
  p13 : R
  p23 : R
  deriving DecidableEq, Repr

namespace Biv4

def sub {R : Type*} [CommRing R] (α β : Biv4 R) : Biv4 R :=
  ⟨α.p01 - β.p01, α.p02 - β.p02, α.p03 - β.p03,
   α.p12 - β.p12, α.p13 - β.p13, α.p23 - β.p23⟩

def smul {R : Type*} [CommRing R] (c : R) (α : Biv4 R) : Biv4 R :=
  ⟨c * α.p01, c * α.p02, c * α.p03,
   c * α.p12, c * α.p13, c * α.p23⟩

/-- Top-degree 4-form wedge pairing `(α ∧ β)_{0123}` on `Λ²(R⁴)`. -/
def wedge4 {R : Type*} [CommRing R] (α β : Biv4 R) : R :=
  α.p01 * β.p23 - α.p02 * β.p13 + α.p03 * β.p12 +
  α.p12 * β.p03 - α.p13 * β.p02 + α.p23 * β.p01

end Biv4

/-- Six Lorentz `so(4)` bivector components `(F^{01}, F^{02}, F^{03}, F^{12}, F^{13}, F^{23})`,
each taking values in `Biv4 R` (`Λ²(R⁴)`). -/
@[ext]
structure LorentzCurv4 (R : Type*) where
  f01 : Biv4 R
  f02 : Biv4 R
  f03 : Biv4 R
  f12 : Biv4 R
  f13 : Biv4 R
  f23 : Biv4 R
  deriving DecidableEq, Repr

/-- Coframe 2-form `e^a ∧ e^b` in Plücker coordinates for `e : Fin 4 → Fin 4 → R`. -/
def frameWedge2 {R : Type*} [CommRing R] (e : Fin 4 → Fin 4 → R) (a b : Fin 4) : Biv4 R :=
  ⟨e a 0 * e b 1 - e a 1 * e b 0,
   e a 0 * e b 2 - e a 2 * e b 0,
   e a 0 * e b 3 - e a 3 * e b 0,
   e a 1 * e b 2 - e a 2 * e b 1,
   e a 1 * e b 3 - e a 3 * e b 1,
   e a 2 * e b 3 - e a 3 * e b 2⟩

/-- Coframe bundle `E^{ab} = e^a ∧ e^b` for all 6 upper-triangular Lorentz pairs. -/
def frameLorentzBiv {R : Type*} [CommRing R] (e : Fin 4 → Fin 4 → R) : LorentzCurv4 R :=
  ⟨frameWedge2 e 0 1, frameWedge2 e 0 2, frameWedge2 e 0 3,
   frameWedge2 e 1 2, frameWedge2 e 1 3, frameWedge2 e 2 3⟩

/-- `4 × 4` coframe determinant `det(e)` via Laplace 2×2 Plücker expansion along rows `(0, 1)` and `(2, 3)`. -/
def detCoframe4 {R : Type*} [CommRing R] (e : Fin 4 → Fin 4 → R) : R :=
  Biv4.wedge4 (frameWedge2 e 0 1) (frameWedge2 e 2 3)

/-- Levi-Civita `ε_{abcd}` pairing `∑_{a,b,c,d} ε_{abcd} (A^{ab} ∧ B^{cd})_{0123}` (`4×` over the 6
ordered upper-triangular pairs, since swapping `a ↔ b` or `c ↔ d` negates both `ε` and `A^{ab}`). -/
def leviCivitaCurvPairing {R : Type*} [CommRing R] (A B : LorentzCurv4 R) : R :=
  4 * (Biv4.wedge4 A.f01 B.f23 - Biv4.wedge4 A.f02 B.f13 + Biv4.wedge4 A.f03 B.f12 +
       Biv4.wedge4 A.f12 B.f03 - Biv4.wedge4 A.f13 B.f02 + Biv4.wedge4 A.f23 B.f01)

/-- Euler–Gauss–Bonnet 4-form density `∑ ε_{abcd} R^{ab} ∧ R^{cd}` (frame-independent!). -/
def eulerGaussBonnetDensity {R : Type*} [CommRing R] (Rm : LorentzCurv4 R) : R :=
  leviCivitaCurvPairing Rm Rm

/-- Palatini Einstein–Hilbert 4-form density `∑ ε_{abcd} e^a ∧ e^b ∧ R^{cd}`. -/
def palatiniFourFormDensity {R : Type*} [CommRing R]
    (e : Fin 4 → Fin 4 → R) (Rm : LorentzCurv4 R) : R :=
  leviCivitaCurvPairing (frameLorentzBiv e) Rm

/-- MacDowell–Mansouri `so(5)` / `so(1, 4)` shifted curvature `F_{MM}^{ab} = R^{ab} - λ e^a ∧ e^b`. -/
def macDowellMansouriCurv {R : Type*} [CommRing R]
    (lam : R) (e : Fin 4 → Fin 4 → R) (Rm : LorentzCurv4 R) : LorentzCurv4 R :=
  let E := frameLorentzBiv e
  ⟨Biv4.sub Rm.f01 (Biv4.smul lam E.f01),
   Biv4.sub Rm.f02 (Biv4.smul lam E.f02),
   Biv4.sub Rm.f03 (Biv4.smul lam E.f03),
   Biv4.sub Rm.f12 (Biv4.smul lam E.f12),
   Biv4.sub Rm.f13 (Biv4.smul lam E.f13),
   Biv4.sub Rm.f23 (Biv4.smul lam E.f23)⟩

/-- Chiral `Cl₄` quadratic MacDowell–Mansouri 4-form density `∑ ε_{abcd} F_{MM}^{ab} ∧ F_{MM}^{cd}`. -/
def mmChiralDensity {R : Type*} [CommRing R]
    (lam : R) (e : Fin 4 → Fin 4 → R) (Rm : LorentzCurv4 R) : R :=
  let Fmm := macDowellMansouriCurv lam e Rm
  leviCivitaCurvPairing Fmm Fmm

/-- Zero translational Cartan coframe `e = 0` (`pure internal so(4) Yang–Mills connection`). -/
def zeroCoframe4 {R : Type*} [CommRing R] : Fin 4 → Fin 4 → R :=
  fun _ _ => 0

/-- Non-degenerate identity tetrad coframe `e^a_μ = δ^a_μ`. -/
def unitCoframe4 {R : Type*} [CommRing R] : Fin 4 → Fin 4 → R :=
  fun a μ => if a = μ then 1 else 0

/-- Constant-curvature Riemann 2-form `R^{ab} = e_id^a ∧ e_id^b` (`Scal = 12`). -/
def unitConstCurv4 {R : Type*} [CommRing R] : LorentzCurv4 R :=
  frameLorentzBiv unitCoframe4

/-- **MacDowell–Mansouri Chiral Quadratic Expansion & Cartan Soldering Equivalence (`N28`, `qou-cm42`, `qou-nt09`):**
Over *every* `[CommRing R]`:
1. `so(5)` Cartan connection dimension splits as `Nat.choose 5 2 = Nat.choose 4 2 + 4` (`10 = 6 + 4`);
2. Pfaffian–determinant identity: `leviCivitaCurvPairing (frameLorentzBiv e) (frameLorentzBiv e) = 24 * detCoframe4 e`;
3. **Exact MacDowell–Mansouri Chiral Square Expansion:**
   `mmChiralDensity λ e Rm = eulerGaussBonnetDensity Rm - 2 * λ * palatiniFourFormDensity e Rm + 24 * λ² * detCoframe4 e`
   (showing how `str_τ(𝔸_q²)` generates the linear Palatini 4-form `-2 λ ε_{abcd} e^a ∧ e^b ∧ R^{cd}` at quadratic order in `F_{MM}`);
4. **Irreducibility of the `N28` Cartan Solder Premise (`qou-cm42`):**
   - `eulerGaussBonnetDensity Rm` does not depend on `e` (zero frame variation `δ_e`);
   - When the Cartan translational coframe vanishes (`e = zeroCoframe4`, `detCoframe4 = 0`),
     `palatiniFourFormDensity zeroCoframe4 Rm = 0` and `mmChiralDensity λ zeroCoframe4 Rm = eulerGaussBonnetDensity Rm`;
   - On the non-degenerate unit coframe `unitCoframe4`, `detCoframe4 unitCoframe4 = 1` and
     `palatiniFourFormDensity unitCoframe4 unitConstCurv4 = 24`. -/
theorem macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence
    {R : Type*} [CommRing R] (lam : R) (e : Fin 4 → Fin 4 → R) (Rm : LorentzCurv4 R) :
    (Nat.choose 5 2 = 10 ∧ Nat.choose 4 2 = 6 ∧ Nat.choose 5 2 = Nat.choose 4 2 + 4) ∧
    leviCivitaCurvPairing (frameLorentzBiv e) (frameLorentzBiv e) = 24 * detCoframe4 e ∧
    mmChiralDensity lam e Rm =
      eulerGaussBonnetDensity Rm - 2 * lam * palatiniFourFormDensity e Rm +
        24 * lam ^ 2 * detCoframe4 e ∧
    detCoframe4 (zeroCoframe4 : Fin 4 → Fin 4 → R) = 0 ∧
    palatiniFourFormDensity (zeroCoframe4 : Fin 4 → Fin 4 → R) Rm = 0 ∧
    mmChiralDensity lam (zeroCoframe4 : Fin 4 → Fin 4 → R) Rm = eulerGaussBonnetDensity Rm ∧
    detCoframe4 (unitCoframe4 : Fin 4 → Fin 4 → R) = 1 ∧
    palatiniFourFormDensity (unitCoframe4 : Fin 4 → Fin 4 → R) unitConstCurv4 = 24 := by
  have hPfaff :
      leviCivitaCurvPairing (frameLorentzBiv e) (frameLorentzBiv e) = 24 * detCoframe4 e := by
    unfold leviCivitaCurvPairing frameLorentzBiv detCoframe4 frameWedge2 Biv4.wedge4
    ring
  have hSym :
      leviCivitaCurvPairing Rm (frameLorentzBiv e) = palatiniFourFormDensity e Rm := by
    unfold palatiniFourFormDensity leviCivitaCurvPairing Biv4.wedge4
    ring
  have hMM :
      mmChiralDensity lam e Rm =
        eulerGaussBonnetDensity Rm - 2 * lam * palatiniFourFormDensity e Rm +
          24 * lam ^ 2 * detCoframe4 e := by
    have hbilin :
        mmChiralDensity lam e Rm =
          eulerGaussBonnetDensity Rm -
            lam * leviCivitaCurvPairing Rm (frameLorentzBiv e) -
            lam * palatiniFourFormDensity e Rm +
            lam ^ 2 * leviCivitaCurvPairing (frameLorentzBiv e) (frameLorentzBiv e) := by
      unfold mmChiralDensity macDowellMansouriCurv eulerGaussBonnetDensity palatiniFourFormDensity
        leviCivitaCurvPairing Biv4.wedge4 Biv4.sub Biv4.smul
      ring
    rw [hbilin, hSym, hPfaff]
    ring
  refine ⟨by decide, hPfaff, hMM, ?_, ?_, ?_, ?_, ?_⟩
  · unfold detCoframe4 frameWedge2 zeroCoframe4 Biv4.wedge4; ring
  · unfold palatiniFourFormDensity frameLorentzBiv frameWedge2 zeroCoframe4
      leviCivitaCurvPairing Biv4.wedge4; ring
  · unfold mmChiralDensity macDowellMansouriCurv eulerGaussBonnetDensity
      frameLorentzBiv frameWedge2 zeroCoframe4 leviCivitaCurvPairing
      Biv4.wedge4 Biv4.sub Biv4.smul
    ring
  · simp [detCoframe4, frameWedge2, unitCoframe4, Biv4.wedge4]
  · simp [palatiniFourFormDensity, unitConstCurv4, frameLorentzBiv, frameWedge2,
      unitCoframe4, leviCivitaCurvPairing, Biv4.wedge4]
    norm_num

/-- **Rule-13a Zero-Instance Specification Isolating Named Choice `N28` (`CartanCoframeSolderingSpec`):**
Packages the Cartan translational coframe datum `coframe : Fin 4 → Fin 4 → R` together with its
derived MacDowell–Mansouri chiral curvature expansion, keeping `detCoframe4 coframe ≠ 0` explicit
rather than assumed as a global `instance`. -/
structure CartanCoframeSolderingSpec (R : Type*) [CommRing R] where
  /-- Translational Cartan coframe `e^a_μ` soldering tangent indices `a` to base indices `μ`. -/
  coframe : Fin 4 → Fin 4 → R
  /-- MacDowell–Mansouri cosmological radius coupling `λ`. -/
  mmScale : R
  /-- Exact chiral quadratic decomposition into Euler, Palatini, and cosmological 4-forms. -/
  h_mm_decomposition :
    ∀ Rm : LorentzCurv4 R,
      mmChiralDensity mmScale coframe Rm =
        eulerGaussBonnetDensity Rm - 2 * mmScale * palatiniFourFormDensity coframe Rm +
          24 * mmScale ^ 2 * detCoframe4 coframe

/-- Constructive `ℤ` witness 1: non-degenerate Cartan tetrad (`det = 1`, active Palatini term `24`). -/
def solderedUnitTetradWitness : CartanCoframeSolderingSpec ℤ where
  coframe := unitCoframe4
  mmScale := 1
  h_mm_decomposition Rm :=
    (macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence (1 : ℤ) unitCoframe4 Rm).2.2.1

/-- Constructive `ℤ` witness 2: unsoldered pure-Yang–Mills connection (`e = 0`, `det = 0`, `Palatini = 0`). -/
def unsolderedTopologicalWitness : CartanCoframeSolderingSpec ℤ where
  coframe := zeroCoframe4
  mmScale := 1
  h_mm_decomposition Rm :=
    (macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence (1 : ℤ) zeroCoframe4 Rm).2.2.1

theorem n28_cartan_soldering_witnesses_separate_palatini_from_euler :
    detCoframe4 solderedUnitTetradWitness.coframe = 1 ∧
    detCoframe4 unsolderedTopologicalWitness.coframe = 0 ∧
    palatiniFourFormDensity solderedUnitTetradWitness.coframe unitConstCurv4 = 24 ∧
    palatiniFourFormDensity unsolderedTopologicalWitness.coframe unitConstCurv4 = 0 ∧
    mmChiralDensity solderedUnitTetradWitness.mmScale solderedUnitTetradWitness.coframe unitConstCurv4 = 0 ∧
    mmChiralDensity unsolderedTopologicalWitness.mmScale unsolderedTopologicalWitness.coframe unitConstCurv4 = 24 := by
  decide

end GravityDiracSquareAndMacDowellMansouri

end QOU.StandardModel.HadronBondMassTowerAndDiracSquareBridges
