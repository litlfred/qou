import HeckeTemperleyLieb.HeckeMonodromy

/-!
# Relations pulled back through a separating family of level maps

The algebra behind the KZ Step-2 class `KZGeom.KZMonodromyTowerLevel`, stated over a commutative
ring with no analysis. A Markov-trace tower `T` (levels `T.H m ⊆ A`) comes with ring maps
`φ m : T.H m →+* M m` into any rings. The family **separates** if two elements of a level that
agree under every high enough `φ m` are equal.

* `heckeMonodromy_of_separates` — if the images of the generators satisfy the Hecke quadratic,
  the braid relation and far commutation at each level, then so do the generators in `A`:
  `HeckeMonodromy` holds.
* `markov_param_dichotomy_of_tl` — with `e_i = q − g_i`: if `e₀ e₁ e₀ = e₀` and the Hecke
  quadratic holds for `g₀`, the Markov parameter satisfies
  `(q − z)((q + q⁻¹)(q − z) − 1) = 0`. (So `z = q`, or `z = q³/(q² + 1)` once `q² + 1` is a unit.)
* `conjHom` — conjugation of square matrices by a unit, as a ring map.

The transcendental files use these with `M m = End((ℂ²)^{⊗(m+1)})` and `φ m` the KZ monodromy; the
one analytic input there is that the generators act as KZ local monodromies.

Base ring: `CommRing R`, `Ring A`; `conjHom` over any `CommRing S`.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-/

namespace QOU.MathlibExt.SeparatedLevel

open QOU.MathlibExt.OcneanuTrace QOU.Mass

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The generator `g j` as an element of level `m` of the tower, for `j < m`. -/
def genAt (T : MarkovTrace R A) {m : ℕ} (j : Fin m) : T.H m :=
  ⟨T.g j, T.H_mono (Nat.succ_le_of_lt j.2) (T.g_mem j)⟩

@[simp] theorem coe_genAt (T : MarkovTrace R A) {m : ℕ} (j : Fin m) :
    ((genAt T j : T.H m) : A) = T.g j := rfl

/-- The level maps separate points: inside each level, two elements with the same image under
every high enough `φ m` are equal. -/
def Separates (T : MarkovTrace R A) {M : ℕ → Type*} [∀ m, Ring (M m)]
    (φ : ∀ m : ℕ, T.H m →+* M m) : Prop :=
  ∀ n (a b : A) (ha : a ∈ T.H n) (hb : b ∈ T.H n),
    (∃ N, ∀ m (hnm : n ≤ m), N ≤ m → φ m ⟨a, T.H_mono hnm ha⟩ = φ m ⟨b, T.H_mono hnm hb⟩) →
      a = b

section Hecke

variable {T : MarkovTrace R A} {M : ℕ → Type*} [∀ m, Ring (M m)] {φ : ∀ m : ℕ, T.H m →+* M m}

