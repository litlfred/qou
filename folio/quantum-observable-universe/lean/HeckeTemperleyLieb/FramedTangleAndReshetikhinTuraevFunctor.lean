/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
import MathlibExt.Ribbon
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.CategoryTheory.Quotient
import Mathlib.Data.ZMod.Defs

/-!
# Framed Cup-Cap-Crossing Tangle Category & Spin-`1/2` Reshetikhin–Turaev Kauffman Functor

Resolves beans `rttg`, `rtep`, and the Reshetikhin–Turaev tangle-functor layer of `qou-3exy` over an
arbitrary commutative ring `[CommRing R]` (purely integral/ring-theoretic, zero `ℝ`, division-free) with
an invertible Kauffman parameter `A : Rˣ`.

## Mathematical Architecture

1. **§1. Elementary Framed Tangle Slice Operators on `(R²)^{⊗ m}` (`cupOp`, `capOp`, `crossPosOp`,
   `crossNegOp`, `twistPosOp`, `twistNegOp`):**
   - Realizes boundary object `m : ℕ` as `TensorSpace R 2 m = ((Fin m → Fin 2) → R)` from
     `HeckeTemperleyLieb.HeckeBraidedMonoidalCategory`.
   - Defines index-surgery combinators `deletePair` and `insertPair` at any strand slot
     `i : Fin (m + 1)` across all strand counts `m : ℕ`.
   - Defines adjacent Kauffman cups `cupOp R A m i : (R²)^{⊗ m} →ₗ[R] (R²)^{⊗ (m+2)}` with state
     amplitudes `(0, A, -A⁻¹, 0)` and adjacent caps `capOp R A m i : (R²)^{⊗ (m+2)} →ₗ[R] (R²)^{⊗ m}`
     with contraction weights `(0, -A, A⁻¹, 0)`, together with the Temperley–Lieb operator
     `temperleyLiebOp = cupOp ∘ₗ capOp` and Kauffman skein crossings
     `crossPosOp = A • id + A⁻¹ • temperleyLiebOp` and
     `crossNegOp = A⁻¹ • id + A • temperleyLiebOp`.

2. **§2. Complete Planar Snake, Temperley–Lieb, Reidemeister I/II/III, & Ribbon Balancing Theorems
   (`∀ m : ℕ`, `[CommRing R]`):**
   - **Loop evaluation (`capOp_comp_cupOp`):** `cap_i ∘ cup_i = (-A² - A⁻²) • id`.
   - **Planar snake / rigidity identities (`snake_right_cap_cup`, `snake_left_cap_cup`):**
     `(id ⊗ cap_{i+1}) ∘ (cup_i ⊗ id) = id` and `(cap_i ⊗ id) ∘ (id ⊗ cup_{i+1}) = id` on the nose
     for all `m : ℕ` and all `i : Fin (m + 1)`.
   - **Temperley–Lieb tower relations (`temperleyLiebOp_sq`, `temperleyLiebOp_adjacent_right`,
     `temperleyLiebOp_adjacent_left`):** `e_i² = δ • e_i`, `e_i e_{i+1} e_i = e_i`, and
     `e_{i+1} e_i e_{i+1} = e_{i+1}` derived directly from the planar snake identities.
   - **Reidemeister II (`crossPosOp_comp_crossNegOp`, `crossNegOp_comp_crossPosOp`):**
     `σ_i ∘ σ_i⁻¹ = id` and `σ_i⁻¹ ∘ σ_i = id`.
   - **Exact Jimbo `U_q(𝔤𝔩₂)` Schur–Weyl Bridge (`smul_crossPosOp_eq_jimboAdj`):**
     `A • crossPosOp R A m i = jimboAdj R (A ^ 2) 2 (m + 2) i`, connecting Kauffman crossings
     directly to `HeckeCat R (A ^ 2)` and yielding **Reidemeister III / Yang–Baxter**
     (`crossPosOp_braid`) and **far-commutation** (`crossPosOp_commute`, `temperleyLiebOp_commute`)
     across all strand counts.
   - **Disjoint cup/cap level-exchange (`cupOp_cupOp_slide`, `capOp_capOp_slide`,
     `capOp_cupOp_slide_right`, `capOp_cupOp_slide_left`)** and **Framed Reidemeister I curls
     (`geomCurlPos_eq`, `geomCurlNeg_eq`, `geomCurlLeftPos_eq`, `geomCurlLeftNeg_eq`):**
     positive curls act by `(-A³) • id` and negative curls act by `(-A⁻³) • id`.
   - **Joyal–Street Ribbon Balancing on `V ⊗ V` (`ribbonDoubleTwist_cup`,
     `ribbonDoubleTwist_on_ker_cap`):** `(σ_0 ∘ σ_0) ∘ (θ_{1/2} ⊗ θ_{1/2})` acts as `1 = θ_0` on the
     singlet cup image (`U_q(𝔰𝔩₂)` spin-`0` trivial representation) and as `A⁸` on the symmetric
     triplet `ker(cap_0)` (spin-`1` adjoint representation).

3. **§3. Topological `FramedTangleCat`, Functoriality `rtKauffmanFunctor : FramedTangleCat ⥤ ModuleCat R`,
   Writhe-Normalized Ambient Isotopy Invariance, & Closed Knot/Link Evaluations:**
   - Constructs `FreeTangleCat` on composable tangle-slice words `TangleWord` and quotients by the
     parameter-free topological framed-tangle isotopy relation `FramedTangleRel` (planar snakes,
     disjoint cup/cap level-exchange, R2, R3, far crossing commutation, framed R1 curls, and twist
     inverses) via `CategoryTheory.Quotient` to obtain `FramedTangleCat`.
   - Proves writhe invariance across `FramedTangleRel` (`framedTangleWrithe`) and lifts the spin-`1/2`
     evaluation functor to `rtKauffmanFunctor R A : FramedTangleCat ⥤ ModuleCat.{u} R`, respecting
     horizontal strand shifts (`evalWord_whiskerLeft`, `evalWord_whiskerRight`).
   - Extracts the closed `0 → 0` Kauffman bracket `closedTangleBracket`, proves multiplicative
     disjoint stacking (`closedTangleBracket_comp`), writhe-normalized R1+R2+R3 ambient isotopy
     invariance (`jonesClosedBracket_geomCurlPos`, `jonesClosedBracket_geomCurlNeg`), and evaluates
     closed invariants over arbitrary `[CommRing R]` for the **unknot** (`-A² - A⁻²`), **`n`-component
     unlink** (`(-A² - A⁻²)^n`), **Hopf link** (`δ · (-A⁴ - A⁻⁴)` / Jones `δ · (-A⁻² - A⁻¹⁰)`), and
     **right-handed & mirror trefoils** (`δ · (-A⁵ - A⁻³ + A⁻⁷)` / Jones `δ · (A⁻⁴ + A⁻¹² - A⁻¹⁶)`,
     detecting trefoil chirality over the finite commutative ring `ZMod 33`), plus the `R`-algebra
     bridge `heckeKauffmanRepAlgHom` from `StrandHecke R (A ^ 2) n`.

-- Ref: [turaev1988] https://doi.org/10.1007/BF01393743
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [jimbo1986] https://doi.org/10.1007/BF00398292
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01239526
-/

set_option autoImplicit false

noncomputable section

namespace HeckeTemperleyLieb.FramedTangleRT

open CategoryTheory
open HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

universe u

/-! ## §1. Elementary Framed Tangle Slice Operators on `(R²)^{⊗ m}` Over `[CommRing R]` -/

section SliceOperators

variable (R : Type u) [CommRing R] (A : Rˣ)

/-- Coerced Kauffman bracket unit `A : R`. -/
def aVal : R := (A : R)

/-- Coerced inverse Kauffman bracket unit `A⁻¹ : R` (`0` division, pure `Units`). -/
def aInv : R := ((A⁻¹ : Rˣ) : R)

/-- Two-sided unit identity `A * A⁻¹ = 1` in `R`. -/
lemma aVal_mul_aInv : aVal R A * aInv R A = 1 := Units.mul_inv A

/-- Two-sided unit identity `A⁻¹ * A = 1` in `R`. -/
lemma aInv_mul_aVal : aInv R A * aVal R A = 1 := Units.inv_mul A

/-- Kauffman closed-loop scalar `δ = -(A² + A⁻²)` over `[CommRing R]`. -/
def kauffmanLoop : R := -(aVal R A ^ 2 + aInv R A ^ 2)

/-- Positive Reidemeister I framing-curl scalar `-A³`. -/
def curlPosScalar : R := -(aVal R A ^ 3)

/-- Negative Reidemeister I framing-curl scalar `-A⁻³`. -/
def curlNegScalar : R := -(aInv R A ^ 3)

/-- Product of positive and negative curl scalars equals `1` over `[CommRing R]`. -/
theorem curlPosScalar_mul_curlNegScalar :
    curlPosScalar R A * curlNegScalar R A = 1 := by
  have h := aVal_mul_aInv R A
  unfold curlPosScalar curlNegScalar
  linear_combination ((aVal R A * aInv R A) ^ 2 + aVal R A * aInv R A + 1) * h

/-- Explicit unit `-A³ ∈ Rˣ` whose underlying value is `curlPosScalar` and inverse is
`curlNegScalar` definitionally. -/
def curlUnit : Rˣ where
  val := curlPosScalar R A
  inv := curlNegScalar R A
  val_inv := curlPosScalar_mul_curlNegScalar R A
  inv_val := by rw [mul_comm]; exact curlPosScalar_mul_curlNegScalar R A

@[simp]
lemma curlUnit_val : ((curlUnit R A : Rˣ) : R) = curlPosScalar R A := rfl

@[simp]
lemma curlUnit_inv_val : (((curlUnit R A)⁻¹ : Rˣ) : R) = curlNegScalar R A := rfl

/-- Delete the adjacent coordinate pair `(i, i + 1)` from `v : Fin (m + 2) → Fin 2`. -/
def deletePair {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2) : Fin m → Fin 2 :=
  fun k => if k.val < i.val then v ⟨k.val, by omega⟩ else v ⟨k.val + 2, by omega⟩

private lemma deletePair_lt {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2)
    (k : Fin m) (hk : k.val < i.val) :
    deletePair i v k = v ⟨k.val, by omega⟩ := by
  dsimp [deletePair]; rw [if_pos hk]

private lemma deletePair_ge {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2)
    (k : Fin m) (hk : i.val ≤ k.val) :
    deletePair i v k = v ⟨k.val + 2, by omega⟩ := by
  dsimp [deletePair]; rw [if_neg (by omega)]

/-- Insert the adjacent spin pair `(a, b)` at indices `(i, i + 1)` into `u : Fin m → Fin 2`. -/
def insertPair {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2) :
    Fin (m + 2) → Fin 2 :=
  fun k =>
    if h1 : k.val < i.val then u ⟨k.val, Nat.lt_of_lt_of_le h1 (Nat.le_of_lt_succ i.isLt)⟩
    else if h2 : k.val = i.val then a
    else if h3 : k.val = i.val + 1 then b
    else u ⟨k.val - 2, by omega⟩

private lemma insertPair_lt {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2)
    (k : Fin (m + 2)) (hk : k.val < i.val) :
    insertPair i a b u k = u ⟨k.val, by omega⟩ := by
  dsimp [insertPair]; rw [dif_pos hk]

@[simp]
private lemma insertPair_first {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2) :
    insertPair i a b u ⟨i.val, by omega⟩ = a := by
  dsimp [insertPair]
  rw [dif_neg (Nat.lt_irrefl _), dif_pos rfl]

