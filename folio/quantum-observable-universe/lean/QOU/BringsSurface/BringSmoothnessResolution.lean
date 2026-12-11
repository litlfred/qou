import QOU.BringsSurface.BringColourEllipticBlock
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Smoothness of Bring's surface and intrinsic resolution of the colour branch points

Owner ruling 2026-12-11 ("Formalise now"), block `prop:brings-smoothness-resolution`. The block-
local Lean proves item 1 and replaces item 2 by a ring identity unrelated to `z − z_c`. This
module states and proves both items on the actual equations.

* Item 1 (`bring_transverse_in_P4`): as in the block-local file (Vandermonde factorisation of the
  Jacobian minors and the two-value lemma), reproduced in this namespace so that the block has
  one library reference.
* Item 2 (`intrinsic_resolution`): over an integral domain of characteristic zero, let `r₁, r₂, r₃` be the
  three colour values over `z` (the roots of the colour cubic `F(·, z)`), let `z_c` be a branch
  point (`D(z_c, 1) = 0`) and `δ = r₁ − r₂`. Then
  `δ² · W = −(z − z_c) · Q(z, z_c)` exactly, with `W = ((r₁ − r₃)(r₂ − r₃))²`, where
  `Q(z_c, z_c) = D'(z_c) ≠ 0` (the branch point is a simple zero of the discriminant) and, at the
  branch point itself, `W ≠ 0` (only two sheets meet: the cubic never has a triple root). So
  `z − z_c = unit · δ²` near the branch point: `δ` is a local coordinate in which the projection
  is a simple double cover, and no external blow-up is needed.

The inputs are polynomial identities and the separability certificate of `D` from
`BringColourEllipticBlock.lean`. No analytic input is used.
-/

namespace QOU.BringsSurface.SmoothnessResolution

def bringPowerSum1 (x : Fin 5 → ℂ) : ℂ :=
  x 0 + x 1 + x 2 + x 3 + x 4

/-- Second Newton power sum $p_2(x) = \sum_{r=0}^4 x_r^2$ on $\mathbb{C}^5$. -/
def bringPowerSum2 (x : Fin 5 → ℂ) : ℂ :=
  x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 + x 4 ^ 2

/-- Third Newton power sum $p_3(x) = \sum_{r=0}^4 x_r^3$ on $\mathbb{C}^5$. -/
def bringPowerSum3 (x : Fin 5 → ℂ) : ℂ :=
  x 0 ^ 3 + x 1 ^ 3 + x 2 ^ 3 + x 3 ^ 3 + x 4 ^ 3

/-- The affine cone over Bring's surface in $\mathbb{C}^5$, cut out by the
    three power-sum equations $p_1(x) = p_2(x) = p_3(x) = 0$. -/
def OnBringSurfaceLocus (x : Fin 5 → ℂ) : Prop :=
  bringPowerSum1 x = 0 ∧ bringPowerSum2 x = 0 ∧ bringPowerSum3 x = 0

/-- The $3 \times 3$ minor of the $3 \times 5$ Jacobian matrix
    $\partial(p_1, p_2, p_3)/\partial(x_0, \dots, x_4)$ on columns $(i, j, k)$:
    $$\det \begin{pmatrix} 1 & 1 & 1 \\ 2 x_i & 2 x_j & 2 x_k \\ 3 x_i^2 & 3 x_j^2 & 3 x_k^2 \end{pmatrix}.$$ -/
def bringJacobianMinor (x : Fin 5 → ℂ) (i j k : Fin 5) : ℂ :=
  1 * (2 * x j * (3 * x k ^ 2) - 2 * x k * (3 * x j ^ 2)) -
  1 * (2 * x i * (3 * x k ^ 2) - 2 * x k * (3 * x i ^ 2)) +
  1 * (2 * x i * (3 * x j ^ 2) - 2 * x j * (3 * x i ^ 2))

/-- **Vandermonde factorisation of the Bring Jacobian minor.**
    Every $3 \times 3$ minor of $\partial(p_1, p_2, p_3)/\partial x$ equals
    $6 (x_j - x_i)(x_k - x_i)(x_k - x_j)$. -/
theorem bringJacobianMinor_eq_six_vandermonde (x : Fin 5 → ℂ) (i j k : Fin 5) :
    bringJacobianMinor x i j k = 6 * (x j - x i) * (x k - x i) * (x k - x j) := by
  unfold bringJacobianMinor
  ring

/-- Any three pairwise-distinct coordinates $(x_i, x_j, x_k)$ give a non-vanishing
    $3 \times 3$ Jacobian minor. -/
