import MathlibExt.UqRankTwoFibre
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.LocalRing.Basic

/-!
# The standard form of a rank-two duality pairing over a commutative ring

`R` is a commutative ring, `q p = 1`, and `E` is a `2 × 2` array with unit determinant `D` that
satisfies the loop equation `2 E₀₀E₁₁ - E₀₁² - E₁₀² = -(q + p) D`.

* `sq_sub`, `sq_add`: `q (E₀₁ - E₁₀)² = (q + 1)² D` and
  `q ((E₀₁ + E₁₀)² - 4 E₀₀E₁₁) = (q - 1)² D`.
* `isCompl_line`: if `q² - 1` is a unit, `R²` is the direct sum of the lines `line E p`, the kernel
  of `E + p Eᵀ`, and `line Eᵀ p`; both are isotropic.
* `exists_std_iff`: `E` is congruent to `(0, 1; -p, 0)` exactly when `line E p` is free of rank one.
* `exists_std_of_isLocalRing`, `exists_std_of_pid`: this holds over a local ring and over a
  principal ideal domain.
* `gram_pos`: over a linearly ordered commutative ring the metric `(G Gᵀ)⁻¹` is positive definite.
-/

set_option autoImplicit false

namespace MathlibExt.RankTwoPairing

open MathlibExt.UqRankTwoFibre

variable {R : Type*} [CommRing R] {q p : R}

/-- The determinant of an array. -/
def det (E : T R) : R := E 0 0 * E 1 1 - E 0 1 * E 1 0

/-- The transposed array. -/
def tr (E : T R) : T R := fun i j => E j i

/-- `Gᵀ E G`. -/
def cong (G E : T R) : T R := mul (tr G) (mul E G)

/-- The standard pairing `(0, 1; -p, 0)`. -/
def std (p : R) : T R := mk 0 1 (-p) 0

/-- The loop equation. -/
def Loop (q p : R) (E : T R) : Prop :=
  2 * (E 0 0 * E 1 1) - E 0 1 ^ 2 - E 1 0 ^ 2 = -(q + p) * det E

theorem loop_tr {E : T R} (hE : Loop q p E) : Loop q p (tr E) := by
  simp only [Loop, tr, det] at hE ⊢; linear_combination hE

theorem det_tr (E : T R) : det (tr E) = det E := by simp only [det, tr]; ring

theorem det_cong (G E : T R) : det (cong G E) = det G ^ 2 * det E := by
  simp only [det, cong, mul, tr]; ring

/-- An array congruent to the standard pairing satisfies the loop equation. -/
theorem loop_of_std (h : q * p = 1) {G E : T R} (hG : IsUnit (det G)) (hs : cong G E = std p) :
    Loop q p E := by
  obtain ⟨u, hu⟩ := hG
  have h1 : 2 * (cong G E 0 0 * cong G E 1 1) - cong G E 0 1 ^ 2 - cong G E 1 0 ^ 2
      + (q + p) * det (cong G E) = det G ^ 2 * (2 * (E 0 0 * E 1 1) - E 0 1 ^ 2 - E 1 0 ^ 2
        + (q + p) * det E) := by
    simp only [det, cong, mul, tr]; ring
  have h2 : det G ^ 2 * (2 * (E 0 0 * E 1 1) - E 0 1 ^ 2 - E 1 0 ^ 2 + (q + p) * det E) = 0 := by
    rw [← h1, hs]; simp only [std, det, mk00, mk01, mk10, mk11]; linear_combination h
  rw [← hu, ← Units.val_pow_eq_pow_val, Units.mul_right_eq_zero] at h2
  simp only [Loop]; linear_combination h2

/-! ## The two discriminants -/

theorem sq_sub (h : q * p = 1) {E : T R} (hE : Loop q p E) :
    q * (E 0 1 - E 1 0) ^ 2 = (q + 1) ^ 2 * det E := by
  simp only [Loop] at hE
  have e : det E = E 0 0 * E 1 1 - E 0 1 * E 1 0 := rfl
  linear_combination (-q) * hE + det E * h - 2 * q * e