private lemma insertPair_eq_first {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2)
    (k : Fin (m + 2)) (hk : k.val = i.val) :
    insertPair i a b u k = a := by
  have hk' : k = ⟨i.val, by omega⟩ := Fin.ext hk
  rw [hk', insertPair_first]

@[simp]
private lemma insertPair_second {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2) :
    insertPair i a b u ⟨i.val + 1, by omega⟩ = b := by
  dsimp [insertPair]
  rw [dif_neg (by omega), dif_neg (by omega), dif_pos rfl]

private lemma insertPair_eq_second {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2)
    (k : Fin (m + 2)) (hk : k.val = i.val + 1) :
    insertPair i a b u k = b := by
  have hk' : k = ⟨i.val + 1, by omega⟩ := Fin.ext hk
  rw [hk', insertPair_second]

private lemma insertPair_gt {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2)
    (k : Fin (m + 2)) (hk : i.val + 2 ≤ k.val) :
    insertPair i a b u k = u ⟨k.val - 2, by omega⟩ := by
  dsimp [insertPair]
  rw [dif_neg (by omega), dif_neg (by omega), dif_neg (by omega)]

@[simp]
private lemma deletePair_insertPair {m : ℕ} (i : Fin (m + 1)) (a b : Fin 2) (u : Fin m → Fin 2) :
    deletePair i (insertPair i a b u) = u := by
  funext k
  by_cases hk : k.val < i.val
  · rw [deletePair_lt i _ k hk, insertPair_lt i a b u ⟨k.val, by omega⟩ hk]
  · rw [deletePair_ge i _ k (by omega),
      insertPair_gt i a b u ⟨k.val + 2, by omega⟩ (by dsimp; omega)]
    rfl

private lemma insertPair_deletePair {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2) :
    insertPair i (v ⟨i.val, by omega⟩) (v ⟨i.val + 1, by omega⟩) (deletePair i v) = v := by
  funext k
  by_cases hk1 : k.val < i.val
  · rw [insertPair_lt i _ _ _ k hk1, deletePair_lt i v ⟨k.val, by omega⟩ hk1]
  · by_cases hk2 : k.val = i.val
    · rw [insertPair_eq_first i _ _ _ k hk2]
      congr 1; exact (Fin.ext hk2).symm
    · by_cases hk3 : k.val = i.val + 1
      · rw [insertPair_eq_second i _ _ _ k hk3]
        congr 1; exact (Fin.ext hk3).symm
      · rw [insertPair_gt i _ _ _ k (by omega),
          deletePair_ge i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
        congr 1; apply Fin.ext; dsimp; omega

private lemma insertPair_swap_deletePair_01 {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2)
    (h0 : v ⟨i.val, by omega⟩ = 0) (h1 : v ⟨i.val + 1, by omega⟩ = 1) :
    insertPair i 1 0 (deletePair i v) =
      swapCoord (⟨i.val, by omega⟩ : Fin (m + 2)) ⟨i.val + 1, by omega⟩ v := by
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  funext k
  by_cases hk1 : k.val < i.val
  · rw [insertPair_lt i _ _ _ k hk1, deletePair_lt i v ⟨k.val, by omega⟩ hk1]
    have hne0 : k ≠ i0 := by intro e; have := congrArg Fin.val e; dsimp [i0] at this; omega
    have hne1 : k ≠ i1 := by intro e; have := congrArg Fin.val e; dsimp [i1] at this; omega
    dsimp [swapCoord]; rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
  · by_cases hk2 : k.val = i.val
    · rw [insertPair_eq_first i _ _ _ k hk2]
      have hk0 : k = i0 := Fin.ext hk2
      dsimp [swapCoord]; rw [hk0, Equiv.swap_apply_left]; exact h1.symm
    · by_cases hk3 : k.val = i.val + 1
      · rw [insertPair_eq_second i _ _ _ k hk3]
        have hk1' : k = i1 := Fin.ext hk3
        dsimp [swapCoord]; rw [hk1', Equiv.swap_apply_right]; exact h0.symm
      · rw [insertPair_gt i _ _ _ k (by omega),
          deletePair_ge i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
        have hne0 : k ≠ i0 := fun e => hk2 (congrArg Fin.val e)
        have hne1 : k ≠ i1 := fun e => hk3 (congrArg Fin.val e)
        dsimp [swapCoord]; rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
        congr 1; apply Fin.ext; dsimp; omega

private lemma insertPair_swap_deletePair_10 {m : ℕ} (i : Fin (m + 1)) (v : Fin (m + 2) → Fin 2)
    (h0 : v ⟨i.val, by omega⟩ = 1) (h1 : v ⟨i.val + 1, by omega⟩ = 0) :
    insertPair i 0 1 (deletePair i v) =
      swapCoord (⟨i.val, by omega⟩ : Fin (m + 2)) ⟨i.val + 1, by omega⟩ v := by
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  funext k
  by_cases hk1 : k.val < i.val
  · rw [insertPair_lt i _ _ _ k hk1, deletePair_lt i v ⟨k.val, by omega⟩ hk1]
    have hne0 : k ≠ i0 := by intro e; have := congrArg Fin.val e; dsimp [i0] at this; omega
    have hne1 : k ≠ i1 := by intro e; have := congrArg Fin.val e; dsimp [i1] at this; omega
    dsimp [swapCoord]; rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
  · by_cases hk2 : k.val = i.val
    · rw [insertPair_eq_first i _ _ _ k hk2]
      have hk0 : k = i0 := Fin.ext hk2
      dsimp [swapCoord]; rw [hk0, Equiv.swap_apply_left]; exact h1.symm
    · by_cases hk3 : k.val = i.val + 1
      · rw [insertPair_eq_second i _ _ _ k hk3]
        have hk1' : k = i1 := Fin.ext hk3
        dsimp [swapCoord]; rw [hk1', Equiv.swap_apply_right]; exact h0.symm
      · rw [insertPair_gt i _ _ _ k (by omega),
          deletePair_ge i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
        have hne0 : k ≠ i0 := fun e => hk2 (congrArg Fin.val e)
        have hne1 : k ≠ i1 := fun e => hk3 (congrArg Fin.val e)
        dsimp [swapCoord]; rw [Equiv.swap_apply_of_ne_of_ne hne0 hne1]
        congr 1; apply Fin.ext; dsimp; omega

/-- Spin-`1/2` Kauffman cup state amplitude on `(a, b) ∈ Fin 2 × Fin 2`:
`cupFactor 0 1 = A`, `cupFactor 1 0 = -A⁻¹`, and `0` on `(0, 0), (1, 1)`. -/
def cupFactor (a b : Fin 2) : R :=
  if a = 0 ∧ b = 1 then aVal R A
  else if a = 1 ∧ b = 0 then -aInv R A
  else 0

/-- **Elementary Cup Operator (`cupOp`):**
Inserts a spin-`1/2` Kauffman cup `A e_0 ⊗ e_1 - A⁻¹ e_1 ⊗ e_0` at slot `i : Fin (m + 1)`. -/
def cupOp (m : ℕ) (i : Fin (m + 1)) :
    TensorSpace R 2 m →ₗ[R] TensorSpace R 2 (m + 2) where
  toFun φ v :=
    cupFactor R A (v ⟨i.val, by omega⟩) (v ⟨i.val + 1, by omega⟩) * φ (deletePair i v)
  map_add' φ ψ := by funext v; simp only [Pi.add_apply, mul_add]
  map_smul' c φ := by funext v; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **Elementary Cap Operator (`capOp`):**
Contracts the adjacent spin-`1/2` pair `(i, i + 1)` with Kauffman weights `(0, -A, A⁻¹, 0)`. -/
def capOp (m : ℕ) (i : Fin (m + 1)) :
    TensorSpace R 2 (m + 2) →ₗ[R] TensorSpace R 2 m where
  toFun ψ u := -aVal R A * ψ (insertPair i 0 1 u) + aInv R A * ψ (insertPair i 1 0 u)
  map_add' φ ψ := by funext u; simp only [Pi.add_apply]; ring
  map_smul' c φ := by funext u; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **Temperley–Lieb Cup-Cap Operator (`temperleyLiebOp`):**
`e_i = cup_i ∘ₗ cap_i : (R²)^{⊗ (m+2)} →ₗ[R] (R²)^{⊗ (m+2)}`. -/
def temperleyLiebOp (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 2)) :=
  (cupOp R A m i).comp (capOp R A m i)

/-- **Positive Kauffman Crossing Operator (`crossPosOp`):**
`σ_i = A • id + A⁻¹ • (cup_i ∘ₗ cap_i)` on `(R²)^{⊗ (m+2)}`. -/
def crossPosOp (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 2)) :=
  aVal R A • LinearMap.id + aInv R A • temperleyLiebOp R A m i

/-- **Negative Kauffman Crossing Operator (`crossNegOp`):**
`σ_i⁻¹ = A⁻¹ • id + A • (cup_i ∘ₗ cap_i)` on `(R²)^{⊗ (m+2)}`. -/
def crossNegOp (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 2)) :=
  aInv R A • LinearMap.id + aVal R A • temperleyLiebOp R A m i

/-- **Positive Framing Twist Operator (`twistPosOp`):**
Acts by `(-A³) • id` on `(R²)^{⊗ m}`. -/
def twistPosOp (m : ℕ) (_i : Fin m) : Module.End R (TensorSpace R 2 m) :=
  curlPosScalar R A • LinearMap.id

/-- **Negative Framing Twist Operator (`twistNegOp`):**
Acts by `(-A⁻³) • id` on `(R²)^{⊗ m}`. -/
def twistNegOp (m : ℕ) (_i : Fin m) : Module.End R (TensorSpace R 2 m) :=
  curlNegScalar R A • LinearMap.id

end SliceOperators

/-! ## §2. Planar Snake, Temperley–Lieb, Reidemeister I/II/III, & Ribbon Balancing Theorems -/

section IsotopyTheorems

variable (R : Type u) [CommRing R] (A : Rˣ)

/-- **Closed-Loop Contraction (`capOp_comp_cupOp`):**
Composing `cupOp m i` followed by `capOp m i` multiplies by the Kauffman loop value
`δ = -A² - A⁻²` for every strand count `m : ℕ` and every slot `i : Fin (m + 1)`. -/
theorem capOp_comp_cupOp (m : ℕ) (i : Fin (m + 1)) :
    (capOp R A m i).comp (cupOp R A m i) = kauffmanLoop R A • LinearMap.id := by
  apply LinearMap.ext; intro φ; funext u
  change -aVal R A * cupOp R A m i φ (insertPair i 0 1 u) +
      aInv R A * cupOp R A m i φ (insertPair i 1 0 u) =
    kauffmanLoop R A * φ u
  dsimp [cupOp]
  rw [insertPair_first, insertPair_second, deletePair_insertPair,
    insertPair_first, insertPair_second, deletePair_insertPair]
  dsimp [cupFactor, kauffmanLoop]
  ring

/-- **Temperley–Lieb Loop Quadratic (`temperleyLiebOp_sq`):**
`e_i * e_i = δ • e_i` on `(R²)^{⊗ (m+2)}` for all `m : ℕ` and `i : Fin (m + 1)`. -/
theorem temperleyLiebOp_sq (m : ℕ) (i : Fin (m + 1)) :
    temperleyLiebOp R A m i * temperleyLiebOp R A m i =
      kauffmanLoop R A • temperleyLiebOp R A m i := by
  change (cupOp R A m i).comp (((capOp R A m i).comp (cupOp R A m i)).comp (capOp R A m i)) = _
  rw [capOp_comp_cupOp, LinearMap.smul_comp, LinearMap.id_comp, LinearMap.comp_smul]
  rfl

/-- **Right Planar Snake / Zigzag Identity (`snake_right_cap_cup`):**
`(id ⊗ cap_{i+1}) ∘ (cup_i ⊗ id) = id_{(R²)^{⊗ (m+1)}}` on the nose over `[CommRing R]` for every
`m : ℕ` and `i : Fin (m + 1)`. -/
theorem snake_right_cap_cup (m : ℕ) (i : Fin (m + 1)) :
    (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩) =
      LinearMap.id := by
  have hAi := aVal_mul_aInv R A
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  apply LinearMap.ext; intro φ; funext v
  change -aVal R A * cupOp R A (m + 1) i0 φ (insertPair i1 0 1 v) +
      aInv R A * cupOp R A (m + 1) i0 φ (insertPair i1 1 0 v) = φ v
  have hw01_0 : insertPair i1 0 1 v ⟨i.val, by omega⟩ = v i :=
    insertPair_lt i1 0 1 v ⟨i.val, by omega⟩ (by dsimp [i1]; omega)
  have hw01_1 : insertPair i1 0 1 v ⟨i.val + 1, by omega⟩ = 0 := insertPair_first i1 0 1 v
  have hw10_0 : insertPair i1 1 0 v ⟨i.val, by omega⟩ = v i :=
    insertPair_lt i1 1 0 v ⟨i.val, by omega⟩ (by dsimp [i1]; omega)
  have hw10_1 : insertPair i1 1 0 v ⟨i.val + 1, by omega⟩ = 1 := insertPair_first i1 1 0 v
  have hdel : ∀ (a b : Fin 2), v i = b → deletePair i0 (insertPair i1 a b v) = v := by
    intro a b hvb
    funext k
    by_cases hk1 : k.val < i.val
    · rw [deletePair_lt i0 _ k hk1, insertPair_lt i1 a b v ⟨k.val, by omega⟩ (by dsimp [i1]; omega)]
    · by_cases hk2 : k.val = i.val
      · rw [deletePair_ge i0 _ k (by dsimp [i0]; omega),
          insertPair_eq_second i1 a b v ⟨k.val + 2, by omega⟩ (by dsimp [i1]; omega)]
        rw [Fin.ext hk2, hvb]
      · rw [deletePair_ge i0 _ k (by dsimp [i0]; omega),
          insertPair_gt i1 a b v ⟨k.val + 2, by omega⟩ (by dsimp [i1]; omega)]
        rfl
  dsimp [cupOp]
  change -aVal R A *
        (cupFactor R A (insertPair i1 0 1 v ⟨i.val, by omega⟩)
            (insertPair i1 0 1 v ⟨i.val + 1, by omega⟩) *
          φ (deletePair i0 (insertPair i1 0 1 v))) +
      aInv R A *
        (cupFactor R A (insertPair i1 1 0 v ⟨i.val, by omega⟩)
            (insertPair i1 1 0 v ⟨i.val + 1, by omega⟩) *
          φ (deletePair i0 (insertPair i1 1 0 v))) = φ v
  rw [hw01_0, hw01_1, hw10_0, hw10_1]
  rcases Fin.exists_fin_two.mp ⟨v i, rfl⟩ with hvi | hvi
  · rw [hvi, hdel 1 0 hvi]
    dsimp [cupFactor]
    linear_combination φ v * hAi
  · rw [hvi, hdel 0 1 hvi]
    dsimp [cupFactor]
    linear_combination φ v * hAi

/-- **Left Planar Snake / Zigzag Identity (`snake_left_cap_cup`):**
`(cap_i ⊗ id) ∘ (id ⊗ cup_{i+1}) = id_{(R²)^{⊗ (m+1)}}` on the nose over `[CommRing R]` for every
`m : ℕ` and `i : Fin (m + 1)`. -/
theorem snake_left_cap_cup (m : ℕ) (i : Fin (m + 1)) :
    (capOp R A (m + 1) ⟨i.val, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩) =
      LinearMap.id := by
  have hAi := aVal_mul_aInv R A
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  apply LinearMap.ext; intro φ; funext v
  change -aVal R A * cupOp R A (m + 1) i1 φ (insertPair i0 0 1 v) +
      aInv R A * cupOp R A (m + 1) i1 φ (insertPair i0 1 0 v) = φ v
  have hu01_0 : insertPair i0 0 1 v ⟨i.val + 1, by omega⟩ = 1 := insertPair_second i0 0 1 v
  have hu01_1 : insertPair i0 0 1 v ⟨i.val + 2, by omega⟩ = v i := by
    rw [insertPair_gt i0 0 1 v ⟨i.val + 2, by omega⟩ (by dsimp [i0]; omega)]; rfl
  have hu10_0 : insertPair i0 1 0 v ⟨i.val + 1, by omega⟩ = 0 := insertPair_second i0 1 0 v
  have hu10_1 : insertPair i0 1 0 v ⟨i.val + 2, by omega⟩ = v i := by
    rw [insertPair_gt i0 1 0 v ⟨i.val + 2, by omega⟩ (by dsimp [i0]; omega)]; rfl
  have hdel : ∀ (a b : Fin 2), v i = a → deletePair i1 (insertPair i0 a b v) = v := by
    intro a b hva
    funext k
    by_cases hk1 : k.val < i.val
    · rw [deletePair_lt i1 _ k (by dsimp [i1]; omega),
        insertPair_lt i0 a b v ⟨k.val, by omega⟩ hk1]
    · by_cases hk2 : k.val = i.val
      · rw [deletePair_lt i1 _ k (by dsimp [i1]; omega),
          insertPair_eq_first i0 a b v ⟨k.val, by omega⟩ (by dsimp [i0]; exact hk2)]
        rw [Fin.ext hk2, hva]
      · rw [deletePair_ge i1 _ k (by dsimp [i1]; omega),
          insertPair_gt i0 a b v ⟨k.val + 2, by omega⟩ (by dsimp [i0]; omega)]
        rfl
  dsimp [cupOp]
  change -aVal R A *
        (cupFactor R A (insertPair i0 0 1 v ⟨i.val + 1, by omega⟩)
            (insertPair i0 0 1 v ⟨i.val + 2, by omega⟩) *
          φ (deletePair i1 (insertPair i0 0 1 v))) +
      aInv R A *
        (cupFactor R A (insertPair i0 1 0 v ⟨i.val + 1, by omega⟩)
            (insertPair i0 1 0 v ⟨i.val + 2, by omega⟩) *
          φ (deletePair i1 (insertPair i0 1 0 v))) = φ v
  rw [hu01_0, hu01_1, hu10_0, hu10_1]
  rcases Fin.exists_fin_two.mp ⟨v i, rfl⟩ with hvi | hvi
  · rw [hvi, hdel 0 1 hvi]
    dsimp [cupFactor]
    linear_combination φ v * hAi
  · rw [hvi, hdel 1 0 hvi]
    dsimp [cupFactor]
    linear_combination φ v * hAi

/-- **Temperley–Lieb Right Adjacency (`temperleyLiebOp_adjacent_right`):**
`e_i * e_{i+1} * e_i = e_i` on `(R²)^{⊗ (m+3)}` as an immediate 2-rewrite consequence of
`snake_left_cap_cup` and `snake_right_cap_cup`. -/
theorem temperleyLiebOp_adjacent_right (m : ℕ) (i : Fin (m + 1)) :
    temperleyLiebOp R A (m + 1) ⟨i.val, by omega⟩ *
        temperleyLiebOp R A (m + 1) ⟨i.val + 1, by omega⟩ *
        temperleyLiebOp R A (m + 1) ⟨i.val, by omega⟩ =
      temperleyLiebOp R A (m + 1) ⟨i.val, by omega⟩ := by
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  change (cupOp R A (m + 1) i0).comp
      (((capOp R A (m + 1) i0).comp (cupOp R A (m + 1) i1)).comp
        (((capOp R A (m + 1) i1).comp (cupOp R A (m + 1) i0)).comp
          (capOp R A (m + 1) i0))) =
    (cupOp R A (m + 1) i0).comp (capOp R A (m + 1) i0)
  rw [snake_left_cap_cup R A m i, snake_right_cap_cup R A m i,
    LinearMap.id_comp, LinearMap.id_comp]

/-- **Temperley–Lieb Left Adjacency (`temperleyLiebOp_adjacent_left`):**
`e_{i+1} * e_i * e_{i+1} = e_{i+1}` on `(R²)^{⊗ (m+3)}` as a 2-rewrite consequence of
`snake_right_cap_cup` and `snake_left_cap_cup`. -/
theorem temperleyLiebOp_adjacent_left (m : ℕ) (i : Fin (m + 1)) :
    temperleyLiebOp R A (m + 1) ⟨i.val + 1, by omega⟩ *
        temperleyLiebOp R A (m + 1) ⟨i.val, by omega⟩ *
        temperleyLiebOp R A (m + 1) ⟨i.val + 1, by omega⟩ =
      temperleyLiebOp R A (m + 1) ⟨i.val + 1, by omega⟩ := by
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  change (cupOp R A (m + 1) i1).comp
      (((capOp R A (m + 1) i1).comp (cupOp R A (m + 1) i0)).comp
        (((capOp R A (m + 1) i0).comp (cupOp R A (m + 1) i1)).comp
          (capOp R A (m + 1) i1))) =
    (cupOp R A (m + 1) i1).comp (capOp R A (m + 1) i1)
  rw [snake_right_cap_cup R A m i, snake_left_cap_cup R A m i,
    LinearMap.id_comp, LinearMap.id_comp]

/-- **Positive Crossing Square Expansion (`crossPosOp_sq`):**
`σ_i² = A² • 1 + (2 A A⁻¹ + A⁻² δ) • e_i` on `(R²)^{⊗ (m+2)}` over `[CommRing R]`. -/
theorem crossPosOp_sq (m : ℕ) (i : Fin (m + 1)) :
    crossPosOp R A m i * crossPosOp R A m i =
      aVal R A ^ 2 • (1 : Module.End R _) +
        (2 * aVal R A * aInv R A + aInv R A ^ 2 * kauffmanLoop R A) •
          temperleyLiebOp R A m i := by
  set e := temperleyLiebOp R A m i
  have he2 : e * e = kauffmanLoop R A • e := temperleyLiebOp_sq R A m i
  change (aVal R A • (1 : Module.End R _) + aInv R A • e) *
      (aVal R A • 1 + aInv R A • e) = _
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    he2, smul_add, smul_smul]
  rw [add_assoc, ← add_smul, ← add_smul]
  exact congrArg₂ (· + ·)
    (congrArg (· • (1 : Module.End R _)) (by ring))
    (congrArg (· • e) (by ring))

/-- **Negative Crossing Square Expansion (`crossNegOp_sq`):**
`(σ_i⁻¹)² = A⁻² • 1 + (2 A⁻¹ A + A² δ) • e_i` on `(R²)^{⊗ (m+2)}` over `[CommRing R]`. -/
theorem crossNegOp_sq (m : ℕ) (i : Fin (m + 1)) :
    crossNegOp R A m i * crossNegOp R A m i =
      aInv R A ^ 2 • (1 : Module.End R _) +
        (2 * aInv R A * aVal R A + aVal R A ^ 2 * kauffmanLoop R A) •
          temperleyLiebOp R A m i := by
  set e := temperleyLiebOp R A m i
  have he2 : e * e = kauffmanLoop R A • e := temperleyLiebOp_sq R A m i
  change (aInv R A • (1 : Module.End R _) + aVal R A • e) *
      (aInv R A • 1 + aVal R A • e) = _
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    he2, smul_add, smul_smul]
  rw [add_assoc, ← add_smul, ← add_smul]
  exact congrArg₂ (· + ·)
    (congrArg (· • (1 : Module.End R _)) (by ring))
    (congrArg (· • e) (by ring))

/-- **Reidemeister II (`crossPosOp_comp_crossNegOp`):**
`σ_i * σ_i⁻¹ = 1` (`crossPosOp ∘ crossNegOp = id`) on `(R²)^{⊗ (m+2)}` over `[CommRing R]`. -/
theorem crossPosOp_comp_crossNegOp (m : ℕ) (i : Fin (m + 1)) :
    crossPosOp R A m i * crossNegOp R A m i = 1 := by
  have hAi := aVal_mul_aInv R A
  set e := temperleyLiebOp R A m i
  have he2 : e * e = kauffmanLoop R A • e := temperleyLiebOp_sq R A m i
  change (aVal R A • (1 : Module.End R _) + aInv R A • e) *
      (aInv R A • 1 + aVal R A • e) = 1
  have hexp :
      (aVal R A • (1 : Module.End R _) + aInv R A • e) *
        (aInv R A • 1 + aVal R A • e) =
      (aVal R A * aInv R A) • 1 +
        (aVal R A ^ 2 + aInv R A ^ 2 + aInv R A * aVal R A * kauffmanLoop R A) • e := by
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he2, smul_add, smul_smul]
    rw [add_assoc, ← add_smul, ← add_smul]
    exact congrArg₂ (· + ·)
      (congrArg (· • (1 : Module.End R _)) (by ring))
      (congrArg (· • e) (by ring))
  have hzero : aVal R A ^ 2 + aInv R A ^ 2 + aInv R A * aVal R A * kauffmanLoop R A = 0 := by
    unfold kauffmanLoop
    linear_combination -(aVal R A ^ 2 + aInv R A ^ 2) * hAi
  rw [hexp, hAi, hzero, one_smul, zero_smul, add_zero]

/-- **Reidemeister II (`crossNegOp_comp_crossPosOp`):**
`σ_i⁻¹ * σ_i = 1` (`crossNegOp ∘ crossPosOp = id`) on `(R²)^{⊗ (m+2)}` over `[CommRing R]`. -/
theorem crossNegOp_comp_crossPosOp (m : ℕ) (i : Fin (m + 1)) :
    crossNegOp R A m i * crossPosOp R A m i = 1 := by
  have hAi := aVal_mul_aInv R A
  set e := temperleyLiebOp R A m i
  have he2 : e * e = kauffmanLoop R A • e := temperleyLiebOp_sq R A m i
  change (aInv R A • (1 : Module.End R _) + aVal R A • e) *
      (aVal R A • 1 + aInv R A • e) = 1
  have hexp :
      (aInv R A • (1 : Module.End R _) + aVal R A • e) *
        (aVal R A • 1 + aInv R A • e) =
      (aInv R A * aVal R A) • 1 +
        (aInv R A ^ 2 + aVal R A ^ 2 + aVal R A * aInv R A * kauffmanLoop R A) • e := by
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he2, smul_add, smul_smul]
    rw [add_assoc, ← add_smul, ← add_smul]
    exact congrArg₂ (· + ·)
      (congrArg (· • (1 : Module.End R _)) (by ring))
      (congrArg (· • e) (by ring))
  have hzero : aInv R A ^ 2 + aVal R A ^ 2 + aVal R A * aInv R A * kauffmanLoop R A = 0 := by
    unfold kauffmanLoop
    linear_combination -(aVal R A ^ 2 + aInv R A ^ 2) * hAi
  rw [hexp, aInv_mul_aVal R A, hzero, one_smul, zero_smul, add_zero]

