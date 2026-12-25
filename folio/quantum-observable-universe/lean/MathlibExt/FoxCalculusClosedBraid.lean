/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.Alternating.Curry
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination

/-!
# The Alexander polynomial of a closed coloured braid, by Fox calculus

A braid word on `n + 1` strands acts on tuples of `n + 1` elements of a group (`act`, Artin's action), and preserves
their product. The closure of the braid has the group `⟨x₀, …, xₙ | xᵢ = Tᵢ⟩`, where `T = artin w` is the image of
the tuple of generators (Artin). If the strands are coloured by units `cᵢ` of a commutative ring `R` and the colouring
closes up, `xᵢ ↦ cᵢ` is a character of that group. The matrix `alex w c = (δᵢⱼ − ∂Tᵢ/∂xⱼ)`, with Fox derivatives
evaluated at the colours, is the Alexander matrix of the presentation; the ideal `E₁` of its minors of size `n` is the
first elementary ideal, and the Alexander polynomial is its greatest common divisor.

* `minor_mul`: `(cₖ − 1) mⱼ = (cⱼ − 1) mₖ` for the minors `mⱼ` with row `0` and column `j` deleted.
* `exists_alexander`: over a commutative ring in which two of the `cⱼ − 1` have no common factor (in the sense that is
  needed), there is exactly one `Δ` with `mⱼ = (cⱼ − 1) Δ` for all `j`, and `E₁ = Δ · (c₀ − 1, …, cₙ − 1)`.
* `morton`: **Morton's formula.** The principal minor `M₀₀` of `1 − B(w)`, `B(w)` the coloured Burau matrix, is
  `−(c₀ − 1) Δ`.

## References
- H. R. Morton, *The multivariable Alexander polynomial for a closed braid* (1999)
-/

set_option autoImplicit false

namespace ClosedBraid

open Finset

/-- A braid word on `n + 1` strands: a letter `(i, true)` is `σᵢ` and `(i, false)` its inverse. -/
abbrev Word (n : ℕ) := List (Fin n × Bool)

variable {n : ℕ}

/-- Replace the entries at the positions `i`, `i + 1`. -/
def put {X : Type*} (i : Fin n) (a b : X) (Y : Fin (n + 1) → X) : Fin (n + 1) → X :=
  Function.update (Function.update Y i.castSucc a) i.succ b

theorem put_castSucc {X : Type*} (i : Fin n) (a b : X) (Y : Fin (n + 1) → X) : put i a b Y i.castSucc = a := by
  rw [put, Function.update_of_ne (Fin.castSucc_lt_succ (i := _)).ne, Function.update_self]

theorem put_succ {X : Type*} (i : Fin n) (a b : X) (Y : Fin (n + 1) → X) : put i a b Y i.succ = b :=
  Function.update_self _ _ _

theorem put_of_ne {X : Type*} {i : Fin n} {k : Fin (n + 1)} (h1 : k ≠ i.castSucc) (h2 : k ≠ i.succ) (a b : X)
    (Y : Fin (n + 1) → X) : put i a b Y k = Y k := by
  rw [put, Function.update_of_ne h2, Function.update_of_ne h1]

/-- The colours after a letter. -/
def step {X : Type*} (g : Fin n × Bool) (c : Fin (n + 1) → X) : Fin (n + 1) → X :=
  put g.1 (c g.1.succ) (c g.1.castSucc) c

/-- The colours after a word. -/
def final {X : Type*} : Word n → (Fin (n + 1) → X) → Fin (n + 1) → X
  | [], c => c
  | g :: w, c => final w (step g c)

section Group

variable {G : Type*} [Group G]

/-- Artin's action of a letter on tuples: `σᵢ` sends `(Yᵢ, Yᵢ₊₁)` to `(Yᵢ Yᵢ₊₁ Yᵢ⁻¹, Yᵢ)`. -/
def act : Fin n × Bool → (Fin (n + 1) → G) → Fin (n + 1) → G
  | (i, true), Y => put i (Y i.castSucc * Y i.succ * (Y i.castSucc)⁻¹) (Y i.castSucc) Y
  | (i, false), Y => put i (Y i.succ) ((Y i.succ)⁻¹ * Y i.castSucc * Y i.succ) Y

/-- The image of the tuple `Y` under a word. -/
def acts : Word n → (Fin (n + 1) → G) → Fin (n + 1) → G
  | [], Y => Y
  | g :: w, Y => act g (acts w Y)

/-- The two actions of `σᵢ` and `σᵢ⁻¹` are inverse. -/
theorem act_act (i : Fin n) (Y : Fin (n + 1) → G) : act (i, true) (act (i, false) Y) = Y ∧
    act (i, false) (act (i, true) Y) = Y := by
  constructor <;> refine funext fun k => ?_ <;> by_cases h2 : k = i.succ <;> by_cases h1 : k = i.castSucc
  all_goals first
    | (subst h1; simp only [act, put_castSucc, put_succ] <;> group)
    | (subst h2; simp only [act, put_castSucc, put_succ] <;> group)
    | simp only [act, put_of_ne h1 h2]

/-- The product `Y₀ Y₁ ⋯`. -/
def total {m : ℕ} (Y : Fin m → G) : G := (List.ofFn Y).prod

theorem total_succ {m : ℕ} (Y : Fin (m + 1) → G) : total Y = Y 0 * total fun k => Y k.succ := by
  rw [total, List.ofFn_succ, List.prod_cons]; rfl

theorem total_put {n : ℕ} (i : Fin n) (Y : Fin (n + 1) → G) {a b : G} (h : a * b = Y i.castSucc * Y i.succ) :
    total (put i a b Y) = total Y := by
  induction n with
  | zero => exact i.elim0
  | succ n ih =>
    rw [total_succ, total_succ Y]
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨j, rfl⟩
    · have h0 : put 0 a b Y 0 = a := put_castSucc 0 a b Y
      have h1 : put 0 a b Y (Fin.succ 0) = b := put_succ 0 a b Y
      rw [h0, total_succ, h1, total_succ (fun k => Y k.succ), ← mul_assoc, h, ← mul_assoc]
      have h2 : (fun k : Fin n => put 0 a b Y k.succ.succ) = fun k => Y k.succ.succ := funext fun k =>
        put_of_ne (Fin.succ_ne_zero _) (fun h2 => Fin.succ_ne_zero k (Fin.succ_injective _ h2)) _ _ _
      rw [h2]; rfl
    · have h0 : put j.succ a b Y 0 = Y 0 := put_of_ne
        (by rw [← Fin.succ_castSucc]; exact (Fin.succ_ne_zero _).symm) (Fin.succ_ne_zero _).symm _ _ _
      have h1 : (fun k => put j.succ a b Y k.succ) = put j a b fun k => Y k.succ := by
        refine funext fun k => ?_
        by_cases h2 : k = j.succ
        · subst h2; rw [put_succ, put_succ]
        · by_cases h3 : k = j.castSucc
          · subst h3; rw [put_castSucc, Fin.succ_castSucc, put_castSucc]
          · rw [put_of_ne h3 h2, put_of_ne (by rw [← Fin.succ_castSucc]; exact fun h => h3 (Fin.succ_injective _ h))
              fun h => h2 (Fin.succ_injective _ h)]
      rw [h0, h1, ih]
      rw [Fin.succ_castSucc]; exact h

/-- **The braid action preserves the product.** -/
theorem total_act (g : Fin n × Bool) (Y : Fin (n + 1) → G) : total (act g Y) = total Y := by
  obtain ⟨i, _ | _⟩ := g <;> exact total_put i Y (by group)

theorem total_acts (w : Word n) (Y : Fin (n + 1) → G) : total (acts w Y) = total Y := by
  induction w with
  | nil => rfl
  | cons g w ih => rw [acts, total_act, ih]

/-- If the tuple `Y` has the colours at the end of a word, its image has the colours at the start. -/
theorem colour_acts {A : Type*} [CommGroup A] (χ : G →* A) (w : Word n) (c : Fin (n + 1) → A) (Y : Fin (n + 1) → G)
    (h : ∀ k, χ (Y k) = final w c k) : ∀ k, χ (acts w Y k) = c k := by
  induction w generalizing c with
  | nil => exact h
  | cons g w ih =>
    have h1 := ih (step g c) h
    intro k
    have hc := h1 g.1.castSucc
    have hs := h1 g.1.succ
    rw [step, put_castSucc] at hc
    rw [step, put_succ] at hs
    rw [acts]
    by_cases h2 : k = g.1.succ
    · subst h2
      obtain ⟨i, _ | _⟩ := g
      · simp only [act, put_succ, map_mul, map_inv]; rw [hc, hs]; exact inv_mul_cancel_comm _ _
      · simp only [act, put_succ]; exact hc
    · by_cases h3 : k = g.1.castSucc
      · subst h3
        obtain ⟨i, _ | _⟩ := g
        · simp only [act, put_castSucc]; exact hs
        · simp only [act, put_castSucc, map_mul, map_inv]; rw [hc, hs]; exact mul_inv_cancel_comm _ _
      · have h4 := h1 k
        have h5 : step g c k = c k := by obtain ⟨i, _ | _⟩ := g <;> exact put_of_ne h3 h2 _ _ _
        rw [h5] at h4
        obtain ⟨i, _ | _⟩ := g <;> · simp only [act]; rw [put_of_ne h3 h2]; exact h4

end Group

section Fox

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι]

