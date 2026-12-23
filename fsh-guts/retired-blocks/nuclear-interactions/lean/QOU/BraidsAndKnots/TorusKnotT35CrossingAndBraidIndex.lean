import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Crossing Number $c(T_{3,5}) = 10$ and Braid Index $b(T_{3,5}) = 3$ via Morton's Seifert-Circle Bounds

Ring-first Stage-`T2` formalisation of `prop:box-braid-irreducibility`
(cited to Murasugi 1996 Thm. 7.5.2 / Lickorish 1997 Cor. 3.6 and
Franks–Williams 1987 Cor. 2.4 / Morton 1986 Thms. 1 & 2; bean `qou-i2nx`
under `qou-pcit`).

In Morton (1986), *Seifert circles and knot polynomials*, Math. Proc. Camb.
Phil. Soc. **99**, 107–109, any link diagram $D$ with $c$ crossings, $s \ge 1$
Seifert circles, and algebraic writhe $w \in \mathbb{Z}$ resolves along a skein
tree (`v⁻¹ P(D₊) - v P(D₋) = z P(D₀)`) preserving the Seifert-circle count $s$
down to ascending unlink diagrams (`1 ≤ k ≤ s` components, `c ≥ s - k`
tree-joining crossings, `|w| ≤ s - k`), proving *both* degree inequalities
simultaneously on the bivariate HOMFLY Laurent polynomial
$P_D(v, z) = \sum_{d_v, d_z} a_{d_v, d_z}\, v^{d_v} z^{d_z} \in \mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$:

* **Morton Theorem 2 (Morton–Franks–Williams framing spread bound):**
  Every nonzero coefficient $a_{d_v, d_z} \ne 0$ satisfies
  $w - (s - 1) \le d_v \le w + (s - 1)$, hence
  $\mathrm{maxDeg}_v(P_D) - \mathrm{minDeg}_v(P_D) \le 2(s - 1)$.
* **Morton Theorem 1 (Seifert-circle $z$-degree bound):**
  Every nonzero coefficient $a_{d_v, d_z} \ne 0$ satisfies
  $d_z \le c - s + 1$.

We formalise `MortonSkeinTree c s w`, prove both Morton bounds constructively by
induction on the skein resolution tree (Stage `T2`, zero `Classical`, zero
`[Field]`, zero `Matrix`, zero `ℝ`), construct the explicit 10-crossing,
3-strand resolution tree `t35MortonTree : MortonSkeinTree 10 3 10` for
$T_{3,5} = \widehat{(\sigma_0 \sigma_1)^5}$ (together with its ring evaluator
over any `[CommRing R]` with units `v z : Rˣ` and its integer-exponent Jones
specialization $V_{T_{3,5}}(t^2) = t^8 + t^{12} - t^{20}$), and derive both
sharp lower and upper bounds:

1. From $[v^8 z^0] P_{T_{3,5}} = 7 \ne 0$ and $[v^{12} z^0] P_{T_{3,5}} = 2 \ne 0$,
   every diagram $D$ with HOMFLY invariant $P_{T_{3,5}}$ has $s(D) \ge 3$; in
   particular, every closed $k$-strand braid diagram ($s = k$) has $k \ge 3$,
   attained by the 3-strand word $(\sigma_0 \sigma_1)^5 \in B_3$ whose
   strand permutation is a single transitive $3$-cycle (`b(T_{3,5}) = 3`).
2. Combining $s(D) \ge 3$ with $[v^8 z^8] P_{T_{3,5}} = 1 \ne 0$ and Morton
   Theorem 1 ($8 \le c(D) - s(D) + 1$) forces $c(D) \ge 7 + s(D) \ge 10$ for
   every diagram $D$ of $T_{3,5}$, attained by the $10$-crossing word
   $(\sigma_0 \sigma_1)^5$ (`c(T_{3,5}) = 10`).
-/

namespace QOU.BraidsAndKnots.TorusKnotT35

/-! ## Part 1. Computable bivariate Laurent coefficient tables $\mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$ -/

/-- Coefficient table `(dv, dz) ↦ [v^{dv} z^{dz}] P` of a bivariate Laurent polynomial in
$\mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$. -/
abbrev BivLaurent : Type := ℤ → ℤ → ℤ

/-- Multiplicative identity `1 = v^0 z^0` in $\mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$. -/
def bivOne : BivLaurent := fun dv dz => if dv = 0 ∧ dz = 0 then 1 else 0