/-- **Exact Jimbo `U_q(𝔤𝔩₂)` `R`-Matrix Bridge (`smul_crossPosOp_eq_jimboAdj`):**
Rescaling the Kauffman positive crossing `crossPosOp R A m i` by `A` equals on the nose the
spin-`1/2` Jimbo `R`-matrix `jimboAdj R (A ^ 2) 2 (m + 2) i` from `HeckeBraidedMonoidalCategory`
for every `[CommRing R]`, every `m : ℕ`, and every `i : Fin (m + 1)`. -/
theorem smul_crossPosOp_eq_jimboAdj (m : ℕ) (i : Fin (m + 1)) :
    aVal R A • crossPosOp R A m i =
      jimboAdj R (A ^ 2) 2 (m + 2) ⟨i.val, by omega⟩ := by
  have hAi := aVal_mul_aInv R A
  dsimp [aVal, aInv] at hAi
  let i0 : Fin (m + 2) := ⟨i.val, by omega⟩
  let i1 : Fin (m + 2) := ⟨i.val + 1, by omega⟩
  apply LinearMap.ext; intro φ; funext v
  change aVal R A *
      (aVal R A * φ v +
        aInv R A *
          (cupFactor R A (v i0) (v i1) *
            (-aVal R A * φ (insertPair i 0 1 (deletePair i v)) +
              aInv R A * φ (insertPair i 1 0 (deletePair i v))))) =
    jStep R (A ^ 2) (v i0).val (v i1).val (φ v) (φ (swapCoord i0 i1 v))
  rcases Fin.exists_fin_two.mp ⟨v i0, rfl⟩ with hv0 | hv0 <;>
    rcases Fin.exists_fin_two.mp ⟨v i1, rfl⟩ with hv1 | hv1
  · rw [hv0, hv1]
    dsimp [cupFactor, jStep, aVal, aInv]
    ring
  · have hid := insertPair_deletePair i v
    rw [hv0, hv1] at hid
    have hsw := insertPair_swap_deletePair_01 i v hv0 hv1
    rw [hv0, hv1, hid, hsw]
    dsimp [cupFactor, jStep, aVal, aInv]
    linear_combination
      (-((A : R) ^ 2) * φ v +
        ((A : R) * ((A⁻¹ : Rˣ) : R) + 1) * φ (swapCoord i0 i1 v)) * hAi
  · have hid := insertPair_deletePair i v
    rw [hv0, hv1] at hid
    have hsw := insertPair_swap_deletePair_10 i v hv0 hv1
    rw [hv0, hv1, hid, hsw]
    dsimp [cupFactor, jStep, heckeParam, aVal, aInv]
    linear_combination
      (-(((A⁻¹ : Rˣ) : R) ^ 2) * φ v +
        ((A : R) * ((A⁻¹ : Rˣ) : R) + 1) * φ (swapCoord i0 i1 v)) * hAi
  · rw [hv0, hv1]
    dsimp [cupFactor, jStep, aVal, aInv]
    ring

/-- Express `crossPosOp R A m i` as `A⁻¹ • jimboAdj R (A ^ 2) 2 (m + 2) i`. -/
theorem crossPosOp_eq_aInv_smul_jimboAdj (m : ℕ) (i : Fin (m + 1)) :
    crossPosOp R A m i =
      aInv R A • jimboAdj R (A ^ 2) 2 (m + 2) ⟨i.val, by omega⟩ := by
  rw [← smul_crossPosOp_eq_jimboAdj, smul_smul, aInv_mul_aVal, one_smul]

