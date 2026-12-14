/-
# The geometric representation, tier 2 — general bond orders and full simple-injectivity

This module proves that the Coxeter relations hold in the cyclotomic reflection
representation over `GeomField = AlgebraicClosure ℚ` at every bond order, so
simple-generator injectivity `σᵢ ≠ σⱼ` holds unconditionally for every Coxeter
system:

* **`reflEnd_pair_apply` / `formLin_i_pair` / `formLin_j_pair`** — the composite
  `g = fᵢfⱼ` acts by an affine correction supported on `{αᵢ, αⱼ}`, and the
  scalar pair `(⟨αᵢ, ·⟩, ⟨αⱼ, ·⟩)` transforms by the 2×2 recursion with
  `c = B(αᵢ, αⱼ)`.
* **`periodic_of_two_step_laurent`** — the Laurent periodicity engine: for any
  `ω ∈ GeomField` with `ω ≠ 0`, `ω - ω⁻¹ ≠ 0`, and `ω ^ m = 1`, every sequence
  satisfying `u(k + 2) = (ω + ω⁻¹) u(k + 1) - u(k)` expands as
  `A ω^k + B (ω⁻¹)^k` and therefore satisfies `u m = u 0`.
* **`reflEnd_pair_pow_eq_one`** — `(fᵢfⱼ)^m = 1` at every `m ≥ 3`: with
  `ζ = ζ_{2m}` and `ω = ζ²`, the trace `4c² - 2 = ω + ω⁻¹` drives the two-step
  recursion, `ω^m = 1` forces `m`-periodicity, and `2 - 2c² = -(ζ - ζ⁻¹)² / 2 ≠ 0`
  forces both accumulated root-coefficient sums to vanish.
* **`reflEnd_isLiftable` / `geomRepFull` / `simple_injective`** — liftability
  for every `CoxeterMatrix B` and injectivity of `cs.simple` for every
  `CoxeterSystem M W`.
* **`isReduced_iji_unconditional` / `braid_at_pair_unconditional` /
  `far_commute_at_pair_unconditional`** — unconditional presentation laws on
  the `[CommRing R]` length-rule module at every `m = 2, 3` pair.

* **`coxeter_geometric_representation`** — the bundled statement of
  `prop:coxeter-geometric-representation`: the form coefficients, the reflections, their
  involutivity, every Coxeter relation, and simple-injectivity.

NOT proved here: the real form `⟨αᵢ, αⱼ⟩ = −cos(π/mᵢⱼ)` over `ℝ`. The chosen `ζ` is some primitive
`2m`-th root, so under an embedding `GeomField → ℂ` the coefficient is `−cos(kπ/m)` for some `k`
coprime to `2m`, a Galois conjugate of `−cos(π/m)`, not necessarily `−cos(π/m)` itself.

Exact dihedral order (`(σᵢσⱼ)^k ≠ 1` for `0 < k < mᵢⱼ`) is proved in
`HeckeTemperleyLieb.CoxeterDihedralOrder`.

-- Ref: [humphreys1990] Reflection Groups and Coxeter Groups, §5.3–5.4
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import HeckeTemperleyLieb.CoxeterGeometricRepresentation

namespace QOU.Machinery.CoxeterParabolic

open CoxeterSystem List
open QOU.Machinery.HeckeGeneral
open scoped Classical

variable {B : Type*} {M : CoxeterMatrix B}

/-! ## The composite action and the scalar recursion, general form -/

lemma reflEnd_pair_apply (M : CoxeterMatrix B) (i j : B) (w : B →₀ GeomField) :
    (reflEnd M i * reflEnd M j) w
      = w - Finsupp.single j (2 * formLin M j w)
          - Finsupp.single i
            (2 * (formLin M i w
              - 2 * bilinCoeff M i j * formLin M j w)) := by
  show reflEnd M i (reflEnd M j w) = _
  rw [reflEnd_apply M j w, reflEnd_apply M i (w - _), map_sub,
    formLin_single]
  congr 2
  ring

lemma formLin_i_pair (M : CoxeterMatrix B) (i j : B) (w : B →₀ GeomField) :
    formLin M i ((reflEnd M i * reflEnd M j) w)
      = -(formLin M i w) + 2 * bilinCoeff M i j * formLin M j w := by
  rw [reflEnd_pair_apply, map_sub, map_sub, formLin_single, formLin_single,
    bilinCoeff_diag]
  ring