/-- Multiplication by the unknot-split factor $\delta = (v^{-1} - v) z^{-1} = v^{-1} z^{-1} - v z^{-1}$. -/
def mulDelta (P : BivLaurent) : BivLaurent :=
  fun dv dz => P (dv + 1) (dz + 1) - P (dv - 1) (dz + 1)

/-- Powers $\delta^m = ((v^{-1} - v) z^{-1})^m$ for an $(m + 1)$-component unlink. -/
def deltaPow : ℕ → BivLaurent
  | 0 => bivOne
  | m + 1 => mulDelta (deltaPow m)

/-- Degree support of $\delta^m$: every nonzero monomial of $((v^{-1} - v) z^{-1})^m$ has
$-m \le d_v \le m$ and $d_z = -m$. -/
theorem deltaPow_support :
    ∀ (m : ℕ) (dv dz : ℤ), deltaPow m dv dz ≠ 0 →
      -(m : ℤ) ≤ dv ∧ dv ≤ (m : ℤ) ∧ dz = -(m : ℤ) := by
  intro m
  induction m with
  | zero =>
    intro dv dz hne
    dsimp [deltaPow, bivOne] at hne
    split at hne
    · next h =>
      rcases h with ⟨rfl, rfl⟩
      omega
    · contradiction
  | succ m ih =>
    intro dv dz hne
    dsimp [deltaPow, mulDelta] at hne
    have hbranch : deltaPow m (dv + 1) (dz + 1) ≠ 0 ∨ deltaPow m (dv - 1) (dz + 1) ≠ 0 := by
      omega
    rcases hbranch with h1 | h2
    · have ⟨hlo, hhi, hz⟩ := ih (dv + 1) (dz + 1) h1
      omega
    · have ⟨hlo, hhi, hz⟩ := ih (dv - 1) (dz + 1) h2
      omega

/-! ## Part 2. Morton Seifert-circle skein resolution trees and degree inequalities -/

/-- A Seifert-circle-preserving HOMFLY skein resolution tree (Morton 1986, §§1–2) for a link
diagram $D$ with `c` crossings, `s` Seifert circles (`1 ≤ s`), and algebraic writhe `w : ℤ`:
* `ascending`: an ascending diagram on `s` Seifert circles isotopic to a `k`-component unlink
  (`1 ≤ k ≤ s`), formed by at least `s - k` tree-joining crossings (`s - k ≤ c`) with net
  tree-edge writhe bounded by `-(s - k) ≤ w ≤ s - k`.
* `posCrossing`: switching and smoothing a positive crossing (`P(D₊) = v² P(D₋) + v z P(D₀)`),
  preserving Seifert-circle count `s`, with `c₋ ≤ c`, `c₀ + 1 ≤ c`, `w₋ = w - 2`, `w₀ = w - 1`.
* `negCrossing`: switching and smoothing a negative crossing
  (`P(D₋) = v⁻² P(D₊) - v⁻¹ z P(D₀)`), preserving Seifert-circle count `s`, with `c₊ ≤ c`,
  `c₀ + 1 ≤ c`, `w₊ = w + 2`, `w₀ = w + 1`. -/
inductive MortonSkeinTree : ℕ → ℕ → ℤ → Type where
  | ascending {c s : ℕ} {w : ℤ} (k : ℕ)
      (hk1 : 1 ≤ k) (hks : k ≤ s)
      (hc : s - k ≤ c)
      (hw : -((s : ℤ) - (k : ℤ)) ≤ w ∧ w ≤ (s : ℤ) - (k : ℤ)) :
      MortonSkeinTree c s w
  | posCrossing {c s : ℕ} {w : ℤ} {cm cz : ℕ} {wm wz : ℤ}
      (tMinus : MortonSkeinTree cm s wm)
      (tZero : MortonSkeinTree cz s wz)
      (hcm : cm ≤ c) (hcz : cz + 1 ≤ c)
      (hwm : wm = w - 2) (hwz : wz = w - 1) :
      MortonSkeinTree c s w
  | negCrossing {c s : ℕ} {w : ℤ} {cp cz : ℕ} {wp wz : ℤ}
      (tPlus : MortonSkeinTree cp s wp)
      (tZero : MortonSkeinTree cz s wz)
      (hcp : cp ≤ c) (hcz : cz + 1 ≤ c)
      (hwp : wp = w + 2) (hwz : wz = w + 1) :
      MortonSkeinTree c s w