/-- **Reidemeister III / Yang–Baxter Braid Relation (`crossPosOp_braid`):**
`σ_i * σ_{i+1} * σ_i = σ_{i+1} * σ_i * σ_{i+1}` on `(R²)^{⊗ (m+3)}` for all `m : ℕ` and
`i : Fin (m + 1)`. -/
theorem crossPosOp_braid (m : ℕ) (i : Fin (m + 1)) :
    crossPosOp R A (m + 1) ⟨i.val, by omega⟩ *
        crossPosOp R A (m + 1) ⟨i.val + 1, by omega⟩ *
        crossPosOp R A (m + 1) ⟨i.val, by omega⟩ =
      crossPosOp R A (m + 1) ⟨i.val + 1, by omega⟩ *
        crossPosOp R A (m + 1) ⟨i.val, by omega⟩ *
        crossPosOp R A (m + 1) ⟨i.val + 1, by omega⟩ := by
  simp only [crossPosOp_eq_aInv_smul_jimboAdj, smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  exact jimboAdj_braid R (A ^ 2) 2 (m + 3) ⟨i.val, by omega⟩ (by dsimp; omega)

/-- **Far-Commutation of Kauffman Crossings (`crossPosOp_commute`):**
`σ_i * σ_j = σ_j * σ_i` whenever `i.val + 2 ≤ j.val` on `(R²)^{⊗ (m+2)}`. -/
theorem crossPosOp_commute {m : ℕ} (i j : Fin (m + 1)) (hij : i.val + 2 ≤ j.val) :
    crossPosOp R A m i * crossPosOp R A m j =
      crossPosOp R A m j * crossPosOp R A m i := by
  simp only [crossPosOp_eq_aInv_smul_jimboAdj, smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  exact (jimboAdj_commute R (A ^ 2) 2 (m + 2) ⟨j.val, by omega⟩ ⟨i.val, by omega⟩ hij).symm

/-- **Far-Commutation of Temperley–Lieb Operators (`temperleyLiebOp_commute`):**
`e_i * e_j = e_j * e_i` whenever `i.val + 2 ≤ j.val` on `(R²)^{⊗ (m+2)}`. -/
theorem temperleyLiebOp_commute {m : ℕ} (i j : Fin (m + 1)) (hij : i.val + 2 ≤ j.val) :
    temperleyLiebOp R A m i * temperleyLiebOp R A m j =
      temperleyLiebOp R A m j * temperleyLiebOp R A m i := by
  have he : ∀ k : Fin (m + 1),
      temperleyLiebOp R A m k =
        aVal R A • (crossPosOp R A m k - aVal R A • (1 : Module.End R _)) := by
    intro k
    change temperleyLiebOp R A m k =
      aVal R A • (crossPosOp R A m k - aVal R A • LinearMap.id)
    unfold crossPosOp
    rw [add_sub_cancel_left, smul_smul, aVal_mul_aInv, one_smul]
  rw [he i, he j, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm]
  congr 2
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    smul_sub, crossPosOp_commute R A i j hij]
  abel

/-- **Disjoint Cup-Cup Level-Exchange (`cupOp_cupOp_slide`):**
Inserting a cup at `i` then at `j + 2` equals inserting at `j` then at `i` whenever `i ≤ j`. -/
theorem cupOp_cupOp_slide {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
    (cupOp R A (m + 2) ⟨j.val + 2, by omega⟩).comp (cupOp R A m i) =
      (cupOp R A (m + 2) ⟨i.val, by omega⟩).comp (cupOp R A m j) := by
  apply LinearMap.ext; intro φ; funext v
  dsimp [cupOp]
  have hdel : deletePair i (deletePair ⟨j.val + 2, by omega⟩ v) =
      deletePair j (deletePair ⟨i.val, by omega⟩ v) := by
    funext k
    by_cases hk1 : k.val < i.val
    · rw [deletePair_lt i _ k hk1,
        deletePair_lt ⟨j.val + 2, by omega⟩ v ⟨k.val, by omega⟩ (by dsimp; omega),
        deletePair_lt j _ k (by omega),
        deletePair_lt ⟨i.val, by omega⟩ v ⟨k.val, by omega⟩ hk1]
    · by_cases hk2 : k.val < j.val
      · rw [deletePair_ge i _ k (by omega),
          deletePair_lt ⟨j.val + 2, by omega⟩ v ⟨k.val + 2, by omega⟩ (by dsimp; omega),
          deletePair_lt j _ k hk2,
          deletePair_ge ⟨i.val, by omega⟩ v ⟨k.val, by omega⟩ (by dsimp; omega)]
      · rw [deletePair_ge i _ k (by omega),
          deletePair_ge ⟨j.val + 2, by omega⟩ v ⟨k.val + 2, by omega⟩ (by dsimp; omega),
          deletePair_ge j _ k (by omega),
          deletePair_ge ⟨i.val, by omega⟩ v ⟨k.val + 2, by omega⟩ (by dsimp; omega)]
  have hi0 : (deletePair ⟨j.val + 2, by omega⟩ v) ⟨i.val, by omega⟩ = v ⟨i.val, by omega⟩ :=
    deletePair_lt ⟨j.val + 2, by omega⟩ v ⟨i.val, by omega⟩ (by dsimp; omega)
  have hi1 : (deletePair ⟨j.val + 2, by omega⟩ v) ⟨i.val + 1, by omega⟩ =
      v ⟨i.val + 1, by omega⟩ :=
    deletePair_lt ⟨j.val + 2, by omega⟩ v ⟨i.val + 1, by omega⟩ (by dsimp; omega)
  have hj0 : (deletePair ⟨i.val, by omega⟩ v) ⟨j.val, by omega⟩ = v ⟨j.val + 2, by omega⟩ :=
    deletePair_ge ⟨i.val, by omega⟩ v ⟨j.val, by omega⟩ (by dsimp; omega)
  have hj1 : (deletePair ⟨i.val, by omega⟩ v) ⟨j.val + 1, by omega⟩ =
      v ⟨j.val + 3, by omega⟩ :=
    deletePair_ge ⟨i.val, by omega⟩ v ⟨j.val + 1, by omega⟩ (by dsimp; omega)
  rw [hdel, hi0, hi1, hj0, hj1]
  ring

/-- **Disjoint Cap-Cap Level-Exchange (`capOp_capOp_slide`):**
Contracting `(i, i + 1)` then `(j, j + 1)` equals contracting `(j + 2, j + 3)` then `(i, i + 1)`
whenever `i ≤ j`. -/
theorem capOp_capOp_slide {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
    (capOp R A m j).comp (capOp R A (m + 2) ⟨i.val, by omega⟩) =
      (capOp R A m i).comp (capOp R A (m + 2) ⟨j.val + 2, by omega⟩) := by
  have hins : ∀ (a₁ b₁ a₂ b₂ : Fin 2) (u : Fin m → Fin 2),
      insertPair ⟨i.val, by omega⟩ a₁ b₁ (insertPair j a₂ b₂ u) =
        insertPair ⟨j.val + 2, by omega⟩ a₂ b₂ (insertPair i a₁ b₁ u) := by
    intro a₁ b₁ a₂ b₂ u; funext k
    by_cases hk1 : k.val < i.val
    · rw [insertPair_lt ⟨i.val, by omega⟩ _ _ _ k hk1,
        insertPair_lt j _ _ _ ⟨k.val, by omega⟩ (by dsimp; omega),
        insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ k (by dsimp; omega),
        insertPair_lt i _ _ _ ⟨k.val, by omega⟩ hk1]
    · by_cases hk2 : k.val = i.val
      · rw [insertPair_eq_first ⟨i.val, by omega⟩ _ _ _ k hk2,
          insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ k (by dsimp; omega),
          insertPair_eq_first i _ _ _ ⟨k.val, by omega⟩ hk2]
      · by_cases hk3 : k.val = i.val + 1
        · rw [insertPair_eq_second ⟨i.val, by omega⟩ _ _ _ k hk3,
            insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ k (by dsimp; omega),
            insertPair_eq_second i _ _ _ ⟨k.val, by omega⟩ hk3]
        · by_cases hk4 : k.val < j.val + 2
          · rw [insertPair_gt ⟨i.val, by omega⟩ _ _ _ k (by dsimp; omega),
              insertPair_lt j _ _ _ ⟨k.val - 2, by omega⟩ (by dsimp; omega),
              insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ k hk4,
              insertPair_gt i _ _ _ ⟨k.val, by omega⟩ (by dsimp; omega)]
          · by_cases hk5 : k.val = j.val + 2
            · rw [insertPair_gt ⟨i.val, by omega⟩ _ _ _ k (by dsimp; omega),
                insertPair_eq_first j _ _ _ ⟨k.val - 2, by omega⟩ (by dsimp; omega),
                insertPair_eq_first ⟨j.val + 2, by omega⟩ _ _ _ k hk5]
            · by_cases hk6 : k.val = j.val + 3
              · rw [insertPair_gt ⟨i.val, by omega⟩ _ _ _ k (by dsimp; omega),
                  insertPair_eq_second j _ _ _ ⟨k.val - 2, by omega⟩ (by dsimp; omega),
                  insertPair_eq_second ⟨j.val + 2, by omega⟩ _ _ _ k hk6]
              · rw [insertPair_gt ⟨i.val, by omega⟩ _ _ _ k (by dsimp; omega),
                  insertPair_gt j _ _ _ ⟨k.val - 2, by omega⟩ (by dsimp; omega),
                  insertPair_gt ⟨j.val + 2, by omega⟩ _ _ _ k (by dsimp; omega),
                  insertPair_gt i _ _ _ ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
  apply LinearMap.ext; intro ψ; funext u
  dsimp [capOp]
  simp only [hins]
  ring

/-- **Disjoint Cap-Cup Right Slide (`capOp_cupOp_slide_right`):**
For `i ≤ j`, inserting a cup at `i` and capping at `j + 2` equals capping at `j` then inserting
a cup at `i`. -/
theorem capOp_cupOp_slide_right {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
    (capOp R A (m + 2) ⟨j.val + 2, by omega⟩).comp
        (cupOp R A (m + 2) ⟨i.val, by omega⟩) =
      (cupOp R A m i).comp (capOp R A m j) := by
  have hcomm : ∀ (a b : Fin 2) (v : Fin (m + 2) → Fin 2),
      deletePair ⟨i.val, by omega⟩ (insertPair ⟨j.val + 2, by omega⟩ a b v) =
        insertPair j a b (deletePair i v) := by
    intro a b v; funext k
    by_cases hk1 : k.val < i.val
    · rw [deletePair_lt ⟨i.val, by omega⟩ _ k hk1,
        insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ ⟨k.val, by omega⟩ (by dsimp; omega),
        insertPair_lt j _ _ _ k (by omega),
        deletePair_lt i v ⟨k.val, by omega⟩ hk1]
    · by_cases hk2 : k.val < j.val
      · rw [deletePair_ge ⟨i.val, by omega⟩ _ k (by dsimp; omega),
          insertPair_lt ⟨j.val + 2, by omega⟩ _ _ _ ⟨k.val + 2, by omega⟩ (by dsimp; omega),
          insertPair_lt j _ _ _ k hk2,
          deletePair_ge i v ⟨k.val, by omega⟩ (by dsimp; omega)]
      · by_cases hk3 : k.val = j.val
        · rw [deletePair_ge ⟨i.val, by omega⟩ _ k (by dsimp; omega),
            insertPair_eq_first ⟨j.val + 2, by omega⟩ _ _ _ ⟨k.val + 2, by omega⟩ (by dsimp; omega),
            insertPair_eq_first j _ _ _ k hk3]
        · by_cases hk4 : k.val = j.val + 1
          · rw [deletePair_ge ⟨i.val, by omega⟩ _ k (by dsimp; omega),
              insertPair_eq_second ⟨j.val + 2, by omega⟩ _ _ _ ⟨k.val + 2, by omega⟩ (by dsimp; omega),
              insertPair_eq_second j _ _ _ k hk4]
          · rw [deletePair_ge ⟨i.val, by omega⟩ _ k (by dsimp; omega),
              insertPair_gt ⟨j.val + 2, by omega⟩ _ _ _ ⟨k.val + 2, by omega⟩ (by dsimp; omega),
              insertPair_gt j _ _ _ k (by omega),
              deletePair_ge i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
            congr 1; apply Fin.ext; dsimp; omega
  apply LinearMap.ext; intro ψ; funext v
  dsimp [capOp, cupOp]
  have h0 : ∀ a b : Fin 2,
      (insertPair ⟨j.val + 2, by omega⟩ a b v) ⟨i.val, by omega⟩ = v ⟨i.val, by omega⟩ :=
    fun a b => insertPair_lt ⟨j.val + 2, by omega⟩ a b v ⟨i.val, by omega⟩ (by dsimp; omega)
  have h1 : ∀ a b : Fin 2,
      (insertPair ⟨j.val + 2, by omega⟩ a b v) ⟨i.val + 1, by omega⟩ = v ⟨i.val + 1, by omega⟩ :=
    fun a b => insertPair_lt ⟨j.val + 2, by omega⟩ a b v ⟨i.val + 1, by omega⟩ (by dsimp; omega)
  simp only [hcomm, h0, h1]
  ring

/-- **Disjoint Cap-Cup Left Slide (`capOp_cupOp_slide_left`):**
For `j ≤ i`, inserting a cup at `i + 2` and capping at `j` equals capping at `j` then inserting
a cup at `i`. -/
theorem capOp_cupOp_slide_left {m : ℕ} (i j : Fin (m + 1)) (hji : j.val ≤ i.val) :
    (capOp R A (m + 2) ⟨j.val, by omega⟩).comp
        (cupOp R A (m + 2) ⟨i.val + 2, by omega⟩) =
      (cupOp R A m i).comp (capOp R A m j) := by
  let j2 : Fin (m + 3) := ⟨j.val, by omega⟩
  let i2 : Fin (m + 3) := ⟨i.val + 2, by omega⟩
  have hcomm : ∀ (a b : Fin 2) (v : Fin (m + 2) → Fin 2),
      deletePair i2 (insertPair j2 a b v) =
        insertPair j a b (deletePair i v) := by
    intro a b v; funext k
    by_cases hk1 : k.val < j.val
    · rw [deletePair_lt i2 _ k (by dsimp [i2]; omega),
        insertPair_lt j2 _ _ _ ⟨k.val, by omega⟩ (by dsimp [j2]; exact hk1),
        insertPair_lt j _ _ _ k hk1,
        deletePair_lt i v ⟨k.val, by omega⟩ (by dsimp; omega)]
    · by_cases hk2 : k.val = j.val
      · rw [deletePair_lt i2 _ k (by dsimp [i2]; omega),
          insertPair_eq_first j2 _ _ _ ⟨k.val, by omega⟩ (by dsimp [j2]; exact hk2),
          insertPair_eq_first j _ _ _ k hk2]
      · by_cases hk3 : k.val = j.val + 1
        · rw [deletePair_lt i2 _ k (by dsimp [i2]; omega),
            insertPair_eq_second j2 _ _ _ ⟨k.val, by omega⟩ (by dsimp [j2]; exact hk3),
            insertPair_eq_second j _ _ _ k hk3]
        · by_cases hk4 : k.val < i.val + 2
          · rw [deletePair_lt i2 _ k hk4,
              insertPair_gt j2 _ _ _ ⟨k.val, by omega⟩ (by dsimp [j2]; omega),
              insertPair_gt j _ _ _ k (by omega),
              deletePair_lt i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
          · rw [deletePair_ge i2 _ k (by dsimp [i2]; omega),
              insertPair_gt j2 _ _ _ ⟨k.val + 2, by omega⟩ (by dsimp [j2]; omega),
              insertPair_gt j _ _ _ k (by omega),
              deletePair_ge i v ⟨k.val - 2, by omega⟩ (by dsimp; omega)]
            congr 1; apply Fin.ext; dsimp; omega
  apply LinearMap.ext; intro ψ; funext v
  dsimp [capOp, cupOp]
  have h0 : ∀ a b : Fin 2,
      (insertPair j2 a b v) ⟨i.val + 2, by omega⟩ = v ⟨i.val, by omega⟩ := by
    intro a b
    rw [insertPair_gt j2 a b v ⟨i.val + 2, by omega⟩ (by dsimp [j2]; omega)]; rfl
  have h1 : ∀ a b : Fin 2,
      (insertPair j2 a b v) ⟨i.val + 3, by omega⟩ = v ⟨i.val + 1, by omega⟩ := by
    intro a b
    rw [insertPair_gt j2 a b v ⟨i.val + 3, by omega⟩ (by dsimp [j2]; omega)]; rfl
  dsimp [j2, i2] at hcomm h0 h1
  simp only [hcomm, h0, h1]
  ring

/-- Geometric right-loop positive Reidemeister I curl on strand `i` of `m + 1` strands:
`cap_{i+1} ∘ₗ crossPos_i ∘ₗ cup_{i+1}`. -/
def geomCurlPos (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 1)) :=
  (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
    ((crossPosOp R A (m + 1) ⟨i.val, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩))

/-- Geometric right-loop negative Reidemeister I curl on strand `i` of `m + 1` strands:
`cap_{i+1} ∘ₗ crossNeg_i ∘ₗ cup_{i+1}`. -/
def geomCurlNeg (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 1)) :=
  (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
    ((crossNegOp R A (m + 1) ⟨i.val, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩))

/-- Geometric left-loop positive Reidemeister I curl on strand `i` of `m + 1` strands:
`cap_i ∘ₗ crossPos_{i+1} ∘ₗ cup_i`. -/
def geomCurlLeftPos (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 1)) :=
  (capOp R A (m + 1) ⟨i.val, by omega⟩).comp
    ((crossPosOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val, by omega⟩))

/-- Geometric left-loop negative Reidemeister I curl on strand `i` of `m + 1` strands:
`cap_i ∘ₗ crossNeg_{i+1} ∘ₗ cup_i`. -/
def geomCurlLeftNeg (m : ℕ) (i : Fin (m + 1)) : Module.End R (TensorSpace R 2 (m + 1)) :=
  (capOp R A (m + 1) ⟨i.val, by omega⟩).comp
    ((crossNegOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val, by omega⟩))

/-- **Framed Reidemeister I — Positive Right Curl (`geomCurlPos_eq`):**
For every `m : ℕ` and `i : Fin (m + 1)`, the positive curl acts by `(-A³) • id` (`twistPosOp`),
derived purely from `capOp_comp_cupOp` and the two planar snake identities! -/
theorem geomCurlPos_eq (m : ℕ) (i : Fin (m + 1)) :
    geomCurlPos R A m i = twistPosOp R A (m + 1) ⟨i.val, by omega⟩ := by
  have hAi := aVal_mul_aInv R A
  unfold geomCurlPos crossPosOp temperleyLiebOp twistPosOp
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp, LinearMap.comp_smul,
    LinearMap.id_comp]
  have h1 : (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩) =
      kauffmanLoop R A • LinearMap.id :=
    capOp_comp_cupOp R A (m + 1) ⟨i.val + 1, by omega⟩
  have h2 : (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (((cupOp R A (m + 1) ⟨i.val, by omega⟩).comp
          (capOp R A (m + 1) ⟨i.val, by omega⟩)).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)) = LinearMap.id := by
    change ((capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)).comp
      ((capOp R A (m + 1) ⟨i.val, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)) = LinearMap.id
    rw [snake_right_cap_cup R A m i, snake_left_cap_cup R A m i, LinearMap.id_comp]
  rw [h1, h2, smul_smul, ← add_smul]
  congr 1
  unfold kauffmanLoop curlPosScalar
  linear_combination -aInv R A * hAi

/-- **Framed Reidemeister I — Negative Right Curl (`geomCurlNeg_eq`):**
For every `m : ℕ` and `i : Fin (m + 1)`, the negative curl acts by `(-A⁻³) • id` (`twistNegOp`). -/
theorem geomCurlNeg_eq (m : ℕ) (i : Fin (m + 1)) :
    geomCurlNeg R A m i = twistNegOp R A (m + 1) ⟨i.val, by omega⟩ := by
  have hAi := aVal_mul_aInv R A
  unfold geomCurlNeg crossNegOp temperleyLiebOp twistNegOp
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp, LinearMap.comp_smul,
    LinearMap.id_comp]
  have h1 : (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩) =
      kauffmanLoop R A • LinearMap.id :=
    capOp_comp_cupOp R A (m + 1) ⟨i.val + 1, by omega⟩
  have h2 : (capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
      (((cupOp R A (m + 1) ⟨i.val, by omega⟩).comp
          (capOp R A (m + 1) ⟨i.val, by omega⟩)).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)) = LinearMap.id := by
    change ((capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)).comp
      ((capOp R A (m + 1) ⟨i.val, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)) = LinearMap.id
    rw [snake_right_cap_cup R A m i, snake_left_cap_cup R A m i, LinearMap.id_comp]
  rw [h1, h2, smul_smul, ← add_smul]
  congr 1
  unfold kauffmanLoop curlNegScalar
  linear_combination -aVal R A * hAi

/-- **Framed Reidemeister I — Positive Left Curl (`geomCurlLeftPos_eq`):**
Left-loop positive curl also acts by `(-A³) • id`. -/
theorem geomCurlLeftPos_eq (m : ℕ) (i : Fin (m + 1)) :
    geomCurlLeftPos R A m i = twistPosOp R A (m + 1) ⟨i.val, by omega⟩ := by
  have hAi := aVal_mul_aInv R A
  unfold geomCurlLeftPos crossPosOp temperleyLiebOp twistPosOp
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp, LinearMap.comp_smul,
    LinearMap.id_comp]
  have h1 := capOp_comp_cupOp R A (m + 1) ⟨i.val, by omega⟩
  have h2 : (capOp R A (m + 1) ⟨i.val, by omega⟩).comp
      (((cupOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
          (capOp R A (m + 1) ⟨i.val + 1, by omega⟩)).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)) = LinearMap.id := by
    change ((capOp R A (m + 1) ⟨i.val, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)).comp
      ((capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)) = LinearMap.id
    rw [snake_left_cap_cup R A m i, snake_right_cap_cup R A m i, LinearMap.id_comp]
  rw [h1, h2, smul_smul, ← add_smul]
  congr 1
  unfold kauffmanLoop curlPosScalar
  linear_combination -aInv R A * hAi

/-- **Framed Reidemeister I — Negative Left Curl (`geomCurlLeftNeg_eq`):**
Left-loop negative curl also acts by `(-A⁻³) • id`. -/
theorem geomCurlLeftNeg_eq (m : ℕ) (i : Fin (m + 1)) :
    geomCurlLeftNeg R A m i = twistNegOp R A (m + 1) ⟨i.val, by omega⟩ := by
  have hAi := aVal_mul_aInv R A
  unfold geomCurlLeftNeg crossNegOp temperleyLiebOp twistNegOp
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp, LinearMap.comp_smul,
    LinearMap.id_comp]
  have h1 := capOp_comp_cupOp R A (m + 1) ⟨i.val, by omega⟩
  have h2 : (capOp R A (m + 1) ⟨i.val, by omega⟩).comp
      (((cupOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
          (capOp R A (m + 1) ⟨i.val + 1, by omega⟩)).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)) = LinearMap.id := by
    change ((capOp R A (m + 1) ⟨i.val, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val + 1, by omega⟩)).comp
      ((capOp R A (m + 1) ⟨i.val + 1, by omega⟩).comp
        (cupOp R A (m + 1) ⟨i.val, by omega⟩)) = LinearMap.id
    rw [snake_left_cap_cup R A m i, snake_right_cap_cup R A m i, LinearMap.id_comp]
  rw [h1, h2, smul_smul, ← add_smul]
  congr 1
  unfold kauffmanLoop curlNegScalar
  linear_combination -aVal R A * hAi

/-- **Joyal–Street Ribbon Balancing Operator on `V ⊗ V` (`ribbonDoubleTwistTwo`):**
The balanced 2-strand ribbon twist `θ_{V ⊗ V} = (σ_0 ∘ σ_0) ∘ (θ_V ⊗ θ_V)` as in
`MathlibExt.BalancedCategory.twist_tensor` (`MathlibExt/Ribbon.lean`). -/
def ribbonDoubleTwistTwo : Module.End R (TensorSpace R 2 2) :=
  (crossPosOp R A 0 0 * crossPosOp R A 0 0) *
    (twistPosOp R A 2 ⟨0, by decide⟩ * twistPosOp R A 2 ⟨1, by decide⟩)

/-- **Ribbon Twist Naturality on the Singlet Cup (`ribbonDoubleTwistTwo_comp_cupOp`):**
`θ_{V ⊗ V} ∘ cup_0 = cup_0 = cup_0 ∘ θ_{𝟙}`: on the spin-`0` singlet channel `im(cup_0)`, the
double braiding `(σ_0)²` and the two single-strand twists `(-A³)² = A⁶` cancel to `+1 = θ_{𝟙}`! -/
theorem ribbonDoubleTwistTwo_comp_cupOp :
    (ribbonDoubleTwistTwo R A).comp (cupOp R A 0 0) = cupOp R A 0 0 := by
  have hAi := aVal_mul_aInv R A
  set e0 := temperleyLiebOp R A 0 0
  have he_cup : e0.comp (cupOp R A 0 0) = kauffmanLoop R A • cupOp R A 0 0 := by
    change (cupOp R A 0 0).comp ((capOp R A 0 0).comp (cupOp R A 0 0)) = _
    rw [capOp_comp_cupOp, LinearMap.comp_smul, LinearMap.comp_id]
  have hsq : crossPosOp R A 0 0 * crossPosOp R A 0 0 =
      aVal R A ^ 2 • LinearMap.id +
        (2 * aVal R A * aInv R A + aInv R A ^ 2 * kauffmanLoop R A) • e0 :=
    crossPosOp_sq R A 0 0
  unfold ribbonDoubleTwistTwo twistPosOp
  change ((crossPosOp R A 0 0 * crossPosOp R A 0 0).comp
      ((curlPosScalar R A • LinearMap.id).comp (curlPosScalar R A • LinearMap.id))).comp
        (cupOp R A 0 0) = cupOp R A 0 0
  rw [hsq]
  simp only [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.add_comp, LinearMap.id_comp,
    LinearMap.comp_id, he_cup, smul_add, smul_smul]
  rw [← add_smul]
  have hscalar :
      curlPosScalar R A * curlPosScalar R A * aVal R A ^ 2 +
        curlPosScalar R A * curlPosScalar R A *
          (2 * aVal R A * aInv R A + aInv R A ^ 2 * kauffmanLoop R A) *
            kauffmanLoop R A = 1 := by
    unfold curlPosScalar kauffmanLoop
    set d := aVal R A
    set di := aInv R A
    linear_combination
      (d ^ 9 * di - d ^ 8 + 2 * d ^ 7 * di ^ 3 + d ^ 5 * di ^ 5 +
        d ^ 4 * di ^ 4 + d ^ 3 * di ^ 3 + d ^ 2 * di ^ 2 + d * di + 1) * hAi
  rw [hscalar, one_smul]

/-- **Ribbon Twist Spin-`1` Triplet Eigenvalue (`ribbonDoubleTwistTwo_on_ker_cap`):**
On every symmetric spin-`1` vector `ψ ∈ ker(cap_0)`, `θ_{V ⊗ V}(ψ) = A⁸ • ψ`. -/
theorem ribbonDoubleTwistTwo_on_ker_cap (ψ : TensorSpace R 2 2)
    (hker : capOp R A 0 0 ψ = 0) :
    ribbonDoubleTwistTwo R A ψ = (aVal R A ^ 8) • ψ := by
  have hpos : crossPosOp R A 0 0 ψ = aVal R A • ψ := by
    unfold crossPosOp temperleyLiebOp
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply,
      LinearMap.comp_apply, hker, map_zero, smul_zero, add_zero]
  have ht : (twistPosOp R A 2 ⟨0, by decide⟩ * twistPosOp R A 2 ⟨1, by decide⟩) ψ =
      (aVal R A ^ 6) • ψ := by
    unfold twistPosOp curlPosScalar
    change (-(aVal R A ^ 3)) • ((-(aVal R A ^ 3)) • ψ) = _
    rw [smul_smul]
    congr 1; ring
  change crossPosOp R A 0 0 (crossPosOp R A 0 0
      ((twistPosOp R A 2 ⟨0, by decide⟩ * twistPosOp R A 2 ⟨1, by decide⟩) ψ)) = _
  rw [ht, map_smul, map_smul, hpos, map_smul, hpos, smul_smul, smul_smul]
  congr 1; ring

end IsotopyTheorems

/-! ## §3. Topological `FramedTangleCat`, `rtKauffmanFunctor`, & Closed Knot/Link Invariants -/

section FramedTangleCategory

/-- Boundary object of the unoriented framed tangle category: a finite sequence of `m : ℕ` points. -/
@[ext]
structure TangleBoundary where
  /-- Number of boundary tangle endpoints. -/
  strands : ℕ
  deriving DecidableEq

/-- Elementary horizontal slice generators of framed ribbon tangles from `a` strands to `b` strands. -/
inductive TangleSlice : ℕ → ℕ → Type
  /-- Adjacent cup creating strands `(i, i + 1)`. -/
  | cup (m : ℕ) (i : Fin (m + 1)) : TangleSlice m (m + 2)
  /-- Adjacent cap contracting strands `(i, i + 1)`. -/
  | cap (m : ℕ) (i : Fin (m + 1)) : TangleSlice (m + 2) m
  /-- Positive crossing of adjacent strands `(i, i + 1)`. -/
  | crossPos (m : ℕ) (i : Fin (m + 1)) : TangleSlice (m + 2) (m + 2)
  /-- Negative crossing of adjacent strands `(i, i + 1)`. -/
  | crossNeg (m : ℕ) (i : Fin (m + 1)) : TangleSlice (m + 2) (m + 2)
  /-- Positive `+1` framing twist on strand `i`. -/
  | twistPos (m : ℕ) (i : Fin m) : TangleSlice m m
  /-- Negative `-1` framing twist on strand `i`. -/
  | twistNeg (m : ℕ) (i : Fin m) : TangleSlice m m

/-- Free composable path of framed tangle slices from `a` strands to `b` strands. -/
inductive TangleWord : ℕ → ℕ → Type
  /-- Empty identity tangle word on `m` strands. -/
  | nil (m : ℕ) : TangleWord m m
  /-- Prepend an elementary slice `s : TangleSlice a b` before `w : TangleWord b c`. -/
  | cons {a b c : ℕ} (s : TangleSlice a b) (w : TangleWord b c) : TangleWord a c

/-- Single-slice `TangleWord`. -/
def TangleWord.single {a b : ℕ} (s : TangleSlice a b) : TangleWord a b :=
  TangleWord.cons s (TangleWord.nil b)

/-- Vertical stacking (concatenation) of composable tangle slice words. -/
def TangleWord.append {a b c : ℕ} : TangleWord a b → TangleWord b c → TangleWord a c
  | .nil _, w₂ => w₂
  | .cons s w₁, w₂ => .cons s (TangleWord.append w₁ w₂)

@[simp]
private lemma TangleWord.nil_append {a b : ℕ} (w : TangleWord a b) :
    TangleWord.append (.nil a) w = w := rfl

@[simp]
private lemma TangleWord.append_nil {a b : ℕ} (w : TangleWord a b) :
    TangleWord.append w (.nil b) = w := by
  induction w with
  | nil _ => rfl
  | cons s w ih => simp only [TangleWord.append, ih]

private lemma TangleWord.append_assoc {a b c d : ℕ}
    (w₁ : TangleWord a b) (w₂ : TangleWord b c) (w₃ : TangleWord c d) :
    TangleWord.append (TangleWord.append w₁ w₂) w₃ =
      TangleWord.append w₁ (TangleWord.append w₂ w₃) := by
  induction w₁ with
  | nil _ => rfl
  | cons s w₁ ih => simp only [TangleWord.append, ih]

/-- Signed writhe contribution of an elementary framed tangle slice (`±1` on crossings and framing
twists, `0` on cups and caps). -/
def TangleSlice.writhe {a b : ℕ} : TangleSlice a b → ℤ
  | .cup _ _ => 0
  | .cap _ _ => 0
  | .crossPos _ _ => 1
  | .crossNeg _ _ => -1
  | .twistPos _ _ => 1
  | .twistNeg _ _ => -1

/-- Total signed writhe of a tangle word. -/
def TangleWord.writhe {a b : ℕ} : TangleWord a b → ℤ
  | .nil _ => 0
  | .cons s w => s.writhe + w.writhe

/-- Writhe is additive under vertical tangle composition. -/
@[simp]
theorem TangleWord.writhe_append {a b c : ℕ} (w₁ : TangleWord a b) (w₂ : TangleWord b c) :
    (TangleWord.append w₁ w₂).writhe = w₁.writhe + w₂.writhe := by
  induction w₁ with
  | nil _ => simp [TangleWord.writhe]
  | cons s w₁ ih => simp only [TangleWord.append, TangleWord.writhe, ih, add_assoc]

/-- Right-whiskering of an elementary slice by `k` spectator strands (`s ↦ s ⊗ id_k`). -/
def TangleSlice.whiskerRight (k : ℕ) {a b : ℕ} : TangleSlice a b → TangleSlice (a + k) (b + k)
  | .cup m i =>
    have h : (m + k) + 2 = (m + 2) + k := by omega
    h ▸ .cup (m + k) ⟨i.val, by omega⟩
  | .cap m i =>
    have h : (m + k) + 2 = (m + 2) + k := by omega
    h ▸ .cap (m + k) ⟨i.val, by omega⟩
  | .crossPos m i =>
    have h : (m + k) + 2 = (m + 2) + k := by omega
    h ▸ .crossPos (m + k) ⟨i.val, by omega⟩
  | .crossNeg m i =>
    have h : (m + k) + 2 = (m + 2) + k := by omega
    h ▸ .crossNeg (m + k) ⟨i.val, by omega⟩
  | .twistPos m i => .twistPos (m + k) ⟨i.val, by omega⟩
  | .twistNeg m i => .twistNeg (m + k) ⟨i.val, by omega⟩

/-- Right-whiskering of a tangle word by `k` spectator strands (`w ↦ w ⊗ id_k`). -/
def TangleWord.whiskerRight (k : ℕ) {a b : ℕ} : TangleWord a b → TangleWord (a + k) (b + k)
  | .nil m => .nil (m + k)
  | .cons s w => .cons (s.whiskerRight k) (w.whiskerRight k)

/-- Left-whiskering of an elementary slice by `k` spectator strands (`s ↦ id_k ⊗ s`). -/
def TangleSlice.whiskerLeft (k : ℕ) {a b : ℕ} : TangleSlice a b → TangleSlice (k + a) (k + b)
  | .cup m i =>
    have h : k + (m + 2) = (k + m) + 2 := by omega
    h ▸ .cup (k + m) ⟨k + i.val, by omega⟩
  | .cap m i =>
    have h : (k + m) + 2 = k + (m + 2) := by omega
    h ▸ .cap (k + m) ⟨k + i.val, by omega⟩
  | .crossPos m i =>
    have h : (k + m) + 2 = k + (m + 2) := by omega
    h ▸ .crossPos (k + m) ⟨k + i.val, by omega⟩
  | .crossNeg m i =>
    have h : (k + m) + 2 = k + (m + 2) := by omega
    h ▸ .crossNeg (k + m) ⟨k + i.val, by omega⟩
  | .twistPos m i => .twistPos (k + m) ⟨k + i.val, by omega⟩
  | .twistNeg m i => .twistNeg (k + m) ⟨k + i.val, by omega⟩

/-- Free category on framed tangle slice words (`FreeTangleCat`). -/
abbrev FreeTangleCat : Type := TangleBoundary

instance : Category FreeTangleCat where
  Hom X Y := TangleWord X.strands Y.strands
  id X := TangleWord.nil X.strands
  comp f g := TangleWord.append f g
  id_comp f := TangleWord.nil_append f
  comp_id f := TangleWord.append_nil f
  assoc f g h := TangleWord.append_assoc f g h

/-- **Elementary Framed-Tangle Isotopy Relations (`FramedTangleRel`):**
Purely topological generating relations on `FreeTangleCat` (planar right/left snakes, Reidemeister II,
Reidemeister III, far crossing commutation, disjoint cup/cap slides, framed Reidemeister I right/left
curls, and framing-twist inverses). -/
inductive FramedTangleRel : HomRel FreeTangleCat
  /-- Right planar snake: `cup_i ≫ cap_{i+1} ~ id`. -/
  | snakeRight (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 1⟩) (Y := ⟨m + 1⟩)
        (.cons (.cup (m + 1) ⟨i.val, by omega⟩)
          (.cons (.cap (m + 1) ⟨i.val + 1, by omega⟩) (.nil (m + 1))))
        (.nil (m + 1))
  /-- Left planar snake: `cup_{i+1} ≫ cap_i ~ id`. -/
  | snakeLeft (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 1⟩) (Y := ⟨m + 1⟩)
        (.cons (.cup (m + 1) ⟨i.val + 1, by omega⟩)
          (.cons (.cap (m + 1) ⟨i.val, by omega⟩) (.nil (m + 1))))
        (.nil (m + 1))
  /-- Reidemeister II (+ then -): `crossPos_i ≫ crossNeg_i ~ id`. -/
  | r2PosNeg (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 2⟩) (Y := ⟨m + 2⟩)
        (.cons (.crossPos m i) (.cons (.crossNeg m i) (.nil (m + 2))))
        (.nil (m + 2))
  /-- Reidemeister II (- then +): `crossNeg_i ≫ crossPos_i ~ id`. -/
  | r2NegPos (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 2⟩) (Y := ⟨m + 2⟩)
        (.cons (.crossNeg m i) (.cons (.crossPos m i) (.nil (m + 2))))
        (.nil (m + 2))
  /-- Reidemeister III (Yang–Baxter): `σ_i ≫ σ_{i+1} ≫ σ_i ~ σ_{i+1} ≫ σ_i ≫ σ_{i+1}`. -/
  | r3Braid (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 3⟩) (Y := ⟨m + 3⟩)
        (.cons (.crossPos (m + 1) ⟨i.val, by omega⟩)
          (.cons (.crossPos (m + 1) ⟨i.val + 1, by omega⟩)
            (.cons (.crossPos (m + 1) ⟨i.val, by omega⟩) (.nil (m + 3)))))
        (.cons (.crossPos (m + 1) ⟨i.val + 1, by omega⟩)
          (.cons (.crossPos (m + 1) ⟨i.val, by omega⟩)
            (.cons (.crossPos (m + 1) ⟨i.val + 1, by omega⟩) (.nil (m + 3)))))
  /-- Far crossing commutation (`i + 2 ≤ j`). -/
  | crossComm {m : ℕ} (i j : Fin (m + 1)) (hij : i.val + 2 ≤ j.val) :
      FramedTangleRel (X := ⟨m + 2⟩) (Y := ⟨m + 2⟩)
        (.cons (.crossPos m i) (.cons (.crossPos m j) (.nil (m + 2))))
        (.cons (.crossPos m j) (.cons (.crossPos m i) (.nil (m + 2))))
  /-- Disjoint cup-cup level exchange (`i ≤ j`). -/
  | cupCupSlide {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
      FramedTangleRel (X := ⟨m⟩) (Y := ⟨m + 4⟩)
        (.cons (.cup m i) (.cons (.cup (m + 2) ⟨j.val + 2, by omega⟩) (.nil (m + 4))))
        (.cons (.cup m j) (.cons (.cup (m + 2) ⟨i.val, by omega⟩) (.nil (m + 4))))
  /-- Disjoint cap-cap level exchange (`i ≤ j`). -/
  | capCapSlide {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
      FramedTangleRel (X := ⟨m + 4⟩) (Y := ⟨m⟩)
        (.cons (.cap (m + 2) ⟨i.val, by omega⟩) (.cons (.cap m j) (.nil m)))
        (.cons (.cap (m + 2) ⟨j.val + 2, by omega⟩) (.cons (.cap m i) (.nil m)))
  /-- Disjoint cup-cap right slide (`i ≤ j`). -/
  | capCupSlideRight {m : ℕ} (i j : Fin (m + 1)) (hij : i.val ≤ j.val) :
      FramedTangleRel (X := ⟨m + 2⟩) (Y := ⟨m + 2⟩)
        (.cons (.cup (m + 2) ⟨i.val, by omega⟩)
          (.cons (.cap (m + 2) ⟨j.val + 2, by omega⟩) (.nil (m + 2))))
        (.cons (.cap m j) (.cons (.cup m i) (.nil (m + 2))))
  /-- Disjoint cup-cap left slide (`j ≤ i`). -/
  | capCupSlideLeft {m : ℕ} (i j : Fin (m + 1)) (hji : j.val ≤ i.val) :
      FramedTangleRel (X := ⟨m + 2⟩) (Y := ⟨m + 2⟩)
        (.cons (.cup (m + 2) ⟨i.val + 2, by omega⟩)
          (.cons (.cap (m + 2) ⟨j.val, by omega⟩) (.nil (m + 2))))
        (.cons (.cap m j) (.cons (.cup m i) (.nil (m + 2))))
  /-- Framed Reidemeister I (+ right curl = `twistPos`). -/
  | r1CurlPos (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 1⟩) (Y := ⟨m + 1⟩)
        (.cons (.cup (m + 1) ⟨i.val + 1, by omega⟩)
          (.cons (.crossPos (m + 1) ⟨i.val, by omega⟩)
            (.cons (.cap (m + 1) ⟨i.val + 1, by omega⟩) (.nil (m + 1)))))
        (.cons (.twistPos (m + 1) ⟨i.val, by omega⟩) (.nil (m + 1)))
  /-- Framed Reidemeister I (- right curl = `twistNeg`). -/
  | r1CurlNeg (m : ℕ) (i : Fin (m + 1)) :
      FramedTangleRel (X := ⟨m + 1⟩) (Y := ⟨m + 1⟩)
        (.cons (.cup (m + 1) ⟨i.val + 1, by omega⟩)
          (.cons (.crossNeg (m + 1) ⟨i.val, by omega⟩)
            (.cons (.cap (m + 1) ⟨i.val + 1, by omega⟩) (.nil (m + 1)))))
        (.cons (.twistNeg (m + 1) ⟨i.val, by omega⟩) (.nil (m + 1)))
  /-- Framing twist inverse (+ then -). -/
  | twistPosNeg (m : ℕ) (i : Fin m) :
      FramedTangleRel (X := ⟨m⟩) (Y := ⟨m⟩)
        (.cons (.twistPos m i) (.cons (.twistNeg m i) (.nil m)))
        (.nil m)
  /-- Framing twist inverse (- then +). -/
  | twistNegPos (m : ℕ) (i : Fin m) :
      FramedTangleRel (X := ⟨m⟩) (Y := ⟨m⟩)
        (.cons (.twistNeg m i) (.cons (.twistPos m i) (.nil m)))
        (.nil m)

/-- **Framed Tangle Category (`FramedTangleCat`):**
Quotient category of `FreeTangleCat` modulo the congruence generated by `FramedTangleRel`. -/
abbrev FramedTangleCat : Type := CategoryTheory.Quotient FramedTangleRel

/-- Canonical quotient projection functor `FreeTangleCat ⥤ FramedTangleCat`. -/
def toFramedTangleCat : FreeTangleCat ⥤ FramedTangleCat :=
  CategoryTheory.Quotient.functor FramedTangleRel

/-- Every generating framed-tangle isotopy relation preserves signed writhe on the nose. -/
theorem FramedTangleRel.writhe_eq {X Y : FreeTangleCat} {f g : X ⟶ Y}
    (h : FramedTangleRel f g) :
    TangleWord.writhe f = TangleWord.writhe g := by
  cases h <;> rfl

/-- Evaluate an elementary tangle slice as an `R`-linear map `(R²)^{⊗ a} →ₗ[R] (R²)^{⊗ b}`. -/
def evalSlice (R : Type u) [CommRing R] (A : Rˣ) {a b : ℕ} :
    TangleSlice a b → (TensorSpace R 2 a →ₗ[R] TensorSpace R 2 b)
  | .cup m i => cupOp R A m i
  | .cap m i => capOp R A m i
  | .crossPos m i => crossPosOp R A m i
  | .crossNeg m i => crossNegOp R A m i
  | .twistPos m i => twistPosOp R A m i
  | .twistNeg m i => twistNegOp R A m i

/-- Evaluate a composable `TangleWord a b` in diagram order (`cons s w ↦ evalWord w ∘ₗ evalSlice s`). -/
def evalWord (R : Type u) [CommRing R] (A : Rˣ) {a b : ℕ} :
    TangleWord a b → (TensorSpace R 2 a →ₗ[R] TensorSpace R 2 b)
  | .nil _ => LinearMap.id
  | .cons s w => (evalWord R A w).comp (evalSlice R A s)

/-- `evalWord` sends vertical stacking `append w₁ w₂` to `evalWord w₂ ∘ₗ evalWord w₁`. -/
@[simp]
theorem evalWord_append (R : Type u) [CommRing R] (A : Rˣ) {a b c : ℕ}
    (w₁ : TangleWord a b) (w₂ : TangleWord b c) :
    evalWord R A (TangleWord.append w₁ w₂) = (evalWord R A w₂).comp (evalWord R A w₁) := by
  induction w₁ with
  | nil _ => simp [TangleWord.append, evalWord]
  | cons s w₁ ih =>
    simp only [TangleWord.append, evalWord, ih, LinearMap.comp_assoc]

/-- Right-whiskering an endomorphism tangle word `w : TangleWord m m` by `k` spectator strands
intertwines with `endWhiskerRightAlg R 2 m k` on `(R²)^{⊗ (m + k)}`! -/
theorem evalWord_whiskerRight_end (R : Type u) [CommRing R] (A : Rˣ) {m : ℕ} (k : ℕ)
    (w : TangleWord m m) (hslice : ∀ {a b : ℕ} (s : TangleSlice a b) (uL : Fin b → Fin 2)
      (uR : Fin k → Fin 2) (φ : TensorSpace R 2 (a + k)),
      evalSlice R A (s.whiskerRight k) φ (spliceVec uL uR) =
        evalSlice R A s (fun uL' => φ (spliceVec uL' uR)) uL) :
    evalWord R A (w.whiskerRight k) = endWhiskerRightAlg R 2 m k (evalWord R A w) := by
  apply LinearMap.ext; intro φ; funext v
  have gen : ∀ {a b : ℕ} (w' : TangleWord a b) (φ' : TensorSpace R 2 (a + k))
      (uL : Fin b → Fin 2) (uR : Fin k → Fin 2),
      evalWord R A (w'.whiskerRight k) φ' (spliceVec uL uR) =
        evalWord R A w' (fun uL' => φ' (spliceVec uL' uR)) uL := by
    intro a b w'
    induction w' with
    | nil _ => intros; rfl
    | cons s w' ih =>
      intro φ' uL uR
      dsimp [TangleWord.whiskerRight, evalWord]
      rw [ih]
      exact congrArg (fun g => evalWord R A w' g uL) (funext fun uM => hslice s uM uR φ')
  have key := gen w φ (prefixVec v) (suffixVec v)
  rw [spliceVec_prefix_suffix_pub] at key
  exact key
where
  spliceVec_prefix_suffix_pub {d a b : ℕ} (x : Fin (a + b) → Fin d) :
      spliceVec (prefixVec x) (suffixVec x) = x := by
    funext idx; dsimp [spliceVec, prefixVec, suffixVec]
    split_ifs with h
    · rfl
    · congr 1; apply Fin.ext; dsimp; omega

/-- Spin-`1/2` evaluation functor `FreeTangleCat ⥤ ModuleCat.{u} R` prior to quotienting. -/
def rtFreeFunctor (R : Type u) [CommRing R] (A : Rˣ) : FreeTangleCat ⥤ ModuleCat.{u} R where
  obj X := ModuleCat.of R (TensorSpace R 2 X.strands)
  map f := ModuleCat.ofHom (evalWord R A f)
  map_id _ := ModuleCat.ofHom_id
  map_comp f g := by
    change ModuleCat.ofHom (evalWord R A (TangleWord.append f g)) = _
    rw [evalWord_append, ModuleCat.ofHom_comp]

/-- **Main Well-Definedness Theorem (`evalWord_respects_FramedTangleRel`):**
Every generating topological relation in `FramedTangleRel` (planar snakes, R2, R3, far crossing
commutation, disjoint cup/cap slides, framed R1 curls, and framing-twist inverses) holds on the
nose under `evalWord R A` over any `[CommRing R]`. -/
theorem evalWord_respects_FramedTangleRel (R : Type u) [CommRing R] (A : Rˣ)
    {X Y : FreeTangleCat} {f g : X ⟶ Y} (h : FramedTangleRel f g) :
    evalWord R A f = evalWord R A g := by
  cases h with
  | snakeRight m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact snake_right_cap_cup R A m i
  | snakeLeft m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact snake_left_cap_cup R A m i
  | r2PosNeg m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact crossNegOp_comp_crossPosOp R A m i
  | r2NegPos m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact crossPosOp_comp_crossNegOp R A m i
  | r3Braid m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    have hb := crossPosOp_braid R A m i
    simpa only [Module.End.mul_eq_comp, LinearMap.comp_assoc] using hb
  | crossComm i j hij =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact (crossPosOp_commute R A i j hij).symm
  | cupCupSlide i j hij =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact cupOp_cupOp_slide R A i j hij
  | capCapSlide i j hij =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact capOp_capOp_slide R A i j hij
  | capCupSlideRight i j hij =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact capOp_cupOp_slide_right R A i j hij
  | capCupSlideLeft i j hji =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact capOp_cupOp_slide_left R A i j hji
  | r1CurlPos m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact geomCurlPos_eq R A m i
  | r1CurlNeg m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact geomCurlNeg_eq R A m i
  | twistPosNeg m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp, twistPosOp, twistNegOp]
    rw [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.id_comp, smul_smul,
      mul_comm, curlPosScalar_mul_curlNegScalar, one_smul]
  | twistNegPos m i =>
    simp only [evalWord, evalSlice, LinearMap.id_comp, twistPosOp, twistNegOp]
    rw [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.id_comp, smul_smul,
      curlPosScalar_mul_curlNegScalar, one_smul]

