import QOU.BringsSurface.BringH1Standard

/-!
# The mirror and the complex structures on the first cohomology of Bring's map

`R` is a commutative ring in which `30` is a unit. `BringH1Standard.h1Equiv` is an isomorphism
`H¹(Bring; R) ≅ R² ⊗ (W ⊗ sgn)` of `S₅`-modules, computed from the finite map `{5,4}`.

* `exists_plane`: an endomorphism of `R² ⊗ (W ⊗ sgn)` that commutes with `S₅` is `m ⊗ 1` for one
  `2 × 2` array `m`. No division is needed.
* `mirH`: the orientation-reversing symmetry `g ↦ g T`, `T = (2 4)`, of the map acts on `H¹`,
  commutes with `S₅` and squares to `1`.
-/

set_option autoImplicit false

namespace MathlibExt.BringMirrorCohomology

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringH1Standard

variable {R : Type*} [CommRing R]

/-! ## Equivariant endomorphisms -/

theorem sgnR_isUnit (σ : Dart) : IsUnit (sgnR (R := R) σ) := by
  rcases Int.units_eq_one_or (Perm.sign σ) with h | h <;> simp [sgnR, h]

/-- The coefficients of an endomorphism. -/
def coef (L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R)) (a b : Fin 2) (i j : Fin 4) : R :=
  L (Pi.single (b, j) 1) (a, i)

theorem apply_eq_sum (L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R)) (v : Fin 2 × Fin 4 → R)
    (a : Fin 2) (i : Fin 4) : L v (a, i) = ∑ b, ∑ j, v (b, j) * coef L a b i j := by
  conv_lhs => rw [show v = ∑ p, v p • (Pi.single p 1 : Fin 2 × Fin 4 → R) by
    funext c; simp [Finset.sum_apply, Pi.single_apply]]
  rw [map_sum, Finset.sum_apply, Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun j _ => by rw [map_smul]; rfl

/-- Commuting with `σ`, on coefficients. The sign cancels. -/
theorem coef_comm {L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R)} {σ : Dart}
    (h : ∀ v, L (tgt σ v) = tgt σ (L v)) (a b : Fin 2) (i j : Fin 4) :
    ∑ k, stdR (R := R) σ k j * coef L a b i k = ∑ k, stdR (R := R) σ i k * coef L a b k j := by
  have h1 := congrFun (h (Pi.single (b, j) 1)) (a, i)
  rw [apply_eq_sum, tgt_apply] at h1
  have h2 : ∀ (c : Fin 2) (k : Fin 4), tgt σ (Pi.single (b, j) (1 : R)) (c, k)
      = if c = b then sgnR σ * stdR σ k j else 0 := by
    intro c k
    rw [tgt_apply]
    by_cases hc : c = b
    · subst hc
      rw [if_pos rfl, Finset.sum_eq_single j]
      · simp
      · intro l _ hl
        rw [Pi.single_eq_of_ne (fun e => hl (Prod.ext_iff.1 e).2), mul_zero]
      · intro hj; exact absurd (Finset.mem_univ _) hj
    · rw [if_neg hc, Finset.sum_eq_zero, mul_zero]
      intro l _
      rw [Pi.single_eq_of_ne (fun e => hc (Prod.ext_iff.1 e).1), mul_zero]
  simp only [h2] at h1
  rw [Finset.sum_eq_single b (fun c _ hc => by simp [hc])
    (fun hb => absurd (Finset.mem_univ _) hb)] at h1
  simp only [if_true, mul_assoc, ← Finset.mul_sum] at h1
  exact (sgnR_isUnit σ).mul_left_cancel h1