/-- Units act on a module, written multiplicatively. -/
def scal (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] : Rˣ →* MulAut (Multiplicative M) :=
  (MulAutMultiplicative M).symm.toMonoidHom.comp (DistribMulAction.toAddAut Rˣ M)

/-- The Fox derivatives and the character together, as a homomorphism to `(ι → R) ⋊ Rˣ`. -/
def foxHom (c : ι → Rˣ) : FreeGroup ι →* Multiplicative (ι → R) ⋊[scal R (ι → R)] Rˣ :=
  FreeGroup.lift fun i => ⟨Multiplicative.ofAdd (Pi.single i 1), c i⟩

/-- `(∂g/∂xⱼ)ⱼ`, evaluated at the colours. -/
def fox (c : ι → Rˣ) (g : FreeGroup ι) : ι → R := Multiplicative.toAdd (foxHom c g).left

/-- The character `xᵢ ↦ cᵢ`. -/
def char (c : ι → Rˣ) : FreeGroup ι →* Rˣ := FreeGroup.lift c

theorem foxHom_right (c : ι → Rˣ) (g : FreeGroup ι) : (foxHom c g).right = char c g := by
  have : SemidirectProduct.rightHom.comp (foxHom c) = char c := by
    ext i; simp [foxHom, char]
  exact DFunLike.congr_fun this g