/-- **Spin-`1/2` Reshetikhin–Turaev / Kauffman Tangle Functor (`rtKauffmanFunctor`):**
Descends `rtFreeFunctor R A` cleanly to the quotient category `FramedTangleCat ⥤ ModuleCat.{u} R`
over any commutative ring `[CommRing R]` and unit `A : Rˣ`. -/
def rtKauffmanFunctor (R : Type u) [CommRing R] (A : Rˣ) :
    FramedTangleCat ⥤ ModuleCat.{u} R :=
  CategoryTheory.Quotient.lift FramedTangleRel (rtFreeFunctor R A)
    (fun _ _ _ _ h => congrArg ModuleCat.ofHom (evalWord_respects_FramedTangleRel R A h))

/-- Factorization of `rtFreeFunctor` through `toFramedTangleCat ⋙ rtKauffmanFunctor`. -/
theorem rtKauffmanFunctor_comp_quotient (R : Type u) [CommRing R] (A : Rˣ) :
    toFramedTangleCat ⋙ rtKauffmanFunctor R A = rtFreeFunctor R A :=
  CategoryTheory.Quotient.lift_spec FramedTangleRel (rtFreeFunctor R A) _

/-- Map of a tangle word in `FramedTangleCat` under `rtKauffmanFunctor` evaluates to
`ModuleCat.ofHom (evalWord R A w)`. -/
@[simp]
theorem rtKauffmanFunctor_map_quotient (R : Type u) [CommRing R] (A : Rˣ)
    {X Y : FreeTangleCat} (w : X ⟶ Y) :
    (rtKauffmanFunctor R A).map (toFramedTangleCat.map w) =
      ModuleCat.ofHom (evalWord R A w) := rfl