/-- The entries of the standard representation in the basis `f_j = e_j - e_4`. -/
theorem stdR_apply (σ : Dart) (i j : Fin 4) :
    stdR (R := R) σ i j = (if σ j.castSucc = i.castSucc then 1 else 0)
      - if σ (Fin.last 4) = i.castSucc then 1 else 0 := by
  show ∑ l, (∑ k, projR i k * permR σ k l) * inclR l j = _
  have h1 : ∀ l, ∑ k, projR (R := R) i k * permR σ k l = if σ l = i.castSucc then 1 else 0 := by
    intro l
    rw [Finset.sum_eq_single i.castSucc]
    · simp [projR, permR]
    · intro k _ hk; simp [projR, hk]
    · intro hi; exact absurd (Finset.mem_univ _) hi
  simp only [h1]
  rw [Fin.sum_univ_castSucc, Finset.sum_eq_single j]
  · have hj : (4 : Fin 5) ≠ j.castSucc := (Fin.castSucc_lt_last j).ne'
    simp [inclR, hj, sub_eq_add_neg]
  · intro l _ hl
    have : l.castSucc ≠ (4 : Fin 5) := (Fin.castSucc_lt_last l).ne
    simp [inclR, this, Fin.castSucc_inj, hl]
  · intro hj; exact absurd (Finset.mem_univ _) hj

variable {L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R)}

/-- Off the diagonal: compare coefficients for the transposition `(p 4)`. -/
theorem coef_ne (h : ∀ σ v, L (tgt σ v) = tgt σ (L v)) (a b : Fin 2) {i p : Fin 4} (hip : i ≠ p) :
    coef L a b i p = 0 := by
  have h1 := coef_comm (h (swap p.castSucc (Fin.last 4))) a b i i
  have h4 : ∀ k : Fin 4, k.castSucc ≠ Fin.last 4 := fun k => (Fin.castSucc_lt_last k).ne
  have hi : i.castSucc ≠ p.castSucc := fun e => hip (Fin.castSucc_injective _ e)
  have e1 : ∀ k : Fin 4, stdR (R := R) (swap p.castSucc (Fin.last 4)) k i
      = (if k = i then 1 else 0) - if k = p then 1 else 0 := by
    intro k
    rw [stdR_apply, swap_apply_of_ne_of_ne hi (h4 i), swap_apply_right]
    simp only [Fin.castSucc_inj, eq_comm]
  have e2 : ∀ k : Fin 4, stdR (R := R) (swap p.castSucc (Fin.last 4)) i k
      = if k = i then 1 else 0 := by
    intro k
    rw [stdR_apply, swap_apply_right, if_neg hi.symm, sub_zero]
    by_cases hk : k = p
    · subst hk
      rw [swap_apply_left, if_neg (h4 i).symm, if_neg (Ne.symm hip)]
    · rw [swap_apply_of_ne_of_ne (fun e => hk (Fin.castSucc_injective _ e)) (h4 k)]
      simp only [Fin.castSucc_inj]
  simp only [e1, e2, sub_mul, ite_mul, one_mul, zero_mul, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.mem_univ, if_true] at h1
  linear_combination -h1

/-- On the diagonal: compare coefficients for the transposition `(p r)`. -/
theorem coef_diag (h : ∀ σ v, L (tgt σ v) = tgt σ (L v)) (a b : Fin 2) (p r : Fin 4) :
    coef L a b r r = coef L a b p p := by
  have h1 := coef_comm (h (swap p.castSucc r.castSucc)) a b r p
  have h4 : ∀ k : Fin 4, Fin.last 4 ≠ k.castSucc := fun k => (Fin.castSucc_lt_last k).ne'
  have e1 : ∀ k : Fin 4, stdR (R := R) (swap p.castSucc r.castSucc) k p
      = if k = r then 1 else 0 := by
    intro k
    rw [stdR_apply, swap_apply_left, swap_apply_of_ne_of_ne (h4 p) (h4 r), if_neg (h4 k), sub_zero]
    simp only [Fin.castSucc_inj, eq_comm]
  have e2 : ∀ k : Fin 4, stdR (R := R) (swap p.castSucc r.castSucc) r k
      = if k = p then 1 else 0 := by
    intro k
    rw [stdR_apply, swap_apply_of_ne_of_ne (h4 p) (h4 r), if_neg (h4 r), sub_zero]
    refine if_congr ?_ rfl rfl
    rw [← Equiv.eq_symm_apply, symm_swap, swap_apply_right, Fin.castSucc_inj]
  simpa only [e1, e2, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true] using h1