/-- **Relations pull back.** If the level images of the generators satisfy the Hecke relations,
so do the generators. -/
theorem heckeMonodromy_of_separates (hsep : Separates T φ) (q : Rˣ) {B : Type*} [Ring B]
    (ε : A →+* B) (hshadow : ε (algebraMap R A q) = 1)
    (hquad : ∀ m (j : Fin m),
      φ m (genAt T j * genAt T j) = φ m (((q : R) - ↑q⁻¹) • genAt T j + 1))
    (hbraid : ∀ m i (hi : i + 1 < m),
      φ m (genAt T (⟨i, by omega⟩ : Fin m) * genAt T (⟨i + 1, hi⟩ : Fin m) *
          genAt T (⟨i, by omega⟩ : Fin m)) =
        φ m (genAt T (⟨i + 1, hi⟩ : Fin m) * genAt T (⟨i, by omega⟩ : Fin m) *
          genAt T (⟨i + 1, hi⟩ : Fin m)))
    (hfar : ∀ m i j (hij : i + 2 ≤ j) (hj : j < m),
      φ m (genAt T (⟨i, by omega⟩ : Fin m) * genAt T (⟨j, hj⟩ : Fin m)) =
        φ m (genAt T (⟨j, hj⟩ : Fin m) * genAt T (⟨i, by omega⟩ : Fin m))) :
    HeckeMonodromy T q ε where
  quad := fun i => by
    have ha : T.g i * T.g i ∈ T.H (i + 1) := mul_mem (T.g_mem i) (T.g_mem i)
    have hb : ((q : R) - ↑q⁻¹) • T.g i + 1 ∈ T.H (i + 1) :=
      add_mem (Subalgebra.smul_mem _ (T.g_mem i) _) (one_mem _)
    refine hsep (i + 1) _ _ ha hb ⟨i + 1, fun m hnm _ => ?_⟩
    have hi : i < m := by omega
    have e1 : (⟨T.g i * T.g i, T.H_mono hnm ha⟩ : T.H m) =
        genAt T (⟨i, hi⟩ : Fin m) * genAt T (⟨i, hi⟩ : Fin m) := rfl
    have e2 : (⟨((q : R) - ↑q⁻¹) • T.g i + 1, T.H_mono hnm hb⟩ : T.H m) =
        ((q : R) - ↑q⁻¹) • genAt T (⟨i, hi⟩ : Fin m) + 1 := Subtype.ext (by simp [genAt])
    rw [e1, e2]
    exact hquad m ⟨i, hi⟩
  braid := fun i => by
    have ha : T.g i * T.g (i + 1) * T.g i ∈ T.H (i + 2) :=
      mul_mem (mul_mem (T.H_mono (by omega) (T.g_mem i)) (T.g_mem (i + 1)))
        (T.H_mono (by omega) (T.g_mem i))
    have hb : T.g (i + 1) * T.g i * T.g (i + 1) ∈ T.H (i + 2) :=
      mul_mem (mul_mem (T.g_mem (i + 1)) (T.H_mono (by omega) (T.g_mem i))) (T.g_mem (i + 1))
    refine hsep (i + 2) _ _ ha hb ⟨i + 2, fun m hnm _ => ?_⟩
    have hi : i + 1 < m := by omega
    exact hbraid m i hi
  far_comm := fun i j hij => by
    have ha : T.g i * T.g j ∈ T.H (j + 1) :=
      mul_mem (T.H_mono (by omega) (T.g_mem i)) (T.g_mem j)
    have hb : T.g j * T.g i ∈ T.H (j + 1) :=
      mul_mem (T.g_mem j) (T.H_mono (by omega) (T.g_mem i))
    refine hsep (j + 1) _ _ ha hb ⟨j + 1, fun m hnm _ => ?_⟩
    have hj : j < m := by omega
    exact hfar m i j hij hj
  shadow_at_one := hshadow

end Hecke

/-! ## Temperley–Lieb elements and the Markov parameter -/

section TL

variable (T : MarkovTrace R A) (q : Rˣ)

/-- `e_i = q − g_i`. -/
def eA (i : ℕ) : A := algebraMap R A q - T.g i

variable {T q}

theorem eA_mem (i n : ℕ) (hi : i < n) : eA T q i ∈ T.H n :=
  sub_mem (Subalgebra.algebraMap_mem _ _) (T.H_mono (Nat.succ_le_of_lt hi) (T.g_mem i))

/-- At level `m`, `e_i` is `q − g_i`. -/
theorem eA_level (m i : ℕ) (hi : i < m) :
    (⟨eA T q i, eA_mem i m hi⟩ : T.H m) = algebraMap R (T.H m) q - genAt T (⟨i, hi⟩ : Fin m) :=
  Subtype.ext (by simp [eA, genAt])

/-- `e₀² = (q + q⁻¹) e₀`, from the Hecke quadratic. -/
theorem eA_sq (hq2 : T.g 0 * T.g 0 = ((q : R) - ↑q⁻¹) • T.g 0 + 1) :
    eA T q 0 * eA T q 0 = ((q : R) + ↑q⁻¹) • eA T q 0 := by
  set Q := algebraMap R A (q : R)
  set Qi := algebraMap R A ((q⁻¹ : Rˣ) : R)
  set g := T.g 0
  have hquad : g * g = (Q - Qi) * g + 1 := by
    rw [hq2, Algebra.smul_def, map_sub]
  have hcomm : g * Q = Q * g := (Algebra.commutes _ _).symm
  have hQiQ : Qi * Q = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have lhs : (Q - g) * (Q - g) = Q * Q - Q * g - g * Q + g * g := by noncomm_ring
  have rhs : (Q + Qi) * (Q - g) = Q * Q + Qi * Q - Q * g - Qi * g := by noncomm_ring
  rw [eA, Algebra.smul_def, map_add, lhs, rhs, hcomm, hquad, hQiQ]
  noncomm_ring