lemma formLin_j_pair (M : CoxeterMatrix B) (i j : B) (w : B →₀ GeomField) :
    formLin M j ((reflEnd M i * reflEnd M j) w)
      = -(2 * bilinCoeff M i j) * formLin M i w
        + (4 * bilinCoeff M i j ^ 2 - 1) * formLin M j w := by
  rw [reflEnd_pair_apply, map_sub, map_sub, formLin_single, formLin_single,
    bilinCoeff_diag, bilinCoeff_symm M j i]
  ring

/-! ## The cyclotomic Laurent periodicity engine -/

private lemma two_step_eq (T : GeomField) (u v : ℕ → GeomField)
    (hu : ∀ k, u (k + 2) = T * u (k + 1) - u k)
    (hv : ∀ k, v (k + 2) = T * v (k + 1) - v k)
    (h0 : u 0 = v 0) (h1 : u 1 = v 1) : ∀ k, u k = v k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => exact h0
    | 1 => exact h1
    | (k + 2) => rw [hu, hv, ih (k + 1) (by omega), ih k (by omega)]

/-- **Laurent periodicity engine**: any sequence obeying the Chebyshev recursion
`u(k + 2) = (ω + ω⁻¹) u(k + 1) - u(k)` with `ω ≠ 0`, `ω - ω⁻¹ ≠ 0`, and `ω^m = 1`
returns to `u 0` at step `m`. -/
private lemma periodic_of_two_step_laurent (ω : GeomField)
    (hω0 : ω ≠ 0) (hdiff : ω - ω⁻¹ ≠ 0) (m : ℕ) (hωm : ω ^ m = 1)
    (u : ℕ → GeomField)
    (hu : ∀ k, u (k + 2) = (ω + ω⁻¹) * u (k + 1) - u k) :
    u m = u 0 := by
  have hinv : ω * ω⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hω0)
  set A := (u 1 - u 0 * ω⁻¹) / (ω - ω⁻¹) with hA
  set B := (ω * u 0 - u 1) / (ω - ω⁻¹) with hB
  set v : ℕ → GeomField := fun k => A * ω ^ k + B * (ω⁻¹) ^ k with hv
  have hvrec : ∀ k, v (k + 2) = (ω + ω⁻¹) * v (k + 1) - v k := by
    intro k
    simp only [hv, pow_add, pow_one]
    linear_combination -(A * ω ^ k + B * (ω⁻¹) ^ k) * hinv
  have h0 : u 0 = v 0 := by
    simp only [hv, pow_zero, mul_one, hA, hB]
    rw [← add_div, eq_div_iff hdiff]
    ring
  have h1 : u 1 = v 1 := by
    simp only [hv, pow_one, hA, hB]
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hdiff]
    ring
  have hall := two_step_eq (ω + ω⁻¹) u v hu hvrec h0 h1
  rw [hall m, h0]
  simp only [hv, pow_zero, inv_pow, hωm, inv_one, mul_one]

/-! ## The order-`m` relation at every `m ≥ 3` -/