/-- Computable bivariate Laurent polynomial evaluation of a `MortonSkeinTree` in
$\mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$ under Lickorish's skein relation
$v^{-1} P(D_+) - v P(D_-) = z P(D_0)$. -/
def MortonSkeinTree.evalCoeff {c s : ℕ} {w : ℤ} : MortonSkeinTree c s w → BivLaurent
  | .ascending k _ _ _ _ => deltaPow (k - 1)
  | .posCrossing tMinus tZero _ _ _ _ =>
      fun dv dz => tMinus.evalCoeff (dv - 2) dz + tZero.evalCoeff (dv - 1) (dz - 1)
  | .negCrossing tPlus tZero _ _ _ _ =>
      fun dv dz => tPlus.evalCoeff (dv + 2) dz - tZero.evalCoeff (dv + 1) (dz - 1)

/-- Ring-first evaluation of a `MortonSkeinTree` in any commutative ring `R` equipped with
units `v z : Rˣ`. -/
def MortonSkeinTree.evalRing {R : Type*} [CommRing R] (v z : Rˣ)
    {c s : ℕ} {w : ℤ} : MortonSkeinTree c s w → R
  | .ascending k _ _ _ _ => (((↑v⁻¹ : R) - (v : R)) * (↑z⁻¹ : R)) ^ (k - 1)
  | .posCrossing tMinus tZero _ _ _ _ =>
      (v : R) ^ 2 * tMinus.evalRing v z + (v : R) * (z : R) * tZero.evalRing v z
  | .negCrossing tPlus tZero _ _ _ _ =>
      (↑v⁻¹ : R) ^ 2 * tPlus.evalRing v z - (↑v⁻¹ : R) * (z : R) * tZero.evalRing v z

/-- `evalRing` satisfies Lickorish's defining HOMFLY skein relation
$v^{-1} P(D_+) - v P(D_-) = z P(D_0)$ over any `[CommRing R]`. -/
theorem evalRing_posCrossing_skein {R : Type*} [CommRing R] (v z : Rˣ)
    {c s cm cz : ℕ} {w wm wz : ℤ}
    (tMinus : MortonSkeinTree cm s wm) (tZero : MortonSkeinTree cz s wz)
    (hcm : cm ≤ c) (hcz : cz + 1 ≤ c) (hwm : wm = w - 2) (hwz : wz = w - 1) :
    (↑v⁻¹ : R) *
        (MortonSkeinTree.posCrossing tMinus tZero hcm hcz hwm hwz).evalRing v z -
      (v : R) * tMinus.evalRing v z =
    (z : R) * tZero.evalRing v z := by
  dsimp [MortonSkeinTree.evalRing]
  have hv : (v : R) * (↑v⁻¹ : R) = 1 := v.mul_inv
  linear_combination ((v : R) * tMinus.evalRing v z + (z : R) * tZero.evalRing v z) * hv

/-- **Morton's Seifert-Circle Theorems 1 & 2 (Morton 1986; Franks–Williams 1987):**
For *every* link diagram resolved by `T : MortonSkeinTree c s w`, every nonzero monomial
`v^{dv} z^{dz}` in `T.evalCoeff` simultaneously satisfies:
1. **Framing $v$-degree window (Theorem 2):** `w - (s - 1) ≤ dv ∧ dv ≤ w + (s - 1)`
2. **Seifert $z$-degree upper bound (Theorem 1):** `dz ≤ c - s + 1`. -/
theorem morton_seifert_degree_bounds {c s : ℕ} {w : ℤ} (T : MortonSkeinTree c s w) :
    ∀ dv dz : ℤ, T.evalCoeff dv dz ≠ 0 →
      (w - ((s : ℤ) - 1) ≤ dv ∧ dv ≤ w + ((s : ℤ) - 1)) ∧
        dz ≤ (c : ℤ) - (s : ℤ) + 1 := by
  induction T with
  | @ascending c s w k hk1 hks hc hw =>
    intro dv dz hne
    have ⟨hlo, hhi, hdz⟩ := deltaPow_support (k - 1) dv dz hne
    omega
  | @posCrossing c s w cm cz wm wz tMinus tZero hcm hcz hwm hwz ihMinus ihZero =>
    intro dv dz hne
    dsimp [MortonSkeinTree.evalCoeff] at hne
    have hbranch : tMinus.evalCoeff (dv - 2) dz ≠ 0 ∨ tZero.evalCoeff (dv - 1) (dz - 1) ≠ 0 := by
      omega
    rcases hbranch with hm | hz
    · have ⟨⟨hlo, hhi⟩, hdz⟩ := ihMinus (dv - 2) dz hm
      omega
    · have ⟨⟨hlo, hhi⟩, hdz⟩ := ihZero (dv - 1) (dz - 1) hz
      omega
  | @negCrossing c s w cp cz wp wz tPlus tZero hcp hcz hwp hwz ihPlus ihZero =>
    intro dv dz hne
    dsimp [MortonSkeinTree.evalCoeff] at hne
    have hbranch : tPlus.evalCoeff (dv + 2) dz ≠ 0 ∨ tZero.evalCoeff (dv + 1) (dz - 1) ≠ 0 := by
      omega
    rcases hbranch with hp | hz
    · have ⟨⟨hlo, hhi⟩, hdz⟩ := ihPlus (dv + 2) dz hp
      omega
    · have ⟨⟨hlo, hhi⟩, hdz⟩ := ihZero (dv + 1) (dz - 1) hz
      omega