/-- **An `S₅`-endomorphism of `R² ⊗ (W ⊗ sgn)` is `m ⊗ 1`**, over every commutative ring. -/
theorem apply_of_equivariant (h : ∀ σ v, L (tgt σ v) = tgt σ (L v)) (v : Fin 2 × Fin 4 → R)
    (a : Fin 2) (i : Fin 4) :
    L v (a, i) = coef L a 0 0 0 * v (0, i) + coef L a 1 0 0 * v (1, i) := by
  rw [apply_eq_sum, Fin.sum_univ_two]
  have e : ∀ b, ∑ j, v (b, j) * coef L a b i j = coef L a b 0 0 * v (b, i) := by
    intro b
    rw [Finset.sum_eq_single i (fun j _ hj => by rw [coef_ne h a b (Ne.symm hj), mul_zero])
      (fun hi => absurd (Finset.mem_univ _) hi), coef_diag h a b 0 i, mul_comm]
  rw [e, e]

/-! ## The mirror -/

/-- `T = (2 4)`: it inverts `S` and commutes with `A`. -/
def T : Dart := swap 2 4

theorem T_mul_T : T * T = 1 := by decide
theorem S_mul_T : S * T = T * S⁻¹ := by decide
theorem A_mul_T : A * T = T * A := by decide
theorem F_mul_T : F * T = T * A * F⁻¹ * A := by decide

/-- Pull-back along `g ↦ g T`, the orientation-reversing symmetry of the map. -/
def mir : (Dart → R) →ₗ[R] (Dart → R) where
  toFun z g := z (g * T)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem mir_apply (z : Dart → R) (g : Dart) : mir z g = z (g * T) := rfl

theorem mir_mem_C0 {f : Dart → R} (hf : f ∈ C0 R) : mir f ∈ C0 R := mem_C0.2 fun g => by
  have h := mem_C0.1 hf (g * T * S⁻¹)
  rw [inv_mul_cancel_right] at h
  rw [mir_apply, mir_apply, mul_assoc, S_mul_T, ← mul_assoc, h]

theorem mir_mem_C1 {z : Dart → R} (hz : z ∈ C1 R) : mir z ∈ C1 R := mem_C1.2 fun g => by
  rw [mir_apply, mir_apply, mul_assoc, A_mul_T, ← mul_assoc, mem_C1.1 hz]

/-- The mirror runs round a face backwards. -/
theorem faceSum_mir {z : Dart → R} (hz : z ∈ C1 R) (g : Dart) :
    faceSum (mir z) g = -faceSum z (g * T * A) := by
  have h1 : ∀ x : Dart, z x = -z (x * A) := fun x => by rw [mem_C1.1 hz, neg_neg]
  have e1 : g * F * T * A = g * T * A * F * F * F * F := by
    have : F * T * A = T * A * F * F * F * F := by decide
    simp only [mul_assoc] at this ⊢; rw [this]
  have e2 : g * F * F * T * A = g * T * A * F * F * F := by
    have : F * F * T * A = T * A * F * F * F := by decide
    simp only [mul_assoc] at this ⊢; rw [this]
  have e3 : g * F * F * F * T * A = g * T * A * F * F := by
    have : F * F * F * T * A = T * A * F * F := by decide
    simp only [mul_assoc] at this ⊢; rw [this]
  have e4 : g * F * F * F * F * T * A = g * T * A * F := by
    have : F * F * F * F * T * A = T * A * F := by decide
    simp only [mul_assoc] at this ⊢; rw [this]
  simp only [faceSum, mir_apply]
  rw [h1 (g * T), h1 (g * F * T), h1 (g * F * F * T), h1 (g * F * F * F * T),
    h1 (g * F * F * F * F * T), e1, e2, e3, e4]
  ring

/-- The mirror on cocycles. -/
def mirZ : Z1 R →ₗ[R] Z1 R := mir.restrict fun z hz =>
  mem_Z1.2 ⟨mir_mem_C1 (mem_Z1.1 hz).1, fun g => by
    rw [faceSum_mir (mem_Z1.1 hz).1, (mem_Z1.1 hz).2, neg_zero]⟩

theorem mirZ_val (z : Z1 R) : (mirZ z : Dart → R) = mir z.1 := rfl