theorem tr_algebraMap (r : R) : T.tr (algebraMap R A r) = r := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, T.tr_one, smul_eq_mul, mul_one]

theorem tr_eA0 : T.tr (eA T q 0) = (q : R) - T.z := by
  have h0 := T.markov 0 1 (one_mem _)
  rw [one_mul, T.tr_one, mul_one] at h0
  rw [eA, map_sub, tr_algebraMap, h0]

theorem tr_eA0_eA1 : T.tr (eA T q 0 * eA T q 1) = ((q : R) - T.z) * ((q : R) - T.z) := by
  have hmem : eA T q 0 ∈ T.H 1 := eA_mem 0 1 (by omega)
  have h1 := T.markov 1 _ hmem
  have hsplit : eA T q 0 * eA T q 1 = (q : R) • eA T q 0 - eA T q 0 * T.g 1 := by
    rw [eA, eA, mul_sub, ← Algebra.commutes, Algebra.smul_def]
  rw [hsplit, map_sub, map_smul, h1, tr_eA0, smul_eq_mul]
  ring

/-- **A Temperley–Lieb tower has a two-valued Markov parameter.** If `e₀ e₁ e₀ = e₀` and `g₀`
satisfies the Hecke quadratic, then `(q − z)((q + q⁻¹)(q − z) − 1) = 0`.
Proof: `tr e₀ = q − z`, `tr(e₀e₁) = (q − z)²`, and `tr(e₀e₁e₀) = tr(e₀²e₁) = [2]_q (q − z)²`. -/
theorem markov_param_dichotomy_of_tl
    (hq2 : T.g 0 * T.g 0 = ((q : R) - ↑q⁻¹) • T.g 0 + 1)
    (htl : eA T q 0 * eA T q 1 * eA T q 0 = eA T q 0) :
    ((q : R) - T.z) * (((q : R) + ↑q⁻¹) * ((q : R) - T.z) - 1) = 0 := by
  have htr := congrArg T.tr htl
  have hcyc : T.tr (eA T q 0 * eA T q 1 * eA T q 0) =
      T.tr (eA T q 0 * eA T q 0 * eA T q 1) := by
    rw [T.tr_mul_comm, ← mul_assoc]
  rw [hcyc, eA_sq hq2, smul_mul_assoc, map_smul, tr_eA0_eA1, tr_eA0, smul_eq_mul] at htr
  linear_combination htr

end TL

/-! ## Conjugation by a unit -/

section Conj

variable {S : Type*} [CommRing S] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Conjugation by a unit, as a ring map. -/
def conjHom (W : (Matrix ι ι S)ˣ) : Matrix ι ι S →+* Matrix ι ι S where
  toFun X := (W⁻¹).val * X * W.val
  map_one' := by simp
  map_mul' X Y := by simp only [mul_assoc, Units.mul_inv_cancel_left]
  map_zero' := by simp
  map_add' X Y := by simp only [mul_add, add_mul]

theorem conjHom_apply (W : (Matrix ι ι S)ˣ) (X : Matrix ι ι S) :
    conjHom W X = (W⁻¹).val * X * W.val := rfl

theorem conjHom_inv_conjHom (W : (Matrix ι ι S)ˣ) (X : Matrix ι ι S) :
    conjHom W⁻¹ (conjHom W X) = X := by
  simp only [conjHom_apply, inv_inv, mul_assoc, Units.mul_inv_cancel_left, Units.mul_inv,
    mul_one]

theorem conjHom_injective (W : (Matrix ι ι S)ˣ) : Function.Injective (conjHom W) :=
  Function.LeftInverse.injective (conjHom_inv_conjHom W)

theorem conjHom_algebraMap (W : (Matrix ι ι S)ˣ) (r : S) :
    conjHom W (algebraMap S (Matrix ι ι S) r) = algebraMap S (Matrix ι ι S) r := by
  rw [conjHom_apply, Algebra.algebraMap_eq_smul_one, mul_smul_comm, smul_mul_assoc, mul_one,
    Units.inv_mul]

end Conj

end QOU.MathlibExt.SeparatedLevel