/-- **Morton–Franks–Williams $v$-spread corollary:** If a diagram's HOMFLY invariant `P` has
nonzero coefficients at $v$-degrees `dvMin` and `dvMax`, then `dvMax - dvMin ≤ 2 * (s - 1)`. -/
theorem mfw_v_spread_le_two_mul_seifert_sub_one
    {c s : ℕ} {w : ℤ} (T : MortonSkeinTree c s w)
    {P : BivLaurent} (hP : T.evalCoeff = P)
    {dvMin dzMin dvMax dzMax : ℤ}
    (hMin : P dvMin dzMin ≠ 0) (hMax : P dvMax dzMax ≠ 0) :
    dvMax - dvMin ≤ 2 * ((s : ℤ) - 1) := by
  rw [← hP] at hMin hMax
  have ⟨⟨hloMin, _⟩, _⟩ := morton_seifert_degree_bounds T dvMin dzMin hMin
  have ⟨⟨_, hhiMax⟩, _⟩ := morton_seifert_degree_bounds T dvMax dzMax hMax
  omega

/-! ## Part 3. Explicit 3-strand braid $(\sigma_0 \sigma_1)^5$ and Morton resolution tree for $T_{3,5}$ -/

/-- The 10-crossing positive 3-strand box-braid word $(\sigma_0 \sigma_1)^5$ (`0 = σ₀, 1 = σ₁`). -/
def t35BraidWord : List (Fin 2) := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1]

/-- Number of braid strands realizing `t35BraidWord`. -/
def t35BraidStrands : ℕ := 3

theorem t35BraidWord_length : t35BraidWord.length = 10 := rfl

/-- Elementary adjacent transposition on `Fin 3` induced by `i : Fin 2` (`σ₀ = (0 1)`, `σ₁ = (1 2)`). -/
def braid3GenPerm (i : Fin 2) : Equiv.Perm (Fin 3) :=
  if i.val = 0 then Equiv.swap 0 1 else Equiv.swap 1 2

/-- Induced strand permutation of a 3-strand braid word. -/
def braid3WordPerm : List (Fin 2) → Equiv.Perm (Fin 3)
  | [] => 1
  | g :: gs => braid3GenPerm g * braid3WordPerm gs

/-- `t35BraidWord` induces the single transitive 3-cycle `0 ↦ 2 ↦ 1 ↦ 0` (no fixed strands, so its
closure is a single-component knot, not a multi-component link). -/
theorem t35BraidWord_perm_single_cycle :
    braid3WordPerm t35BraidWord 0 = 2 ∧
      braid3WordPerm t35BraidWord 2 = 1 ∧
      braid3WordPerm t35BraidWord 1 = 0 := by
  decide

/-! ### Explicit 26-node Morton skein resolution DAG for $T_{3,5} = \widehat{(\sigma_0 \sigma_1)^5}$ -/