theorem mirZ_Bz : Bz R ≤ (Bz R).comap mirZ := by
  intro z hz
  obtain ⟨f, hf⟩ := mem_B1.1 hz
  rw [Submodule.subtype_apply] at hf
  show (mirZ z : Dart → R) ∈ B1 R
  refine mem_B1.2 ⟨⟨mir f.1, mir_mem_C0 f.2⟩, funext fun g => ?_⟩
  rw [mirZ_val, ← hf, d0_val, mir_apply, d0_val]
  show f.1 (g * A * T) - f.1 (g * T) = _
  rw [mul_assoc, A_mul_T, ← mul_assoc]

variable (R) in
/-- **The mirror on `H¹(Bring; R)`.** -/
def mirH : H1 R →ₗ[R] H1 R := (Bz R).mapQ (Bz R) mirZ mirZ_Bz

theorem mirH_mk (z : Z1 R) :
    mirH R (Submodule.Quotient.mk z : H1 R) = Submodule.Quotient.mk (mirZ z) := rfl

theorem mirH_mirH (x : H1 R) : mirH R (mirH R x) = x := by
  induction x using Submodule.Quotient.induction_on with
  | H z =>
    rw [mirH_mk, mirH_mk]
    refine congrArg _ (Subtype.ext (funext fun g => ?_))
    rw [mirZ_val, mir_apply, mirZ_val, mir_apply, mul_assoc, T_mul_T, mul_one]

/-- The mirror commutes with `S₅`. -/
theorem mirH_act (σ : Dart) (x : H1 R) : mirH R (h1Rep (R := R) σ x) = h1Rep (R := R) σ (mirH R x) := by
  induction x using Submodule.Quotient.induction_on with
  | H z =>
    rw [h1Rep_mk, mirH_mk, mirH_mk, h1Rep_mk]
    refine congrArg _ (Subtype.ext (funext fun g => ?_))
    rw [mirZ_val, mir_apply, actZ_val, act_apply, actZ_val, act_apply, mirZ_val, mir_apply,
      mul_assoc]

/-! ## The mirror in period coordinates -/

/-- Right multiplication by `T` on dart indices. -/
def rT (n : ℕ) : ℕ := 6 * (n / 6) + ([5, 3, 4, 1, 2, 0].getD (n % 6) 0)

theorem code_mulT_aux : ∀ i : Fin 120, (code (dec i * T)).val = rT i := by decide +kernel

theorem code_mulT (g : Dart) : (code (g * T)).val = rT (code g) := by
  simpa [dec_code] using code_mulT_aux (code g)

/-- The periods of the mirror images of the eight cocycles, on the first basis vector of `W`. -/
theorem periods_mir_zT : ∀ a b : Fin 2,
    recSum (fun n => cT a 0 n * zT b 0 (rT n)) 120
      = if a = 0 then (if b = 0 then 30 else 0) else -30 := by decide +kernel

theorem periodZ_mir_zR (a b : Fin 2) :
    periodZ (R := R) (mirZ ⟨zR (b, 0), zR_mem _⟩) (a, 0)
      = ((if a = 0 then (if b = 0 then 30 else 0) else -30 : ℤ) : R) := by
  rw [periodZ_apply, pairW_apply]
  rw [show (∑ g, cR (R := R) (a, 0) g * (mirZ ⟨zR (b, 0), zR_mem _⟩ : Z1 R).1 g)
      = ∑ g : Dart, ((cT a 0 (code g) * zT b 0 (rT (code g)) : ℤ) : R) by
        refine Finset.sum_congr rfl fun g _ => ?_
        rw [mirZ_val, mir_apply]
        simp only [cR, zR, code_mulT]
        push_cast; rfl,
    sum_code (fun n => cT a 0 n * zT b 0 (rT n)), ← recSum_eq, periods_mir_zT]

variable {inv30 : R} (h30 : (30 : R) * inv30 = 1)

/-- An endomorphism of `H¹` in period coordinates. -/
def inCoords (X : H1 R →ₗ[R] H1 R) : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R) :=
  (h1Equiv inv30 h30).toLinearMap ∘ₗ X ∘ₗ (h1Equiv inv30 h30).symm.toLinearMap