theorem fox_of (c : ι → Rˣ) (i : ι) : fox c (.of i) = Pi.single i 1 := by simp [fox, foxHom]

theorem fox_mul (c : ι → Rˣ) (g h : FreeGroup ι) : fox c (g * h) = fox c g + char c g • fox c h := by
  rw [fox, map_mul, SemidirectProduct.mul_left, foxHom_right]; rfl

theorem fox_one (c : ι → Rˣ) : fox c 1 = 0 := by rw [fox, map_one]; rfl

theorem fox_inv (c : ι → Rˣ) (g : FreeGroup ι) : fox c g⁻¹ = -((char c g)⁻¹ • fox c g) := by
  have h := fox_mul c g⁻¹ g
  rw [inv_mul_cancel, fox_one, map_inv] at h
  exact eq_neg_of_add_eq_zero_left h.symm

/-- **The fundamental formula** `Σⱼ ∂g/∂xⱼ (cⱼ − 1) = χ(g) − 1`. -/
theorem fox_sum [Fintype ι] (c : ι → Rˣ) (g : FreeGroup ι) :
    ∑ j, fox c g j * ((c j : R) - 1) = (char c g : R) - 1 := by
  induction g using FreeGroup.induction_on with
  | one => simp [fox_one]
  | of i => simp [fox_of, char, Pi.single_apply]
  | inv_of i h =>
    rw [fox_inv, map_inv]
    simp only [Pi.neg_apply, Pi.smul_apply, Units.smul_def, smul_eq_mul, neg_mul, mul_assoc, sum_neg_distrib, ← mul_sum]
    rw [h, mul_sub, Units.inv_mul, mul_one, neg_sub]
  | mul g h hg hh =>
    rw [fox_mul, map_mul]
    simp only [Pi.add_apply, Pi.smul_apply, Units.smul_def, smul_eq_mul, add_mul, mul_assoc, sum_add_distrib, ← mul_sum]
    rw [hg, hh, Units.val_mul]; ring

/-- The partial products `1, c₀, c₀ c₁, …`. -/
def pre : {m : ℕ} → (Fin m → Rˣ) → Fin m → Rˣ
  | 0, _ => fun k => k.elim0
  | _ + 1, c => Fin.cons 1 fun k => c 0 * pre (fun l => c l.succ) k

theorem fox_total (c : ι → Rˣ) {m : ℕ} (Y : Fin m → FreeGroup ι) :
    fox c (total Y) = ∑ k, pre (fun k => char c (Y k)) k • fox c (Y k) := by
  induction m with
  | zero => rw [Fin.sum_univ_zero]; exact fox_one c
  | succ m ih =>
    rw [total_succ, fox_mul, ih, Fin.sum_univ_succ, smul_sum]
    congr 1
    · exact (one_smul _ _).symm
    · exact sum_congr rfl fun k _ => smul_smul _ _ _

end Fox

/-! ### Minors of a square array with a relation between rows and one between columns -/

section Minors

variable {R : Type*} [CommRing R]

/-- The coordinate vector `eⱼ`. -/
def coord (R : Type*) [CommRing R] {m : ℕ} (j : Fin m) : Fin m → R := Pi.single j 1

theorem coord_sum {m : ℕ} (j : Fin m) (a : Fin m → R) : ∑ i, coord R j i * a i = a j := by
  simp [coord, Pi.single_apply]

/-- The minor of the rows `v₁, …, vₙ ∈ R^{n+1}` with column `j` deleted, up to the sign `(−1)ʲ`: the determinant of
`eⱼ, v₁, …, vₙ`. -/
noncomputable def minor (j : Fin (n + 1)) (v : Fin n → Fin (n + 1) → R) : R :=
  (Pi.basisFun R (Fin (n + 1))).det (Fin.cons (coord R j) v)

/-- The ideal of the minors of size `n` of the rows `V`. -/
noncomputable def minorIdeal (V : Fin (n + 1) → Fin (n + 1) → R) : Ideal R :=
  Ideal.span (Set.range fun x : (Fin n → Fin (n + 1)) × Fin (n + 1) => minor x.2 (V ∘ x.1))

/-- The rows of an array that satisfy a linear relation with a regular coefficient have determinant zero. -/
theorem det_eq_zero_of_relation {a : Fin (n + 1) → R} {k : Fin (n + 1)} (ha : IsLeftRegular (a k))
    (u : Fin (n + 1) → Fin (n + 1) → R) (hu : ∀ i, ∑ j, u i j * a j = 0) :
    (Pi.basisFun R (Fin (n + 1))).det u = 0 := by
  set e := Pi.basisFun R (Fin (n + 1)) with he
  -- `L x = aₖ x − f(x) eₖ`, with `f x = Σ xⱼ aⱼ`; it kills `eₖ` and is `aₖ` on the kernel of `f`
  let f : (Fin (n + 1) → R) →ₗ[R] R := ∑ j, a j • LinearMap.proj j
  have hf : ∀ x, f x = ∑ j, x j * a j := fun x => by
    simp only [f, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul, mul_comm]
  let L : (Fin (n + 1) → R) →ₗ[R] (Fin (n + 1) → R) := a k • LinearMap.id - f.smulRight (coord R k)
  have hL : ∀ x, L x = a k • x - f x • coord R k := fun x => rfl
  have h1 : LinearMap.det L = 0 := by
    have h2 := e.det_comp L e
    rw [e.det_self, mul_one] at h2
    rw [← h2]
    refine e.det.map_coord_zero k ?_
    change L (e k) = 0
    rw [he, Pi.basisFun_apply]
    change L (coord R k) = 0
    rw [hL, hf, coord_sum, sub_self]
  have h4 : L ∘ u = fun i => a k • u i := funext fun i => by
    change L (u i) = _
    rw [hL, hf, hu, zero_smul, sub_zero]
  have h5 := e.det_comp L u
  rw [h4, h1, zero_mul] at h5
  have h6 := e.det.toMultilinearMap.map_smul_univ (fun _ => a k) u
  change e.det (fun i => a k • u i) = _ • e.det u at h6
  rw [h5, prod_const, smul_eq_mul] at h6
  exact (ha.pow _) (by change _ * _ = _ * _; rw [← h6, mul_zero])

