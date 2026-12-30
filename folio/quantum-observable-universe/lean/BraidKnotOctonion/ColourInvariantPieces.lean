import QOU.BringsSurface.ColourSingletNullHomology
import Mathlib.Algebra.Group.End

/-!
# `H¹` of Bring's surface over `S₂ × S₃`

`R` is a commutative ring in which `30` is a unit. `H¹(Bring; R)` is two copies of `W ⊗ sgn`, where
`W` is the module of sum-zero vectors in `R⁵`. This file restricts `W ⊗ sgn` to the permutations that
keep the split `5 = 2 + 3` of the coordinates (`pieces`), and shows that a class, or a functional on
classes, that is invariant under the permutations of three coordinates is zero.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ColourInvariantPieces

open Equiv Equiv.Perm QOU.BringsSurface.BringH1Standard QOU.BringsSurface.ColourSingletNullHomology

variable (R : Type*) [CommRing R]

/-- Sum-zero vectors in `R^n`. -/
def SumZero (n : ℕ) : Submodule R (Fin n → R) := LinearMap.ker (∑ i, LinearMap.proj i)

variable {R}

theorem mem_sumZero {n : ℕ} {v : Fin n → R} : v ∈ SumZero R n ↔ ∑ i, v i = 0 := by
  rw [SumZero, LinearMap.mem_ker, LinearMap.sum_apply]; rfl

/-- `σ` moves the coordinates: `(σ v)_i = v_{σ⁻¹ i}`. -/
def move {n : ℕ} (σ : Perm (Fin n)) : SumZero R n →ₗ[R] SumZero R n :=
  (LinearMap.funLeft R R (σ⁻¹ : Perm (Fin n))).restrict fun v hv => mem_sumZero.2 (by
    rw [← mem_sumZero.1 hv]; exact Equiv.sum_comp (σ⁻¹ : Perm (Fin n)) v)

theorem move_apply {n : ℕ} (σ : Perm (Fin n)) (v : SumZero R n) (i : Fin n) :
    (move σ v).1 i = v.1 (σ⁻¹ i) := rfl

/-- The sign in `R`. -/
def sg {n : ℕ} (σ : Perm (Fin n)) : R := ((Perm.sign σ : ℤ) : R)

/-- The permutation of `5 = 2 + 3` given by `b` on the first two and `a` on the last three. -/
def embHom : Perm (Fin 2) × Perm (Fin 3) →* Perm (Fin 5) :=
  (finSumFinEquiv (m := 2) (n := 3)).permCongrHom.toMonoidHom.comp (sumCongrHom _ _)

/-- `embHom` on a pair. -/
abbrev emb (b : Perm (Fin 2)) (a : Perm (Fin 3)) : Perm (Fin 5) := embHom (b, a)

theorem emb_inv (b : Perm (Fin 2)) (a : Perm (Fin 3)) : (emb b a)⁻¹ = emb b⁻¹ a⁻¹ := (map_inv embHom (b, a)).symm

theorem sign_emb (b : Perm (Fin 2)) (a : Perm (Fin 3)) : sign (emb b a) = sign b * sign a := by
  change sign (finSumFinEquiv.permCongr (Perm.sumCongr b a)) = _
  rw [sign_permCongr, sign_sumCongr]

theorem emb_mul (a a' : Perm (Fin 3)) : emb 1 (a * a') = emb 1 a * emb 1 a' := by
  rw [emb, emb, emb, ← map_mul, Prod.mk_mul_mk, one_mul]

theorem emb_left (b : Perm (Fin 2)) (a : Perm (Fin 3)) (i : Fin 2) : emb b a (i.castAdd 3) = (b i).castAdd 3 := by
  change finSumFinEquiv (Perm.sumCongr b a (finSumFinEquiv.symm (i.castAdd 3))) = _
  rw [finSumFinEquiv_symm_apply_castAdd]; rfl

theorem emb_colour (b : Perm (Fin 2)) (a : Perm (Fin 3)) (i : Fin 3) : emb b a (i.natAdd 2) = (a i).natAdd 2 := by
  change finSumFinEquiv (Perm.sumCongr b a (finSumFinEquiv.symm (i.natAdd 2))) = _
  rw [finSumFinEquiv_symm_apply_natAdd]; rfl

