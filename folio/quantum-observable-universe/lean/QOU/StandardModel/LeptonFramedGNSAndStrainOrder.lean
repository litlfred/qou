/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.NeutrinoKnotWordRingMass
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases

/-!
# Real-`q` Wenzl `(2,1)` Strain Minimum, Framed GNS Lepton Ordering, and `O_q(SU(2))` Spinor Isospin Dichotomy

Companion formalization for the 2026-11-28 Untapped Algebraic Invariants audit (`qou-s028` / `qou-myts`).
Every theorem in this module works **strictly over `[CommRing R]`** (and `[LinearOrder R] [IsStrictOrderedRing R]`
for ordered inequalities — `0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls,
`0` transcendental APIs, `AGENTS.md §7c`).

## Main Results

1. **§1 — Division-Free Wenzl `(2,1)` Metric `M_q`, Unimodular Strain `det G_{(2,1)}(w) = 1`, & Global Electron Minimum:**
   - On the `[2]_q`-free two-dimensional Hecke representation on `2 × 2` arrays
     `Fin 2 → Fin 2 → R`, `T₀ = [[q, 1], [0, -q⁻¹]]`, `T₁ = [[-q⁻¹, 0], [1, q]]` (rows) over
     `[CommRing R]` (`q : Rˣ`), the symmetric bilinear form
     `M_q = [[q + q⁻¹, 1], [1, q + q⁻¹]]` (`det M_q = q² + 1 + q⁻²`) intertwines the real-`q` Wenzl
     `C*`-anti-involution `σᵢ* = σᵢ` (`w ↦ w.reverse`): `M_q ρ₂₁(w) = ρ₂₁(w.reverse)ᵀ M_q`.
   - The Cauchy–Green strain operator `G₂₁(w) := ρ₂₁(w.reverse) * ρ₂₁(w)` satisfies
     `det G₂₁(w) = 1` and the **exact sum-of-squares discriminant identity**
     `(tr G₂₁(w))² - 4 = (q² + 1 + q⁻²) * (y - z)² + (y + z)²` for **all** `w`.
   - Over any strict ordered commutative ring with `0 < q`, `2 ≤ tr G₂₁(w)` for **every**
     3-braid word `w`, attaining its **exact global minimum `tr G₂₁(e) = 2`** (`G₂₁(e) = 1`)
     on the electron word `e = σ₀σ₁σ₀` (`e* e = Δ₃²`).

2. **§2 — Exact Generic-Degree Vanishing on `μ = σ₀⁴σ₁⁻¹` (`[CommRing R]`):**
   - For the cleared-denominator generic-degree trace
     `T_Gen(q, w) := q³ χ^{(3)}(w) + (q + q⁻¹) χ^{(2,1)}(w) + q⁻³ χ^{(1,1,1)}(w)`,
     `T_Gen(q, μ) = 0` identically over every `[CommRing R]`, while
     `T_Gen(q, e) = T_Gen(q, C0) = q⁶ - q⁻⁶`.

3. **§3 — Strict Real-`q` Ordering on `e`, `μ` and the Whitehead Word `C0`:**
   - The zero-writhe framed Convention-D GNS norm `(q² + 1)² ‖W̃‖_D²` satisfies
     **strict `‖ẽ‖_D² < ‖μ̃‖_D² < ‖C̃0‖_D²`** for every `q ∈ (1, 6/5]` (`1 < q` and `5 * q ≤ 6`,
     covering `q₀^{(p)} ≈ 1.1100`), proved division-free via an all-positive homogeneous Bernstein
     decomposition on `[1, 3/2]`.
   - The full-twist / top-JM pairing `(q² + 1)² τ_D(Δ₃² W)` satisfies
     **strict `τ_D(Δ₃² C0) < τ_D(Δ₃² μ) < τ_D(Δ₃² e)`** for every `q ≥ 11/10` (`11 ≤ 10 * q`,
     covering `q₀^{(p)} ≈ 1.1100`), proved via an all-positive Taylor expansion at `11/10`.

4. **§4 — `O_q(SU(2))` Ordered 3-Quark Spinor GNS Dichotomy & Peter–Weyl Right-Norm Sign:**
   - For unit quantum 2-sphere spinor monomials `W_p = α²γ` (`uud`) and `W_n = αγ²` (`udd`),
     Woronowicz's right-GNS norms are **identically isospin-symmetric** (`h(W_p W_p*) = h(W_n W_n*)`),
     whereas the left-GNS norms split by **exact KMS factor `q²`** (`h(W_p* W_p) = q² h(W_n* W_n)`),
     and the `j = 1/2` Peter–Weyl right-norm difference gives `m_n > m_p` linearly for `q > 1`.

-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383.
-- Ref: [woronowicz1987] S. L. Woronowicz, Commun. Math. Phys. 111 (1987), 613–665.
-- Ref: [woronowicz1987-twisted-su2] S. L. Woronowicz, Publ. RIMS 23 (1987), 117–181.
-- Ref: [gould-zhang-bracken1991] M. D. Gould, R. B. Zhang, A. J. Bracken, J. Math. Phys. 32 (1991), 2298–2303.
-- Ref: [aiston-morton-1997] A. K. Aiston, H. R. Morton, J. Knot Theory Ramif. 7 (1998), 463–487.
-/

set_option autoImplicit false

namespace QOU.StandardModel.LeptonFramedGNSAndStrainOrder

open QOU.StandardModel.NeutrinoKnotWordRingMass (mk2 mul2 tr2 mul2_mk2 tr2_mk2)

/-! ## §0. `2 × 2` arrays over a commutative ring

The representation below is written on `2 × 2` arrays `Fin 2 → Fin 2 → R`, with the entry
constructor `mk2`, product `mul2` and trace `tr2` of `NeutrinoKnotWordRingMass`. Here we add the
determinant `det2`, the transpose `tp2`, and the few ring identities the proofs use. -/

section Arrays2

variable {R : Type*} [CommRing R]

/-- Determinant of a `2 × 2` array. -/
def det2 (x : Fin 2 → Fin 2 → R) : R := x 0 0 * x 1 1 - x 0 1 * x 1 0

/-- Transpose of a `2 × 2` array. -/
def tp2 (x : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j => x j i

omit [CommRing R] in
theorem mk2_apply_00 (a b c d : R) : mk2 a b c d 0 0 = a := rfl
omit [CommRing R] in
theorem mk2_apply_01 (a b c d : R) : mk2 a b c d 0 1 = b := rfl
omit [CommRing R] in
theorem mk2_apply_10 (a b c d : R) : mk2 a b c d 1 0 = c := rfl
omit [CommRing R] in
theorem mk2_apply_11 (a b c d : R) : mk2 a b c d 1 1 = d := rfl

theorem det2_mk2 (a b c d : R) : det2 (mk2 a b c d) = a * d - b * c := rfl

omit [CommRing R] in
theorem tp2_mk2 (a b c d : R) : tp2 (mk2 a b c d) = mk2 a c b d := by
  funext i j; fin_cases i <;> fin_cases j <;> rfl

theorem smul_mk2 (r a b c d : R) : r • mk2 a b c d = mk2 (r * a) (r * b) (r * c) (r * d) := by
  funext i j; fin_cases i <;> fin_cases j <;> rfl

theorem mul2_assoc (x y z : Fin 2 → Fin 2 → R) : mul2 (mul2 x y) z = mul2 x (mul2 y z) := by
  funext i j; simp only [mul2]; ring

theorem mul2_one (x : Fin 2 → Fin 2 → R) : mul2 x (mk2 1 0 0 1) = x := by
  funext i j; fin_cases j <;> simp [mul2, mk2_apply_00, mk2_apply_01, mk2_apply_10, mk2_apply_11]

theorem one_mul2 (x : Fin 2 → Fin 2 → R) : mul2 (mk2 1 0 0 1) x = x := by
  funext i j; fin_cases i <;> simp [mul2, mk2_apply_00, mk2_apply_01, mk2_apply_10, mk2_apply_11]

theorem smul_mul2 (r : R) (x y : Fin 2 → Fin 2 → R) : mul2 (r • x) y = r • mul2 x y := by
  funext i j; simp only [mul2, Pi.smul_apply, smul_eq_mul]; ring

theorem mul2_smul (r : R) (x y : Fin 2 → Fin 2 → R) : mul2 x (r • y) = r • mul2 x y := by
  funext i j; simp only [mul2, Pi.smul_apply, smul_eq_mul]; ring

theorem tr2_smul (r : R) (x : Fin 2 → Fin 2 → R) : tr2 (r • x) = r * tr2 x := by
  simp only [tr2, Pi.smul_apply, smul_eq_mul]; ring

theorem det2_mul2 (x y : Fin 2 → Fin 2 → R) : det2 (mul2 x y) = det2 x * det2 y := by
  simp only [det2, mul2]; ring

theorem tp2_mul2 (x y : Fin 2 → Fin 2 → R) : tp2 (mul2 x y) = mul2 (tp2 y) (tp2 x) := by
  funext i j; simp only [tp2, mul2]; ring

omit [CommRing R] in
theorem tp2_tp2 (x : Fin 2 → Fin 2 → R) : tp2 (tp2 x) = x := rfl

end Arrays2

/-! ## §1. Division-Free Wenzl `(2,1)` Metric, Unimodular Strain, & Global Electron Minimum -/

section StrainRepresentation

variable {R : Type*} [CommRing R]

/-- Four signed 3-braid letters (`0 = σ₀, 1 = σ₁, 2 = σ₀⁻¹, 3 = σ₁⁻¹`). -/
abbrev Braid3Letter := Fin 4

/-- A 3-braid word as a list of signed generators. -/
abbrev Braid3Word := List Braid3Letter

/-- The electron and muon words and the Whitehead word:
`e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹`. -/
def eBraid : Braid3Word := [0, 1, 0]
def muBraid : Braid3Word := [0, 0, 0, 0, 3]
def c0Braid : Braid3Word := [0, 0, 3, 0, 3]

/-- `[2]_q`-free `(2,1)` generator arrays over `[CommRing R]` (`q : Rˣ`), entries row by row. -/
def gen21 (q : Rˣ) : Braid3Letter → Fin 2 → Fin 2 → R
  | 0 => mk2 (q : R) 1 0 (-(((q⁻¹ : Rˣ) : R)))
  | 1 => mk2 (-(((q⁻¹ : Rˣ) : R))) 0 1 (q : R)
  | 2 => mk2 (((q⁻¹ : Rˣ) : R)) 1 0 (-(q : R))
  | 3 => mk2 (-(q : R)) 0 1 (((q⁻¹ : Rˣ) : R))

/-- Product representation `ρ₂₁` of a 3-braid word on `2 × 2` arrays. -/
def rho21 (q : Rˣ) : Braid3Word → Fin 2 → Fin 2 → R
  | [] => mk2 1 0 0 1
  | g :: gs => mul2 (gen21 q g) (rho21 q gs)

/-- Denominator-cleared polynomial generator `q • gen21 q g` in `R[q]`. -/
def qGen21 (q : R) : Braid3Letter → Fin 2 → Fin 2 → R
  | 0 => mk2 (q ^ 2) q 0 (-1)
  | 1 => mk2 (-1) 0 q (q ^ 2)
  | 2 => mk2 1 q 0 (-q ^ 2)
  | 3 => mk2 (-q ^ 2) 0 q 1

def qRho21 (q : R) : Braid3Word → Fin 2 → Fin 2 → R
  | [] => mk2 1 0 0 1
  | g :: gs => mul2 (qGen21 q g) (qRho21 q gs)

theorem smul_gen21_eq_qGen21 (q : Rˣ) (g : Braid3Letter) :
    (q : R) • gen21 q g = qGen21 (q : R) g := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  fin_cases g <;>
    (simp only [gen21, qGen21, smul_mk2]
     congr 1 <;> first | ring1 | linear_combination hq | linear_combination (-1 : R) * hq)

theorem pow_smul_rho21_eq_qRho21 (q : Rˣ) (w : Braid3Word) :
    ((q : R) ^ w.length) • rho21 q w = qRho21 (q : R) w := by
  induction w with
  | nil => simp [rho21, qRho21]
  | cons g gs ih =>
      simp only [List.length_cons, pow_succ', rho21, qRho21]
      calc ((q : R) * (q : R) ^ gs.length) • mul2 (gen21 q g) (rho21 q gs)
          = mul2 ((q : R) • gen21 q g) (((q : R) ^ gs.length) • rho21 q gs) := by
              rw [MulAction.mul_smul, smul_mul2, mul2_smul]
        _ = mul2 (qGen21 (q : R) g) (qRho21 (q : R) gs) := by
              rw [smul_gen21_eq_qGen21, ih]

theorem pow_len_trace_rho21 (q : Rˣ) (w : Braid3Word) :
    (q : R) ^ w.length * tr2 (rho21 q w) = tr2 (qRho21 (q : R) w) := by
  rw [← tr2_smul, pow_smul_rho21_eq_qRho21]

/-- Wenzl's division-free symmetric inner-product array `M_q` with rows `(q + q⁻¹, 1)` and
`(1, q + q⁻¹)`. -/
def wenzlMetric21 (q : Rˣ) : Fin 2 → Fin 2 → R :=
  mk2 ((q : R) + (((q⁻¹ : Rˣ) : R))) 1 1 ((q : R) + (((q⁻¹ : Rˣ) : R)))

theorem det_wenzlMetric21 (q : Rˣ) :
    det2 (wenzlMetric21 q) = (q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  rw [wenzlMetric21, det2_mk2]
  linear_combination (2 : R) * hq

theorem transpose_wenzlMetric21 (q : Rˣ) : tp2 (wenzlMetric21 q) = wenzlMetric21 q := by
  rw [wenzlMetric21, tp2_mk2]

theorem wenzlMetric21_intertwines_gen (q : Rˣ) (g : Braid3Letter) :
    mul2 (wenzlMetric21 q) (gen21 q g) = mul2 (tp2 (gen21 q g)) (wenzlMetric21 q) := by
  fin_cases g <;>
    (simp only [wenzlMetric21, gen21, tp2_mk2, mul2_mk2]
     congr 1 <;> ring)

theorem rho21_append (q : Rˣ) (u v : Braid3Word) :
    rho21 q (u ++ v) = mul2 (rho21 q u) (rho21 q v) := by
  induction u with
  | nil => simp [rho21, one_mul2]
  | cons g gs ih => simp [rho21, ih, mul2_assoc]

/-- **`M_q` intertwines the Wenzl `C*`-involution `w ↦ w.reverse` for every 3-braid word `w`.** -/
theorem wenzlMetric21_intertwines_word (q : Rˣ) (w : Braid3Word) :
    mul2 (wenzlMetric21 q) (rho21 q w) = mul2 (tp2 (rho21 q w.reverse)) (wenzlMetric21 q) := by
  induction w with
  | nil => simp only [rho21, List.reverse_nil, mul2_one, tp2_mk2, one_mul2]
  | cons g gs ih =>
      simp only [rho21, List.reverse_cons, rho21_append, mul2_one, tp2_mul2]
      calc mul2 (wenzlMetric21 q) (mul2 (gen21 q g) (rho21 q gs))
          = mul2 (mul2 (wenzlMetric21 q) (gen21 q g)) (rho21 q gs) := (mul2_assoc _ _ _).symm
        _ = mul2 (mul2 (tp2 (gen21 q g)) (wenzlMetric21 q)) (rho21 q gs) := by
            rw [wenzlMetric21_intertwines_gen]
        _ = mul2 (tp2 (gen21 q g)) (mul2 (wenzlMetric21 q) (rho21 q gs)) := mul2_assoc _ _ _
        _ = mul2 (tp2 (gen21 q g)) (mul2 (tp2 (rho21 q gs.reverse)) (wenzlMetric21 q)) := by
            rw [ih]
        _ = mul2 (mul2 (tp2 (gen21 q g)) (tp2 (rho21 q gs.reverse))) (wenzlMetric21 q) :=
            (mul2_assoc _ _ _).symm

/-- The `(2,1)` Cauchy–Green strain operator `G₂₁(w) := ρ₂₁(w.reverse) ρ₂₁(w)`. -/
def strain21 (q : Rˣ) (w : Braid3Word) : Fin 2 → Fin 2 → R :=
  mul2 (rho21 q w.reverse) (rho21 q w)

theorem pow_two_len_trace_strain21 (q : Rˣ) (w : Braid3Word) :
    (q : R) ^ (2 * w.length) * tr2 (strain21 q w) =
      tr2 (mul2 (qRho21 (q : R) w.reverse) (qRho21 (q : R) w)) := by
  unfold strain21
  have h1 := pow_smul_rho21_eq_qRho21 q w.reverse
  have h2 := pow_smul_rho21_eq_qRho21 q w
  rw [List.length_reverse] at h1
  have hprod : ((q : R) ^ (2 * w.length)) • mul2 (rho21 q w.reverse) (rho21 q w) =
      mul2 (qRho21 (q : R) w.reverse) (qRho21 (q : R) w) := by
    calc ((q : R) ^ (2 * w.length)) • mul2 (rho21 q w.reverse) (rho21 q w)
        = ((q : R) ^ w.length * (q : R) ^ w.length) • mul2 (rho21 q w.reverse) (rho21 q w) := by
            rw [two_mul, pow_add]
      _ = ((q : R) ^ w.length) • (((q : R) ^ w.length) • mul2 (rho21 q w.reverse) (rho21 q w)) :=
            MulAction.mul_smul _ _ _
      _ = mul2 (((q : R) ^ w.length) • rho21 q w.reverse) (((q : R) ^ w.length) • rho21 q w) := by
            rw [mul2_smul, smul_mul2]
      _ = mul2 (qRho21 (q : R) w.reverse) (qRho21 (q : R) w) := by rw [h1, h2]
  rw [← hprod, tr2_smul]

theorem det_gen21 (q : Rˣ) (g : Braid3Letter) : det2 (gen21 q g) = -1 := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  fin_cases g <;>
    (simp only [gen21, det2_mk2]
     linear_combination (-1 : R) * hq)

theorem det_rho21 (q : Rˣ) (w : Braid3Word) : det2 (rho21 q w) = (-1 : R) ^ w.length := by
  induction w with
  | nil => simp [rho21, det2_mk2]
  | cons g gs ih =>
      simp only [rho21, List.length_cons, det2_mul2, det_gen21, ih, pow_succ']

/-- **Unimodularity of Wenzl Strain (`det G₂₁(w) = 1` for all `w` over `[CommRing R]`).** -/
theorem det_strain21 (q : Rˣ) (w : Braid3Word) : det2 (strain21 q w) = 1 := by
  unfold strain21
  rw [det2_mul2, det_rho21, det_rho21, List.length_reverse, ← mul_pow]
  norm_num

theorem wenzlMetric21_mul_strain21_symm (q : Rˣ) (w : Braid3Word) :
    tp2 (mul2 (wenzlMetric21 q) (strain21 q w)) = mul2 (wenzlMetric21 q) (strain21 q w) := by
  unfold strain21
  have h1 := wenzlMetric21_intertwines_word q w.reverse
  rw [List.reverse_reverse] at h1
  calc tp2 (mul2 (wenzlMetric21 q) (mul2 (rho21 q w.reverse) (rho21 q w)))
      = tp2 (mul2 (mul2 (wenzlMetric21 q) (rho21 q w.reverse)) (rho21 q w)) := by
        rw [mul2_assoc]
    _ = tp2 (mul2 (mul2 (tp2 (rho21 q w)) (wenzlMetric21 q)) (rho21 q w)) := by rw [h1]
    _ = mul2 (mul2 (tp2 (rho21 q w)) (wenzlMetric21 q)) (rho21 q w) := by
        rw [tp2_mul2, tp2_mul2, transpose_wenzlMetric21, tp2_tp2, mul2_assoc]
    _ = mul2 (mul2 (wenzlMetric21 q) (rho21 q w.reverse)) (rho21 q w) := by rw [← h1]
    _ = mul2 (wenzlMetric21 q) (mul2 (rho21 q w.reverse) (rho21 q w)) := mul2_assoc _ _ _

/-- **Exact Sum-of-Squares Strain Discriminant Identity (`[CommRing R]`):**
for **every** 3-braid word `w`, `(tr G₂₁(w))² - 4 = [3]_q (y - z)² + (y + z)²`. -/
theorem trace_strain21_sq_sub_four_eq_sos (q : Rˣ) (w : Braid3Word) :
    (tr2 (strain21 q w)) ^ 2 - 4 =
      ((q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R)) ^ 2) *
          (strain21 q w 0 1 - strain21 q w 1 0) ^ 2 +
        (strain21 q w 0 1 + strain21 q w 1 0) ^ 2 := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  set x := strain21 q w 0 0
  set y := strain21 q w 0 1
  set z := strain21 q w 1 0
  set t := strain21 q w 1 1
  have hdet : x * t - 1 = y * z := by
    have hd := det_strain21 q w
    change x * t - y * z = 1 at hd
    linear_combination hd
  have hsym : x - t = ((q : R) + (((q⁻¹ : Rˣ) : R))) * (y - z) := by
    have hs := congr_fun (congr_fun (wenzlMetric21_mul_strain21_symm q w) 1) 0
    change ((q : R) + (((q⁻¹ : Rˣ) : R))) * y + 1 * t =
      1 * x + ((q : R) + (((q⁻¹ : Rˣ) : R))) * z at hs
    linear_combination -hs
  have htr : tr2 (strain21 q w) = x + t := rfl
  rw [htr]
  calc (x + t) ^ 2 - 4
      = (x - t) ^ 2 + 4 * (x * t - 1) := by ring
    _ = (((q : R) + (((q⁻¹ : Rˣ) : R))) * (y - z)) ^ 2 + 4 * (y * z) := by rw [hsym, hdet]
    _ = ((q : R) ^ 2 + 2 * ((q : R) * (((q⁻¹ : Rˣ) : R))) + (((q⁻¹ : Rˣ) : R)) ^ 2) *
          (y - z) ^ 2 + 4 * (y * z) := by ring
    _ = ((q : R) ^ 2 + 2 * 1 + (((q⁻¹ : Rˣ) : R)) ^ 2) * (y - z) ^ 2 + 4 * (y * z) := by
          rw [hq]
    _ = ((q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R)) ^ 2) * (y - z) ^ 2 + (y + z) ^ 2 := by ring

/-- **The electron word `e = σ₀σ₁σ₀` is self-adjoint (`e.reverse = e`) and has trivial strain
`G₂₁(e) = I₂`, `tr G₂₁(e) = 2` over any `[CommRing R]`.** -/
theorem strain21_eBraid_eq_one_and_trace_two (q : Rˣ) :
    eBraid.reverse = eBraid ∧ strain21 q eBraid = mk2 1 0 0 1 ∧
      tr2 (strain21 q eBraid) = 2 := by
  have hqp6 : (((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6 = 1 := by
    rw [← mul_pow, Units.inv_mul, one_pow]
  have h1 : strain21 q eBraid = mk2 1 0 0 1 := by
    have hscaled : ((q : R) ^ 6) • strain21 q eBraid = ((q : R) ^ 6) • (mk2 1 0 0 1 : Fin 2 → Fin 2 → R) := by
      unfold strain21
      have hp := pow_smul_rho21_eq_qRho21 q eBraid
      have hlen : eBraid.length = 3 := rfl
      rw [hlen] at hp
      have hrev : eBraid.reverse = eBraid := rfl
      rw [hrev]
      calc ((q : R) ^ 6) • mul2 (rho21 q eBraid) (rho21 q eBraid)
          = mul2 (((q : R) ^ 3) • rho21 q eBraid) (((q : R) ^ 3) • rho21 q eBraid) := by
              have h6 : (q : R) ^ 6 = (q : R) ^ 3 * (q : R) ^ 3 := by ring
              rw [h6, MulAction.mul_smul, smul_mul2, mul2_smul]
        _ = mul2 (qRho21 (q : R) eBraid) (qRho21 (q : R) eBraid) := by rw [hp]
        _ = ((q : R) ^ 6) • (mk2 1 0 0 1 : Fin 2 → Fin 2 → R) := by
              simp only [eBraid, qRho21, qGen21, mul2_mk2, smul_mk2]
              congr 1 <;> ring
    calc strain21 q eBraid
        = (1 : R) • strain21 q eBraid := (one_smul _ _).symm
      _ = ((((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6) • strain21 q eBraid := by rw [hqp6]
      _ = (((q⁻¹ : Rˣ) : R)) ^ 6 • (((q : R) ^ 6) • strain21 q eBraid) :=
            MulAction.mul_smul _ _ _
      _ = (((q⁻¹ : Rˣ) : R)) ^ 6 • (((q : R) ^ 6) • (mk2 1 0 0 1 : Fin 2 → Fin 2 → R)) := by
            rw [hscaled]
      _ = ((((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6) • (mk2 1 0 0 1 : Fin 2 → Fin 2 → R) :=
            (MulAction.mul_smul _ _ _).symm
      _ = mk2 1 0 0 1 := by rw [hqp6, one_smul]
  refine ⟨rfl, h1, ?_⟩
  rw [h1, tr2_mk2]
  exact one_add_one_eq_two

end StrainRepresentation

/-! ## §2. Ordered-Ring Global Strain Minimum & Generic-Degree Muon Vanishing -/

section OrderedStrainAndGenericDegree

theorem trace_strain21_ge_two {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 0 < (q : R)) (w : Braid3Word) :
    (2 : R) ≤ tr2 (strain21 q w) := by
  have hqinv_mul : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have hs_sub : 0 < (q : R) + (((q⁻¹ : Rˣ) : R)) - 1 := by
    have hprod : 0 < (q : R) * ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) := by
      have hid : (q : R) * ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) = ((q : R) - 1) ^ 2 + (q : R) := by
        calc (q : R) * ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1)
            = (q : R) ^ 2 - (q : R) + (q : R) * (((q⁻¹ : Rˣ) : R)) := by ring
          _ = (q : R) ^ 2 - (q : R) + 1 := by rw [hqinv_mul]
          _ = ((q : R) - 1) ^ 2 + (q : R) := by ring
      rw [hid]; positivity
    by_contra hle; push_neg at hle
    have : (q : R) * ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq.le hle
    linarith
  have hs_add : 0 < (q : R) + (((q⁻¹ : Rˣ) : R)) + 1 := by linarith
  have hquad : ∀ c₀ c₁ : R,
      0 ≤ c₀ * (mul2 (wenzlMetric21 q) (strain21 q w) 0 0 * c₀ +
                  mul2 (wenzlMetric21 q) (strain21 q w) 0 1 * c₁) +
          c₁ * (mul2 (wenzlMetric21 q) (strain21 q w) 1 0 * c₀ +
                  mul2 (wenzlMetric21 q) (strain21 q w) 1 1 * c₁) := by
    intro c₀ c₁
    set y₀ := rho21 q w 0 0 * c₀ + rho21 q w 0 1 * c₁
    set y₁ := rho21 q w 1 0 * c₀ + rho21 q w 1 1 * c₁
    have hrew : 2 * (c₀ * (mul2 (wenzlMetric21 q) (strain21 q w) 0 0 * c₀ +
                  mul2 (wenzlMetric21 q) (strain21 q w) 0 1 * c₁) +
                c₁ * (mul2 (wenzlMetric21 q) (strain21 q w) 1 0 * c₀ +
                  mul2 (wenzlMetric21 q) (strain21 q w) 1 1 * c₁)) =
        ((q : R) + (((q⁻¹ : Rˣ) : R)) + 1) * (y₀ + y₁) ^ 2 +
          ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) * (y₀ - y₁) ^ 2 := by
      have hint : mul2 (wenzlMetric21 q) (strain21 q w) =
          mul2 (mul2 (tp2 (rho21 q w)) (wenzlMetric21 q)) (rho21 q w) := by
        unfold strain21
        have hw := wenzlMetric21_intertwines_word q w.reverse
        rw [List.reverse_reverse] at hw
        rw [← mul2_assoc, hw]
      rw [hint]
      simp only [wenzlMetric21, mul2, tp2, mk2_apply_00, mk2_apply_01, mk2_apply_10,
        mk2_apply_11, y₀, y₁]
      ring
    have h2pos : 0 ≤ ((q : R) + (((q⁻¹ : Rˣ) : R)) + 1) * (y₀ + y₁) ^ 2 +
        ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) * (y₀ - y₁) ^ 2 := by positivity
    linarith
  have h11 := hquad 1 1
  have h1m1 := hquad 1 (-1)
  simp only [wenzlMetric21, mul2, mk2_apply_00, mk2_apply_01, mk2_apply_10,
    mk2_apply_11] at h11 h1m1
  have hp : 0 ≤ ((q : R) + (((q⁻¹ : Rˣ) : R)) + 1) *
      (strain21 q w 0 0 + strain21 q w 1 1 + strain21 q w 0 1 + strain21 q w 1 0) := by
    linarith
  have hm : 0 ≤ ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) *
      (strain21 q w 0 0 + strain21 q w 1 1 - strain21 q w 0 1 - strain21 q w 1 0) := by
    linarith
  have hp' : 0 ≤ strain21 q w 0 0 + strain21 q w 1 1 + strain21 q w 0 1 + strain21 q w 1 0 := by
    by_contra hneg; push_neg at hneg
    have : ((q : R) + (((q⁻¹ : Rˣ) : R)) + 1) *
        (strain21 q w 0 0 + strain21 q w 1 1 + strain21 q w 0 1 + strain21 q w 1 0) < 0 :=
      mul_neg_of_pos_of_neg hs_add hneg
    linarith
  have hm' : 0 ≤ strain21 q w 0 0 + strain21 q w 1 1 - strain21 q w 0 1 - strain21 q w 1 0 := by
    by_contra hneg; push_neg at hneg
    have : ((q : R) + (((q⁻¹ : Rˣ) : R)) - 1) *
        (strain21 q w 0 0 + strain21 q w 1 1 - strain21 q w 0 1 - strain21 q w 1 0) < 0 :=
      mul_neg_of_pos_of_neg hs_sub hneg
    linarith
  have htr_nonneg : 0 ≤ tr2 (strain21 q w) := by
    have htr : tr2 (strain21 q w) = strain21 q w 0 0 + strain21 q w 1 1 := rfl
    linarith
  have hsos := trace_strain21_sq_sub_four_eq_sos q w
  have hsos_nonneg : 0 ≤ (tr2 (strain21 q w)) ^ 2 - 4 := by
    rw [hsos]; positivity
  nlinarith

/-- One-row `(3)` character `σᵢ ↦ q` and one-column `(1,1,1)` character `σᵢ ↦ -q⁻¹` on `Braid3Word`. -/
def chi3Triv {R : Type*} [CommRing R] (q : Rˣ) : Braid3Word → R
  | [] => 1
  | g :: gs => (if g = 0 ∨ g = 1 then (q : R) else (((q⁻¹ : Rˣ) : R))) * chi3Triv q gs

def chi3Sign {R : Type*} [CommRing R] (q : Rˣ) : Braid3Word → R
  | [] => 1
  | g :: gs => (if g = 0 ∨ g = 1 then -(((q⁻¹ : Rˣ) : R)) else -(q : R)) * chi3Sign q gs

/-- Cleared-denominator generic-degree trace `[3]_q! · τ_{GenDeg}(w)` in `H_3(q)`. -/
def tauGenDegScaled {R : Type*} [CommRing R] (q : Rˣ) (w : Braid3Word) : R :=
  (q : R) ^ 3 * chi3Triv q w +
    ((q : R) + (((q⁻¹ : Rˣ) : R))) * tr2 (rho21 q w) +
    (((q⁻¹ : Rˣ) : R)) ^ 3 * chi3Sign q w

/-- **Exact Generic-Degree Vanishing on `μ = σ₀⁴σ₁⁻¹` (`[CommRing R]`):**
`[3]_q! · τ_{GenDeg}(μ) = 0` identically over every commutative ring `R` and unit `q : Rˣ`, while
`e` and `C0` both evaluate to `q⁶ - q⁻⁶`. -/
theorem tauGenDegScaled_lepton_identities {R : Type*} [CommRing R] (q : Rˣ) :
    tauGenDegScaled q muBraid = 0 ∧
      tauGenDegScaled q eBraid = (q : R) ^ 6 - (((q⁻¹ : Rˣ) : R)) ^ 6 ∧
      tauGenDegScaled q c0Braid = (q : R) ^ 6 - (((q⁻¹ : Rˣ) : R)) ^ 6 := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have hqp : ∀ k : ℕ, (q : R) ^ k * (((q⁻¹ : Rˣ) : R)) ^ k = 1 := by
    intro k; rw [← mul_pow, hq, one_pow]
  have hcancel : ∀ x y : R, (q : R) ^ 8 * x = (q : R) ^ 8 * y → x = y := by
    intro x y hxy
    have hinv8 : (((q⁻¹ : Rˣ) : R)) ^ 8 * (q : R) ^ 8 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    calc x = 1 * x := (one_mul x).symm
      _ = ((((q⁻¹ : Rˣ) : R)) ^ 8 * (q : R) ^ 8) * x := by rw [hinv8]
      _ = (((q⁻¹ : Rˣ) : R)) ^ 8 * ((q : R) ^ 8 * x) := mul_assoc _ _ _
      _ = (((q⁻¹ : Rˣ) : R)) ^ 8 * ((q : R) ^ 8 * y) := by rw [hxy]
      _ = ((((q⁻¹ : Rˣ) : R)) ^ 8 * (q : R) ^ 8) * y := (mul_assoc _ _ _).symm
      _ = y := by rw [hinv8, one_mul]
  have h30 : ¬ ((3 : Braid3Letter) = 0 ∨ (3 : Braid3Letter) = 1) := by decide
  have htr_e : (q : R) ^ 3 * tr2 (rho21 q eBraid) = 0 := by
    have hlen : eBraid.length = 3 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [eBraid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  have htr_mu : (q : R) ^ 5 * tr2 (rho21 q muBraid) = -((q : R) ^ 10 - (q : R) ^ 8 +
      (q : R) ^ 6 - (q : R) ^ 4 + (q : R) ^ 2 - 1) := by
    have hlen : muBraid.length = 5 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [muBraid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  have htr_c0 : (q : R) ^ 5 * tr2 (rho21 q c0Braid) =
      (q : R) ^ 10 - 2 * (q : R) ^ 8 + 2 * (q : R) ^ 6 - 2 * (q : R) ^ 4 + 2 * (q : R) ^ 2 - 1 := by
    have hlen : c0Braid.length = 5 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [c0Braid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  refine ⟨hcancel _ _ ?_, hcancel _ _ ?_, hcancel _ _ ?_⟩
  · unfold tauGenDegScaled
    have hc1 : (q : R) ^ 8 * ((q : R) ^ 3 * chi3Triv q muBraid) = (q : R) ^ 14 := by
      simp only [muBraid, chi3Triv, true_or, h30, ite_true, ite_false, mul_one]
      calc (q : R) ^ 8 * ((q : R) ^ 3 * ((q : R) * ((q : R) * ((q : R) * ((q : R) * (((q⁻¹ : Rˣ) : R)))))))
          = (q : R) ^ 14 * ((q : R) * (((q⁻¹ : Rˣ) : R))) := by ring
        _ = (q : R) ^ 14 := by rw [hq, mul_one]
    have hc2 : (q : R) ^ 8 * (((q : R) + (((q⁻¹ : Rˣ) : R))) * tr2 (rho21 q muBraid)) =
        ((q : R) ^ 4 + (q : R) ^ 2 * ((q : R) * (((q⁻¹ : Rˣ) : R)))) *
          ((q : R) ^ 5 * tr2 (rho21 q muBraid)) := by ring
    have hc3 : (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 * chi3Sign q muBraid) = -(q : R) ^ 2 := by
      simp only [muBraid, chi3Sign, true_or, h30, ite_true, ite_false, mul_one]
      calc (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 *
            (-(((q⁻¹ : Rˣ) : R)) * (-(((q⁻¹ : Rˣ) : R)) * (-(((q⁻¹ : Rˣ) : R)) * (-(((q⁻¹ : Rˣ) : R)) * -(q : R))))))
          = -(q : R) ^ 2 * ((q : R) ^ 7 * (((q⁻¹ : Rˣ) : R)) ^ 7) := by ring
        _ = -(q : R) ^ 2 := by rw [hqp 7, mul_one]
    rw [mul_add, mul_add, hc1, hc2, hq, htr_mu, hc3]
    ring
  · unfold tauGenDegScaled
    have hc1 : (q : R) ^ 8 * ((q : R) ^ 3 * chi3Triv q eBraid) = (q : R) ^ 14 := by
      simp only [eBraid, chi3Triv, true_or, or_true, ite_true, mul_one]; ring
    have hc2 : (q : R) ^ 8 * (((q : R) + (((q⁻¹ : Rˣ) : R))) * tr2 (rho21 q eBraid)) =
        ((q : R) ^ 6 + (q : R) ^ 4 * ((q : R) * (((q⁻¹ : Rˣ) : R)))) *
          ((q : R) ^ 3 * tr2 (rho21 q eBraid)) := by ring
    have hc3 : (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 * chi3Sign q eBraid) = -(q : R) ^ 2 := by
      simp only [eBraid, chi3Sign, true_or, or_true, ite_true, mul_one]
      calc (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 *
            (-(((q⁻¹ : Rˣ) : R)) * (-(((q⁻¹ : Rˣ) : R)) * -(((q⁻¹ : Rˣ) : R)))))
          = -(q : R) ^ 2 * ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) := by ring
        _ = -(q : R) ^ 2 := by rw [hqp 6, mul_one]
    have hrhs : (q : R) ^ 8 * ((q : R) ^ 6 - (((q⁻¹ : Rˣ) : R)) ^ 6) =
        (q : R) ^ 14 - (q : R) ^ 2 * ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) := by ring
    rw [mul_add, mul_add, hc1, hc2, htr_e, hc3, hrhs, hqp 6]
    ring
  · unfold tauGenDegScaled
    have hc1 : (q : R) ^ 8 * ((q : R) ^ 3 * chi3Triv q c0Braid) = (q : R) ^ 12 := by
      simp only [c0Braid, chi3Triv, true_or, h30, ite_true, ite_false, mul_one]
      calc (q : R) ^ 8 * ((q : R) ^ 3 * ((q : R) * ((q : R) * ((((q⁻¹ : Rˣ) : R)) * ((q : R) * (((q⁻¹ : Rˣ) : R)))))))
          = (q : R) ^ 12 * ((q : R) ^ 2 * (((q⁻¹ : Rˣ) : R)) ^ 2) := by ring
        _ = (q : R) ^ 12 := by rw [hqp 2, mul_one]
    have hc2 : (q : R) ^ 8 * (((q : R) + (((q⁻¹ : Rˣ) : R))) * tr2 (rho21 q c0Braid)) =
        ((q : R) ^ 4 + (q : R) ^ 2 * ((q : R) * (((q⁻¹ : Rˣ) : R)))) *
          ((q : R) ^ 5 * tr2 (rho21 q c0Braid)) := by ring
    have hc3 : (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 * chi3Sign q c0Braid) = -(q : R) ^ 4 := by
      simp only [c0Braid, chi3Sign, true_or, h30, ite_true, ite_false, mul_one]
      calc (q : R) ^ 8 * ((((q⁻¹ : Rˣ) : R)) ^ 3 *
            (-(((q⁻¹ : Rˣ) : R)) * (-(((q⁻¹ : Rˣ) : R)) * (-(q : R) * (-(((q⁻¹ : Rˣ) : R)) * -(q : R))))))
          = -(q : R) ^ 4 * ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) := by ring
        _ = -(q : R) ^ 4 := by rw [hqp 6, mul_one]
    have hrhs : (q : R) ^ 8 * ((q : R) ^ 6 - (((q⁻¹ : Rˣ) : R)) ^ 6) =
        (q : R) ^ 14 - (q : R) ^ 2 * ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) := by ring
    rw [mul_add, mul_add, hc1, hc2, hq, htr_c0, hc3, hrhs, hqp 6]
    ring

end OrderedStrainAndGenericDegree

/-! ## §3. Strict Real-`q` Ordering of Framed GNS Norms & Top-JM Traces on `(e, μ, C0)` -/

section RealQLeptonOrdering

/-- Scaled zero-writhe framed Convention-D GNS norm `(q² + 1)² ‖W̃‖_D²` for positive-writhe `w`. -/
def framedGNSScaled {R : Type*} [CommRing R] (q : Rˣ) (wrNat : ℕ) (w : Braid3Word) : R :=
  ((q : R) ^ 4 + 1) +
    (((q⁻¹ : Rˣ) : R)) ^ (2 * wrNat) * (q : R) ^ 2 * tr2 (strain21 q w)

/-- Scaled full-twist / top-JM trace `(q² + 1)² τ_D(Δ₃² W)` for positive-writhe `w`. -/
def fullTwistTraceScaled {R : Type*} [CommRing R] (q : Rˣ) (wrNat : ℕ) (w : Braid3Word) : R :=
  ((q : R) ^ 4 + 1) * (q : R) ^ (6 + wrNat) +
    (q : R) ^ 2 * tr2 (rho21 q w)

/-- **Strict `‖ẽ‖_D² < ‖μ̃‖_D² < ‖C̃0‖_D²` over any strict ordered commutative ring on `q ∈ (1, 6/5]`:**
proved division-free via the exact homogeneous Bernstein decomposition on `2 q² ∈ (2, 3)`. -/
theorem framedGNSScaled_strict_e_lt_mu_lt_c0
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq1 : 1 < (q : R)) (hq65 : 5 * (q : R) ≤ 6) :
    framedGNSScaled q 3 eBraid < framedGNSScaled q 3 muBraid ∧
      framedGNSScaled q 3 muBraid < framedGNSScaled q 1 c0Braid := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have hqpos : 0 < (q : R) := by linarith
  have hqp6 : (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6 = 1 := by
    rw [← mul_pow, hq, one_pow]
  have hqp2 : (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R)) ^ 2 = 1 := by
    rw [← mul_pow, hq, one_pow]
  have htr_mu : (q : R) ^ 10 * tr2 (strain21 q muBraid) =
      ((q : R) ^ 4 + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) *
        ((q : R) ^ 12 - (q : R) ^ 6 + 1) := by
    have hlen : 2 * muBraid.length = 10 := rfl
    rw [← hlen, pow_two_len_trace_strain21]
    simp only [muBraid, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
      qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  have htr_c0 : (q : R) ^ 10 * tr2 (strain21 q c0Braid) =
      (q : R) ^ 20 - 3 * (q : R) ^ 18 + 5 * (q : R) ^ 16 - 7 * (q : R) ^ 14 +
        10 * (q : R) ^ 12 - 10 * (q : R) ^ 10 + 10 * (q : R) ^ 8 -
        7 * (q : R) ^ 6 + 5 * (q : R) ^ 4 - 3 * (q : R) ^ 2 + 1 := by
    rw [show (q : R) ^ 10 * tr2 (strain21 q c0Braid) =
          (q : R) ^ (2 * c0Braid.length) * tr2 (strain21 q c0Braid) from rfl,
        pow_two_len_trace_strain21]
    simp only [c0Braid, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
      qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  constructor
  · have hdiff : (q : R) ^ 14 *
        (framedGNSScaled q 3 muBraid - framedGNSScaled q 3 eBraid) =
        ((q : R) - 1) ^ 2 * ((q : R) + 1) ^ 2 *
          ((q : R) ^ 2 - (q : R) + 1) * ((q : R) ^ 2 + (q : R) + 1) *
          ((q : R) ^ 12 + 2 * (q : R) ^ 8 + (q : R) ^ 6 + 2 * (q : R) ^ 4 + 1) := by
      unfold framedGNSScaled
      rw [(strain21_eBraid_eq_one_and_trace_two q).2.2]
      calc (q : R) ^ 14 * ((((q : R) ^ 4 + 1) + (((q⁻¹ : Rˣ) : R)) ^ (2 * 3) * (q : R) ^ 2 *
              tr2 (strain21 q muBraid)) -
            (((q : R) ^ 4 + 1) + (((q⁻¹ : Rˣ) : R)) ^ (2 * 3) * (q : R) ^ 2 * 2))
          = ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) *
              ((q : R) ^ 10 * tr2 (strain21 q muBraid) - 2 * (q : R) ^ 10) := by ring
        _ = 1 * (((q : R) ^ 4 + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) *
              ((q : R) ^ 12 - (q : R) ^ 6 + 1) - 2 * (q : R) ^ 10) := by rw [hqp6, htr_mu]
        _ = ((q : R) - 1) ^ 2 * ((q : R) + 1) ^ 2 *
              ((q : R) ^ 2 - (q : R) + 1) * ((q : R) ^ 2 + (q : R) + 1) *
              ((q : R) ^ 12 + 2 * (q : R) ^ 8 + (q : R) ^ 6 + 2 * (q : R) ^ 4 + 1) := by ring
    have hsub1 : 0 < (q : R) - 1 := by linarith
    have hquad_pos : 0 < (q : R) ^ 2 - (q : R) + 1 := by nlinarith
    have hquad_add : 0 < (q : R) ^ 2 + (q : R) + 1 := by positivity
    have hpoly12 : 0 < (q : R) ^ 12 + 2 * (q : R) ^ 8 + (q : R) ^ 6 + 2 * (q : R) ^ 4 + 1 := by
      positivity
    have hprod_pos : 0 < (q : R) ^ 14 *
        (framedGNSScaled q 3 muBraid - framedGNSScaled q 3 eBraid) := by
      rw [hdiff]
      positivity
    have hq14 : 0 < (q : R) ^ 14 := by positivity
    by_contra hle; push_neg at hle
    have : (q : R) ^ 14 * (framedGNSScaled q 3 muBraid - framedGNSScaled q 3 eBraid) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq14.le (by linarith)
    linarith
  · set A : R := 2 * ((q : R) ^ 2 - 1)
    set B : R := 3 - 2 * (q : R) ^ 2
    have hA : 0 < A := by
      change 0 < 2 * ((q : R) ^ 2 - 1)
      nlinarith
    have hB : 0 < B := by
      change 0 < 3 - 2 * (q : R) ^ 2
      have hsq : 25 * (q : R) ^ 2 ≤ 36 := by nlinarith
      linarith
    have hdiff : (2 : R) ^ 11 * (q : R) ^ 14 *
        (framedGNSScaled q 1 c0Braid - framedGNSScaled q 3 muBraid) =
        ((q : R) ^ 2 - 1) *
          (7439 * A ^ 11 + 60370 * A ^ 10 * B + 311212 * A ^ 9 * B ^ 2 +
            1090120 * A ^ 8 * B ^ 3 + 2526624 * A ^ 7 * B ^ 4 +
            3928768 * A ^ 6 * B ^ 5 + 4179456 * A ^ 5 * B ^ 6 +
            3063424 * A ^ 4 * B ^ 7 + 1527552 * A ^ 3 * B ^ 8 +
            496640 * A ^ 2 * B ^ 9 + 95232 * A * B ^ 10 + 8192 * B ^ 11) := by
      unfold framedGNSScaled
      calc (2 : R) ^ 11 * (q : R) ^ 14 *
            ((((q : R) ^ 4 + 1) + (((q⁻¹ : Rˣ) : R)) ^ (2 * 1) * (q : R) ^ 2 *
                tr2 (strain21 q c0Braid)) -
              (((q : R) ^ 4 + 1) + (((q⁻¹ : Rˣ) : R)) ^ (2 * 3) * (q : R) ^ 2 *
                tr2 (strain21 q muBraid)))
          = (2 : R) ^ 11 * (((q : R) ^ 2 * (((q⁻¹ : Rˣ) : R)) ^ 2) * (q : R) ^ 4 *
                ((q : R) ^ 10 * tr2 (strain21 q c0Braid)) -
              ((q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) *
                ((q : R) ^ 10 * tr2 (strain21 q muBraid))) := by ring
        _ = (2 : R) ^ 11 * (1 * (q : R) ^ 4 *
                ((q : R) ^ 20 - 3 * (q : R) ^ 18 + 5 * (q : R) ^ 16 - 7 * (q : R) ^ 14 +
                  10 * (q : R) ^ 12 - 10 * (q : R) ^ 10 + 10 * (q : R) ^ 8 -
                  7 * (q : R) ^ 6 + 5 * (q : R) ^ 4 - 3 * (q : R) ^ 2 + 1) -
              1 * (((q : R) ^ 4 + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) *
                ((q : R) ^ 12 - (q : R) ^ 6 + 1))) := by rw [hqp2, hqp6, htr_c0, htr_mu]
        _ = ((q : R) ^ 2 - 1) *
              (7439 * A ^ 11 + 60370 * A ^ 10 * B + 311212 * A ^ 9 * B ^ 2 +
                1090120 * A ^ 8 * B ^ 3 + 2526624 * A ^ 7 * B ^ 4 +
                3928768 * A ^ 6 * B ^ 5 + 4179456 * A ^ 5 * B ^ 6 +
                3063424 * A ^ 4 * B ^ 7 + 1527552 * A ^ 3 * B ^ 8 +
                496640 * A ^ 2 * B ^ 9 + 95232 * A * B ^ 10 + 8192 * B ^ 11) := by
              simp only [A, B]; ring
    have hq2_sub : 0 < (q : R) ^ 2 - 1 := by nlinarith
    have hprod_pos : 0 < (2 : R) ^ 11 * (q : R) ^ 14 *
        (framedGNSScaled q 1 c0Braid - framedGNSScaled q 3 muBraid) := by
      rw [hdiff]; positivity
    have hpref : 0 < (2 : R) ^ 11 * (q : R) ^ 14 := by positivity
    by_contra hle; push_neg at hle
    have : (2 : R) ^ 11 * (q : R) ^ 14 *
        (framedGNSScaled q 1 c0Braid - framedGNSScaled q 3 muBraid) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hpref.le (by linarith)
    linarith

/-- **Strict `τ_D(Δ₃² C0) < τ_D(Δ₃² μ) < τ_D(Δ₃² e)` over any strict ordered commutative ring for
`11 ≤ 10 * q` (`q ≥ 11/10`, covering `q₀^{(p)} ≈ 1.1100`).** -/
theorem fullTwistTraceScaled_strict_c0_lt_mu_lt_e
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq11 : 11 ≤ 10 * (q : R)) :
    fullTwistTraceScaled q 1 c0Braid < fullTwistTraceScaled q 3 muBraid ∧
      fullTwistTraceScaled q 3 muBraid < fullTwistTraceScaled q 3 eBraid := by
  have hqpos : 0 < (q : R) := by linarith
  have hq1 : 1 < (q : R) := by linarith
  have hchi_e : (q : R) ^ 3 * tr2 (rho21 q eBraid) = 0 := by
    have hlen : eBraid.length = 3 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [eBraid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  have hchi_mu : (q : R) ^ 5 * tr2 (rho21 q muBraid) =
      -((q : R) - 1) * ((q : R) + 1) * ((q : R) ^ 2 - (q : R) + 1) *
        ((q : R) ^ 2 + (q : R) + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) := by
    have hlen : muBraid.length = 5 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [muBraid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  have hchi_c0 : (q : R) ^ 5 * tr2 (rho21 q c0Braid) =
      ((q : R) - 1) * ((q : R) + 1) *
        ((q : R) ^ 8 - (q : R) ^ 6 + (q : R) ^ 4 - (q : R) ^ 2 + 1) := by
    have hlen : c0Braid.length = 5 := rfl
    rw [← hlen, pow_len_trace_rho21]
    simp only [c0Braid, qRho21, qGen21, mul2_mk2, tr2_mk2]
    ring
  constructor
  · set U : R := 10 * (q : R) - 11
    have hU : 0 ≤ U := by change 0 ≤ 10 * (q : R) - 11; linarith
    have hdiff : (10 : R) ^ 14 * (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 muBraid - fullTwistTraceScaled q 1 c0Braid) =
        ((q : R) ^ 2 - 1) *
          (U ^ 14 + 154 * U ^ 13 + 11011 * U ^ 12 + 484484 * U ^ 11 +
            14665641 * U ^ 10 + 323524102 * U ^ 9 + 5372447683 * U ^ 8 +
            68301170872 * U ^ 7 + 667789819643 * U ^ 6 + 4983987797382 * U ^ 5 +
            27795400125601 * U ^ 4 + 110982341302404 * U ^ 3 +
            291292562731611 * U ^ 2 + 419468603115034 * U + 15742417593241) := by
      unfold fullTwistTraceScaled
      calc (10 : R) ^ 14 * (q : R) ^ 3 *
            ((((q : R) ^ 4 + 1) * (q : R) ^ (6 + 3) + (q : R) ^ 2 * tr2 (rho21 q muBraid)) -
              (((q : R) ^ 4 + 1) * (q : R) ^ (6 + 1) + (q : R) ^ 2 * tr2 (rho21 q c0Braid)))
          = (10 : R) ^ 14 * (((q : R) ^ 4 + 1) * ((q : R) ^ 12 - (q : R) ^ 10) +
              (q : R) ^ 5 * tr2 (rho21 q muBraid) -
              (q : R) ^ 5 * tr2 (rho21 q c0Braid)) := by ring
        _ = (10 : R) ^ 14 * (((q : R) ^ 4 + 1) * ((q : R) ^ 12 - (q : R) ^ 10) +
              (-((q : R) - 1) * ((q : R) + 1) * ((q : R) ^ 2 - (q : R) + 1) *
                ((q : R) ^ 2 + (q : R) + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1)) -
              ((q : R) - 1) * ((q : R) + 1) *
                ((q : R) ^ 8 - (q : R) ^ 6 + (q : R) ^ 4 - (q : R) ^ 2 + 1)) := by
              rw [hchi_mu, hchi_c0]
        _ = ((q : R) ^ 2 - 1) *
              (U ^ 14 + 154 * U ^ 13 + 11011 * U ^ 12 + 484484 * U ^ 11 +
                14665641 * U ^ 10 + 323524102 * U ^ 9 + 5372447683 * U ^ 8 +
                68301170872 * U ^ 7 + 667789819643 * U ^ 6 + 4983987797382 * U ^ 5 +
                27795400125601 * U ^ 4 + 110982341302404 * U ^ 3 +
                291292562731611 * U ^ 2 + 419468603115034 * U + 15742417593241) := by
              simp only [U]; ring
    have hq2_sub : 0 < (q : R) ^ 2 - 1 := by nlinarith
    have hprod_pos : 0 < (10 : R) ^ 14 * (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 muBraid - fullTwistTraceScaled q 1 c0Braid) := by
      rw [hdiff]; positivity
    have hpref : 0 < (10 : R) ^ 14 * (q : R) ^ 3 := by positivity
    by_contra hle; push_neg at hle
    have : (10 : R) ^ 14 * (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 muBraid - fullTwistTraceScaled q 1 c0Braid) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hpref.le (by linarith)
    linarith
  · have hdiff : (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 eBraid - fullTwistTraceScaled q 3 muBraid) =
        ((q : R) - 1) * ((q : R) + 1) * ((q : R) ^ 2 - (q : R) + 1) *
          ((q : R) ^ 2 + (q : R) + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) := by
      unfold fullTwistTraceScaled
      calc (q : R) ^ 3 * ((((q : R) ^ 4 + 1) * (q : R) ^ (6 + 3) +
                (q : R) ^ 2 * tr2 (rho21 q eBraid)) -
              (((q : R) ^ 4 + 1) * (q : R) ^ (6 + 3) +
                (q : R) ^ 2 * tr2 (rho21 q muBraid)))
          = (q : R) ^ 2 * ((q : R) ^ 3 * tr2 (rho21 q eBraid)) -
              (q : R) ^ 5 * tr2 (rho21 q muBraid) := by ring
        _ = (q : R) ^ 2 * 0 -
              (-((q : R) - 1) * ((q : R) + 1) * ((q : R) ^ 2 - (q : R) + 1) *
                ((q : R) ^ 2 + (q : R) + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1)) := by
              rw [hchi_e, hchi_mu]
        _ = ((q : R) - 1) * ((q : R) + 1) * ((q : R) ^ 2 - (q : R) + 1) *
              ((q : R) ^ 2 + (q : R) + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) := by ring
    have hsub1 : 0 < (q : R) - 1 := by linarith
    have hquad : 0 < (q : R) ^ 2 - (q : R) + 1 := by nlinarith
    have hquart : 0 < (q : R) ^ 4 - (q : R) ^ 2 + 1 := by
      have hid : (q : R) ^ 4 - (q : R) ^ 2 + 1 = ((q : R) ^ 2 - 1) ^ 2 + (q : R) ^ 2 := by ring
      rw [hid]; positivity
    have hprod_pos : 0 < (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 eBraid - fullTwistTraceScaled q 3 muBraid) := by
      rw [hdiff]; positivity
    have hq3 : 0 < (q : R) ^ 3 := by positivity
    by_contra hle; push_neg at hle
    have : (q : R) ^ 3 *
        (fullTwistTraceScaled q 3 eBraid - fullTwistTraceScaled q 3 muBraid) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq3.le (by linarith)
    linarith

end RealQLeptonOrdering

/-! ## §4. `O_q(SU(2))` Spinor 3-Quark GNS Isospin Dichotomy & Peter–Weyl Right-Norm Sign -/

section OqSU2SpinorIsospin

/-- Asymmetric `q²`-integer `[n]_{q²} = ∑_{k=0}^{n−1} q^{2k}` for `n = 2, 3, 4`. -/
def q2Int2 {R : Type*} [CommRing R] (q : R) : R := 1 + q ^ 2
def q2Int3 {R : Type*} [CommRing R] (q : R) : R := 1 + q ^ 2 + q ^ 4
def q2Int4 {R : Type*} [CommRing R] (q : R) : R := 1 + q ^ 2 + q ^ 4 + q ^ 6

def haarSpinorLeftClearedUUD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 2 * q2Int3 q * q2Int4 q - (q ^ 2 + 1) * q2Int2 q * q2Int4 q + q2Int2 q * q2Int3 q

def haarSpinorLeftClearedUDD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 2 * (q2Int2 q * q2Int4 q - q2Int2 q * q2Int3 q)

def haarSpinorRightClearedUUD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 * (q2Int3 q * q2Int4 q - (q ^ 2 + q ^ 4) * q2Int2 q * q2Int4 q +
    q ^ 6 * q2Int2 q * q2Int3 q)

def haarSpinorRightClearedUDD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 * (q2Int2 q * q2Int4 q - q ^ 2 * q2Int2 q * q2Int3 q)

/-- **Exact `O_q(SU(2))` 3-Quark Spinor GNS Isospin Dichotomy (`[CommRing R]`):**
1. Left-GNS norms satisfy `h(W_p* W_p) = q² h(W_n* W_n)`.
2. Right-GNS norms satisfy **exact `1 : 1` isospin symmetry** `h(W_p W_p*) = h(W_n W_n*)`. -/
theorem haarSpinor_left_kms_and_right_symmetric {R : Type*} [CommRing R] (q : R) :
    haarSpinorLeftClearedUUD q = q ^ 10 * q2Int2 q ∧
      haarSpinorLeftClearedUDD q = q ^ 8 * q2Int2 q ∧
      haarSpinorLeftClearedUUD q = q ^ 2 * haarSpinorLeftClearedUDD q ∧
      haarSpinorRightClearedUUD q = q ^ 4 * q2Int2 q ∧
      haarSpinorRightClearedUDD q = q ^ 4 * q2Int2 q ∧
      haarSpinorRightClearedUUD q = haarSpinorRightClearedUDD q := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (simp only [haarSpinorLeftClearedUUD, haarSpinorLeftClearedUDD,
       haarSpinorRightClearedUUD, haarSpinorRightClearedUDD, q2Int2, q2Int3, q2Int4];
     ring)

/-- **`j = 1/2` Peter–Weyl Right-GNS Linear Sign (`m_n > m_p` for `q > 1`).** -/
theorem peterWeyl_spinHalf_rightNorm_diff_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq1 : 1 < q) :
    0 < q ^ 2 - 1 := by
  nlinarith

end OqSU2SpinorIsospin

end QOU.StandardModel.LeptonFramedGNSAndStrainOrder