/-- The relation between the columns: `aₖ mⱼ = aⱼ mₖ`. -/
theorem minor_mul {a : Fin (n + 1) → R} {l : Fin (n + 1)} (ha : IsLeftRegular (a l))
    {v : Fin n → Fin (n + 1) → R} (hv : ∀ i, ∑ j, v i j * a j = 0) (j k : Fin (n + 1)) :
    a k * minor j v = a j * minor k v := by
  set ω := (Pi.basisFun R (Fin (n + 1))).det.toMultilinearMap with hω
  have h : ω (Fin.cons (a k • coord R j + (-a j) • coord R k) v) = 0 := by
    refine det_eq_zero_of_relation ha _ (Fin.cases ?_ hv)
    have h1 : ∀ i, (a k • coord R j + (-a j) • coord R k) i * a i =
        a k * (coord R j i * a i) + (-a j) * (coord R k i * a i) := fun i => by
      rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]; ring
    rw [Fin.cons_zero, sum_congr rfl fun i _ => h1 i, sum_add_distrib, ← mul_sum, ← mul_sum, coord_sum, coord_sum]
    ring
  rw [MultilinearMap.cons_add, MultilinearMap.cons_smul, MultilinearMap.cons_smul] at h
  have h4 : a k * minor j v + (-a j) * minor k v = 0 := h
  linear_combination h4

/-- The relation between the rows: every minor is a multiple of the minor with row `0` deleted, by a factor that does
not depend on the deleted column. -/
theorem minor_rows {V : Fin (n + 1) → Fin (n + 1) → R} {p : Fin (n + 1) → Rˣ} (hp : ∑ k, p k • V k = 0)
    (s : Fin n → Fin (n + 1)) : ∃ r : R, ∀ j, minor j (V ∘ s) = r * minor j fun l => V l.succ := by
  set e := Pi.basisFun R (Fin n) with he
  let L : (Fin n → R) →ₗ[R] (Fin (n + 1) → R) := Fintype.linearCombination R fun l => V l.succ
  have hL : ∀ x, L x = ∑ l, x l • V l.succ := fun x => rfl
  let m : Fin (n + 1) → Fin n → R := Fin.cons (fun l => -((p 0)⁻¹ * p l.succ : Rˣ)) fun l => coord R l
  have hm : ∀ k, L (m k) = V k := by
    refine Fin.cases ?_ fun l => ?_
    · refine funext fun j => ?_
      have h1 := congrFun hp j
      rw [Fin.sum_univ_succ, Pi.add_apply, Finset.sum_apply, Pi.zero_apply] at h1
      rw [hL, Finset.sum_apply]
      have h2 : ∀ l : Fin n, (m 0 l • V l.succ) j = -((p 0)⁻¹ : Rˣ) * (p l.succ • V l.succ) j := fun l => by
        change -(((p 0)⁻¹ * p l.succ : Rˣ) : R) * V l.succ j = -((p 0)⁻¹ : Rˣ) * ((p l.succ : R) * V l.succ j)
        rw [Units.val_mul]; ring
      rw [sum_congr rfl fun l _ => h2 l, ← mul_sum]
      have h3 : ((p 0 : Rˣ) : R) * V 0 j + ∑ l : Fin n, (p l.succ • V l.succ) j = 0 := h1
      linear_combination -(((p 0)⁻¹ : Rˣ) : R) * h3 + V 0 j * (p 0).inv_mul
    · refine funext fun j => ?_
      rw [hL, Finset.sum_apply]
      exact coord_sum l fun l => V l.succ j
  refine ⟨e.det (m ∘ s), fun j => ?_⟩
  let g : (Fin n → R) [⋀^Fin n]→ₗ[R] R :=
    ((Pi.basisFun R (Fin (n + 1))).det.curryLeft (coord R j)).compLinearMap L
  have hg := congrArg (fun g : (Fin n → R) [⋀^Fin n]→ₗ[R] R => g (m ∘ s)) (g.eq_smul_basis_det e)
  have h1 : g (m ∘ s) = minor j (V ∘ s) := by
    change (Pi.basisFun R (Fin (n + 1))).det (Fin.cons _ (L ∘ m ∘ s)) = _
    have : L ∘ m ∘ s = V ∘ s := funext fun i => hm (s i)
    rw [this]; rfl
  have h2 : g e = minor j fun l => V l.succ := by
    change (Pi.basisFun R (Fin (n + 1))).det (Fin.cons _ (L ∘ e)) = _
    have : L ∘ e = fun l => V l.succ := funext fun l => by
      have := hm l.succ
      rwa [show m l.succ = e l from (Pi.basisFun_apply R (Fin n) l).symm] at this
    rw [this]; rfl
  rw [← h1, ← h2, mul_comm]
  exact hg