/-- **`(fᵢfⱼ)^m = 1` at every bond order `m ≥ 3`.** With `ζ = ζ_{2m}` and
`ω = ζ²`, the scalar pair is `m`-periodic under `ω + ω⁻¹ = 4c² - 2`, and
non-vanishing of `2 - 2c² = -(ζ - ζ⁻¹)² / 2` forces both accumulated sums to
vanish. -/
theorem reflEnd_pair_pow_eq_one {i j : B} (hij : i ≠ j) {m : ℕ}
    (hm : M i j = m) (hm3 : 3 ≤ m) :
    (reflEnd M i * reflEnd M j) ^ m = 1 := by
  set ζ := primRootTwoMul m
  have hζ : IsPrimitiveRoot ζ (2 * m) := primRootTwoMul_isPrimitiveRoot (by omega : 1 ≤ m)
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hζinv : ζ * ζ⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hζ0)
  set ω := ζ ^ 2 with hω_def
  have hω0 : ω ≠ 0 := pow_ne_zero 2 hζ0
  have hωinv : ω * ω⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hω0)
  have hωm : ω ^ m = 1 := by
    rw [hω_def, ← pow_mul, hζ.pow_eq_one]
  have hω1 : ω ≠ 1 := by
    rw [hω_def]
    exact hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega)
  have hω2 : ω ^ 2 ≠ 1 := by
    rw [hω_def, ← pow_mul]
    exact hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega)
  have hdiff : ω - ω⁻¹ ≠ 0 := fun h =>
    hω2 (by linear_combination ω * h + hωinv)
  set c := bilinCoeff M i j with hcdef
  have hc : c = -(ζ + ζ⁻¹) / 2 := by
    rw [hcdef]
    unfold bilinCoeff
    rw [if_neg hij, hm, if_neg (by omega : m ≠ 0)]
  have hT : 4 * c ^ 2 - 2 = ω + ω⁻¹ := by
    rw [hc, hω_def, ← inv_pow]
    linear_combination 2 * hζinv
  have h2c : 2 - 2 * c ^ 2 ≠ 0 := by
    intro h0
    have hsq0 : (ζ - ζ⁻¹) ^ 2 = 0 := by
      rw [hc] at h0
      linear_combination -2 * h0 - 4 * hζinv
    have hsub : ζ - ζ⁻¹ = 0 := pow_eq_zero hsq0
    exact hω1 (by rw [hω_def]; linear_combination ζ * hsub + hζinv)
  set g := reflEnd M i * reflEnd M j with hg
  apply LinearMap.ext
  intro w
  show (g ^ m) w = (1 : Module.End GeomField (B →₀ GeomField)) w
  set X : ℕ → GeomField := fun k => formLin M i ((g ^ k) w)
  set Y : ℕ → GeomField := fun k => formLin M j ((g ^ k) w)
  have hpow : ∀ k, (g ^ (k + 1)) w = g ((g ^ k) w) := by
    intro k
    rw [pow_succ']
    rfl
  have hXrec : ∀ k, X (k + 1) = -(X k) + 2 * c * Y k := by
    intro k
    show formLin M i ((g ^ (k + 1)) w) = _
    rw [hpow, hg]
    exact formLin_i_pair M i j _
  have hYrec : ∀ k, Y (k + 1) = -(2 * c) * X k + (4 * c ^ 2 - 1) * Y k := by
    intro k
    show formLin M j ((g ^ (k + 1)) w) = _
    rw [hpow, hg]
    exact formLin_j_pair M i j _
  have hX2 : ∀ k, X (k + 2) = (ω + ω⁻¹) * X (k + 1) - X k := by
    intro k
    have e1 : X (k + 2) = -(X (k + 1)) + 2 * c * Y (k + 1) := hXrec (k + 1)
    have e2 : Y (k + 1) = -(2 * c) * X k + (4 * c ^ 2 - 1) * Y k := hYrec k
    have e3 : X (k + 1) = -(X k) + 2 * c * Y k := hXrec k
    rw [← hT, e1, e2, e3]
    ring
  have hY2 : ∀ k, Y (k + 2) = (ω + ω⁻¹) * Y (k + 1) - Y k := by
    intro k
    have e1 : Y (k + 2) = -(2 * c) * X (k + 1) + (4 * c ^ 2 - 1) * Y (k + 1) :=
      hYrec (k + 1)
    have e2 : Y (k + 1) = -(2 * c) * X k + (4 * c ^ 2 - 1) * Y k := hYrec k
    have e3 : X (k + 1) = -(X k) + 2 * c * Y k := hXrec k
    rw [← hT, e1, e2, e3]
    ring
  have hXper : X m = X 0 := periodic_of_two_step_laurent ω hω0 hdiff m hωm X hX2
  have hYper : Y m = Y 0 := periodic_of_two_step_laurent ω hω0 hdiff m hωm Y hY2
  set Sx := ∑ k ∈ Finset.range m, X k with hSx
  set Sy := ∑ k ∈ Finset.range m, Y k with hSy
  have hshiftX : ∑ k ∈ Finset.range m, X (k + 1) = Sx + X m - X 0 := by
    have h1 := Finset.sum_range_succ' X m
    have h2 := Finset.sum_range_succ X m
    rw [h2, ← hSx] at h1
    linear_combination -h1
  have hshiftY : ∑ k ∈ Finset.range m, Y (k + 1) = Sy + Y m - Y 0 := by
    have h1 := Finset.sum_range_succ' Y m
    have h2 := Finset.sum_range_succ Y m
    rw [h2, ← hSy] at h1
    linear_combination -h1
  have hsumX : ∑ k ∈ Finset.range m, X (k + 1) = -Sx + 2 * c * Sy := by
    rw [Finset.sum_congr rfl (fun k _ => hXrec k), Finset.sum_add_distrib,
      Finset.sum_neg_distrib, ← Finset.mul_sum]
  have hsumY : ∑ k ∈ Finset.range m, Y (k + 1)
      = -(2 * c) * Sx + (4 * c ^ 2 - 1) * Sy := by
    rw [Finset.sum_congr rfl (fun k _ => hYrec k), Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.mul_sum]
  have E1 : 2 * Sx - 2 * c * Sy = 0 := by
    have h := hsumX
    rw [hshiftX, hXper] at h
    linear_combination h
  have E2 : (2 - 4 * c ^ 2) * Sy + 2 * c * Sx = 0 := by
    have h := hsumY
    rw [hshiftY, hYper] at h
    linear_combination h
  have hSy0 : Sy = 0 := by
    have hfinal : (2 - 2 * c ^ 2) * Sy = 0 := by
      linear_combination E2 - c * E1
    exact (mul_eq_zero.mp hfinal).resolve_left h2c
  have hSx0 : Sx = 0 := by
    linear_combination (1 / 2 : GeomField) * E1 + c * hSy0
  have hform : ∀ k, (g ^ k) w
      = w - Finsupp.single j (2 * ∑ r ∈ Finset.range k, Y r)
          - Finsupp.single i
            (2 * ∑ r ∈ Finset.range k, (X r - 2 * c * Y r)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hstep : (g ^ (k + 1)) w = g ((g ^ k) w) := hpow k
      have happ : g ((g ^ k) w)
          = (g ^ k) w - Finsupp.single j (2 * Y k)
              - Finsupp.single i (2 * (X k - 2 * c * Y k)) := by
        have h := reflEnd_pair_apply M i j ((g ^ k) w)
        rw [← hg] at h
        exact h
      rw [hstep, happ, ih, Finset.sum_range_succ, Finset.sum_range_succ,
        mul_add, mul_add, Finsupp.single_add, Finsupp.single_add]
      abel
  rw [hform m]
  rw [show ∑ r ∈ Finset.range m, (X r - 2 * c * Y r)
      = Sx - 2 * c * Sy from by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]]
  rw [← hSy, hSx0, hSy0]
  simp

/-! ## Full liftability and the payoff -/

/-- **The Coxeter relations hold in the cyclotomic geometric representation of
every Coxeter matrix.** -/
theorem reflEnd_isLiftable (M : CoxeterMatrix B) :
    M.IsLiftable (reflEnd M) := by
  intro i j
  by_cases hij : i = j
  · subst hij
    rw [M.diagonal, pow_one, reflEnd_mul_self]
  · rcases Nat.lt_or_ge (M i j) 3 with h3 | h3
    · have h1 := M.off_diagonal i j hij
      rcases (show M i j = 0 ∨ M i j = 2 from by omega) with h | h
      · rw [h, pow_zero]
      · rw [h]
        have hcomm : Commute (reflEnd M i) (reflEnd M j) :=
          reflEnd_comm_of_eq_two hij h
        rw [hcomm.mul_pow, pow_two, pow_two, reflEnd_mul_self,
          reflEnd_mul_self, one_mul]
    · exact reflEnd_pair_pow_eq_one hij rfl h3

variable {W : Type*} [Group W]

/-- The cyclotomic geometric representation of an arbitrary Coxeter system. -/
noncomputable def geomRepFull (cs : CoxeterSystem M W) :
    W →* Module.End GeomField (B →₀ GeomField) :=
  cs.lift ⟨reflEnd M, reflEnd_isLiftable M⟩

@[simp] lemma geomRepFull_simple (cs : CoxeterSystem M W) (i : B) :
    geomRepFull cs (cs.simple i) = reflEnd M i :=
  cs.lift_apply_simple (reflEnd_isLiftable M) i

/-- **Simple-generator injectivity in full generality**: `cs.simple` is
injective for every Coxeter system. -/
theorem simple_injective (cs : CoxeterSystem M W) :
    Function.Injective cs.simple := by
  intro i j h
  by_contra hij
  have happ := congrArg (geomRepFull cs) h
  rw [geomRepFull_simple, geomRepFull_simple] at happ
  have hv := congrArg
    (fun F : Module.End GeomField (B →₀ GeomField) => (F (Finsupp.single i 1)) i) happ
  simp only [reflEnd_apply, formLin_single, bilinCoeff_diag,
    Finsupp.sub_apply, Finsupp.single_eq_same] at hv
  rw [Finsupp.single_eq_of_ne hij] at hv
  norm_num at hv

theorem simple_ne_full (cs : CoxeterSystem M W) {i j : B} (hij : i ≠ j) :
    cs.simple i ≠ cs.simple j :=
  fun h => hij (simple_injective cs h)

/-- Cell faithfulness at every `M i j = 3` pair, unconditionally. -/
theorem isReduced_iji_unconditional (cs : CoxeterSystem M W) {i j : B}
    (hm : M i j = 3) : cs.IsReduced [i, j, i] :=
  isReduced_iji_of_simple_ne cs i j hm
    (simple_ne_full cs
      (fun he => by subst he; exact absurd (M.diagonal i ▸ hm) (by norm_num)))

/-- Cell faithfulness at every `M i j = 2` pair, unconditionally. -/
theorem isReduced_ij_unconditional (cs : CoxeterSystem M W) {i j : B}
    (hm : M i j = 2) : cs.IsReduced [i, j] :=
  isReduced_ij_of_simple_ne cs i j hm
    (simple_ne_full cs
      (fun he => by subst he; exact absurd (M.diagonal i ▸ hm) (by norm_num)))

/-- **Braid relation on the length-rule module at every `M i j = 3` pair of
every Coxeter system.** -/
theorem braid_at_pair_unconditional {R : Type*} [CommRing R]
    (cs : CoxeterSystem M W) {i j : B} (hm : M i j = 3) (h : R)
    (v : W → R) :
    letI S := dihedralTransversal cs i j hm (isReduced_iji_unconditional cs hm)
    mulStep S.Di h (mulStep S.Dj h (mulStep S.Di h v))
      = mulStep S.Dj h (mulStep S.Di h (mulStep S.Dj h v)) :=
  DihedralCosetStructure.braid_of_dihedral _ h v

/-- **Far commutation at every `M i j = 2` pair of every Coxeter system.** -/
theorem far_commute_at_pair_unconditional {R : Type*} [CommRing R]
    (cs : CoxeterSystem M W) {i j : B} (hm : M i j = 2) (h : R)
    (v : W → R) :
    letI S := commutingTransversal cs i j hm (isReduced_ij_unconditional cs hm)
    mulStep S.Di h (mulStep S.Dj h v)
      = mulStep S.Dj h (mulStep S.Di h v) :=
  CommutingCosetStructure.far_commute_of_commuting _ h v

/-- **`prop:coxeter-geometric-representation`, bundled.** For a Coxeter matrix `M` over `B` and
any Coxeter system `cs` over `M`: the form on `B →₀ GeomField` (`GeomField = AlgebraicClosure ℚ`)
has `⟨αᵢ, αᵢ⟩ = 1`, `⟨αᵢ, αⱼ⟩ = −1` at `mᵢⱼ = ∞` (Mathlib's `M i j = 0`) and
`⟨αᵢ, αⱼ⟩ = −(ζ + ζ⁻¹)/2` with `ζ` a primitive `2mᵢⱼ`-th root of unity at finite off-diagonal
bond; it is symmetric; `fᵢ v = v − 2⟨αᵢ, v⟩ αᵢ` are involutions satisfying every Coxeter relation of
`M`; and the simple reflections of `cs` are pairwise distinct. -/
theorem coxeter_geometric_representation {W : Type*} [Group W] (cs : CoxeterSystem M W) :
    (∀ i : B, bilinCoeff M i i = 1) ∧
    (∀ i j : B, bilinCoeff M i j = bilinCoeff M j i) ∧
    (∀ i j : B, i ≠ j → M i j = 0 → bilinCoeff M i j = -1) ∧
    (∀ i j : B, i ≠ j → M i j ≠ 0 →
      IsPrimitiveRoot (primRootTwoMul (M i j)) (2 * M i j) ∧
      bilinCoeff M i j = -(primRootTwoMul (M i j) + (primRootTwoMul (M i j))⁻¹) / 2) ∧
    (∀ (i : B) (v : B →₀ GeomField),
      reflEnd M i v = v - Finsupp.single i (2 * formLin M i v)) ∧
    (∀ i : B, reflEnd M i * reflEnd M i = 1) ∧
    (∀ i j : B, (reflEnd M i * reflEnd M j) ^ M i j = 1) ∧
    Function.Injective cs.simple := by
  refine ⟨bilinCoeff_diag M, bilinCoeff_symm M, fun i j hij hm => bilinCoeff_of_eq_zero hij hm,
    fun i j hij hm => ⟨primRootTwoMul_isPrimitiveRoot (Nat.one_le_iff_ne_zero.mpr hm), ?_⟩,
    reflEnd_apply M, reflEnd_mul_self M, reflEnd_isLiftable M, simple_injective cs⟩
  unfold bilinCoeff
  rw [if_neg hij, if_neg hm]

end QOU.Machinery.CoxeterParabolic