theorem emb_weak (b : Perm (Fin 2)) (a : Perm (Fin 3)) : emb b a 0 = (b 0).castAdd 3 ∧ emb b a 1 = (b 1).castAdd 3 :=
  ⟨emb_left b a 0, emb_left b a 1⟩

/-- Extend a vector in `R⁴` to a sum-zero vector in `R⁵`. -/
def extend (v : Fin 4 → R) : Fin 5 → R := ![v 0, v 1, v 2, v 3, -(v 0 + v 1 + v 2 + v 3)]

theorem extend_eq (u : Fin 4 → R) (d : Fin 5) :
    ∑ k : Fin 4, (if d = k.castSucc then (1 : R) else if d = Fin.last 4 then -1 else 0) * u k = extend u d := by
  refine Fin.lastCases ?_ (fun i => ?_) d
  · have h : extend u (Fin.last 4) = -∑ k, u k := by rw [Fin.sum_univ_four]; rfl
    rw [h]
    simp [-Fin.reduceLast, fun k : Fin 4 => (Fin.castSucc_lt_last k).ne']
  · have h : extend u i.castSucc = u i := by fin_cases i <;> rfl
    rw [h]
    simp [-Fin.reduceLast, (Fin.castSucc_lt_last _).ne]

/-- `H¹(Bring; R)` is two copies of `W ⊗ sgn`. -/
theorem exists_model {inv30 : R} (h30 : (30 : R) * inv30 = 1) :
    ∃ Φ : H1 R ≃ₗ[R] (Fin 2 → SumZero R 5), ∀ (σ : Dart) (x : H1 R) (c : Fin 2),
      Φ (h1Rep (R := R) σ x) c = (sg σ : R) • move σ (Φ x c) := by
  let f : (Fin 2 × Fin 4 → R) →ₗ[R] (Fin 2 → SumZero R 5) :=
    LinearMap.pi fun c => LinearMap.codRestrict _
      { toFun := fun v => extend fun k => v (c, k)
        map_add' := fun v w => funext fun i => by
          fin_cases i
          iterate 4 exact rfl
          change -((v (c, 0) + w (c, 0)) + (v (c, 1) + w (c, 1)) + (v (c, 2) + w (c, 2)) + (v (c, 3) + w (c, 3))) =
            -(v (c, 0) + v (c, 1) + v (c, 2) + v (c, 3)) + -(w (c, 0) + w (c, 1) + w (c, 2) + w (c, 3))
          ring
        map_smul' := fun r v => funext fun i => by
          fin_cases i
          iterate 4 exact rfl
          change -(r * v (c, 0) + r * v (c, 1) + r * v (c, 2) + r * v (c, 3)) =
            r * -(v (c, 0) + v (c, 1) + v (c, 2) + v (c, 3))
          ring } fun v => mem_sumZero.2 (by
          rw [Fin.sum_univ_five]
          change v (c, 0) + v (c, 1) + v (c, 2) + v (c, 3) + -(v (c, 0) + v (c, 1) + v (c, 2) + v (c, 3)) = 0
          ring)
  have hf : ∀ v c k, (f v c).1 (Fin.castSucc k) = v (c, k) := fun v c k => by fin_cases k <;> rfl
  let g : (Fin 2 → SumZero R 5) →ₗ[R] (Fin 2 × Fin 4 → R) :=
    { toFun := fun w p => (w p.1).1 p.2.castSucc, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  have ext4 : ∀ u w : SumZero R 5, (∀ k : Fin 4, u.1 k.castSucc = w.1 k.castSucc) → u = w := fun u w h => by
    refine Subtype.ext (funext fun i => ?_)
    refine Fin.lastCases ?_ h i
    have hu := mem_sumZero.1 u.2
    have hw := mem_sumZero.1 w.2
    rw [Fin.sum_univ_castSucc] at hu hw
    rw [Finset.sum_congr rfl fun k _ => h k] at hu
    linear_combination hu - hw
  let e : (Fin 2 × Fin 4 → R) ≃ₗ[R] (Fin 2 → SumZero R 5) := LinearEquiv.ofLinear f g
    (LinearMap.ext fun w => funext fun c => ext4 _ _ fun k => hf _ c k)
    (LinearMap.ext fun v => funext fun p => hf v p.1 p.2)
  refine ⟨(h1Equiv inv30 h30).trans e, fun σ x c => ext4 _ _ fun j => ?_⟩
  change (f (h1Equiv inv30 h30 (h1Rep (R := R) σ x)) c).1 j.castSucc =
    sg σ * (f (h1Equiv inv30 h30 x) c).1 (σ⁻¹ j.castSucc)
  rw [hf, h1Equiv_equivariant, tgt_apply]
  congr 1
  change ∑ k : Fin 4, (∑ d : Fin 5, (∑ b : Fin 5, (if b = j.castSucc then (1 : R) else 0) * (if σ d = b then 1 else 0)) *
    (if d = k.castSucc then 1 else if d = Fin.last 4 then -1 else 0)) * h1Equiv inv30 h30 x (c, k) = _
  have e : ∀ d : Fin 5, (∑ b : Fin 5, (if b = j.castSucc then (1 : R) else 0) * (if σ d = b then 1 else 0)) =
      if d = σ⁻¹ j.castSucc then 1 else 0 := fun d => by
    simp only [Equiv.Perm.eq_inv_iff_eq, Finset.sum_ite_eq, Finset.mem_univ, ite_true, mul_ite, mul_one, mul_zero]
  simp only [e]
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have hx := extend_eq (fun k => h1Equiv inv30 h30 x (c, k)) (σ⁻¹ j.castSucc)
  simp only [ite_mul, one_mul, zero_mul] at hx
  exact hx

/-! ## The three pieces -/

/-- `J p = (p₁ − p₂, p₂ − p₀, p₀ − p₁)`. -/
def J (p : Fin 3 → R) (i : Fin 3) : R := p (i + 1) - p (i + 2)

theorem cyc (a : Perm (Fin 3)) (i : Fin 3) :
    (sign a = 1 ∧ a (i + 1) = a i + 1 ∧ a (i + 2) = a i + 2) ∨
      (sign a = -1 ∧ a (i + 1) = a i + 2 ∧ a (i + 2) = a i + 1) := by
  revert a i; decide

theorem J_move (a : Perm (Fin 3)) (p : Fin 3 → R) (i : Fin 3) : sg a * J p (a⁻¹ i) = J (fun j => p (a⁻¹ j)) i := by
  have hs : sign a⁻¹ = sign a := sign_inv a
  simp only [J, sg]
  rcases cyc a⁻¹ i with ⟨h, h1, h2⟩ | ⟨h, h1, h2⟩
  · rw [← hs, h, h1, h2]; simp
  · rw [← hs, h, h1, h2]; simp

/-- The vector with weak part `(c(−3) + d, c(−3) − d)` and colour part `2c + J p`. -/
def glue (p : Fin 3 → R) (c d : R) : Fin 5 → R :=
  ![-3 * c + d, -3 * c - d, 2 * c + J p 0, 2 * c + J p 1, 2 * c + J p 2]

theorem glue_colour (p : Fin 3 → R) (c d : R) (i : Fin 3) : glue p c d (i.natAdd 2) = 2 * c + J p i := by
  fin_cases i <;> rfl

theorem perm_two (b : Perm (Fin 2)) : (sign b = 1 ∧ b 0 = 0 ∧ b 1 = 1) ∨ (sign b = -1 ∧ b 0 = 1 ∧ b 1 = 0) := by
  revert b; decide

theorem glue_move (b : Perm (Fin 2)) (a : Perm (Fin 3)) (p : Fin 3 → R) (c d : R) (i : Fin 5) :
    sg (emb b a) * glue p c d ((emb b a)⁻¹ i) =
      glue (fun j => sg b * p (a⁻¹ j)) (sg b * sg a * c) (sg a * d) i := by
  have hs : (sg (emb b a) : R) = sg b * sg a := by simp [sg, sign_emb]
  have hb : (sg b : R) * sg b = 1 := by
    rcases perm_two b with ⟨h, -⟩ | ⟨h, -⟩ <;> simp [sg, h]
  rw [hs, emb_inv]
  have hw := emb_weak b⁻¹ a⁻¹
  have hi : sign b⁻¹ = sign b := sign_inv b
  have key : i = 0 ∨ i = 1 ∨ ∃ k : Fin 3, i = k.natAdd 2 := by revert i; decide
  rcases key with rfl | rfl | ⟨k, rfl⟩
  · rw [hw.1]
    rcases perm_two b⁻¹ with ⟨h, h0, -⟩ | ⟨h, h0, -⟩ <;> rw [h0] <;> simp only [sg, ← hi, h]
    · change _ * (-3 * c + d) = -3 * _ + _; push_cast; ring
    · change _ * (-3 * c - d) = -3 * _ + _; push_cast; ring
  · rw [hw.2]
    rcases perm_two b⁻¹ with ⟨h, -, h0⟩ | ⟨h, -, h0⟩ <;> rw [h0] <;> simp only [sg, ← hi, h]
    · change _ * (-3 * c - d) = -3 * _ - _; push_cast; ring
    · change _ * (-3 * c + d) = -3 * _ - _; push_cast; ring
  · rw [emb_colour, glue_colour, glue_colour]
    have h := J_move a p k
    have h' : J (fun j => (sg b : R) * p (a⁻¹ j)) k = sg b * J (fun j => p (a⁻¹ j)) k := by simp only [J]; ring
    rw [h', ← h]; ring

theorem J_J {p : Fin 3 → R} (h : ∑ i, p i = 0) (i : Fin 3) : J (J p) i = -3 * p i := by
  rw [Fin.sum_univ_three] at h
  fin_cases i
  · change (p 2 - p 0) - (p 0 - p 1) = -3 * p 0; linear_combination h
  · change (p 0 - p 1) - (p 1 - p 2) = -3 * p 1; linear_combination h
  · change (p 1 - p 2) - (p 2 - p 0) = -3 * p 2; linear_combination h

theorem sum_J (p : Fin 3 → R) : ∑ i, J p i = 0 := by
  rw [Fin.sum_univ_three]
  change (p 1 - p 2) + (p 2 - p 0) + (p 0 - p 1) = 0; ring

theorem glue_mem (p : Fin 3 → R) (c d : R) : glue p c d ∈ SumZero R 5 := by
  rw [mem_sumZero, Fin.sum_univ_five]
  have h := sum_J p
  rw [Fin.sum_univ_three] at h
  change (-3 * c + d) + (-3 * c - d) + (2 * c + J p 0) + (2 * c + J p 1) + (2 * c + J p 2) = 0
  linear_combination h

/-- **`W ⊗ sgn` over `S₂ × S₃` is a sum of three pieces.** -/
theorem pieces {inv30 : R} (h30 : (30 : R) * inv30 = 1) :
    ∃ D : (SumZero R 3 × R × R) ≃ₗ[R] SumZero R 5, (∀ p c d, (D (p, c, d)).1 = glue p.1 c d) ∧
      ∀ (b : Perm (Fin 2)) (a : Perm (Fin 3)) p c d, (sg (emb b a) : R) • move (emb b a) (D (p, c, d)) =
        D ((sg b : R) • move a p, sg b * sg a * c, sg a * d) := by
  let D₀ : (SumZero R 3 × R × R) →ₗ[R] SumZero R 5 :=
    { toFun := fun x => ⟨glue x.1.1 x.2.1 x.2.2, glue_mem _ _ _⟩
      map_add' := fun x y => Subtype.ext (funext fun i => by
        fin_cases i
        · change -3 * (x.2.1 + y.2.1) + (x.2.2 + y.2.2) = (-3 * x.2.1 + x.2.2) + (-3 * y.2.1 + y.2.2); ring
        · change -3 * (x.2.1 + y.2.1) - (x.2.2 + y.2.2) = (-3 * x.2.1 - x.2.2) + (-3 * y.2.1 - y.2.2); ring
        · change 2 * (x.2.1 + y.2.1) + ((x.1.1 1 + y.1.1 1) - (x.1.1 2 + y.1.1 2)) =
            (2 * x.2.1 + (x.1.1 1 - x.1.1 2)) + (2 * y.2.1 + (y.1.1 1 - y.1.1 2)); ring
        · change 2 * (x.2.1 + y.2.1) + ((x.1.1 2 + y.1.1 2) - (x.1.1 0 + y.1.1 0)) =
            (2 * x.2.1 + (x.1.1 2 - x.1.1 0)) + (2 * y.2.1 + (y.1.1 2 - y.1.1 0)); ring
        · change 2 * (x.2.1 + y.2.1) + ((x.1.1 0 + y.1.1 0) - (x.1.1 1 + y.1.1 1)) =
            (2 * x.2.1 + (x.1.1 0 - x.1.1 1)) + (2 * y.2.1 + (y.1.1 0 - y.1.1 1)); ring)
      map_smul' := fun r x => Subtype.ext (funext fun i => by
        fin_cases i
        · change -3 * (r * x.2.1) + (r * x.2.2) = r * (-3 * x.2.1 + x.2.2); ring
        · change -3 * (r * x.2.1) - (r * x.2.2) = r * (-3 * x.2.1 - x.2.2); ring
        · change 2 * (r * x.2.1) + (r * x.1.1 1 - r * x.1.1 2) = r * (2 * x.2.1 + (x.1.1 1 - x.1.1 2)); ring
        · change 2 * (r * x.2.1) + (r * x.1.1 2 - r * x.1.1 0) = r * (2 * x.2.1 + (x.1.1 2 - x.1.1 0)); ring
        · change 2 * (r * x.2.1) + (r * x.1.1 0 - r * x.1.1 1) = r * (2 * x.2.1 + (x.1.1 0 - x.1.1 1)); ring) }
  have inj : Function.Injective D₀ := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨p, c, d⟩ h
    have h' : ∀ i, glue p.1 c d i = 0 := fun i => congrFun (congrArg Subtype.val h) i
    have e0 : -3 * c + d = 0 := h' 0
    have e1 : -3 * c - d = 0 := h' 1
    have hc : c = 0 := by linear_combination (-5 * inv30) * (e0 + e1) - c * h30
    have hd : d = 0 := by linear_combination e0 + 3 * hc
    have hj : ∀ i, J p.1 i = 0 := fun i => by
      have := h' (i.natAdd 2)
      rw [glue_colour] at this
      linear_combination this - 2 * hc
    have hp : p = 0 := Subtype.ext (funext fun i => by
      have := J_J (mem_sumZero.1 p.2) i
      simp only [J] at this hj
      rw [hj, hj] at this
      change p.1 i = 0
      linear_combination (10 * inv30) * this - p.1 i * h30)
    rw [hp, hc, hd]; rfl
  have surj : Function.Surjective D₀ := fun w => by
    have hw := mem_sumZero.1 w.2
    rw [Fin.sum_univ_five] at hw
    let q : Fin 3 → R := fun i => w.1 (i.natAdd 2)
    refine ⟨(⟨fun i => -(10 * inv30) * J q i, mem_sumZero.2 ?_⟩, 5 * inv30 * (w.1 2 + w.1 3 + w.1 4),
      15 * inv30 * (w.1 0 - w.1 1)), Subtype.ext (funext fun i => ?_)⟩
    · rw [← Finset.mul_sum, sum_J, mul_zero]
    · fin_cases i
      · change -3 * (5 * inv30 * (w.1 2 + w.1 3 + w.1 4)) + 15 * inv30 * (w.1 0 - w.1 1) = w.1 0
        linear_combination (-15 * inv30) * hw + w.1 0 * h30
      · change -3 * (5 * inv30 * (w.1 2 + w.1 3 + w.1 4)) - 15 * inv30 * (w.1 0 - w.1 1) = w.1 1
        linear_combination (-15 * inv30) * hw + w.1 1 * h30
      · change 2 * (5 * inv30 * (w.1 2 + w.1 3 + w.1 4)) +
          (-(10 * inv30) * (w.1 4 - w.1 2) - -(10 * inv30) * (w.1 2 - w.1 3)) = w.1 2
        linear_combination w.1 2 * h30
      · change 2 * (5 * inv30 * (w.1 2 + w.1 3 + w.1 4)) +
          (-(10 * inv30) * (w.1 2 - w.1 3) - -(10 * inv30) * (w.1 3 - w.1 4)) = w.1 3
        linear_combination w.1 3 * h30
      · change 2 * (5 * inv30 * (w.1 2 + w.1 3 + w.1 4)) +
          (-(10 * inv30) * (w.1 3 - w.1 4) - -(10 * inv30) * (w.1 4 - w.1 2)) = w.1 4
        linear_combination w.1 4 * h30
  refine ⟨LinearEquiv.ofBijective D₀ ⟨inj, surj⟩, fun _ _ _ => rfl, fun b a p c d => Subtype.ext (funext fun i => ?_)⟩
  exact glue_move b a p.1 c d i

/-! ## Invariants -/

theorem swaps : emb 1 (swap 0 1) = swap 2 3 ∧ emb 1 (swap 1 2) = swap 3 4 := by
  constructor <;> refine Equiv.ext fun i => ?_ <;> fin_cases i <;> rfl

/-- A class fixed by the permutations of three coordinates is zero. -/
theorem fixed_zero {inv30 : R} (h30 : (30 : R) * inv30 = 1) (g : Dart) (x : H1 R)
    (h : ∀ a : Perm (Fin 3), h1Rep (R := R) (g * emb 1 a * g⁻¹) x = x) : x = 0 :=
  fixed_conj_zero h30 g x (by rw [← swaps.1]; exact h _) (by rw [← swaps.2]; exact h _)

/-- A functional on classes that is fixed by the permutations of three coordinates is zero. -/
theorem functional_zero {inv30 : R} (h30 : (30 : R) * inv30 = 1) (g : Dart) (c : H1 R →ₗ[R] R)
    (h : ∀ (a : Perm (Fin 3)) (x : H1 R), c (h1Rep (R := R) (g * emb 1 a * g⁻¹) x) = c x) : c = 0 := by
  refine LinearMap.ext fun x => ?_
  have hy : ∑ a : Perm (Fin 3), h1Rep (R := R) (g * emb 1 a * g⁻¹) x = 0 := by
    refine fixed_zero h30 g _ fun a' => ?_
    rw [map_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft a') _ _ fun a => ?_
    rw [← Module.End.mul_apply, ← map_mul, Equiv.coe_mulLeft, emb_mul]
    congr 2; group
  have h1 := congrArg c hy
  rw [map_sum, map_zero, Finset.sum_congr rfl fun a _ => h a x, Finset.sum_const, Finset.card_univ, Fintype.card_perm,
    Fintype.card_fin, nsmul_eq_mul] at h1
  norm_num [Nat.factorial] at h1
  change c x = 0
  linear_combination (5 * inv30) * h1 - c x * h30

/-- **Every statement of the remark on colour-invariant classes.** Let `30` be a unit of `R`, and let `W`
be the module of sum-zero vectors in `R⁵`.

1. `H¹(Bring; R)` is two copies of `W ⊗ sgn` as a representation of `S₅`.
2. On `S₂ × S₃`, with `b` in the first and `a` in the second factor, `W ⊗ sgn` is the direct sum of
   `sgn(b)` times the sum-zero vectors in `R³`, the character `sgn(b) sgn(a)` and the character `sgn(a)`.
3. A class that is fixed by the permutations of any three coordinates is zero.
4. A linear functional on classes, such as the period over a cycle, that is fixed by them is zero. -/
theorem colour_invariant_every_item {R : Type*} [CommRing R] {inv30 : R} (h30 : (30 : R) * inv30 = 1) :
    (∃ Φ : H1 R ≃ₗ[R] (Fin 2 → SumZero R 5), ∀ (σ : Dart) (x : H1 R) (c : Fin 2),
      Φ (h1Rep (R := R) σ x) c = (sg σ : R) • move σ (Φ x c)) ∧
    (∃ D : (SumZero R 3 × R × R) ≃ₗ[R] SumZero R 5,
      ∀ (b : Perm (Fin 2)) (a : Perm (Fin 3)) p c d, (sg (emb b a) : R) • move (emb b a) (D (p, c, d)) =
        D ((sg b : R) • move a p, sg b * sg a * c, sg a * d)) ∧
    (∀ (g : Dart) (x : H1 R),
      (∀ a : Perm (Fin 3), h1Rep (R := R) (g * emb 1 a * g⁻¹) x = x) → x = 0) ∧
    ∀ (g : Dart) (c : H1 R →ₗ[R] R),
      (∀ (a : Perm (Fin 3)) (x : H1 R), c (h1Rep (R := R) (g * emb 1 a * g⁻¹) x) = c x) → c = 0 :=
  ⟨exists_model h30, let ⟨D, _, h⟩ := pieces h30; ⟨D, h⟩, fixed_zero h30, functional_zero h30⟩

end QOU.BringsSurface.ColourInvariantPieces