/-- The minor of two rows of length three. -/
theorem minor_two (v : Fin 2 → Fin 3 → R) : minor 0 v = v 0 1 * v 1 2 - v 0 2 * v 1 1 := by
  set ω := (Pi.basisFun R (Fin 3)).det with hω
  let B : (Fin 3 → R) → (Fin 3 → R) → R := fun x y =>
    (((ω.curryLeft (coord R 0)).curryLeft x).curryLeft y) ![]
  have hB : ∀ x y, B x y = ω ![coord R 0, x, y] := fun _ _ => rfl
  have add₁ : ∀ x x' y, B (x + x') y = B x y + B x' y := fun x x' y => by
    simp only [B, map_add, AlternatingMap.curryLeft_add]; rfl
  have add₂ : ∀ x y y', B x (y + y') = B x y + B x y' := fun x y y' => by
    simp only [B, map_add, AlternatingMap.add_apply]
  have smul₁ : ∀ (r : R) x y, B (r • x) y = r * B x y := fun r x y => by
    simp only [B, map_smul, AlternatingMap.curryLeft_smul]; rfl
  have smul₂ : ∀ (r : R) x y, B x (r • y) = r * B x y := fun r x y => by
    simp only [B, map_smul, AlternatingMap.smul_apply, smul_eq_mul]
  have z₁ : ∀ y, B (coord R 0) y = 0 := fun y =>
    ω.map_eq_zero_of_eq ![coord R 0, coord R 0, y] (i := 0) (j := 1) rfl (by decide)
  have z₂ : ∀ x, B x (coord R 0) = 0 := fun x =>
    ω.map_eq_zero_of_eq ![coord R 0, x, coord R 0] (i := 0) (j := 2) rfl (by decide)
  have z₃ : ∀ x, B x x = 0 := fun x =>
    ω.map_eq_zero_of_eq ![coord R 0, x, x] (i := 1) (j := 2) rfl (by decide)
  have one : B (coord R 1) (coord R 2) = 1 := by
    rw [hB, show (![coord R 0, coord R 1, coord R 2] : Fin 3 → Fin 3 → R) = Pi.basisFun R (Fin 3) from
      funext fun i => by fin_cases i <;> simp [coord]]
    exact (Pi.basisFun R (Fin 3)).det_self
  have neg : B (coord R 2) (coord R 1) = -1 := by
    have h := z₃ (coord R 1 + coord R 2)
    rw [add₁, add₂, add₂, z₃, z₃, one] at h
    linear_combination h
  have split : ∀ x : Fin 3 → R, x = x 0 • coord R 0 + x 1 • coord R 1 + x 2 • coord R 2 :=
    fun x => funext fun i => by fin_cases i <;> simp [coord]
  rw [minor, show (Fin.cons (coord R 0) v : Fin 3 → Fin 3 → R) = ![coord R 0, v 0, v 1] from
    funext fun i => by fin_cases i <;> rfl, ← hω, ← hB, split (v 0), split (v 1)]
  simp only [add₁, add₂, smul₁, smul₂, z₁, z₂, z₃, one, neg]
  simp [coord]
  ring

end Minors

/-! ### The Alexander array of a closed braid -/

section Closure

variable {R : Type*} [CommRing R]

/-- Artin's images of the generators: the closure of `w` has the group `⟨x₀, …, xₙ | xᵢ = artin w i⟩`. -/
def artin (w : Word n) : Fin (n + 1) → FreeGroup (Fin (n + 1)) := acts w .of

/-- The Alexander array `δᵢⱼ − ∂Tᵢ/∂xⱼ` of the presentation `⟨xᵢ | xᵢ = Tᵢ⟩`, at the colours `c`. -/
def alex (w : Word n) (c : Fin (n + 1) → Rˣ) (i : Fin (n + 1)) : Fin (n + 1) → R := coord R i - fox c (artin w i)

variable {w : Word n} {c : Fin (n + 1) → Rˣ}

theorem char_artin (hc : final w c = c) (k : Fin (n + 1)) : char c (artin w k) = c k :=
  colour_acts (char c) w c _ (fun k => by rw [hc]; exact FreeGroup.lift_apply_of) k

theorem alex_col (hc : final w c = c) (i : Fin (n + 1)) : ∑ j, alex w c i j * ((c j : R) - 1) = 0 := by
  have h1 : ∀ j, alex w c i j * ((c j : R) - 1) =
      coord R i j * ((c j : R) - 1) - fox c (artin w i) j * ((c j : R) - 1) := fun j => sub_mul _ _ _
  rw [sum_congr rfl fun j _ => h1 j, sum_sub_distrib, coord_sum i fun j => (c j : R) - 1, fox_sum, char_artin hc,
    sub_self]

theorem alex_row (hc : final w c = c) : ∑ k, pre c k • alex w c k = 0 := by
  have h1 := fox_total c (artin w)
  have h2 := fox_total c (FreeGroup.of : Fin (n + 1) → FreeGroup (Fin (n + 1)))
  rw [artin, total_acts, ← artin, h2] at h1
  rw [funext (char_artin hc), show (fun k => char c (.of k)) = c from funext fun k => FreeGroup.lift_apply_of] at h1
  have h3 : ∀ k, pre c k • alex w c k = pre c k • fox c (.of k) - pre c k • fox c (artin w k) := fun k => by
    rw [alex, smul_sub, fox_of]; rfl
  rw [sum_congr rfl fun k _ => h3 k, sum_sub_distrib, h1, sub_self]