/-- Extract the ground-ring scalar in `R` from an endomorphism of `ModuleCat.of R (TensorSpace R 2 0)`
(`(R²)^{⊗ 0} ≅ R`). -/
def evalZeroModuleEnd (R : Type u) [CommRing R]
    (F : ModuleCat.of R (TensorSpace R 2 0) ⟶ ModuleCat.of R (TensorSpace R 2 0)) : R :=
  F.hom (fun _ => 1) Fin.elim0

private lemma tensorSpace_zero_eq_smul (R : Type u) [CommRing R] (φ : TensorSpace R 2 0) :
    φ = (φ Fin.elim0) • (fun _ => (1 : R)) := by
  funext v
  have hv : v = Fin.elim0 := funext fun x => Fin.elim0 x
  rw [hv, Pi.smul_apply, smul_eq_mul, mul_one]

/-- Boundary object with `m` tangle endpoints in `FreeTangleCat`. -/
abbrev freeBdry (m : ℕ) : FreeTangleCat := ⟨m⟩

/-- Boundary object with `m` tangle endpoints in the quotient category `FramedTangleCat`. -/
abbrev tangleBdry (m : ℕ) : FramedTangleCat := toFramedTangleCat.obj (freeBdry m)

/-- **Kauffman Bracket of a Closed Framed Tangle (`closedTangleBracket`):**
Evaluates any closed `tangleBdry 0 ⟶ tangleBdry 0` morphism in `FramedTangleCat` to its invariant
scalar in `R`. -/
def closedTangleBracket (R : Type u) [CommRing R] (A : Rˣ)
    (T : tangleBdry 0 ⟶ tangleBdry 0) : R :=
  evalZeroModuleEnd R ((rtKauffmanFunctor R A).map T)

/-- Empty `0 → 0` tangle has Kauffman bracket `1`. -/
@[simp]
theorem closedTangleBracket_id (R : Type u) [CommRing R] (A : Rˣ) :
    closedTangleBracket R A (𝟙 (tangleBdry 0)) = 1 := by
  unfold closedTangleBracket evalZeroModuleEnd
  rw [CategoryTheory.Functor.map_id]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- **Multiplicativity Under Disjoint Tangle Stacking (`closedTangleBracket_comp`):**