theorem bringJacobianMinor_ne_zero (x : Fin 5 → ℂ) (i j k : Fin 5)
    (hij : x i ≠ x j) (hik : x i ≠ x k) (hjk : x j ≠ x k) :
    bringJacobianMinor x i j k ≠ 0 := by
  rw [bringJacobianMinor_eq_six_vandermonde]
  have h6 : (6 : ℂ) ≠ 0 := by norm_num
  exact mul_ne_zero
    (mul_ne_zero (mul_ne_zero h6 (sub_ne_zero.mpr hij.symm)) (sub_ne_zero.mpr hik.symm))
    (sub_ne_zero.mpr hjk.symm)

/-- Algebraic identity expressing $\sum_{r=0}^4 (x_r - a)(x_r - b)$ in terms of
    $p_1(x)$, $p_2(x)$, and $5ab$. -/
theorem two_value_sum_identity (x : Fin 5 → ℂ) (a b : ℂ) :
    (x 0 - a) * (x 0 - b) + (x 1 - a) * (x 1 - b) + (x 2 - a) * (x 2 - b) +
    (x 3 - a) * (x 3 - b) + (x 4 - a) * (x 4 - b) =
    bringPowerSum2 x - (a + b) * bringPowerSum1 x + 5 * a * b := by
  unfold bringPowerSum1 bringPowerSum2
  ring

/-- If every coordinate $x_r$ takes values in $\{0, b\}$ and $p_1(x) = 0$, then either
    $b = 0$ or all five coordinates vanish. -/
theorem eq_zero_of_mem_zero_pair (x : Fin 5 → ℂ) (b : ℂ)
    (hp1 : bringPowerSum1 x = 0)
    (h0 : x 0 = 0 ∨ x 0 = b) (h1 : x 1 = 0 ∨ x 1 = b)
    (h2 : x 2 = 0 ∨ x 2 = b) (h3 : x 3 = 0 ∨ x 3 = b)
    (h4 : x 4 = 0 ∨ x 4 = b) :
    b = 0 ∨ (x 0 = 0 ∧ x 1 = 0 ∧ x 2 = 0 ∧ x 3 = 0 ∧ x 4 = 0) := by
  unfold bringPowerSum1 at hp1
  rcases h0 with h0 | h0 <;> rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;>
    rcases h3 with h3 | h3 <;> rcases h4 with h4 | h4
  · right
    exact ⟨h0, h1, h2, h3, h4⟩
  all_goals
    left
    rw [h0, h1, h2, h3, h4] at hp1
    first
    | linear_combination hp1
    | linear_combination hp1 / 2
    | linear_combination hp1 / 3
    | linear_combination hp1 / 4
    | linear_combination hp1 / 5

/-- Consequently, if every coordinate $x_r \in \{0, b\}$ and $p_1(x) = 0$, then every
    coordinate $x_r = 0$. -/
theorem all_zero_of_mem_zero_pair (x : Fin 5 → ℂ) (b : ℂ)
    (hp1 : bringPowerSum1 x = 0)
    (hall : ∀ r : Fin 5, x r = 0 ∨ x r = b) :
    ∀ r : Fin 5, x r = 0 := by
  rcases eq_zero_of_mem_zero_pair x b hp1 (hall 0) (hall 1) (hall 2) (hall 3) (hall 4) with
    hb | ⟨z0, z1, z2, z3, z4⟩
  · intro r
    rcases hall r with hr | hr
    · exact hr
    · exact hr.trans hb
  · intro r
    match r with
    | ⟨0, _⟩ => exact z0
    | ⟨1, _⟩ => exact z1
    | ⟨2, _⟩ => exact z2
    | ⟨3, _⟩ => exact z3
    | ⟨4, _⟩ => exact z4
    | ⟨n + 5, h⟩ => omega

/-- If every coordinate $x_r$ takes values in $\{a, b\}$ and $p_1(x) = p_2(x) = 0$,
    then every coordinate $x_r = 0$. -/
theorem all_zero_of_two_values (x : Fin 5 → ℂ) (a b : ℂ)
    (hp1 : bringPowerSum1 x = 0) (hp2 : bringPowerSum2 x = 0)
    (hall : ∀ r : Fin 5, x r = a ∨ x r = b) :
    ∀ r : Fin 5, x r = 0 := by
  have hprod : ∀ r : Fin 5, (x r - a) * (x r - b) = 0 := by
    intro r
    rcases hall r with hr | hr
    · rw [hr, sub_self, zero_mul]
    · rw [hr, sub_self, mul_zero]
  have hsum : 5 * a * b = 0 := by
    have hid := two_value_sum_identity x a b
    rw [hprod 0, hprod 1, hprod 2, hprod 3, hprod 4, hp1, hp2] at hid
    linear_combination -hid
  have hab : a = 0 ∨ b = 0 := by
    have h5 : (5 : ℂ) ≠ 0 := by norm_num
    have hab' : a * b = 0 := by
      rcases mul_eq_zero.mp (by linear_combination hsum : (5 : ℂ) * (a * b) = 0) with h50 | hab0
      · exact False.elim (h5 h50)
      · exact hab0
    exact mul_eq_zero.mp hab'
  rcases hab with ha | hb
  · apply all_zero_of_mem_zero_pair x b hp1
    intro r
    rcases hall r with hr | hr
    · left; exact hr.trans ha
    · right; exact hr
  · apply all_zero_of_mem_zero_pair x a hp1
    intro r
    rcases hall r with hr | hr
    · right; exact hr
    · left; exact hr.trans hb