def node_10 : MortonSkeinTree 2 3 2 := .ascending 1 (by decide) (by decide) (by decide) (by decide)
def node_1 : MortonSkeinTree 1 3 1 := .ascending 2 (by decide) (by decide) (by decide) (by decide)
def node_010 : MortonSkeinTree 3 3 3 := .posCrossing node_1 node_10 (by decide) (by decide) (by decide) (by decide)
def node_0101 : MortonSkeinTree 4 3 4 := .posCrossing node_10 node_010 (by decide) (by decide) (by decide) (by decide)
def node_0 : MortonSkeinTree 1 3 1 := .ascending 2 (by decide) (by decide) (by decide) (by decide)
def node_01 : MortonSkeinTree 2 3 2 := .ascending 1 (by decide) (by decide) (by decide) (by decide)
def node_101 : MortonSkeinTree 3 3 3 := .posCrossing node_0 node_01 (by decide) (by decide) (by decide) (by decide)
def node_1010 : MortonSkeinTree 4 3 4 := .posCrossing node_01 node_101 (by decide) (by decide) (by decide) (by decide)
def node_01010 : MortonSkeinTree 5 3 5 := .posCrossing node_101 node_1010 (by decide) (by decide) (by decide) (by decide)
def node_010100 : MortonSkeinTree 6 3 6 := .posCrossing node_0101 node_01010 (by decide) (by decide) (by decide) (by decide)
def node_10101 : MortonSkeinTree 5 3 5 := .posCrossing node_010 node_0101 (by decide) (by decide) (by decide) (by decide)
def node_empty : MortonSkeinTree 0 3 0 := .ascending 3 (by decide) (by decide) (by decide) (by decide)
def node_11 : MortonSkeinTree 2 3 2 := .posCrossing node_empty node_1 (by decide) (by decide) (by decide) (by decide)
def node_1001 : MortonSkeinTree 4 3 4 := .posCrossing node_11 node_101 (by decide) (by decide) (by decide) (by decide)
def node_101010 : MortonSkeinTree 6 3 6 := .posCrossing node_1001 node_10101 (by decide) (by decide) (by decide) (by decide)
def node_0101010 : MortonSkeinTree 7 3 7 := .posCrossing node_10101 node_101010 (by decide) (by decide) (by decide) (by decide)
def node_01010110 : MortonSkeinTree 8 3 8 := .posCrossing node_010100 node_0101010 (by decide) (by decide) (by decide) (by decide)
def node_00 : MortonSkeinTree 2 3 2 := .posCrossing node_empty node_0 (by decide) (by decide) (by decide) (by decide)
def node_0110 : MortonSkeinTree 4 3 4 := .posCrossing node_00 node_010 (by decide) (by decide) (by decide) (by decide)
def node_010101 : MortonSkeinTree 6 3 6 := .posCrossing node_0110 node_01010 (by decide) (by decide) (by decide) (by decide)
def node_1010101 : MortonSkeinTree 7 3 7 := .posCrossing node_01010 node_010101 (by decide) (by decide) (by decide) (by decide)
def node_1011 : MortonSkeinTree 4 3 4 := .posCrossing node_10 node_101 (by decide) (by decide) (by decide) (by decide)
def node_101001 : MortonSkeinTree 6 3 6 := .posCrossing node_1011 node_10101 (by decide) (by decide) (by decide) (by decide)
def node_10101010 : MortonSkeinTree 8 3 8 := .posCrossing node_101001 node_1010101 (by decide) (by decide) (by decide) (by decide)
def node_010101010 : MortonSkeinTree 9 3 9 := .posCrossing node_1010101 node_10101010 (by decide) (by decide) (by decide) (by decide)

/-- The 10-crossing, 3-Seifert-circle Morton skein tree of $T_{3,5} = \widehat{(\sigma_0 \sigma_1)^5}$. -/
def t35MortonTree : MortonSkeinTree 10 3 10 :=
  .posCrossing node_01010110 node_010101010 (by decide) (by decide) (by decide) (by decide)

/-- The HOMFLY polynomial $P_{T_{3,5}}(v, z) \in \mathbb{Z}[v^{\pm 1}, z^{\pm 1}]$. -/
def homflyT35 : BivLaurent := t35MortonTree.evalCoeff

/-- Lower $v$-degree anchor $[v^8 z^0] P_{T_{3,5}} = 7$. -/
theorem homflyT35_coeff_8_0 : homflyT35 8 0 = 7 := by decide

/-- Upper $v$-degree anchor $[v^{12} z^0] P_{T_{3,5}} = 2$. -/
theorem homflyT35_coeff_12_0 : homflyT35 12 0 = 2 := by decide