/-- The minor with row `0` and column `j` deleted. -/
noncomputable def mainMinor (w : Word n) (c : Fin (n + 1) → Rˣ) (j : Fin (n + 1)) : R :=
  minor j fun l => alex w c l.succ

/-- **The Alexander polynomial over a commutative ring.** If `cₐ − 1` is regular and has no common factor with
`c_b − 1`, there is exactly one `Δ` with `mⱼ = (cⱼ − 1) Δ` for every `j`. -/
theorem exists_alexander (hc : final w c = c) {a b : Fin (n + 1)} (ha : IsLeftRegular ((c a : R) - 1))
    (hab : ∀ x, (c a : R) - 1 ∣ ((c b : R) - 1) * x → (c a : R) - 1 ∣ x) :
    ∃! Δ : R, ∀ j, mainMinor w c j = ((c j : R) - 1) * Δ := by
  have hm := fun j k => minor_mul (a := fun j => (c j : R) - 1) (l := a) ha
    (v := fun l => alex w c l.succ) (fun i => alex_col hc i.succ) j k
  obtain ⟨Δ, hΔ⟩ := hab (mainMinor w c a) ⟨mainMinor w c b, hm a b⟩
  refine ⟨Δ, fun j => ha ?_, fun Δ' h => ha ?_⟩
  · change ((c a : R) - 1) * mainMinor w c j = ((c a : R) - 1) * (((c j : R) - 1) * Δ)
    rw [mul_left_comm, ← hΔ]; exact hm j a
  · change ((c a : R) - 1) * Δ' = ((c a : R) - 1) * Δ
    rw [← hΔ, h a]

/-- The first elementary ideal is `Δ · (c₀ − 1, …, cₙ − 1)`. -/
theorem minorIdeal_alex (hc : final w c = c) {Δ : R} (h : ∀ j, mainMinor w c j = ((c j : R) - 1) * Δ) :
    minorIdeal (alex w c) = Ideal.span {Δ} * Ideal.span (Set.range fun j => (c j : R) - 1) := by
  refine le_antisymm (Ideal.span_le.2 ?_) ?_
  · rintro _ ⟨⟨s, j⟩, rfl⟩
    obtain ⟨r, hr⟩ := minor_rows (alex_row hc) s
    change minor j (alex w c ∘ s) ∈ _
    rw [hr j, show minor j (fun l => alex w c l.succ) = _ from h j, mul_comm ((c j : R) - 1)]
    exact Ideal.mul_mem_left _ r (Ideal.mul_mem_mul (Ideal.mem_span_singleton_self _) (Ideal.subset_span ⟨j, rfl⟩))
  · rw [Ideal.span_mul_span', Ideal.span_le]
    rintro _ ⟨_, h0, _, ⟨j, rfl⟩, rfl⟩
    rw [Set.mem_singleton_iff.1 h0]
    change Δ * ((c j : R) - 1) ∈ _
    rw [mul_comm, ← h j]
    exact Ideal.subset_span ⟨(Fin.succ, j), rfl⟩

/-- `Δ` is an Alexander polynomial of the closure: a greatest common divisor of the minors of size `n`. -/
def IsAlexander (w : Word n) (c : Fin (n + 1) → Rˣ) (Δ : R) : Prop :=
  (∀ x ∈ minorIdeal (alex w c), Δ ∣ x) ∧ ∀ d, (∀ x ∈ minorIdeal (alex w c), d ∣ x) → d ∣ Δ

/-- **The Alexander polynomial is `Δ`**: over a domain, if `cₐ − 1` is a prime that does not divide `c_b − 1`. -/
theorem isAlexander_iff [IsDomain R] (hc : final w c = c) {a b : Fin (n + 1)} (ha : Prime ((c a : R) - 1))
    (hab : ¬ (c a : R) - 1 ∣ (c b : R) - 1) {Δ : R} (h : ∀ j, mainMinor w c j = ((c j : R) - 1) * Δ) (Δ' : R) :
    IsAlexander w c Δ' ↔ Associated Δ' Δ := by
  have hI := minorIdeal_alex hc h
  have hmem : ∀ j, ((c j : R) - 1) * Δ ∈ minorIdeal (alex w c) := fun j => by
    rw [← h]; exact Ideal.subset_span ⟨(Fin.succ, j), rfl⟩
  have h1 : IsAlexander w c Δ := by
    refine ⟨fun x hx => ?_, fun d hd => ?_⟩
    · rw [hI] at hx
      exact Ideal.mem_span_singleton.1 (Ideal.mul_le_left hx)
    · obtain ⟨e, he⟩ := hd _ (hmem a)
      rcases ha.dvd_or_dvd (Dvd.intro _ he) with ⟨d', hd'⟩ | ⟨e', he'⟩
      · have h2 : Δ = d' * e := mul_left_cancel₀ ha.ne_zero (by rw [he, hd', mul_assoc])
        rcases eq_or_ne d' 0 with h0 | h0
        · rw [h2, h0, zero_mul]; exact dvd_zero _
        obtain ⟨f, hf⟩ := hd _ (hmem b)
        have h3 : ((c b : R) - 1) * e = ((c a : R) - 1) * f := mul_left_cancel₀ h0 (by
          rw [hd', h2] at hf; linear_combination hf)
        obtain ⟨e', he'⟩ := (ha.dvd_or_dvd (Dvd.intro _ h3.symm)).resolve_left hab
        exact ⟨e', by rw [h2, he', hd']; ring⟩
      · exact ⟨e', mul_left_cancel₀ ha.ne_zero (by rw [he, he']; ring)⟩
  constructor
  · exact fun h2 => associated_of_dvd_dvd (h1.2 _ h2.1) (h2.2 _ h1.1)
  · exact fun h2 => ⟨fun x hx => h2.dvd.trans (h1.1 x hx), fun d hd => (h1.2 d hd).trans h2.symm.dvd⟩