theorem sq_add (h : q * p = 1) {E : T R} (hE : Loop q p E) :
    q * ((E 0 1 + E 1 0) ^ 2 - 4 * (E 0 0 * E 1 1)) = (q - 1) ^ 2 * det E := by
  have e : det E = E 0 0 * E 1 1 - E 0 1 * E 1 0 := rfl
  linear_combination sq_sub h hE + 4 * q * e

/-! ## The isotropic lines -/

/-- The kernel of `E + p Eᵀ`. -/
def line (E : T R) (p : R) : Submodule R (Fin 2 → R) where
  carrier := {v | (E 0 0 + p * E 0 0) * v 0 + (E 0 1 + p * E 1 0) * v 1 = 0 ∧
    (E 1 0 + p * E 0 1) * v 0 + (E 1 1 + p * E 1 1) * v 1 = 0}
  add_mem' {v w} hv hw := by
    refine ⟨?_, ?_⟩ <;> simp only [Pi.add_apply]
    · linear_combination hv.1 + hw.1
    · linear_combination hv.2 + hw.2
  zero_mem' := by simp
  smul_mem' c v hv := by
    refine ⟨?_, ?_⟩ <;> simp only [Pi.smul_apply, smul_eq_mul]
    · linear_combination c * hv.1
    · linear_combination c * hv.2

theorem mem_line {E : T R} {v : Fin 2 → R} : v ∈ line E p ↔
    (E 0 0 + p * E 0 0) * v 0 + (E 0 1 + p * E 1 0) * v 1 = 0 ∧
    (E 1 0 + p * E 0 1) * v 0 + (E 1 1 + p * E 1 1) * v 1 = 0 := Iff.rfl

/-- The determinant of `E + p Eᵀ` vanishes. -/
theorem det_line (h : q * p = 1) {E : T R} (hE : Loop q p E) :
    (E 0 0 + p * E 0 0) * (E 1 1 + p * E 1 1) = (E 0 1 + p * E 1 0) * (E 1 0 + p * E 0 1) := by
  simp only [Loop, det] at hE
  linear_combination p * hE - (E 0 0 * E 1 1 - E 0 1 * E 1 0) * h

/-- `(1 - p) (E₀₁ - E₁₀)`, the difference of the off-diagonal entries of `E + p Eᵀ`. -/
def gap (E : T R) (p : R) : R := (1 - p) * (E 0 1 - E 1 0)

theorem gap_isUnit (h : q * p = 1) {E : T R} (hE : Loop q p E) (hD : IsUnit (det E))
    (hq : IsUnit (q ^ 2 - 1)) : IsUnit (gap E p) := by
  have hq1 : IsUnit ((q + 1) * (q - 1)) := by convert hq using 1; ring
  have hqu : IsUnit q := isUnit_iff_exists_inv.2 ⟨p, h⟩
  refine IsUnit.mul ?_ ?_
  · have : (1 - p) * q = q - 1 := by linear_combination -h
    exact isUnit_of_mul_isUnit_left (this ▸ isUnit_of_mul_isUnit_right hq1)
  · have h1 : IsUnit (q * (E 0 1 - E 1 0) ^ 2) := by
      rw [sq_sub h hE]; exact ((isUnit_of_mul_isUnit_left hq1).pow 2).mul hD
    exact (isUnit_pow_iff two_ne_zero).1 (isUnit_of_mul_isUnit_right h1)

/-- `gap` times the projection onto `line E p` along `line Eᵀ p`. -/
def prj (E : T R) (p : R) (v : Fin 2 → R) : Fin 2 → R :=
  ![(E 0 1 + p * E 1 0) * v 0 + (E 1 1 + p * E 1 1) * v 1,
    -((E 0 0 + p * E 0 0) * v 0 + (E 1 0 + p * E 0 1) * v 1)]

theorem prj_zero (E : T R) (v : Fin 2 → R) :
    prj E p v 0 = (E 0 1 + p * E 1 0) * v 0 + (E 1 1 + p * E 1 1) * v 1 := rfl