/-- **Claim 1 (Smoothness / Transversality in $\mathbb{P}^4(\mathbb{C})$).**
    Every non-zero point $x \in \mathbb{C}^5 \setminus \{0\}$ on the Bring surface
    locus $p_1(x) = p_2(x) = p_3(x) = 0$ has at least one non-vanishing $3 \times 3$
    Jacobian minor. -/
def BringTransverseInP4 : Prop :=
  ∀ x : Fin 5 → ℂ, OnBringSurfaceLocus x → (∃ r : Fin 5, x r ≠ 0) →
    ∃ i j k : Fin 5, bringJacobianMinor x i j k ≠ 0

/-- **Proof of Claim 1 (`BringTransverseInP4`).** -/
theorem bring_transverse_in_P4 : BringTransverseInP4 := by
  intro x ⟨hp1, hp2, _hp3⟩ ⟨r₀, hr₀⟩
  by_contra hno
  push_neg at hno
  have hall_two : ∀ i j k : Fin 5, x i = x j ∨ x k = x i ∨ x k = x j := by
    intro i j k
    by_contra hne
    push_neg at hne
    exact bringJacobianMinor_ne_zero x i j k hne.1 hne.2.1.symm hne.2.2.symm (hno i j k)
  have hzero : ∀ r : Fin 5, x r = 0 := by
    by_cases hall0 : ∀ s : Fin 5, x s = x 0
    · apply all_zero_of_two_values x (x 0) (x 0) hp1 hp2
      intro r
      exact Or.inl (hall0 r)
    · push_neg at hall0
      rcases hall0 with ⟨s, hs⟩
      apply all_zero_of_two_values x (x 0) (x s) hp1 hp2
      intro r
      rcases hall_two 0 s r with h0s | hr0 | hrs
      · exact False.elim (hs h0s.symm)
      · exact Or.inl hr0
      · exact Or.inr hrs
  exact hr₀ (hzero r₀)


/-! ## Item 2: intrinsic resolution of the branch points -/

open QOU.BringsSurface.ColourEllipticBlock

/-- The divided difference `Q(z, c)` with `D(z, 1) − D(c, 1) = (z − c) Q(z, c)`. -/
def divDiff {R : Type*} [CommRing R] (z c : R) : R :=
  16 * (z ^ 5 + z ^ 4 * c + z ^ 3 * c ^ 2 + z ^ 2 * c ^ 3 + z * c ^ 4 + c ^ 5) +
    24 * (z ^ 4 + z ^ 3 * c + z ^ 2 * c ^ 2 + z * c ^ 3 + c ^ 4) +
    35 * (z ^ 3 + z ^ 2 * c + z * c ^ 2 + c ^ 3) + 50 * (z ^ 2 + z * c + c ^ 2) +
    35 * (z + c) + 24

theorem sextic_sub {R : Type*} [CommRing R] (z c : R) :
    sextic z 1 - sextic c 1 = (z - c) * divDiff z c := by
  simp only [sextic, divDiff]; ring

/-- `Q(c, c) = D'(c)`. -/
theorem divDiff_diag {R : Type*} [CommRing R] (c : R) :
    divDiff c c = 96 * c ^ 5 + 120 * c ^ 4 + 140 * c ^ 3 + 150 * c ^ 2 + 70 * c + 24 := by
  simp only [divDiff]; ring

/-- A branch point is a simple zero of the discriminant: `D'(c) ≠ 0` when `D(c, 1) = 0`. -/
theorem branch_point_simple {R : Type*} [CommRing R] [CharZero R] (c : R)
    (hD : sextic c 1 = 0) :
    divDiff c c ≠ 0 := by
  intro h0
  rw [divDiff_diag] at h0
  have bez : (-19776 * c ^ 4 - 18576 * c ^ 3 + 4184 * c ^ 2 + 4364 * c + 4684) * sextic c 1 +
      (3296 * c ^ 5 + 3920 * c ^ 4 + 1450 * c ^ 3 + 2620 * c ^ 2 - 430 * c - 2456) *
        (96 * c ^ 5 + 120 * c ^ 4 + 140 * c ^ 3 + 150 * c ^ 2 + 70 * c + 24) = 16000 := by
    simp only [sextic]; ring
  rw [hD, h0, mul_zero, mul_zero, add_zero] at bez
  norm_num at bez