/-! ### The coloured Burau matrix -/

/-- The coloured Burau action of a letter on tuples of vectors; `c` are the colours before the letter. -/
def burauAct {M : Type*} [AddCommGroup M] [Module R M] :
    Fin n × Bool → (Fin (n + 1) → Rˣ) → (Fin (n + 1) → M) → Fin (n + 1) → M
  | (i, true), c, V => put i ((1 - (c i.succ : R)) • V i.castSucc + (c i.succ : R) • V i.succ) (V i.castSucc) V
  | (i, false), c, V => put i (V i.succ)
      ((((c i.castSucc)⁻¹ : Rˣ) : R) • V i.castSucc + (1 - (((c i.castSucc)⁻¹ : Rˣ) : R)) • V i.succ) V

/-- The rows of the coloured Burau matrix of a word. -/
def burau : Word n → (Fin (n + 1) → Rˣ) → Fin (n + 1) → Fin (n + 1) → R
  | [], _ => coord R
  | g :: w, c => burauAct g c (burau w (step g c))

/-- The principal minor `M₀₀` of `1 − B(w)`. -/
noncomputable def burauMinor (w : Word n) (c : Fin (n + 1) → Rˣ) : R :=
  minor 0 fun l => coord R l.succ - burau w c l.succ

/-- `xⱼ ↦ (1 − cⱼ) xⱼ`. -/
def dil (c : Fin (n + 1) → Rˣ) : (Fin (n + 1) → R) →ₗ[R] (Fin (n + 1) → R) :=
  LinearMap.pi fun j => (1 - (c j : R)) • LinearMap.proj j

theorem dil_coord (c : Fin (n + 1) → Rˣ) (k : Fin (n + 1)) : dil c (coord R k) = (1 - (c k : R)) • coord R k := by
  refine funext fun j => ?_
  change (1 - (c j : R)) * coord R k j = (1 - (c k : R)) * coord R k j
  by_cases h : j = k
  · rw [h]
  · rw [coord, Pi.single_eq_of_ne h, mul_zero, mul_zero]

/-- The Fox derivatives of Artin's images are the coloured Burau rows, up to the diagonal matrix of the `1 − cⱼ`. -/
theorem dil_fox (w : Word n) (c c₀ : Fin (n + 1) → Rˣ) (h : final w c = c₀) :
    ∀ k, dil c₀ (fox c₀ (artin w k)) = (1 - (c k : R)) • burau w c k := by
  induction w generalizing c with
  | nil => intro k; subst h; change dil _ (fox _ (.of k)) = _; rw [fox_of]; exact dil_coord _ k
  | cons g w ih =>
    have h1 := ih (step g c) h
    have hχ := colour_acts (char c₀) w (step g c) .of (fun k => by
      change _ = final (g :: w) c k; rw [h]; exact FreeGroup.lift_apply_of)
    have e1 := h1 g.1.castSucc
    have e2 := h1 g.1.succ
    have x1 := hχ g.1.castSucc
    have x2 := hχ g.1.succ
    simp only [step, put_castSucc, put_succ] at e1 e2 x1 x2
    intro k
    change dil c₀ (fox c₀ (act g (artin w) k)) = (1 - (c k : R)) • burauAct g c (burau w (step g c)) k
    change char c₀ (artin w _) = _ at x1
    change char c₀ (artin w _) = _ at x2
    generalize artin w = Y at *
    change _ = _ • burau w (step g c) _ at e1
    change _ = _ • burau w (step g c) _ at e2
    generalize burau w (step g c) = V at *
    by_cases h2 : k = g.1.succ
    · subst h2
      obtain ⟨i, _ | _⟩ := g
      · simp only [act, burauAct, put_succ] at *
        rw [fox_mul, fox_mul, fox_inv, map_mul, map_inv, x1, x2]
        simp only [map_add, map_neg, map_smul, Units.smul_def, e1, e2]
        refine funext fun j => ?_
        simp only [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Units.val_mul]
        linear_combination (V i.succ j * (1 - (c i.succ : R))) * (c i.castSucc).mul_inv
      · simp only [act, burauAct, put_succ]; exact e1
    · by_cases h3 : k = g.1.castSucc
      · subst h3
        obtain ⟨i, _ | _⟩ := g
        · simp only [act, burauAct, put_castSucc]; exact e2
        · simp only [act, burauAct, put_castSucc] at *
          rw [fox_mul, fox_mul, fox_inv, map_mul, x1, x2]
          simp only [map_add, map_neg, map_smul, Units.smul_def, e1, e2]
          refine funext fun j => ?_
          simp only [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Units.val_mul]
          linear_combination (-(c i.castSucc : R) * (1 - (c i.succ : R)) * V i.castSucc j) * (c i.succ).mul_inv
      · have h4 := h1 k
        have h5 : step g c k = c k := by obtain ⟨i, _ | _⟩ := g <;> exact put_of_ne h3 h2 _ _ _
        rw [h5] at h4
        obtain ⟨i, _ | _⟩ := g <;> · simp only [act, burauAct]; rw [put_of_ne h3 h2, put_of_ne h3 h2]; exact h4