theorem inCoords_apply (X : H1 R →ₗ[R] H1 R) (x : H1 R) :
    inCoords h30 X (h1Equiv inv30 h30 x) = h1Equiv inv30 h30 (X x) := by
  simp [inCoords]

theorem inCoords_equivariant {X : H1 R →ₗ[R] H1 R}
    (hX : ∀ σ x, X (h1Rep (R := R) σ x) = h1Rep (R := R) σ (X x)) (σ : Dart)
    (v : Fin 2 × Fin 4 → R) : inCoords h30 X (tgt σ v) = tgt σ (inCoords h30 X v) := by
  obtain ⟨x, rfl⟩ := (h1Equiv inv30 h30).surjective v
  rw [← h1Equiv_equivariant, inCoords_apply, inCoords_apply, hX, h1Equiv_equivariant]

/-- **Schur's lemma on `H¹`.** An `S₅`-endomorphism of `H¹(Bring; R)` is `m ⊗ 1` in period
coordinates. -/
theorem exists_plane {X : H1 R →ₗ[R] H1 R}
    (hX : ∀ σ x, X (h1Rep (R := R) σ x) = h1Rep (R := R) σ (X x)) :
    ∃ p q r s : R, ∀ x i,
      h1Equiv inv30 h30 (X x) (0, i) = p * h1Equiv inv30 h30 x (0, i) + q * h1Equiv inv30 h30 x (1, i) ∧
      h1Equiv inv30 h30 (X x) (1, i) = r * h1Equiv inv30 h30 x (0, i) + s * h1Equiv inv30 h30 x (1, i) :=
  ⟨_, _, _, _, fun x i => by
    rw [← inCoords_apply]
    exact ⟨apply_of_equivariant (inCoords_equivariant h30 hX) _ 0 i,
      apply_of_equivariant (inCoords_equivariant h30 hX) _ 1 i⟩⟩