Composing two closed `0 → 0` tangles in `FramedTangleCat` multiplies their Kauffman brackets in `R`. -/
theorem closedTangleBracket_comp (R : Type u) [CommRing R] (A : Rˣ)
    (T₁ T₂ : tangleBdry 0 ⟶ tangleBdry 0) :
    closedTangleBracket R A (T₁ ≫ T₂) =
      closedTangleBracket R A T₁ * closedTangleBracket R A T₂ := by
  unfold closedTangleBracket evalZeroModuleEnd
  rw [CategoryTheory.Functor.map_comp]
  set f₁ := ((rtKauffmanFunctor R A).map T₁).hom
  set f₂ := ((rtKauffmanFunctor R A).map T₂).hom
  change f₂ (f₁ (fun _ => 1)) Fin.elim0 = f₁ (fun _ => 1) Fin.elim0 * f₂ (fun _ => 1) Fin.elim0
  conv_lhs => rw [tensorSpace_zero_eq_smul R (f₁ (fun _ => 1))]
  rw [map_smul, Pi.smul_apply, smul_eq_mul]
  rfl

/-- **Writhe-Normalized Ambient-Isotopy Link Bracket (`jonesClosedWordBracket`):**
`(-A³)^{-writhe(w)} * ⟨w⟩` for a closed tangle word `w : TangleWord 0 0` over `[CommRing R]`. -/
def jonesClosedWordBracket (R : Type u) [CommRing R] (A : Rˣ) (w : TangleWord 0 0) : R :=
  (((curlUnit R A ^ (-w.writhe) : Rˣ)) : R) *
    closedTangleBracket R A (toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) w)

/-- **Ambient Isotopy Invariance Under FramedTangleRel (`jonesClosedWordBracket_eq_of_rel`):**
Any two closed words related by `FramedTangleRel` have equal writhe-normalized Jones brackets. -/
theorem jonesClosedWordBracket_eq_of_rel (R : Type u) [CommRing R] (A : Rˣ)
    {w₁ w₂ : TangleWord 0 0} (h : FramedTangleRel (X := freeBdry 0) (Y := freeBdry 0) w₁ w₂) :
    jonesClosedWordBracket R A w₁ = jonesClosedWordBracket R A w₂ := by
  unfold jonesClosedWordBracket toFramedTangleCat
  rw [h.writhe_eq, CategoryTheory.Quotient.sound FramedTangleRel h]

/-- **Full R1 Ambient Isotopy Invariance (`jones_unoriented_r1_invariance`):**
Inserting a positive geometric Reidemeister I curl `geomCurlPos` inside any tangle evaluation
multiplies the unnormalized operator by `-A³` while increasing writhe by `+1`, leaving the
writhe-normalized operator `(-A³)^{-(w + 1)} • (geomCurlPos ∘ F) = (-A³)^{-w} • F` strictly
invariant! -/
theorem jones_unoriented_r1_pos_invariance (R : Type u) [CommRing R] (A : Rˣ)
    (m : ℕ) (i : Fin (m + 1)) (w : ℤ) (F : Module.End R (TensorSpace R 2 (m + 1))) :
    (((curlUnit R A ^ (-(w + 1)) : Rˣ)) : R) • ((geomCurlPos R A m i).comp F) =
      (((curlUnit R A ^ (-w) : Rˣ)) : R) • F := by
  rw [geomCurlPos_eq]
  unfold twistPosOp
  rw [LinearMap.smul_comp, LinearMap.id_comp, smul_smul]
  congr 1
  have hz : -(w + 1) = -w + (-1 : ℤ) := by omega
  rw [hz, zpow_add, zpow_neg_one, Units.val_mul, curlUnit_inv_val, mul_assoc,
    mul_comm (curlNegScalar R A) (curlPosScalar R A), curlPosScalar_mul_curlNegScalar, mul_one]

/-- **Full Negative R1 Ambient Isotopy Invariance (`jones_unoriented_r1_neg_invariance`):**
Inserting a negative geometric Reidemeister I curl `geomCurlNeg` shifts writhe by `-1` and leaves
the writhe-normalized operator strictly invariant. -/
theorem jones_unoriented_r1_neg_invariance (R : Type u) [CommRing R] (A : Rˣ)
    (m : ℕ) (i : Fin (m + 1)) (w : ℤ) (F : Module.End R (TensorSpace R 2 (m + 1))) :
    (((curlUnit R A ^ (-(w - 1)) : Rˣ)) : R) • ((geomCurlNeg R A m i).comp F) =
      (((curlUnit R A ^ (-w) : Rˣ)) : R) • F := by
  rw [geomCurlNeg_eq]
  unfold twistNegOp
  rw [LinearMap.smul_comp, LinearMap.id_comp, smul_smul]
  congr 1
  have hz : -(w - 1) = -w + (1 : ℤ) := by omega
  rw [hz, zpow_add, zpow_one, Units.val_mul, curlUnit_val, mul_assoc,
    curlPosScalar_mul_curlNegScalar, mul_one]

/-! ### Explicit Closed Knot & Link Evaluations Over `[CommRing R]` -/

/-- Closed unknot tangle word `cup_0 ≫ cap_0 : 0 → 2 → 0`. -/
def unknotWord : TangleWord 0 0 :=
  .cons (.cup 0 0) (.cons (.cap 0 0) (.nil 0))

/-- Closed unknot morphism in `FramedTangleCat`. -/
def unknotTangle : tangleBdry 0 ⟶ tangleBdry 0 :=
  toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) unknotWord

/-- **Unknot Kauffman Bracket (`closedTangleBracket_unknot`):**
`⟨unknot⟩ = -A² - A⁻²` (`kauffmanLoop R A`) over any `[CommRing R]`. -/
theorem closedTangleBracket_unknot (R : Type u) [CommRing R] (A : Rˣ) :
    closedTangleBracket R A unknotTangle = kauffmanLoop R A := by
  unfold closedTangleBracket unknotTangle unknotWord evalZeroModuleEnd
  rw [rtKauffmanFunctor_map_quotient]
  change ((LinearMap.id.comp (capOp R A 0 0)).comp (cupOp R A 0 0)) (fun _ => 1) Fin.elim0 = _
  rw [LinearMap.id_comp, capOp_comp_cupOp]
  simp only [LinearMap.smul_apply, LinearMap.id_apply, Pi.smul_apply, smul_eq_mul, mul_one]

/-- Iterated `n`-component unlink morphism in `FramedTangleCat`. -/
def unlinkTangle : ℕ → (tangleBdry 0 ⟶ tangleBdry 0)
  | 0 => 𝟙 (tangleBdry 0)
  | n + 1 => unknotTangle ≫ unlinkTangle n

/-- **`n`-Component Unlink Bracket (`closedTangleBracket_unlink`):**
`⟨unlink n⟩ = (-A² - A⁻²)^n` over any `[CommRing R]`. -/
theorem closedTangleBracket_unlink (R : Type u) [CommRing R] (A : Rˣ) (n : ℕ) :
    closedTangleBracket R A (unlinkTangle n) = kauffmanLoop R A ^ n := by
  induction n with
  | zero => simp [unlinkTangle]
  | succ m ih =>
    rw [unlinkTangle, closedTangleBracket_comp, closedTangleBracket_unknot, ih, pow_succ']

/-- Rainbow 2-braid closure linear functional `Module.End R (TensorSpace R 2 4) →ₗ[R] R` closing
4 strands via nested cups `cup_0 ≫ cup_1` and nested caps `cap_1 ≫ cap_0`. -/
def rainbowCloseFour (R : Type u) [CommRing R] (A : Rˣ)
    (F : Module.End R (TensorSpace R 2 4)) : R :=
  (((capOp R A 0 0).comp (capOp R A 2 ⟨1, by decide⟩)).comp
    (F.comp ((cupOp R A 2 ⟨1, by decide⟩).comp (cupOp R A 0 0)))) (fun _ => 1) Fin.elim0

/-- Rainbow closure is `R`-linear in the 4-strand operator `F`. -/
lemma rainbowCloseFour_add (R : Type u) [CommRing R] (A : Rˣ)
    (F G : Module.End R (TensorSpace R 2 4)) :
    rainbowCloseFour R A (F + G) = rainbowCloseFour R A F + rainbowCloseFour R A G := by
  unfold rainbowCloseFour
  simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.add_apply, Pi.add_apply]

/-- Rainbow closure is `R`-homogeneous in the 4-strand operator `F`. -/
lemma rainbowCloseFour_smul (R : Type u) [CommRing R] (A : Rˣ)
    (c : R) (F : Module.End R (TensorSpace R 2 4)) :
    rainbowCloseFour R A (c • F) = c * rainbowCloseFour R A F := by
  unfold rainbowCloseFour
  simp only [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.smul_apply,
    Pi.smul_apply, smul_eq_mul]

/-- Rainbow closure of `1 : End((R²)⁴)` equals `δ² = A⁴ + 2 + A⁻⁴` (2-component unlink). -/
theorem rainbowCloseFour_one (R : Type u) [CommRing R] (A : Rˣ) :
    rainbowCloseFour R A 1 = kauffmanLoop R A ^ 2 := by
  unfold rainbowCloseFour
  have h1 : (capOp R A 2 ⟨1, by decide⟩).comp (cupOp R A 2 ⟨1, by decide⟩) =
      kauffmanLoop R A • LinearMap.id := capOp_comp_cupOp R A 2 ⟨1, by decide⟩
  have h0 : (capOp R A 0 0).comp (cupOp R A 0 0) =
      kauffmanLoop R A • LinearMap.id := capOp_comp_cupOp R A 0 0
  change ((capOp R A 0 0).comp
      (((capOp R A 2 ⟨1, by decide⟩).comp (cupOp R A 2 ⟨1, by decide⟩)).comp
        (cupOp R A 0 0))) (fun _ => 1) Fin.elim0 = _
  rw [h1, LinearMap.smul_comp, LinearMap.id_comp, LinearMap.comp_smul, h0]
  simp only [LinearMap.smul_apply, LinearMap.id_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- Rainbow closure of `e_0 = temperleyLiebOp R A 2 0` equals `δ` (1-component unknot via the two
planar snake identities!). -/
theorem rainbowCloseFour_temperleyLiebZero (R : Type u) [CommRing R] (A : Rˣ) :
    rainbowCloseFour R A (temperleyLiebOp R A 2 0) = kauffmanLoop R A := by
  unfold rainbowCloseFour temperleyLiebOp
  change ((capOp R A 0 0).comp
      (((capOp R A 2 ⟨1, by decide⟩).comp (cupOp R A 2 ⟨0, by decide⟩)).comp
        (((capOp R A 2 ⟨0, by decide⟩).comp (cupOp R A 2 ⟨1, by decide⟩)).comp
          (cupOp R A 0 0)))) (fun _ => 1) Fin.elim0 = _
  rw [snake_right_cap_cup R A 1 ⟨0, by decide⟩, snake_left_cap_cup R A 1 ⟨0, by decide⟩,
    LinearMap.id_comp, LinearMap.id_comp, capOp_comp_cupOp R A 0 0]
  simp only [LinearMap.smul_apply, LinearMap.id_apply, Pi.smul_apply, smul_eq_mul, mul_one]

/-- Closed tangle word wrapping a 4-strand braid word `b : TangleWord 4 4` inside the rainbow
cup-cap closure `0 → 2 → 4 → 4 → 2 → 0`. -/
def closeFourWord (b : TangleWord 4 4) : TangleWord 0 0 :=
  TangleWord.append
    (.cons (.cup 0 0) (.cons (.cup 2 ⟨1, by decide⟩) (.nil 4)))
    (TangleWord.append b
      (.cons (.cap 2 ⟨1, by decide⟩) (.cons (.cap 0 0) (.nil 0))))

/-- `closedTangleBracket` of `closeFourWord b` equals `rainbowCloseFour R A (evalWord R A b)`. -/
theorem closedTangleBracket_closeFourWord (R : Type u) [CommRing R] (A : Rˣ)
    (b : TangleWord 4 4) :
    closedTangleBracket R A
        (toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) (closeFourWord b)) =
      rainbowCloseFour R A (evalWord R A b) := by
  unfold closedTangleBracket closeFourWord evalZeroModuleEnd rainbowCloseFour
  rw [rtKauffmanFunctor_map_quotient, evalWord_append, evalWord_append]
  simp only [evalWord, evalSlice, LinearMap.id_comp, LinearMap.comp_assoc]
  rfl

/-- Positive Hopf link closed tangle word `closeFourWord (σ_0 ≫ σ_0)` (writhe `+2`). -/
def hopfLinkWord : TangleWord 0 0 :=
  closeFourWord (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.nil 4)))

/-- Positive Hopf link morphism in `FramedTangleCat`. -/
def hopfLinkTangle : tangleBdry 0 ⟶ tangleBdry 0 :=
  toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) hopfLinkWord

/-- **Hopf Link Kauffman Bracket (`closedTangleBracket_hopfLink`):**
Over any `[CommRing R]`, the unnormalized closed Hopf link evaluates to
`δ * (-A⁴ - A⁻⁴) = A⁶ + A² + A⁻² + A⁻⁶` (reduced Kauffman bracket `-A⁴ - A⁻⁴`), and its
writhe-normalized Jones polynomial is `δ * (-A⁻² - A⁻¹⁰)`. -/
theorem closedTangleBracket_hopfLink (R : Type u) [CommRing R] (A : Rˣ) :
    closedTangleBracket R A hopfLinkTangle =
      kauffmanLoop R A * (-(aVal R A ^ 4 + aInv R A ^ 4)) ∧
    jonesClosedWordBracket R A hopfLinkWord =
      kauffmanLoop R A * (-(aInv R A ^ 2 + aInv R A ^ 10)) := by
  have hAi := aVal_mul_aInv R A
  set e0 := temperleyLiebOp R A 2 0
  have heval : evalWord R A (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.nil 4))) =
      aVal R A ^ 2 • (1 : Module.End R _) +
        (2 * aVal R A * aInv R A + aInv R A ^ 2 * kauffmanLoop R A) • e0 := by
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    exact crossPosOp_sq R A 2 0
  have hbr : closedTangleBracket R A hopfLinkTangle =
      kauffmanLoop R A * (-(aVal R A ^ 4 + aInv R A ^ 4)) := by
    unfold hopfLinkTangle hopfLinkWord
    rw [closedTangleBracket_closeFourWord, heval, rainbowCloseFour_add,
      rainbowCloseFour_smul, rainbowCloseFour_smul, rainbowCloseFour_one,
      rainbowCloseFour_temperleyLiebZero]
    unfold kauffmanLoop
    linear_combination (2 * aVal R A ^ 3 * aInv R A + 2 * aVal R A * aInv R A ^ 3) * hAi
  refine ⟨hbr, ?_⟩
  unfold jonesClosedWordBracket
  have hw : hopfLinkWord.writhe = 2 := rfl
  have hunit : (((curlUnit R A ^ (-(2 : ℤ)) : Rˣ)) : R) = aInv R A ^ 6 := by
    change (((curlUnit R A)⁻¹ ^ (2 : ℕ) : Rˣ) : R) = _
    rw [Units.val_pow_eq_pow_val, curlUnit_inv_val]
    unfold curlNegScalar; ring
  rw [hw, hunit]
  change aInv R A ^ 6 * closedTangleBracket R A hopfLinkTangle = _
  rw [hbr]
  unfold kauffmanLoop
  set d := aVal R A
  set di := aInv R A
  linear_combination
    (d ^ 5 * di ^ 5 + d ^ 4 * di ^ 4 + d ^ 3 * di ^ 7 + d ^ 3 * di ^ 3 +
      d ^ 2 * di ^ 6 + d ^ 2 * di ^ 2 + d * di ^ 5 + di ^ 4) * hAi

/-- Right-handed trefoil `3₁` closed tangle word `closeFourWord (σ_0 ≫ σ_0 ≫ σ_0)` (writhe `+3`). -/
def rightTrefoilWord : TangleWord 0 0 :=
  closeFourWord
    (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.nil 4))))

/-- Right-handed trefoil morphism in `FramedTangleCat`. -/
def rightTrefoilTangle : tangleBdry 0 ⟶ tangleBdry 0 :=
  toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) rightTrefoilWord

/-- Mirror (left-handed) trefoil closed tangle word `closeFourWord (σ_0⁻¹ ≫ σ_0⁻¹ ≫ σ_0⁻¹)`
(writhe `-3`). -/
def leftTrefoilWord : TangleWord 0 0 :=
  closeFourWord
    (.cons (.crossNeg 2 0) (.cons (.crossNeg 2 0) (.cons (.crossNeg 2 0) (.nil 4))))