/-- **Morton's formula**: the principal minor of `1 − B(w)` is the minor of the Alexander array with row and column
`0` deleted, if no `1 − cⱼ` is a zero divisor. -/
theorem burauMinor_eq (hc : final w c = c) (hr : ∀ j, IsLeftRegular (1 - (c j : R))) :
    burauMinor w c = mainMinor w c 0 := by
  set e := Pi.basisFun R (Fin (n + 1)) with he
  have he' : ∀ i, e i = coord R i := fun i => Pi.basisFun_apply R (Fin (n + 1)) i
  have hs : ∀ v : Fin (n + 1) → Fin (n + 1) → R, e.det (fun i => (1 - (c i : R)) • v i) =
      (∏ i, (1 - (c i : R))) * e.det v := fun v => e.det.toMultilinearMap.map_smul_univ _ v
  have h1 : LinearMap.det (dil c) = ∏ i, (1 - (c i : R)) := by
    have h2 := e.det_comp (dil c) e
    rw [e.det_self, mul_one] at h2
    rw [← h2, show dil c ∘ e = fun i => (1 - (c i : R)) • e i from funext fun i => by
      rw [Function.comp_apply, he', dil_coord], hs, e.det_self, mul_one]
  have h3 : dil c ∘ (Fin.cons (coord R 0) fun l : Fin n => alex w c l.succ : Fin (n + 1) → Fin (n + 1) → R) =
      fun i => (1 - (c i : R)) • (Fin.cons (coord R 0) fun l : Fin n => coord R l.succ - burau w c l.succ :
        Fin (n + 1) → Fin (n + 1) → R) i := by
    refine funext (Fin.cases (dil_coord c 0) fun l => ?_)
    change dil c (alex w c l.succ) = (1 - (c l.succ : R)) • (coord R l.succ - burau w c l.succ)
    rw [alex, map_sub, dil_fox w c c hc, dil_coord, smul_sub]
  have h4 := e.det_comp (dil c) (Fin.cons (coord R 0) fun l : Fin n => alex w c l.succ)
  rw [h3, hs, h1] at h4
  have h5 : IsLeftRegular (∏ i, (1 - (c i : R))) :=
    prod_induction _ IsLeftRegular (fun _ _ => IsLeftRegular.mul) isRegular_one.left fun i _ => hr i
  exact h5 h4

/-- `M₀₀ = −(c₀ − 1) Δ`. -/
theorem morton (hc : final w c = c) (hr : ∀ j, IsLeftRegular (1 - (c j : R))) {Δ : R}
    (h : ∀ j, mainMinor w c j = ((c j : R) - 1) * Δ) : burauMinor w c = -((1 - (c 0 : R)) * Δ) := by
  rw [burauMinor_eq hc hr, h]; ring

/-- **The Alexander polynomial of a closed coloured braid.** Existence and uniqueness of `Δ`, the first elementary
ideal, and Morton's formula. -/
theorem alexander (hc : final w c = c) : ((∀ j, IsLeftRegular (1 - (c j : R))) → burauMinor w c = mainMinor w c 0) ∧
    ∀ a b : Fin (n + 1), IsLeftRegular ((c a : R) - 1) →
    (∀ x, (c a : R) - 1 ∣ ((c b : R) - 1) * x → (c a : R) - 1 ∣ x) →
    ∃ Δ : R, (∀ Δ', (∀ j, mainMinor w c j = ((c j : R) - 1) * Δ') ↔ Δ' = Δ) ∧
      minorIdeal (alex w c) = Ideal.span {Δ} * Ideal.span (Set.range fun j => (c j : R) - 1) ∧
      ((∀ j, IsLeftRegular (1 - (c j : R))) → burauMinor w c = ((c 0 : R) - 1) * Δ) ∧
      ((∀ x y : R, x * y = 0 → x = 0 ∨ y = 0) → Prime ((c a : R) - 1) → ¬ (c a : R) - 1 ∣ (c b : R) - 1 →
        ∀ Δ', IsAlexander w c Δ' ↔ Associated Δ' Δ) := by
  refine ⟨burauMinor_eq hc, fun a b ha hab => ?_⟩
  obtain ⟨Δ, h, hu⟩ := exists_alexander hc ha hab
  refine ⟨Δ, fun Δ' => ⟨hu Δ', fun h1 => h1 ▸ h⟩, minorIdeal_alex hc h, fun hr => ?_, fun h0 hp hn Δ' => ?_⟩
  · rw [morton hc hr h]; ring
  · haveI : NoZeroDivisors R := ⟨fun {x y} => h0 x y⟩
    haveI : Nontrivial R := ⟨_, 0, hp.ne_zero⟩
    haveI : IsDomain R := NoZeroDivisors.to_isDomain R
    exact isAlexander_iff hc hp hn h Δ'

end Closure

end ClosedBraid