theorem prj_one (E : T R) (v : Fin 2 → R) :
    prj E p v 1 = -((E 0 0 + p * E 0 0) * v 0 + (E 1 0 + p * E 0 1) * v 1) := rfl

theorem prj_mem (h : q * p = 1) {E : T R} (hE : Loop q p E) (v : Fin 2 → R) :
    prj E p v ∈ line E p := by
  have h1 := det_line h hE
  refine ⟨?_, ?_⟩ <;> rw [prj_zero, prj_one]
  · linear_combination v 1 * h1
  · linear_combination -(v 0) * h1

/-- On `line Eᵀ p` the projection vanishes. -/
theorem prj_eq_zero {E : T R} {v : Fin 2 → R} (hv : v ∈ line (tr E) p) : prj E p v = 0 := by
  obtain ⟨h1, h2⟩ := hv
  simp only [tr] at h1 h2
  funext i; fin_cases i
  · exact h2
  · show -(_ : R) = 0
    rw [h1, neg_zero]

theorem prj_sub (E : T R) (v : Fin 2 → R) :
    prj E p v - prj (tr E) p v = gap E p • v := by
  funext i; fin_cases i
  · show prj E p v 0 - prj (tr E) p v 0 = gap E p * v 0
    simp only [prj_zero, tr, gap]; ring
  · show prj E p v 1 - prj (tr E) p v 1 = gap E p * v 1
    simp only [prj_one, tr, gap]; ring