/-- Mirror left-handed trefoil morphism in `FramedTangleCat`. -/
def leftTrefoilTangle : tangleBdry 0 ⟶ tangleBdry 0 :=
  toFramedTangleCat.map (X := freeBdry 0) (Y := freeBdry 0) leftTrefoilWord

/-- **Right-Handed Trefoil Kauffman & Jones Invariants (`closedTangleBracket_rightTrefoil`):**
Over any `[CommRing R]`:
1. Unnormalized closed bracket: `δ * (-A⁵ - A⁻³ + A⁻⁷)` (recovering the exact reduced Kauffman
   bracket `-A⁵ - A⁻³ + A⁻⁷`);
2. Writhe-normalized Jones bracket: `δ * (A⁻⁴ + A⁻¹² - A⁻¹⁶)` (matching `V(3₁) = t + t³ - t⁴` under
   `t = A⁻⁴` and `KauffmanTL3.jones_trefoil_value`!). -/
theorem closedTangleBracket_rightTrefoil (R : Type u) [CommRing R] (A : Rˣ) :
    closedTangleBracket R A rightTrefoilTangle =
      kauffmanLoop R A * (-aVal R A ^ 5 - aInv R A ^ 3 + aInv R A ^ 7) ∧
    jonesClosedWordBracket R A rightTrefoilWord =
      kauffmanLoop R A * (aInv R A ^ 4 + aInv R A ^ 12 - aInv R A ^ 16) := by
  have hAi := aVal_mul_aInv R A
  set e0 := temperleyLiebOp R A 2 0
  have he2 : e0 * e0 = kauffmanLoop R A • e0 := temperleyLiebOp_sq R A 2 0
  set c2 := 2 * aVal R A * aInv R A + aInv R A ^ 2 * kauffmanLoop R A
  have hsq : crossPosOp R A 2 0 * crossPosOp R A 2 0 =
      aVal R A ^ 2 • (1 : Module.End R _) + c2 • e0 := crossPosOp_sq R A 2 0
  have hcube : evalWord R A
      (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.cons (.crossPos 2 0) (.nil 4)))) =
      aVal R A ^ 3 • (1 : Module.End R _) +
        (aVal R A ^ 2 * aInv R A + c2 * aVal R A + c2 * aInv R A * kauffmanLoop R A) • e0 := by
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    change (crossPosOp R A 2 0 * crossPosOp R A 2 0) * crossPosOp R A 2 0 = _
    rw [hsq]
    change (aVal R A ^ 2 • (1 : Module.End R _) + c2 • e0) *
      (aVal R A • 1 + aInv R A • e0) = _
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he2, smul_add, smul_smul]
    rw [add_assoc, ← add_smul, ← add_smul]
    exact congrArg₂ (· + ·)
      (congrArg (· • (1 : Module.End R _)) (by ring))
      (congrArg (· • e0) (by ring))
  have hbr : closedTangleBracket R A rightTrefoilTangle =
      kauffmanLoop R A * (-aVal R A ^ 5 - aInv R A ^ 3 + aInv R A ^ 7) := by
    unfold rightTrefoilTangle rightTrefoilWord
    rw [closedTangleBracket_closeFourWord, hcube, rainbowCloseFour_add,
      rainbowCloseFour_smul, rainbowCloseFour_smul, rainbowCloseFour_one,
      rainbowCloseFour_temperleyLiebZero]
    dsimp [c2]
    unfold kauffmanLoop
    set d := aVal R A
    set di := aInv R A
    linear_combination
      (-d ^ 5 * di ^ 2 + 3 * d ^ 4 * di - 3 * d ^ 3 * di ^ 4 +
        4 * d ^ 2 * di ^ 3 - 2 * d * di ^ 6 + di ^ 5) * hAi
  refine ⟨hbr, ?_⟩
  unfold jonesClosedWordBracket
  have hw : rightTrefoilWord.writhe = 3 := rfl
  have hunit : (((curlUnit R A ^ (-(3 : ℤ)) : Rˣ)) : R) = -aInv R A ^ 9 := by
    change (((curlUnit R A)⁻¹ ^ (3 : ℕ) : Rˣ) : R) = _
    rw [Units.val_pow_eq_pow_val, curlUnit_inv_val]
    unfold curlNegScalar; ring
  rw [hw, hunit]
  change -aInv R A ^ 9 * closedTangleBracket R A rightTrefoilTangle = _
  rw [hbr]
  unfold kauffmanLoop
  set d := aVal R A
  set di := aInv R A
  linear_combination
    -(d ^ 6 * di ^ 8 + d ^ 5 * di ^ 7 + d ^ 4 * di ^ 10 + d ^ 4 * di ^ 6 +
      d ^ 3 * di ^ 9 + d ^ 3 * di ^ 5 + d ^ 2 * di ^ 8 + d ^ 2 * di ^ 4 +
      d * di ^ 7 + di ^ 6) * hAi

/-- **Mirror Left-Handed Trefoil Kauffman & Jones Invariants (`closedTangleBracket_leftTrefoil`):**
Over any `[CommRing R]`, the unnormalized mirror trefoil evaluates to
`δ * (-A⁻⁵ - A³ + A⁷)` and its writhe-normalized Jones invariant evaluates to
`δ * (A⁴ + A¹² - A¹⁶)`. -/
theorem closedTangleBracket_leftTrefoil (R : Type u) [CommRing R] (A : Rˣ) :
    closedTangleBracket R A leftTrefoilTangle =
      kauffmanLoop R A * (-aInv R A ^ 5 - aVal R A ^ 3 + aVal R A ^ 7) ∧
    jonesClosedWordBracket R A leftTrefoilWord =
      kauffmanLoop R A * (aVal R A ^ 4 + aVal R A ^ 12 - aVal R A ^ 16) := by
  have hAi := aVal_mul_aInv R A
  set e0 := temperleyLiebOp R A 2 0
  have he2 : e0 * e0 = kauffmanLoop R A • e0 := temperleyLiebOp_sq R A 2 0
  set c2 := 2 * aInv R A * aVal R A + aVal R A ^ 2 * kauffmanLoop R A
  have hsq : crossNegOp R A 2 0 * crossNegOp R A 2 0 =
      aInv R A ^ 2 • (1 : Module.End R _) + c2 • e0 := crossNegOp_sq R A 2 0
  have hcube : evalWord R A
      (.cons (.crossNeg 2 0) (.cons (.crossNeg 2 0) (.cons (.crossNeg 2 0) (.nil 4)))) =
      aInv R A ^ 3 • (1 : Module.End R _) +
        (aInv R A ^ 2 * aVal R A + c2 * aInv R A + c2 * aVal R A * kauffmanLoop R A) • e0 := by
    simp only [evalWord, evalSlice, LinearMap.id_comp]
    change (crossNegOp R A 2 0 * crossNegOp R A 2 0) * crossNegOp R A 2 0 = _
    rw [hsq]
    change (aInv R A ^ 2 • (1 : Module.End R _) + c2 • e0) *
      (aInv R A • 1 + aVal R A • e0) = _
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      he2, smul_add, smul_smul]
    rw [add_assoc, ← add_smul, ← add_smul]
    exact congrArg₂ (· + ·)
      (congrArg (· • (1 : Module.End R _)) (by ring))
      (congrArg (· • e0) (by ring))
  have hbr : closedTangleBracket R A leftTrefoilTangle =
      kauffmanLoop R A * (-aInv R A ^ 5 - aVal R A ^ 3 + aVal R A ^ 7) := by
    unfold leftTrefoilTangle leftTrefoilWord
    rw [closedTangleBracket_closeFourWord, hcube, rainbowCloseFour_add,
      rainbowCloseFour_smul, rainbowCloseFour_smul, rainbowCloseFour_one,
      rainbowCloseFour_temperleyLiebZero]
    dsimp [c2]
    unfold kauffmanLoop
    set d := aVal R A
    set di := aInv R A
    linear_combination
      (-2 * d ^ 6 * di + d ^ 5 - 3 * d ^ 4 * di ^ 3 +
        4 * d ^ 3 * di ^ 2 - d ^ 2 * di ^ 5 + 3 * d * di ^ 4) * hAi
  refine ⟨hbr, ?_⟩
  unfold jonesClosedWordBracket
  have hw : leftTrefoilWord.writhe = -3 := rfl
  have hunit : (((curlUnit R A ^ (-(-3 : ℤ)) : Rˣ)) : R) = -aVal R A ^ 9 := by
    change ((curlUnit R A ^ (3 : ℕ) : Rˣ) : R) = _
    rw [Units.val_pow_eq_pow_val, curlUnit_val]
    unfold curlPosScalar; ring
  rw [hw, hunit]
  change -aVal R A ^ 9 * closedTangleBracket R A leftTrefoilTangle = _
  rw [hbr]
  unfold kauffmanLoop
  set d := aVal R A
  set di := aInv R A
  linear_combination
    -(d ^ 10 * di ^ 4 + d ^ 9 * di ^ 3 + d ^ 8 * di ^ 6 + d ^ 8 * di ^ 2 +
      d ^ 7 * di ^ 5 + d ^ 7 * di + d ^ 6 * di ^ 4 + d ^ 6 +
      d ^ 5 * di ^ 3 + d ^ 4 * di ^ 2) * hAi

/-- Explicit invertible Kauffman evaluation unit `2 ∈ (ZMod 33)ˣ` (`2 * 17 = 34 ≡ 1 (mod 33)`),
witnessing knot chirality over a finite `CommRing` with zero division-ring assumptions. -/
def u2Mod33 : (ZMod 33)ˣ where
  val := 2
  inv := 17
  val_inv := rfl
  inv_val := rfl

/-- **Writhe-Normalized Trefoil Chirality (`rightTrefoil_jones_ne_leftTrefoil_mod33`):**
Over the finite commutative ring `ZMod 33` at `A = u2Mod33` (`2 * 17 ≡ 1`), the right-handed and
left-handed trefoil knots evaluate to distinct writhe-normalized Jones invariants (`28 ≠ 22`). -/
theorem rightTrefoil_jones_ne_leftTrefoil_mod33 :
    jonesClosedWordBracket (ZMod 33) u2Mod33 rightTrefoilWord ≠
      jonesClosedWordBracket (ZMod 33) u2Mod33 leftTrefoilWord := by
  rw [(closedTangleBracket_rightTrefoil (ZMod 33) u2Mod33).2,
    (closedTangleBracket_leftTrefoil (ZMod 33) u2Mod33).2]
  have ha : aVal (ZMod 33) u2Mod33 = 2 := rfl
  have hai : aInv (ZMod 33) u2Mod33 = 17 := rfl
  unfold kauffmanLoop
  rw [ha, hai]
  have hL : (-(2 ^ 2 + 17 ^ 2) * (17 ^ 4 + 17 ^ 12 - 17 ^ 16) : ZMod 33) = 28 := rfl
  have hR : (-(2 ^ 2 + 17 ^ 2) * (2 ^ 4 + 2 ^ 12 - 2 ^ 16) : ZMod 33) = 22 := rfl
  rw [hL, hR]
  intro hEq
  have hv : (28 : ZMod 33).val = (22 : ZMod 33).val := congrArg Fin.val hEq
  change 28 = 22 at hv
  omega

/-- **Categorical Non-Equivalence in `FramedTangleCat` (`rightTrefoilTangle_ne_leftTrefoilTangle`):**
`rightTrefoilTangle ≠ leftTrefoilTangle` in the quotient category `FramedTangleCat`. -/
theorem rightTrefoilTangle_ne_leftTrefoilTangle :
    rightTrefoilTangle ≠ leftTrefoilTangle := by
  intro hEq
  have hbr : closedTangleBracket (ZMod 33) u2Mod33 rightTrefoilTangle =
      closedTangleBracket (ZMod 33) u2Mod33 leftTrefoilTangle :=
    congrArg (closedTangleBracket (ZMod 33) u2Mod33) hEq
  rw [(closedTangleBracket_rightTrefoil (ZMod 33) u2Mod33).1,
    (closedTangleBracket_leftTrefoil (ZMod 33) u2Mod33).1] at hbr
  have hR_val : (kauffmanLoop (ZMod 33) u2Mod33 *
      (-aVal (ZMod 33) u2Mod33 ^ 5 - aInv (ZMod 33) u2Mod33 ^ 3 +
        aInv (ZMod 33) u2Mod33 ^ 7) : ZMod 33) = 19 := rfl
  have hL_val : (kauffmanLoop (ZMod 33) u2Mod33 *
      (-aInv (ZMod 33) u2Mod33 ^ 5 - aVal (ZMod 33) u2Mod33 ^ 3 +
        aVal (ZMod 33) u2Mod33 ^ 7) : ZMod 33) = 22 := rfl
  rw [hR_val, hL_val] at hbr
  have hv : (19 : ZMod 33).val = (22 : ZMod 33).val := congrArg Fin.val hbr
  change 19 = 22 at hv
  omega

/-! ## §4. Bridge to `HeckeCat R (A ^ 2)` & `tauJimboFunctor R (A ^ 2) 2` -/

/-- **Kauffman-to-Hecke `R`-Algebra Representation (`heckeKauffmanRepAlgHom`):**
Canonical `R`-algebra homomorphism `StrandHecke R (A ^ 2) n →ₐ[R] End_R((R²)^{⊗ n})` sending each
Hecke generator `T_i` to the rescaled Kauffman tangle crossing `A • crossPosOp`. -/
def heckeKauffmanRepAlgHom (R : Type u) [CommRing R] (A : Rˣ) (n : ℕ) :
    StrandHecke R (A ^ 2) n →ₐ[R] Module.End R (TensorSpace R 2 n) :=
  jimboRepAlgHom R (A ^ 2) 2 n

/-- On every `n = m + 2 ≥ 2` strand level, `heckeKauffmanRepAlgHom` sends Hecke generator `T_i`
to `A • evalSlice (crossPos m i)`, bridging `HeckeCat R (A ^ 2)` and `tauJimboFunctor R (A ^ 2) 2`
directly onto `rtKauffmanFunctor R A`! -/
theorem heckeKauffmanRepAlgHom_gen_eq_tangleSlice (R : Type u) [CommRing R] (A : Rˣ)
    (m : ℕ) (i : Fin (m + 1)) :
    heckeKauffmanRepAlgHom R A (m + 2) (gen R (A ^ 2) (m + 2) ⟨i.val, by omega⟩) =
      aVal R A • evalSlice R A (TangleSlice.crossPos m i) := by
  unfold heckeKauffmanRepAlgHom evalSlice
  rw [jimboRepAlgHom_gen, smul_crossPosOp_eq_jimboAdj]

/-- Functorial agreement between `tauJimboFunctor R (A ^ 2) 2` on the 2-strand categorical
braiding `β_{⟨1⟩, ⟨1⟩}` in `HeckeCat R (A ^ 2)` and `A • rtKauffmanFunctor(crossPos 0 0)` in
`FramedTangleCat`! -/
theorem tauJimbo_braiding_eq_rtKauffman_crossPos (R : Type u) [CommRing R] (A : Rˣ) :
    JimboHom.toEnd
        ((tauJimboFunctor R (A ^ 2) 2).map
          (β_ (⟨1⟩ : HeckeCat R (A ^ 2)) ⟨1⟩).hom) =
      aVal R A •
        ((rtKauffmanFunctor R A).map
          (toFramedTangleCat.map (X := freeBdry 2) (Y := freeBdry 2)
            (TangleWord.single (TangleSlice.crossPos 0 0)))).hom := by
  rw [tauJimbo_map_braiding_one_one, rtKauffmanFunctor_map_quotient]
  change jimboAdj R (A ^ 2) 2 2 ⟨0, by decide⟩ =
    aVal R A • ((LinearMap.id : Module.End R _).comp (crossPosOp R A 0 0))
  rw [LinearMap.id_comp, smul_crossPosOp_eq_jimboAdj]
  rfl

end FramedTangleCategory

end HeckeTemperleyLieb.FramedTangleRT

end