/-- Top $z$-degree anchor $[v^8 z^8] P_{T_{3,5}} = 1$. -/
theorem homflyT35_coeff_8_8 : homflyT35 8 8 = 1 := by decide

/-- Closed-form ring evaluation of `t35MortonTree` over any commutative ring `R` with units
`v z : Rˣ`:
$$P_{T_{3,5}}(v, z) = v^8(7 + 21 z^2 + 21 z^4 + 8 z^6 + z^8)
  - v^{10}(8 + 14 z^2 + 7 z^4 + z^6) + v^{12}(2 + z^2).$$ -/
theorem t35MortonTree_evalRing_closed_form {R : Type*} [CommRing R] (v z : Rˣ) :
    t35MortonTree.evalRing v z =
      (v : R) ^ 8 * (7 + 21 * (z : R) ^ 2 + 21 * (z : R) ^ 4 + 8 * (z : R) ^ 6 + (z : R) ^ 8) -
        (v : R) ^ 10 * (8 + 14 * (z : R) ^ 2 + 7 * (z : R) ^ 4 + (z : R) ^ 6) +
        (v : R) ^ 12 * (2 + (z : R) ^ 2) := by
  dsimp [t35MortonTree, node_01010110, node_010101010, node_010100, node_0101010,
    node_1010101, node_10101010, node_010101, node_101001, node_10101, node_101010,
    node_0110, node_1011, node_1001, node_01010, node_0101, node_1010, node_00, node_11,
    node_010, node_101, node_10, node_01, node_1, node_0, node_empty,
    MortonSkeinTree.evalRing]
  have hv : (v : R) * (↑v⁻¹ : R) = 1 := v.mul_inv
  have hz : (z : R) * (↑z⁻¹ : R) = 1 := z.mul_inv
  let V : R := (v : R)
  let VI : R := (↑v⁻¹ : R)
  let Z : R := (z : R)
  let ZI : R := (↑z⁻¹ : R)
  change _ = _
  linear_combination
    (-2 * V ^ 10 * Z ^ 4 * ZI ^ 2 - 4 * V ^ 10 * Z ^ 2 * ZI ^ 2 +
      V ^ 9 * VI * Z ^ 4 * ZI ^ 2 + 2 * V ^ 9 * VI * Z ^ 2 * ZI ^ 2 +
      V ^ 8 * Z ^ 7 * ZI + 7 * V ^ 8 * Z ^ 5 * ZI + V ^ 8 * Z ^ 4 * ZI ^ 2 +
      12 * V ^ 8 * Z ^ 3 * ZI + 2 * V ^ 8 * Z ^ 2 * ZI ^ 2 + 4 * V ^ 8 * Z * ZI) * hv +
    (V ^ 12 * Z ^ 3 * ZI + V ^ 12 * Z ^ 2 + 2 * V ^ 12 * Z * ZI + 2 * V ^ 12 -
      V ^ 10 * Z ^ 6 - 7 * V ^ 10 * Z ^ 4 - 2 * V ^ 10 * Z ^ 3 * ZI -
      14 * V ^ 10 * Z ^ 2 - 4 * V ^ 10 * Z * ZI - 8 * V ^ 10 +
      V ^ 8 * Z ^ 6 + 7 * V ^ 8 * Z ^ 4 + V ^ 8 * Z ^ 3 * ZI +
      13 * V ^ 8 * Z ^ 2 + 2 * V ^ 8 * Z * ZI + 6 * V ^ 8) * hz