theorem isCompl_line (h : q * p = 1) {E : T R} (hE : Loop q p E) (hD : IsUnit (det E))
    (hq : IsUnit (q ^ 2 - 1)) : IsCompl (line E p) (line (tr E) p) := by
  obtain ⟨g, hg⟩ := gap_isUnit h hE hD hq
  refine ⟨Submodule.disjoint_def.2 fun v hv hv' => ?_, codisjoint_iff_le_sup.2 fun v _ => ?_⟩
  · have h1 := prj_sub (p := p) E v
    rw [prj_eq_zero hv', prj_eq_zero (E := tr E) (by exact hv), sub_zero, ← hg] at h1
    have h2 := congrArg (fun z => ((g⁻¹ : Rˣ) : R) • z) h1
    simpa only [smul_zero, smul_smul, Units.inv_mul, one_smul] using h2.symm
  · refine Submodule.mem_sup.2 ⟨((g⁻¹ : Rˣ) : R) • prj E p v, Submodule.smul_mem _ _ (prj_mem h hE v),
      -(((g⁻¹ : Rˣ) : R) • prj (tr E) p v), Submodule.neg_mem _ (Submodule.smul_mem _ _
        (prj_mem h (loop_tr hE) v)), ?_⟩
    rw [← sub_eq_add_neg, ← smul_sub, prj_sub, ← hg, smul_smul, Units.inv_mul, one_smul]

/-- A line from a generator `u` with `c₀ u₀ + c₁ u₁ = 1`. -/
theorem nonempty_equiv {L : Submodule R (Fin 2 → R)} {u : Fin 2 → R} (hu : u ∈ L) {c0 c1 : R}
    (hc : c0 * u 0 + c1 * u 1 = 1) (hL : ∀ v ∈ L, ∃ r : R, r • u = v) : Nonempty (R ≃ₗ[R] L) := by
  refine ⟨LinearEquiv.ofBijective (LinearMap.toSpanSingleton R L ⟨u, hu⟩) ⟨?_, ?_⟩⟩
  · refine (injective_iff_map_eq_zero _).2 fun r hr => ?_
    have h1 : r • u = 0 := congrArg Subtype.val hr
    have h2 : r * u 0 = 0 := congrFun h1 0
    have h3 : r * u 1 = 0 := congrFun h1 1
    linear_combination c0 * h2 + c1 * h3 - r * hc
  · rintro ⟨v, hv⟩
    obtain ⟨r, hr⟩ := hL v hv
    exact ⟨r, Subtype.ext hr⟩

/-! ## The standard form -/

/-- **The standard form.** `E` is congruent to `(0, 1; -p, 0)` exactly when the kernel of `E + p Eᵀ`
is free of rank one. -/
theorem exists_std_iff (h : q * p = 1) {E : T R} (hE : Loop q p E) (hD : IsUnit (det E))
    (hq : IsUnit (q ^ 2 - 1)) :
    (∃ G : T R, IsUnit (det G) ∧ cong G E = std p) ↔ Nonempty (R ≃ₗ[R] line E p) := by
  have hp2 : IsUnit ((1 - p) * (1 + p)) := by
    refine isUnit_of_mul_isUnit_left (y := q ^ 2) ?_
    convert hq using 1; linear_combination (-(q * p + 1)) * h
  constructor
  · rintro ⟨G, hG, hs⟩
    obtain ⟨i, hi⟩ := isUnit_iff_exists_inv.1 hG
    obtain ⟨j, hj⟩ := isUnit_iff_exists_inv.1 hp2
    have s00 := congrFun (congrFun hs 0) 0
    have s01 := congrFun (congrFun hs 0) 1
    have s10 := congrFun (congrFun hs 1) 0
    simp only [cong, mul, tr, std, mk00, mk01, mk10] at s00 s01 s10
    simp only [det] at hi
    -- the first column of `G` generates the line
    refine nonempty_equiv (u := fun i => G i 0) (c0 := i * G 1 1) (c1 := -(i * G 0 1)) ?_ ?_
      fun v hv => ?_
    · -- `Gᵀ z = 0` for `z = (E + p Eᵀ) u`
      have a1 : G 0 0 * ((E 0 0 + p * E 0 0) * G 0 0 + (E 0 1 + p * E 1 0) * G 1 0)
          + G 1 0 * ((E 1 0 + p * E 0 1) * G 0 0 + (E 1 1 + p * E 1 1) * G 1 0) = 0 := by
        linear_combination (1 + p) * s00
      have a2 : G 0 1 * ((E 0 0 + p * E 0 0) * G 0 0 + (E 0 1 + p * E 1 0) * G 1 0)
          + G 1 1 * ((E 1 0 + p * E 0 1) * G 0 0 + (E 1 1 + p * E 1 1) * G 1 0) = 0 := by
        linear_combination s10 + p * s01
      refine ⟨?_, ?_⟩
      · linear_combination (i * G 1 1) * a1 - (i * G 1 0) * a2
          - ((E 0 0 + p * E 0 0) * G 0 0 + (E 0 1 + p * E 1 0) * G 1 0) * hi
      · linear_combination (i * G 0 0) * a2 - (i * G 0 1) * a1
          - ((E 1 0 + p * E 0 1) * G 0 0 + (E 1 1 + p * E 1 1) * G 1 0) * hi
    · linear_combination hi
    · obtain ⟨h1, h2⟩ := hv
      -- the second coordinate of `v` in the basis of the columns vanishes
      have b1 : (G 0 0 * v 1 - G 1 0 * v 0) * ((1 - p) * (1 + p)) = 0 := by
        linear_combination (G 0 0 * G 1 1 - G 0 1 * G 1 0) * (G 0 0 * h1 + G 1 0 * h2)
          - (v 0 * G 1 1 - v 1 * G 0 1) * ((1 + p) * s00)
          - (G 0 0 * v 1 - G 1 0 * v 0) * (s01 + p * s10)
      have b2 : G 0 0 * v 1 - G 1 0 * v 0 = 0 := by
        linear_combination j * b1 - (G 0 0 * v 1 - G 1 0 * v 0) * hj
      refine ⟨i * (v 0 * G 1 1 - v 1 * G 0 1), funext fun k => ?_⟩
      fin_cases k
      · show i * (v 0 * G 1 1 - v 1 * G 0 1) * G 0 0 = v 0
        linear_combination v 0 * hi - (i * G 0 1) * b2
      · show i * (v 0 * G 1 1 - v 1 * G 0 1) * G 1 0 = v 1
        linear_combination v 1 * hi - (i * G 1 1) * b2
  · rintro ⟨f⟩
    obtain ⟨j, hj⟩ := isUnit_iff_exists_inv.1 (isUnit_of_mul_isUnit_right hp2)
    obtain ⟨g, hg⟩ := isUnit_iff_exists_inv.1 (gap_isUnit h hE hD hq)
    set u : Fin 2 → R := (f 1).1 with hu
    have hum : u ∈ line E p := (f 1).2
    have hgen : ∀ v ∈ line E p, ∃ r : R, r • u = v := fun v hv => by
      refine ⟨f.symm ⟨v, hv⟩, ?_⟩
      have h1 := congrArg Subtype.val (f.map_smul (f.symm ⟨v, hv⟩) 1)
      rw [smul_eq_mul, mul_one, f.apply_symm_apply] at h1
      exact h1.symm
    have hinj : ∀ r : R, r • u = 0 → r = 0 := fun r hr => by
      refine f.injective ?_
      rw [map_zero, ← mul_one r, ← smul_eq_mul, f.map_smul]
      exact Subtype.ext hr
    -- the projection is `v ↦ (a₀ v₀ + a₁ v₁) u`, up to the unit `gap`
    obtain ⟨a0, h0⟩ := hgen _ (prj_mem h hE ![1, 0])
    obtain ⟨a1, h1⟩ := hgen _ (prj_mem h hE ![0, 1])
    have hP : ∀ v, prj E p v = (a0 * v 0 + a1 * v 1) • u := fun v => by
      have e : prj E p v = v 0 • prj E p ![1, 0] + v 1 • prj E p ![0, 1] := by
        funext k; fin_cases k
        · show prj E p v 0 = v 0 * prj E p ![1, 0] 0 + v 1 * prj E p ![0, 1] 0
          simp [prj_zero]; ring
        · show prj E p v 1 = v 0 * prj E p ![1, 0] 1 + v 1 * prj E p ![0, 1] 1
          simp [prj_one]; ring
      rw [e, ← h0, ← h1, smul_smul, smul_smul, ← add_smul]; congr 1; ring
    have hn : a0 * u 0 + a1 * u 1 = gap E p := by
      have e := prj_sub (p := p) E u
      rw [prj_eq_zero (E := tr E) (by exact hum), sub_zero, hP] at e
      exact sub_eq_zero.1 (hinj _ (by rw [sub_smul, e, sub_self]))
    -- the second basis vector spans the other line
    set w : Fin 2 → R := ![-(g * a1), g * a0] with hw
    have w0 : w 0 = -(g * a1) := rfl
    have w1 : w 1 = g * a0 := rfl
    have hwm : prj E p w = 0 := by
      rw [hP, w0, w1, show a0 * -(g * a1) + a1 * (g * a0) = 0 by ring, zero_smul]
    have m1 := congrFun hwm 0
    have m2 := congrFun hwm 1
    rw [prj_zero] at m1
    rw [prj_one] at m2
    simp only [Pi.zero_apply] at m1 m2
    have hdet : u 0 * w 1 - w 0 * u 1 = 1 := by
      rw [w0, w1]; linear_combination g * hn + hg
    obtain ⟨n1, n2⟩ := hum
    have t00 : u 0 * (E 0 0 * u 0 + E 0 1 * u 1) + u 1 * (E 1 0 * u 0 + E 1 1 * u 1) = 0 := by
      linear_combination j * (u 0 * n1 + u 1 * n2)
        - (u 0 * (E 0 0 * u 0 + E 0 1 * u 1) + u 1 * (E 1 0 * u 0 + E 1 1 * u 1)) * hj
    have t11 : w 0 * (E 0 0 * w 0 + E 0 1 * w 1) + w 1 * (E 1 0 * w 0 + E 1 1 * w 1) = 0 := by
      linear_combination j * (w 1 * m1 - w 0 * m2)
        - (w 0 * (E 0 0 * w 0 + E 0 1 * w 1) + w 1 * (E 1 0 * w 0 + E 1 1 * w 1)) * hj
    set x := u 0 * (E 0 0 * w 0 + E 0 1 * w 1) + u 1 * (E 1 0 * w 0 + E 1 1 * w 1) with hx
    have t10 : w 0 * (E 0 0 * u 0 + E 0 1 * u 1) + w 1 * (E 1 0 * u 0 + E 1 1 * u 1) = -(p * x) := by
      rw [hx]; linear_combination w 0 * n1 + w 1 * n2
    have hxu : p * x * x = det E := by
      have e : (u 0 * w 1 - w 0 * u 1) ^ 2 * det E
          = (u 0 * (E 0 0 * u 0 + E 0 1 * u 1) + u 1 * (E 1 0 * u 0 + E 1 1 * u 1))
            * (w 0 * (E 0 0 * w 0 + E 0 1 * w 1) + w 1 * (E 1 0 * w 0 + E 1 1 * w 1))
            - x * (w 0 * (E 0 0 * u 0 + E 0 1 * u 1) + w 1 * (E 1 0 * u 0 + E 1 1 * u 1)) := by
        rw [hx]; simp only [det]; ring
      rw [hdet, t00, t10] at e
      linear_combination -e
    obtain ⟨y, hy⟩ := isUnit_iff_exists_inv.1
      (isUnit_of_mul_isUnit_right (hxu ▸ hD : IsUnit (p * x * x)))
    refine ⟨mk (u 0) (y * w 0) (u 1) (y * w 1), isUnit_iff_exists_inv.2 ⟨x, ?_⟩, ext4 ?_ ?_ ?_ ?_⟩ <;>
      simp only [det, cong, mul, tr, std, mk00, mk01, mk10, mk11]
    · linear_combination (x * y) * hdet + hy
    · linear_combination t00
    · linear_combination (-y) * hx + hy
    · linear_combination y * t10 - p * hy
    · linear_combination y ^ 2 * t11

/-- Over a local ring the standard form exists. -/
theorem exists_std_of_isLocalRing [IsLocalRing R] (h : q * p = 1) {E : T R} (hE : Loop q p E)
    (hD : IsUnit (det E)) (hq : IsUnit (q ^ 2 - 1)) :
    ∃ G : T R, IsUnit (det G) ∧ cong G E = std p := by
  refine (exists_std_iff h hE hD hq).2 ?_
  have h1 : IsUnit ((E 0 1 + p * E 1 0) + -(E 1 0 + p * E 0 1)) := by
    convert gap_isUnit h hE hD hq using 1; simp only [gap]; ring
  have h2 := det_line h hE
  rcases IsLocalRing.isUnit_or_isUnit_of_isUnit_add h1 with h3 | h3
  · obtain ⟨c, hc⟩ := isUnit_iff_exists_inv.1 h3
    refine nonempty_equiv (u := ![E 0 1 + p * E 1 0, -(E 0 0 + p * E 0 0)]) (c0 := c) (c1 := 0)
      ⟨?_, ?_⟩ ?_ fun v hv => ⟨c * v 0, ?_⟩
    · show (E 0 0 + p * E 0 0) * (E 0 1 + p * E 1 0) + (E 0 1 + p * E 1 0) * -(E 0 0 + p * E 0 0) = 0
      ring
    · show (E 1 0 + p * E 0 1) * (E 0 1 + p * E 1 0) + (E 1 1 + p * E 1 1) * -(E 0 0 + p * E 0 0) = 0
      linear_combination -h2
    · show c * (E 0 1 + p * E 1 0) + 0 * _ = 1
      linear_combination hc
    · funext k; fin_cases k
      · show c * v 0 * (E 0 1 + p * E 1 0) = v 0
        linear_combination v 0 * hc
      · show c * v 0 * -(E 0 0 + p * E 0 0) = v 1
        linear_combination v 1 * hc - c * hv.1
  · obtain ⟨c, hc⟩ := isUnit_iff_exists_inv.1 ((IsUnit.neg_iff _).1 h3)
    refine nonempty_equiv (u := ![-(E 1 1 + p * E 1 1), E 1 0 + p * E 0 1]) (c0 := 0) (c1 := c)
      ⟨?_, ?_⟩ ?_ fun v hv => ⟨c * v 1, ?_⟩
    · show (E 0 0 + p * E 0 0) * -(E 1 1 + p * E 1 1) + (E 0 1 + p * E 1 0) * (E 1 0 + p * E 0 1) = 0
      linear_combination -h2
    · show (E 1 0 + p * E 0 1) * -(E 1 1 + p * E 1 1) + (E 1 1 + p * E 1 1) * (E 1 0 + p * E 0 1) = 0
      ring
    · show 0 * _ + c * (E 1 0 + p * E 0 1) = 1
      linear_combination hc
    · funext k; fin_cases k
      · show c * v 1 * -(E 1 1 + p * E 1 1) = v 0
        linear_combination v 0 * hc - c * hv.2
      · show c * v 1 * (E 1 0 + p * E 0 1) = v 1
        linear_combination v 1 * hc

theorem line_nontrivial {E : T R} (h : q * p = 1) (hE : Loop q p E) (hg : gap E p ≠ 0) :
    Nontrivial (line E p) := by
  rw [Submodule.nontrivial_iff_ne_bot]
  intro hb
  have h1 : ∀ v, prj E p v = 0 := fun v => by
    have := prj_mem h hE v
    rwa [hb, Submodule.mem_bot] at this
  have h2 := congrFun (h1 ![1, 0]) 0
  have h3 := congrFun (h1 ![0, 1]) 1
  rw [prj_zero] at h2
  rw [prj_one] at h3
  simp at h2 h3
  exact hg (by simp only [gap]; linear_combination h2 + h3)

/-- Over a principal ideal domain the standard form exists. -/
theorem exists_std_of_pid [IsDomain R] [IsPrincipalIdealRing R] (h : q * p = 1) {E : T R}
    (hE : Loop q p E) (hD : IsUnit (det E)) (hq : IsUnit (q ^ 2 - 1)) :
    ∃ G : T R, IsUnit (det G) ∧ cong G E = std p := by
  refine (exists_std_iff h hE hD hq).2 ?_
  have i1 := line_nontrivial h hE (gap_isUnit h hE hD hq).ne_zero
  have i2 := line_nontrivial h (loop_tr hE)
    (gap_isUnit h (loop_tr hE) (by rwa [det_tr]) hq).ne_zero
  have e := (Submodule.prodEquivOfIsCompl _ _ (isCompl_line h hE hD hq)).finrank_eq
  rw [Module.finrank_prod, Module.finrank_fin_fun] at e
  have p1 := Module.finrank_pos (R := R) (M := line E p)
  have p2 := Module.finrank_pos (R := R) (M := line (tr E) p)
  exact ⟨LinearEquiv.ofFinrankEq R (line E p) (by rw [Module.finrank_self]; omega)⟩

/-! ## The metric -/

/-- **The metric is positive definite**, over every linearly ordered commutative ring. `Gi` is the
inverse of `G`, and `H = Giᵀ Gi` is the inverse of `G Gᵀ`. -/
theorem gram_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {G Gi : T K}
    (h1 : mul Gi G = mk 1 0 0 1) (h2 : mul G Gi = mk 1 0 0 1) :
    mul (mul G (tr G)) (mul (tr Gi) Gi) = mk 1 0 0 1 ∧
    ∀ v : Fin 2 → K, v ≠ 0 → 0 < ∑ i, ∑ j, v i * mul (tr Gi) Gi i j * v j := by
  have a00 := congrFun (congrFun h1 0) 0
  have a01 := congrFun (congrFun h1 0) 1
  have a10 := congrFun (congrFun h1 1) 0
  have a11 := congrFun (congrFun h1 1) 1
  have b00 := congrFun (congrFun h2 0) 0
  have b01 := congrFun (congrFun h2 0) 1
  have b10 := congrFun (congrFun h2 1) 0
  have b11 := congrFun (congrFun h2 1) 1
  simp only [mul, mk00, mk01, mk10, mk11] at a00 a01 a10 a11 b00 b01 b10 b11
  constructor
  · apply ext4 <;> simp only [mul, tr, mk00, mk01, mk10, mk11]
    · linear_combination (G 0 0 * Gi 0 0) * a00 + (G 0 0 * Gi 1 0) * a10 + (G 0 1 * Gi 0 0) * a01
        + (G 0 1 * Gi 1 0) * a11 + b00
    · linear_combination (G 0 0 * Gi 0 1) * a00 + (G 0 0 * Gi 1 1) * a10 + (G 0 1 * Gi 0 1) * a01
        + (G 0 1 * Gi 1 1) * a11 + b01
    · linear_combination (G 1 0 * Gi 0 0) * a00 + (G 1 0 * Gi 1 0) * a10 + (G 1 1 * Gi 0 0) * a01
        + (G 1 1 * Gi 1 0) * a11 + b10
    · linear_combination (G 1 0 * Gi 0 1) * a00 + (G 1 0 * Gi 1 1) * a10 + (G 1 1 * Gi 0 1) * a01
        + (G 1 1 * Gi 1 1) * a11 + b11
  · intro v hv
    have e : ∑ i, ∑ j, v i * mul (tr Gi) Gi i j * v j
        = (Gi 0 0 * v 0 + Gi 0 1 * v 1) ^ 2 + (Gi 1 0 * v 0 + Gi 1 1 * v 1) ^ 2 := by
      simp only [Fin.sum_univ_two, mul, tr]; ring
    rw [e]
    refine lt_of_le_of_ne (by positivity) fun h0 => hv ?_
    have c0 := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).1 h0.symm
    have d0 := pow_eq_zero_iff two_ne_zero |>.1 c0.1
    have d1 := pow_eq_zero_iff two_ne_zero |>.1 c0.2
    funext k; fin_cases k
    · show v 0 = 0
      linear_combination G 0 0 * d0 + G 0 1 * d1 - v 0 * b00 - v 1 * b01
    · show v 1 = 0
      linear_combination G 1 0 * d0 + G 1 1 * d1 - v 0 * b10 - v 1 * b11