theorem coef_mirH (a b : Fin 2) : coef (inCoords h30 (mirH R)) a b 0 0
    = if a = 0 then (if b = 0 then 1 else 0) else -1 := by
  have h1 : (h1Equiv inv30 h30).symm (Pi.single (b, 0) 1)
      = inv30 • (Submodule.Quotient.mk ⟨zR (b, 0), zR_mem _⟩ : H1 R) := by
    show Psi inv30 _ = _
    show ∑ q, ((Pi.single (b, 0) (1 : R) : Fin 2 × Fin 4 → R) q * inv30)
      • (Submodule.Quotient.mk ⟨zR q, zR_mem q⟩ : H1 R) = _
    rw [Finset.sum_eq_single (b, 0) (fun q _ hq => by rw [Pi.single_eq_of_ne hq, zero_mul, zero_smul])
      (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same, one_mul]
  show h1Equiv inv30 h30 (mirH R ((h1Equiv inv30 h30).symm (Pi.single (b, 0) 1))) (a, 0) = _
  rw [h1, map_smul, map_smul, mirH_mk, h1Equiv_apply, Phi_mk, Pi.smul_apply, periodZ_mir_zR,
    smul_eq_mul]
  split_ifs <;> push_cast <;> first | linear_combination h30 | linear_combination -h30 | ring

/-- **The mirror in period coordinates** is `(1, 0; -1, -1) ⊗ 1`. -/
theorem h1Equiv_mirH (x : H1 R) (i : Fin 4) :
    h1Equiv inv30 h30 (mirH R x) (0, i) = h1Equiv inv30 h30 x (0, i) ∧
    h1Equiv inv30 h30 (mirH R x) (1, i)
      = -h1Equiv inv30 h30 x (0, i) - h1Equiv inv30 h30 x (1, i) := by
  have h := inCoords_equivariant h30 (X := mirH R) fun σ x => mirH_act σ x
  rw [← inCoords_apply, apply_of_equivariant h, apply_of_equivariant h]
  simp only [coef_mirH]
  constructor
  · simp
  · simp; ring

/-! ## Complex structures -/

include h30

/-- **Normal form.** Let `J` be an endomorphism of `H¹(Bring; R)` that commutes with `S₅`, with
`J² = -1`, and that the mirror carries to `-J`. Then there is an isomorphism
`H¹(Bring; R) ≅ R² ⊗ (W ⊗ sgn)` of `S₅`-modules in which `J` is the rotation `(x, y) ↦ (-y, x)` and
the mirror is the reflection `(x, y) ↦ (x, -y)`. -/
theorem exists_normal_form {J : H1 R →ₗ[R] H1 R}
    (hJ : ∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) (hJ2 : ∀ x, J (J x) = -x)
    (hm : ∀ x, mirH R (J x) = -J (mirH R x)) :
    ∃ e : H1 R ≃ₗ[R] (Fin 2 × Fin 4 → R),
      (∀ σ x, e (h1Rep (R := R) σ x) = tgt σ (e x)) ∧
      (∀ x i, e (J x) (0, i) = -e x (1, i) ∧ e (J x) (1, i) = e x (0, i)) ∧
      ∀ x i, e (mirH R x) (0, i) = e x (0, i) ∧ e (mirH R x) (1, i) = -e x (1, i) := by
  obtain ⟨p, q, r, s, h⟩ := exists_plane h30 hJ
  set P := h1Equiv inv30 h30 with hP
  -- read the two relations on the vectors with one coordinate
  have key : ∀ v : Fin 2 × Fin 4 → R, ∀ i,
      (p * (p * v (0, i) + q * v (1, i)) + q * (r * v (0, i) + s * v (1, i)) = -v (0, i)) ∧
      (p * v (0, i) + q * v (1, i) = -(p * v (0, i) + q * (-v (0, i) - v (1, i)))) := by
    intro v i
    obtain ⟨x, rfl⟩ := P.surjective v
    constructor
    · have h1 := congrFun (congrArg P (hJ2 x)) (0, i)
      rw [(h _ _).1, (h x i).1, (h x i).2, map_neg] at h1
      exact h1
    · have h1 := congrFun (congrArg P (hm x)) (0, i)
      rw [(h1Equiv_mirH h30 _ _).1, map_neg, Pi.neg_apply, (h _ _).1, (h _ _).1,
        (h1Equiv_mirH h30 _ _).1, (h1Equiv_mirH h30 _ _).2] at h1
      exact h1
  have k1 := key (Pi.single (0, 0) 1) 0
  have e1 : (Pi.single ((0 : Fin 2), (0 : Fin 4)) (1 : R) : Fin 2 × Fin 4 → R) (1, 0) = 0 :=
    Pi.single_eq_of_ne (by decide) _
  rw [Pi.single_eq_same, e1] at k1
  obtain ⟨k1, k2⟩ := k1
  have hq : q = 2 * p := by linear_combination -k2
  -- `q` is a unit
  have hu : q * (-15 * inv30 * (p + 2 * r)) = 1 := by
    rw [hq] at k1 ⊢
    linear_combination (-30 * inv30) * k1 + h30
  set u := -15 * inv30 * (p + 2 * r) with hu'
  let C : (Fin 2 × Fin 4 → R) ≃ₗ[R] (Fin 2 × Fin 4 → R) :=
    { toFun := fun v c => if c.1 = 0 then v (0, c.2) else -(p * v (0, c.2)) - q * v (1, c.2)
      map_add' := fun v w => funext fun c => by
        simp only [Pi.add_apply]; split_ifs <;> ring
      map_smul' := fun t v => funext fun c => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
      invFun := fun v c => if c.1 = 0 then v (0, c.2) else -(u * (v (1, c.2) + p * v (0, c.2)))
      left_inv := fun v => funext fun ⟨a, i⟩ => by
        fin_cases a
        · simp
        · simp only [Fin.mk_one, Fin.isValue, one_ne_zero, if_false, if_true]
          linear_combination v (1, i) * hu
      right_inv := fun v => funext fun ⟨a, i⟩ => by
        fin_cases a
        · simp
        · simp only [Fin.mk_one, Fin.isValue, one_ne_zero, if_false, if_true]
          linear_combination (v (1, i) + p * v (0, i)) * hu }
  have C0 : ∀ v i, C v (0, i) = v (0, i) := fun v i => rfl
  have C1 : ∀ v i, C v (1, i) = -(p * v (0, i)) - q * v (1, i) := fun v i => rfl
  refine ⟨P.trans C, fun σ x => ?_, fun x i => ?_, fun x i => ?_⟩
  · rw [LinearEquiv.trans_apply, h1Equiv_equivariant, ← hP]
    funext ⟨a, i⟩
    rw [tgt_apply]
    fin_cases a
    · show C _ (0, i) = _
      rw [C0, tgt_apply]; rfl
    · show C _ (1, i) = _
      rw [C1, tgt_apply, tgt_apply]
      show _ = sgnR σ * ∑ k, stdR σ i k * (-(p * P x (0, k)) - q * P x (1, k))
      simp only [mul_sub, Finset.sum_sub_distrib, mul_neg, Finset.sum_neg_distrib, Finset.mul_sum]
      congr 1
      · congr 1; exact Finset.sum_congr rfl fun k _ => by ring
      · exact Finset.sum_congr rfl fun k _ => by ring
  · simp only [LinearEquiv.trans_apply, C0, C1, (h x i).1, (h x i).2]
    exact ⟨by ring, by linear_combination -(key (P x) i).1⟩
  · simp only [LinearEquiv.trans_apply, C0, C1, hP, (h1Equiv_mirH h30 x i).1,
      (h1Equiv_mirH h30 x i).2]
    exact ⟨trivial, by rw [hq]; ring⟩

/-- Such a `J` exists over every `R` in which `30` is a unit. -/
theorem exists_complex_structure : ∃ J : H1 R →ₗ[R] H1 R,
    (∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) ∧ (∀ x, J (J x) = -x) ∧
      ∀ x, mirH R (J x) = -J (mirH R x) := by
  set P := h1Equiv inv30 h30 with hP
  let L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R) :=
    { toFun := fun v c => if c.1 = 0 then v (0, c.2) + 2 * v (1, c.2) else -v (0, c.2) - v (1, c.2)
      map_add' := fun v w => funext fun c => by
        simp only [Pi.add_apply]; split_ifs <;> ring
      map_smul' := fun t v => funext fun c => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring }
  have L0 : ∀ v i, L v (0, i) = v (0, i) + 2 * v (1, i) := fun v i => rfl
  have L1 : ∀ v i, L v (1, i) = -v (0, i) - v (1, i) := fun v i => rfl
  have hJ : ∀ x, P ((P.symm.toLinearMap ∘ₗ L ∘ₗ P.toLinearMap) x) = L (P x) := fun x => by simp
  refine ⟨P.symm.toLinearMap ∘ₗ L ∘ₗ P.toLinearMap, fun σ x => P.injective ?_,
    fun x => P.injective ?_, fun x => P.injective ?_⟩
  · rw [hJ, hP, h1Equiv_equivariant, h1Equiv_equivariant, ← hP, hJ]
    funext ⟨a, i⟩
    fin_cases a
    · show L _ (0, i) = tgt σ _ (0, i)
      rw [L0]; simp only [tgt_apply, L0, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun k _ => by ring
    · show L _ (1, i) = tgt σ _ (1, i)
      rw [L1]
      simp only [tgt_apply, L1, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun k _ => by ring
  · rw [hJ, hJ, map_neg]
    funext ⟨a, i⟩
    fin_cases a
    · show L _ (0, i) = -P x (0, i); rw [L0, L0, L1]; ring
    · show L _ (1, i) = -P x (1, i); rw [L1, L0, L1]; ring
  · rw [map_neg, hJ]
    funext ⟨a, i⟩
    fin_cases a
    · show P _ (0, i) = -L _ (0, i)
      rw [hP, (h1Equiv_mirH h30 _ i).1, ← hP, hJ, L0, L0, hP, (h1Equiv_mirH h30 x i).1,
        (h1Equiv_mirH h30 x i).2]; ring
    · show P _ (1, i) = -L _ (1, i)
      rw [hP, (h1Equiv_mirH h30 _ i).2, ← hP, hJ, L0, L1, L1, hP, (h1Equiv_mirH h30 x i).1,
        (h1Equiv_mirH h30 x i).2]; ring

/-- **The multiplicity plane of `H¹(Bring; R)`.** `R` is a commutative ring in which `30` is a unit.
There are endomorphisms `J` of `H¹` that commute with `S₅`, have `J² = -1` and are carried to `-J` by
the mirror `c`. For each of them:

1. `H¹ ≅ R² ⊗ (W ⊗ sgn)` as an `S₅`-module, with `J = (0, -1; 1, 0) ⊗ 1` and `c = (1, 0; 0, -1) ⊗ 1`;
2. an endomorphism of `H¹` that commutes with `S₅` and with `J` is `p + r J`, and conjugation by `c`
   takes it to `p - r J`. -/
theorem multiplicity_plane :
    (∃ J : H1 R →ₗ[R] H1 R, (∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) ∧
      (∀ x, J (J x) = -x) ∧ ∀ x, mirH R (J x) = -J (mirH R x)) ∧
    ∀ J : H1 R →ₗ[R] H1 R, (∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) →
      (∀ x, J (J x) = -x) → (∀ x, mirH R (J x) = -J (mirH R x)) →
      (∃ e : H1 R ≃ₗ[R] (Fin 2 × Fin 4 → R),
        (∀ σ x, e (h1Rep (R := R) σ x) = tgt σ (e x)) ∧
        (∀ x i, e (J x) (0, i) = -e x (1, i) ∧ e (J x) (1, i) = e x (0, i)) ∧
        ∀ x i, e (mirH R x) (0, i) = e x (0, i) ∧ e (mirH R x) (1, i) = -e x (1, i)) ∧
      ∀ X : H1 R →ₗ[R] H1 R, (∀ σ x, X (h1Rep (R := R) σ x) = h1Rep (R := R) σ (X x)) →
        (∀ x, X (J x) = J (X x)) →
        ∃ p r : R, ∀ x, X x = p • x + r • J x ∧ mirH R (X (mirH R x)) = p • x - r • J x := by
  refine ⟨exists_complex_structure h30, fun J hJ hJ2 hm => ?_⟩
  obtain ⟨e, he, heJ, hec⟩ := exists_normal_form h30 hJ hJ2 hm
  refine ⟨⟨e, he, heJ, hec⟩, fun X hX hXJ => ?_⟩
  -- `X` in the coordinates of `e`
  let L : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 × Fin 4 → R) :=
    e.toLinearMap ∘ₗ X ∘ₗ e.symm.toLinearMap
  have hL : ∀ x, L (e x) = e (X x) := fun x => by simp [L]
  have hLe : ∀ σ v, L (tgt σ v) = tgt σ (L v) := fun σ v => by
    obtain ⟨x, rfl⟩ := e.surjective v
    rw [← he, hL, hL, hX, he]
  set p := coef L 0 0 0 0 with hp
  set q := coef L 0 1 0 0 with hq
  have h0 : ∀ x i, e (X x) (0, i) = p * e x (0, i) + q * e x (1, i) := fun x i => by
    rw [← hL, apply_of_equivariant hLe]
  -- the second row, from `X J = J X`
  have h1 : ∀ x i, e (X x) (1, i) = p * e x (1, i) - q * e x (0, i) := fun x i => by
    have h2 := congrFun (congrArg e (hXJ x)) (0, i)
    rw [h0, (heJ _ _).1, (heJ _ _).1, (heJ _ _).2] at h2
    linear_combination h2
  have hx : ∀ x, X x = p • x + (-q) • J x := fun x => e.injective (funext fun ⟨a, i⟩ => by
    rw [map_add, map_smul, map_smul, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul,
      smul_eq_mul]
    fin_cases a
    · show e (X x) (0, i) = p * e x (0, i) + -q * e (J x) (0, i)
      rw [h0, (heJ x i).1]; ring
    · show e (X x) (1, i) = p * e x (1, i) + -q * e (J x) (1, i)
      rw [h1, (heJ x i).2]; ring)
  refine ⟨p, -q, fun x => ⟨hx x, ?_⟩⟩
  rw [hx, map_add, map_smul, map_smul, mirH_mirH, hm, mirH_mirH, smul_neg, sub_eq_add_neg]

end MathlibExt.BringMirrorCohomology