/-- **The colour cubic has no triple root** (characteristic zero): only two sheets ever meet.
Over any commutative ring of characteristic zero: the three Vieta conditions for a triple root
`r` generate an ideal containing the integer `90` (explicit certificate below, with integer
coefficients, so nothing is divided). -/
theorem no_triple_root {R : Type*} [CommRing R] [CharZero R] (z r : R)
    (v1 : 3 * r = -(z + 1)) (v2 : 3 * r ^ 2 = z ^ 2 + z + 1)
    (v3 : r ^ 3 = -(z ^ 3 + z ^ 2 + z + 1)) : False := by
  have h90 : (90 : R) = 0 := by
    linear_combination
      (-18 * r ^ 2 * z - 45 * r ^ 2 - 72 * r * z ^ 2 - 207 * r * z - 45 * r + 24 * z ^ 3
        + 93 * z ^ 2 + 84 * z + 15) * v1 +
      (78 * z ^ 2 + 228 * z + 60) * v2 + (54 * z + 135) * v3
  norm_num at h90

/-- **Item 2: intrinsic resolution.** Over an integral domain of characteristic zero (for example
`ℂ`), let `r₁, r₂, r₃` be
the colour values over `z` (Vieta for `F(·, z)`), and `z_c` a branch point. Then
`(r₁ − r₂)² · W = −(z − z_c) · Q(z, z_c)` with `W = ((r₁ − r₃)(r₂ − r₃))²`, `Q(z_c, z_c) ≠ 0`, and,
if `r₁ = r₂` at `z = z_c`, `W ≠ 0`. -/
theorem intrinsic_resolution {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    (z zc r1 r2 r3 : R)
    (v1 : r1 + r2 + r3 = -(z + 1)) (v2 : r1 * r2 + r1 * r3 + r2 * r3 = z ^ 2 + z + 1)
    (v3 : r1 * r2 * r3 = -(z ^ 3 + z ^ 2 + z + 1)) (hc : sextic zc 1 = 0) :
    (r1 - r2) ^ 2 * ((r1 - r3) * (r2 - r3)) ^ 2 = -((z - zc) * divDiff z zc) ∧
      divDiff zc zc ≠ 0 ∧
      (z = zc → r1 = r2 → ((r1 - r3) * (r2 - r3)) ^ 2 ≠ 0) := by
  have key : ((r1 - r2) * (r1 - r3) * (r2 - r3)) ^ 2 = -sextic z 1 := by
    have := disc_eq_neg_sextic z (1 : R)
    rw [← disc_eq_prod_sq r1 r2 r3]
    convert this using 2
    · rw [v1]; ring
    · rw [v2]; ring
    · rw [v3]; ring
  refine ⟨?_, branch_point_simple zc hc, ?_⟩
  · rw [← sextic_sub, hc, sub_zero, ← key]; ring
  · intro hz h12 hW
    have h13 : (r1 - r3) * (r2 - r3) = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hW
    have h3 : r3 = r1 := by
      rw [h12] at h13
      have := mul_self_eq_zero.mp h13
      exact (sub_eq_zero.mp this).symm.trans h12.symm
    subst h3
    rw [← h12] at v1 v2 v3
    exact no_triple_root z r3 (by linear_combination v1) (by linear_combination v2)
      (by linear_combination v3)

/-- **`prop:brings-smoothness-resolution`.** Item 1 (transversality in `P⁴`) and item 2
(intrinsic resolution at every branch point, over `ℂ`). -/
theorem brings_smoothness_resolution :
    BringTransverseInP4 ∧
      ∀ z zc r1 r2 r3 : ℂ, r1 + r2 + r3 = -(z + 1) →
        r1 * r2 + r1 * r3 + r2 * r3 = z ^ 2 + z + 1 →
        r1 * r2 * r3 = -(z ^ 3 + z ^ 2 + z + 1) → sextic zc 1 = 0 →
        (r1 - r2) ^ 2 * ((r1 - r3) * (r2 - r3)) ^ 2 = -((z - zc) * divDiff z zc) ∧
          divDiff zc zc ≠ 0 ∧ (z = zc → r1 = r2 → ((r1 - r3) * (r2 - r3)) ^ 2 ≠ 0) :=
  ⟨bring_transverse_in_P4, fun z zc r1 r2 r3 v1 v2 v3 hc =>
    intrinsic_resolution z zc r1 r2 r3 v1 v2 v3 hc⟩

end QOU.BringsSurface.SmoothnessResolution