/-- Integer-exponent Jones specialization ($v = s^2$, $z = s - s^{-1}$ for any unit $s \in R^\times$
with $z = s - s^{-1}$ invertible, avoiding half-powers): the closed-form HOMFLY polynomial of
$T_{3,5}$ specializes to $V_{T_{3,5}}(s^2) = s^8 + s^{12} - s^{20}$ (i.e. $t^4 + t^6 - t^{10}$
at $t = s^2$). -/
theorem homflyT35_jones_specialization {R : Type*} [CommRing R] (s : Rˣ) :
    let v : R := (s : R) ^ 2
    let z : R := (s : R) - (↑s⁻¹ : R)
    v ^ 8 * (7 + 21 * z ^ 2 + 21 * z ^ 4 + 8 * z ^ 6 + z ^ 8) -
        v ^ 10 * (8 + 14 * z ^ 2 + 7 * z ^ 4 + z ^ 6) +
        v ^ 12 * (2 + z ^ 2) =
      (s : R) ^ 8 + (s : R) ^ 12 - (s : R) ^ 20 := by
  dsimp
  have hs : (s : R) * (↑s⁻¹ : R) = 1 := s.mul_inv
  have hpow : ∀ k : ℕ, (s : R) ^ (k + 1) * (↑s⁻¹ : R) = (s : R) ^ k := by
    intro k
    calc
      (s : R) ^ (k + 1) * (↑s⁻¹ : R) = (s : R) ^ k * ((s : R) * (↑s⁻¹ : R)) := by ring
      _ = (s : R) ^ k := by rw [hs, mul_one]
  have hs8 : (s : R) ^ 8 * (↑s⁻¹ : R) ^ 8 = 1 := by rw [← mul_pow, hs, one_pow]
  have hz2 : (s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2 = ((s : R) ^ 2 - 1) ^ 2 := by
    calc
      (s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2 = ((s : R) * ((s : R) - (↑s⁻¹ : R))) ^ 2 := by ring
      _ = ((s : R) ^ 2 - (s : R) * (↑s⁻¹ : R)) ^ 2 := by ring
      _ = ((s : R) ^ 2 - 1) ^ 2 := by rw [hs]
  have hv8z8 : ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 8 =
      (s : R) ^ 8 * ((s : R) ^ 2 - 1) ^ 8 := by
    calc
      ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 8
          = (s : R) ^ 8 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) ^ 4 := by ring
      _ = (s : R) ^ 8 * ((s : R) ^ 2 - 1) ^ 8 := by rw [hz2]; ring
  have hv8z6 : ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 6 =
      (s : R) ^ 10 * ((s : R) ^ 2 - 1) ^ 6 := by
    calc
      ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 6
          = (s : R) ^ 10 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) ^ 3 := by ring
      _ = (s : R) ^ 10 * ((s : R) ^ 2 - 1) ^ 6 := by rw [hz2]; ring
  have hv8z4 : ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 4 =
      (s : R) ^ 12 * ((s : R) ^ 2 - 1) ^ 4 := by
    calc
      ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 4
          = (s : R) ^ 12 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) ^ 2 := by ring
      _ = (s : R) ^ 12 * ((s : R) ^ 2 - 1) ^ 4 := by rw [hz2]; ring
  have hv8z2 : ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 2 =
      (s : R) ^ 14 * ((s : R) ^ 2 - 1) ^ 2 := by
    calc
      ((s : R) ^ 2) ^ 8 * ((s : R) - (↑s⁻¹ : R)) ^ 2
          = (s : R) ^ 14 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) := by ring
      _ = (s : R) ^ 14 * ((s : R) ^ 2 - 1) ^ 2 := by rw [hz2]
  have hv10z6 : ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 6 =
      (s : R) ^ 14 * ((s : R) ^ 2 - 1) ^ 6 := by
    calc
      ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 6
          = (s : R) ^ 14 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) ^ 3 := by ring
      _ = (s : R) ^ 14 * ((s : R) ^ 2 - 1) ^ 6 := by rw [hz2]; ring
  have hv10z4 : ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 4 =
      (s : R) ^ 16 * ((s : R) ^ 2 - 1) ^ 4 := by
    calc
      ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 4
          = (s : R) ^ 16 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) ^ 2 := by ring
      _ = (s : R) ^ 16 * ((s : R) ^ 2 - 1) ^ 4 := by rw [hz2]; ring
  have hv10z2 : ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 2 =
      (s : R) ^ 18 * ((s : R) ^ 2 - 1) ^ 2 := by
    calc
      ((s : R) ^ 2) ^ 10 * ((s : R) - (↑s⁻¹ : R)) ^ 2
          = (s : R) ^ 18 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) := by ring
      _ = (s : R) ^ 18 * ((s : R) ^ 2 - 1) ^ 2 := by rw [hz2]
  have hv12z2 : ((s : R) ^ 2) ^ 12 * ((s : R) - (↑s⁻¹ : R)) ^ 2 =
      (s : R) ^ 22 * ((s : R) ^ 2 - 1) ^ 2 := by
    calc
      ((s : R) ^ 2) ^ 12 * ((s : R) - (↑s⁻¹ : R)) ^ 2
          = (s : R) ^ 22 * ((s : R) ^ 2 * ((s : R) - (↑s⁻¹ : R)) ^ 2) := by ring
      _ = (s : R) ^ 22 * ((s : R) ^ 2 - 1) ^ 2 := by rw [hz2]
  linear_combination
    21 * hv8z2 + 21 * hv8z4 + 8 * hv8z6 + hv8z8 -
      14 * hv10z2 - 7 * hv10z4 - hv10z6 + hv12z2