/-- **The rank-two duality pairing.** `R` is a commutative ring, `q p = 1`, `E` is a `2 × 2` array
with unit determinant `D` that satisfies the loop equation, and `L` is the kernel of `E + p Eᵀ`.

1. `q (E₀₁ - E₁₀)² = (q + 1)² D` and `q ((E₀₁ + E₁₀)² - 4 E₀₀E₁₁) = (q - 1)² D`.
2. If `q² - 1` is a unit, `R² = L ⊕ L'` with `L'` the kernel of `Eᵀ + p E`, and `Gᵀ E G` is the
   standard pairing `(0, 1; -p, 0)` for some invertible `G` exactly when `L ≅ R`.
3. That is always so when `R` is a local ring or a principal ideal domain. -/
theorem rank_two_pairing (h : q * p = 1) {E : T R} (hE : Loop q p E) (hD : IsUnit (det E)) :
    (q * (E 0 1 - E 1 0) ^ 2 = (q + 1) ^ 2 * det E ∧
      q * ((E 0 1 + E 1 0) ^ 2 - 4 * (E 0 0 * E 1 1)) = (q - 1) ^ 2 * det E) ∧
    (IsUnit (q ^ 2 - 1) → IsCompl (line E p) (line (tr E) p) ∧
      ((∃ G : T R, IsUnit (det G) ∧ cong G E = std p) ↔ Nonempty (R ≃ₗ[R] line E p)) ∧
      ((IsLocalRing R ∨ (IsDomain R ∧ IsPrincipalIdealRing R)) →
        ∃ G : T R, IsUnit (det G) ∧ cong G E = std p)) := by
  refine ⟨⟨sq_sub h hE, sq_add h hE⟩, fun hq => ⟨isCompl_line h hE hD hq,
    exists_std_iff h hE hD hq, ?_⟩⟩
  rintro (hl | ⟨hd, hpid⟩)
  · exact exists_std_of_isLocalRing h hE hD hq
  · exact exists_std_of_pid h hE hD hq

end MathlibExt.RankTwoPairing