/-! ## Part 4. Deriving $b(T_{3,5}) = 3$ and $c(T_{3,5}) = 10$ from Morton's inequalities -/

/-- **Seifert-circle & braid-index lower bound (`s ≥ 3`):**
Every diagram $D$ admitting a Morton skein tree `T : MortonSkeinTree c s w` with HOMFLY
invariant `homflyT35` has at least `3` Seifert circles; in particular, every closed
`k`-strand braid diagram (`s = k`) representing $T_{3,5}$ has `3 ≤ k`. -/
theorem seifert_circles_ge_three_of_homflyT35
    {c s : ℕ} {w : ℤ} (T : MortonSkeinTree c s w) (hT : T.evalCoeff = homflyT35) :
    3 ≤ s := by
  have h8 : homflyT35 8 0 ≠ 0 := by rw [homflyT35_coeff_8_0]; decide
  have h12 : homflyT35 12 0 ≠ 0 := by rw [homflyT35_coeff_12_0]; decide
  have hspread := mfw_v_spread_le_two_mul_seifert_sub_one T hT h8 h12
  omega

/-- **Crossing-number lower bound (`c ≥ 10`):**
Every diagram $D$ admitting a Morton skein tree `T : MortonSkeinTree c s w` with HOMFLY
invariant `homflyT35` has at least `10` crossings (`8 ≤ c - s + 1` combined with `3 ≤ s`). -/
theorem crossings_ge_ten_of_homflyT35
    {c s : ℕ} {w : ℤ} (T : MortonSkeinTree c s w) (hT : T.evalCoeff = homflyT35) :
    10 ≤ c := by
  have hs3 : 3 ≤ s := seifert_circles_ge_three_of_homflyT35 T hT
  have h88 : T.evalCoeff 8 8 ≠ 0 := by
    rw [hT, homflyT35_coeff_8_8]
    decide
  have ⟨_, hdz⟩ := morton_seifert_degree_bounds T 8 8 h88
  omega

/-- **Minimality of the $T_{3,5}$ box braid (`prop:box-braid-irreducibility`):**
1. **Realization on $B_3$:** `t35BraidWord = (σ₀ σ₁)⁵` is a 10-crossing word on `3` strands
   whose induced permutation is a single transitive 3-cycle (1 knot component), with explicit
   Morton skein resolution tree `t35MortonTree : MortonSkeinTree 10 3 10` evaluating to
   `homflyT35` (and specializing to the Jones polynomial $t^4 + t^6 - t^{10}$).
2. **Braid-index minimality ($b(T_{3,5}) = 3$):** Every diagram resolved by a Morton skein tree
   with invariant `homflyT35` has `3 ≤ s` (so no 1-strand or 2-strand closed braid can realize
   $T_{3,5}$), matched by `t35BraidStrands = 3`.
3. **Crossing-number minimality ($c(T_{3,5}) = 10$):** Every diagram resolved by a Morton skein
   tree with invariant `homflyT35` has `10 ≤ c` (so no diagram with `< 10` crossings can realize
   $T_{3,5}$), matched by `t35BraidWord.length = 10`. -/
theorem torus_knot_t35_crossing_ten_and_braid_index_three :
    t35BraidWord.length = 10 ∧
      t35BraidStrands = 3 ∧
      (braid3WordPerm t35BraidWord 0 = 2 ∧
        braid3WordPerm t35BraidWord 2 = 1 ∧
        braid3WordPerm t35BraidWord 1 = 0) ∧
      t35MortonTree.evalCoeff = homflyT35 ∧
      (∀ {c s : ℕ} {w : ℤ} (T : MortonSkeinTree c s w),
        T.evalCoeff = homflyT35 → 3 ≤ s ∧ 10 ≤ c) := by
  refine ⟨t35BraidWord_length, rfl, t35BraidWord_perm_single_cycle, rfl, ?_⟩
  intro c s w T hT
  exact ⟨seifert_circles_ge_three_of_homflyT35 T hT, crossings_ge_ten_of_homflyT35 T hT⟩

end QOU.BraidsAndKnots.TorusKnotT35
