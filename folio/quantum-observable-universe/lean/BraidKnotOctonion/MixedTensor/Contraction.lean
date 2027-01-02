import BraidKnotOctonion.MixedTensor.Mixed
import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.SkewHowe.Factors

/-!
# Braidings and contractions on the mixed tensor space

* `brd q qi n i`: the Jimbo braiding of the letters `i`, `i + 1` of a word of `n` letters, `bri` its inverse.
* `opV`, `opW`: operators on the first and on the second word of the mixed tensor space.
* `con m n k`: the contraction of the letter `m − 1 − k` of `V^{⊗m}` with the letter `k` of `W^{⊗n}`, the conjugate of
  `e = coev ∘ ev` by braidings.
* `con_succ_cup`: `con (k+1) ∘ coev = coev ∘ con k`.
* `cap_brd_cup`, `cap_bri_cup`: a braiding between two contractions is a scalar.

The base ring is any commutative ring with `q · qi = 1`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.Braiding.JimboCoproduct QOU.SchurWeyl

variable {R : Type*} [CommRing R] {d : ℕ} {q qi : R} {m n : ℕ}

/-! ## Braidings -/

/-- The braiding of the letters `i` and `i + 1`; the identity if there are no such letters. -/
def brd (q qi : R) (n i : ℕ) : Module.End R (Tensor R d n) where
  toFun v c := if h : i + 1 < n then
      jimboDiag q qi (c ⟨i, by omega⟩) (c ⟨i + 1, h⟩) * v c +
        if c ⟨i, by omega⟩ = c ⟨i + 1, h⟩ then 0 else v (c ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, h⟩)
    else v c
  map_add' v w := funext fun c => by
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' r v := funext fun c => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

/-- The inverse braiding. -/
def bri (q qi : R) (n i : ℕ) : Module.End R (Tensor R d n) :=
  if i + 1 < n then brd q qi n i - (q - qi) • 1 else 1

theorem brd_eq (q qi : R) {n : ℕ} (i : Fin n) : brd (d := d) q qi (n + 1) i = braidOpₗ q qi i := by
  refine LinearMap.ext fun v => funext fun c => ?_
  change (if h : (i : ℕ) + 1 < n + 1 then _ else _) = _
  rw [dif_pos (Nat.succ_lt_succ i.2)]
  rfl

theorem brd_snoc {i : ℕ} (hi : i + 1 < n) (v : Tensor R d (n + 1)) (a : Fin n → Fin d) (x : Fin d) :
    brd q qi (n + 1) i v (Fin.snoc a x) = brd q qi n i (fun b => v (Fin.snoc b x)) a := by
  have h1 : (Fin.snoc a x : Fin (n + 1) → Fin d) ⟨i, by omega⟩ = a ⟨i, by omega⟩ :=
    Fin.snoc_castSucc (α := fun _ => Fin d) x a ⟨i, by omega⟩
  have h2 : (Fin.snoc a x : Fin (n + 1) → Fin d) ⟨i + 1, by omega⟩ = a ⟨i + 1, hi⟩ :=
    Fin.snoc_castSucc (α := fun _ => Fin d) x a ⟨i + 1, hi⟩
  have h3 : (Fin.snoc a x : Fin (n + 1) → Fin d) ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, by omega⟩ =
      Fin.snoc (a ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) x := by
    funext k
    refine Fin.lastCases ?_ (fun k => ?_) k
    · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne, Fin.snoc_last, Fin.snoc_last]
      · exact fun h => by have := congrArg Fin.val h; simp at this; omega
      · exact fun h => by have := congrArg Fin.val h; simp at this; omega
    · rw [Fin.snoc_castSucc, Function.comp_apply, Function.comp_apply,
        ← Fin.snoc_castSucc (α := fun _ => Fin d) x a, (Fin.castSucc_injective n).map_swap]
      rfl
  change (if h : i + 1 < n + 1 then _ else _) = if h : i + 1 < n then _ else _
  rw [dif_pos (by omega), dif_pos hi, h1, h2, h3]

theorem brd_cons (i : ℕ) (v : Tensor R d (n + 1)) (x : Fin d) (a : Fin n → Fin d) :
    brd q qi (n + 1) (i + 1) v (Fin.cons x a) = brd q qi n i (fun b => v (Fin.cons x b)) a := by
  change (if h : i + 1 + 1 < n + 1 then _ else _) = if h : i + 1 < n then _ else _
  by_cases hi : i + 1 < n
  · have h1 : (Fin.cons x a : Fin (n + 1) → Fin d) ⟨i + 1, by omega⟩ = a ⟨i, by omega⟩ :=
      Fin.cons_succ (α := fun _ => Fin d) x a ⟨i, by omega⟩
    have h2 : (Fin.cons x a : Fin (n + 1) → Fin d) ⟨i + 1 + 1, by omega⟩ = a ⟨i + 1, hi⟩ :=
      Fin.cons_succ (α := fun _ => Fin d) x a ⟨i + 1, hi⟩
    have h3 : (Fin.cons x a : Fin (n + 1) → Fin d) ∘ Equiv.swap ⟨i + 1, by omega⟩ ⟨i + 1 + 1, by omega⟩ =
        Fin.cons x (a ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) := by
      funext k
      refine Fin.cases ?_ (fun k => ?_) k
      · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne, Fin.cons_zero, Fin.cons_zero]
        · exact fun h => by have := congrArg Fin.val h; simp at this
        · exact fun h => by have := congrArg Fin.val h; simp at this
      · rw [Fin.cons_succ, Function.comp_apply, Function.comp_apply,
          ← Fin.cons_succ (α := fun _ => Fin d) x a, (Fin.succ_injective n).map_swap]
        rfl
    rw [dif_pos (by omega), dif_pos hi, h1, h2, h3]
  · rw [dif_neg (by omega), dif_neg hi]

theorem brd_snoc_snoc (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    brd q qi (n + 2) n v (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y) =
      jimboDiag q qi x y * v (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y) +
        if x = y then 0 else v (Fin.snoc (Fin.snoc a y : Fin (n + 1) → Fin d) x) := by
  have h1 : (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y : Fin (n + 2) → Fin d) ⟨n, by omega⟩ = x :=
    (Fin.snoc_castSucc (α := fun _ => Fin d) y (Fin.snoc a x : Fin (n + 1) → Fin d) (Fin.last n)).trans
      (Fin.snoc_last (α := fun _ => Fin d) x a)
  have h2 : (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y : Fin (n + 2) → Fin d) ⟨n + 1, by omega⟩ = y :=
    Fin.snoc_last (α := fun _ => Fin d) y _
  have h3 : (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y : Fin (n + 2) → Fin d) ∘
      Equiv.swap ⟨n, by omega⟩ ⟨n + 1, by omega⟩ = Fin.snoc (Fin.snoc a y : Fin (n + 1) → Fin d) x := by
    funext k
    refine Fin.lastCases ?_ (fun k => Fin.lastCases ?_ (fun k => ?_) k) k
    · rw [Fin.snoc_last, Function.comp_apply]
      exact (congrArg _ (Equiv.swap_apply_right _ _)).trans h1
    · rw [Fin.snoc_castSucc, Fin.snoc_last, Function.comp_apply]
      exact (congrArg _ (Equiv.swap_apply_left _ _)).trans h2
    · rw [Fin.snoc_castSucc, Fin.snoc_castSucc, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne, Fin.snoc_castSucc,
        Fin.snoc_castSucc]
      · exact fun h => by have := congrArg Fin.val h; simp at this; omega
      · exact fun h => by have := congrArg Fin.val h; simp at this; omega
  change (if h : n + 1 < n + 2 then _ else _) = _
  rw [dif_pos (by omega), h1, h2, h3]

theorem brd_cons_cons (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    brd q qi (n + 2) 0 v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) =
      jimboDiag q qi x y * v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) +
        if x = y then 0 else v (Fin.cons y (Fin.cons x a : Fin (n + 1) → Fin d)) := by
  have h3 : (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d) : Fin (n + 2) → Fin d) ∘
      Equiv.swap ⟨0, by omega⟩ ⟨0 + 1, by omega⟩ = Fin.cons y (Fin.cons x a : Fin (n + 1) → Fin d) := by
    funext k
    refine Fin.cases ?_ (fun k => Fin.cases ?_ (fun k => ?_) k) k
    · exact congrArg _ (Equiv.swap_apply_left _ _)
    · exact congrArg _ (Equiv.swap_apply_right _ _)
    · rw [Fin.cons_succ, Fin.cons_succ, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne, Fin.cons_succ,
        Fin.cons_succ]
      · exact fun h => by have := congrArg Fin.val h; simp at this
      · exact fun h => by have := congrArg Fin.val h; simp at this
  have e : ∀ c : Fin (n + 2) → Fin d, brd q qi (n + 2) 0 v c = jimboDiag q qi (c ⟨0, by omega⟩) (c ⟨0 + 1, by omega⟩) * v c +
      if c ⟨0, by omega⟩ = c ⟨0 + 1, by omega⟩ then 0 else v (c ∘ Equiv.swap ⟨0, by omega⟩ ⟨0 + 1, by omega⟩) := fun _ =>
    rfl
  refine (e _).trans ?_
  rw [h3]
  rfl

/-! ## Operators on one word -/

/-- Operators on the first word. -/
def opV (R : Type*) [CommRing R] (d m n : ℕ) :
    Module.End R (Tensor R d m) →ₐ[R] Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) where
  toFun f := ext1 _ f
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

/-- Operators on the second word. -/
def opW (R : Type*) [CommRing R] (d m n : ℕ) :
    Module.End R (Tensor R d n) →ₐ[R] Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) where
  toFun f := ext2 _ f
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

theorem opV_apply (f : Module.End R (Tensor R d m)) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) (a : Fin m → Fin d)
    (b : Fin n → Fin d) : opV R d m n f v (a, b) = f (fun a => v (a, b)) a := rfl

theorem opW_apply (f : Module.End R (Tensor R d n)) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) (a : Fin m → Fin d)
    (b : Fin n → Fin d) : opW R d m n f v (a, b) = f (fun b => v (a, b)) b := rfl

theorem opV_opW (f : Module.End R (Tensor R d m)) (g : Module.End R (Tensor R d n)) :
    Commute (opV R d m n f) (opW R d m n g) := LinearMap.ext fun v => ext1_ext2 f g v

/-- `f'` acts on the first letters of a word by `f`. -/
def ExtL (f : Module.End R (Tensor R d m)) (f' : Module.End R (Tensor R d (m + 1))) : Prop :=
  ∀ v a x, f' v (Fin.snoc a x) = f (fun b => v (Fin.snoc b x)) a

/-- `g'` acts on the last letters of a word by `g`. -/
def ExtR (g : Module.End R (Tensor R d n)) (g' : Module.End R (Tensor R d (n + 1))) : Prop :=
  ∀ v x a, g' v (Fin.cons x a) = g (fun b => v (Fin.cons x b)) a

theorem cup_opV {f : Module.End R (Tensor R d m)} {f' : Module.End R (Tensor R d (m + 1))} (hf : ExtL f f') :
    opV R d (m + 1) (n + 1) f' ∘ₗ cup q m n = cup q m n ∘ₗ opV R d m n f := by
  refine LinearMap.ext fun v => funext (pair_cases fun a x y b => ?_)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, opV_apply, hf, cup_apply]
  simp only [cup_apply]
  exact map_ite_mul _ _ _ (fun a => v (a, b)) _

theorem cup_opW {g : Module.End R (Tensor R d n)} {g' : Module.End R (Tensor R d (n + 1))} (hg : ExtR g g') :
    opW R d (m + 1) (n + 1) g' ∘ₗ cup q m n = cup q m n ∘ₗ opW R d m n g := by
  refine LinearMap.ext fun v => funext (pair_cases fun a x y b => ?_)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, opW_apply, hg, cup_apply]
  simp only [cup_apply]
  exact map_ite_mul _ _ _ (fun b => v (a, b)) _

theorem cap_opV {f : Module.End R (Tensor R d m)} {f' : Module.End R (Tensor R d (m + 1))} (hf : ExtL f f') :
    cap q m n ∘ₗ opV R d (m + 1) (n + 1) f' = opV R d m n f ∘ₗ cap q m n := by
  refine LinearMap.ext fun v => funext fun ⟨a, b⟩ => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, opV_apply, cap_apply]
  simp only [cap_apply]
  rw [map_sum_mul _ _ (fun x a => v (Fin.snoc a x, Fin.cons x b))]
  exact sum_congr rfl fun x _ => by rw [opV_apply, hf]

theorem cap_opW {g : Module.End R (Tensor R d n)} {g' : Module.End R (Tensor R d (n + 1))} (hg : ExtR g g') :
    cap q m n ∘ₗ opW R d (m + 1) (n + 1) g' = opW R d m n g ∘ₗ cap q m n := by
  refine LinearMap.ext fun v => funext fun ⟨a, b⟩ => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, opW_apply, cap_apply]
  simp only [cap_apply]
  rw [map_sum_mul _ _ (fun x b => v (Fin.snoc a x, Fin.cons x b))]
  exact sum_congr rfl fun x _ => by rw [opW_apply, hg]

theorem extL_brd {i : ℕ} (hi : i + 1 < n) : ExtL (brd (d := d) q qi n i) (brd q qi (n + 1) i) := brd_snoc hi

theorem extR_brd (i : ℕ) : ExtR (brd (d := d) q qi n i) (brd q qi (n + 1) (i + 1)) := brd_cons i

theorem extL_bri {i : ℕ} (hi : i + 1 < n) : ExtL (bri (d := d) q qi n i) (bri q qi (n + 1) i) := fun v a x => by
  rw [bri, bri, if_pos hi, if_pos (by omega)]
  exact congrArg (· - _) (brd_snoc hi v a x)

theorem extR_bri (i : ℕ) : ExtR (bri (d := d) q qi n i) (bri q qi (n + 1) (i + 1)) := fun v x a => by
  rw [bri, bri]
  by_cases hi : i + 1 < n
  · rw [if_pos hi, if_pos (by omega)]
    exact congrArg (· - _) (brd_cons i v x a)
  · rw [if_neg hi, if_neg (by omega)]
    rfl

/-! ## The inverse -/

theorem brd_of_not {i : ℕ} (hi : ¬ i + 1 < n) : brd (d := d) q qi n i = 1 :=
  LinearMap.ext fun _ => funext fun _ => dif_neg hi

theorem brd_sq (hqi : q * qi = 1) {i : ℕ} (hi : i + 1 < n) :
    brd (d := d) q qi n i * brd q qi n i = (q - qi) • brd q qi n i + 1 := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have h := congrArg (jimboEnd (d := d) hqi) (Hecke.σ_quadratic R q qi n ⟨i, by omega⟩)
  simp only [hqi, map_mul, map_add, map_smul, map_one, one_smul, jimboEnd_σ, ← brd_eq] at h
  exact h

theorem brd_mul_bri (hqi : q * qi = 1) (n i : ℕ) : brd (d := d) q qi n i * bri q qi n i = 1 := by
  rw [bri]
  split_ifs with hi
  · rw [mul_sub, brd_sq hqi hi, mul_smul_comm, mul_one]
    abel
  · rw [brd_of_not hi, one_mul]

theorem bri_mul_brd (hqi : q * qi = 1) (n i : ℕ) : bri (d := d) q qi n i * brd q qi n i = 1 := by
  rw [bri]
  split_ifs with hi
  · rw [sub_mul, brd_sq hqi hi, smul_mul_assoc, one_mul]
    abel
  · rw [brd_of_not hi, one_mul]

/-! ## Two nested pairs -/

theorem bri_snoc_snoc (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    bri q qi (n + 2) n v (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y) =
      (jimboDiag q qi x y - (q - qi)) * v (Fin.snoc (Fin.snoc a x : Fin (n + 1) → Fin d) y) +
        if x = y then 0 else v (Fin.snoc (Fin.snoc a y : Fin (n + 1) → Fin d) x) := by
  rw [bri, if_pos (by omega)]
  refine (congrArg (· - _) (brd_snoc_snoc v a x y)).trans ?_
  simp only [LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem bri_cons_cons (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    bri q qi (n + 2) 0 v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) =
      (jimboDiag q qi x y - (q - qi)) * v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) +
        if x = y then 0 else v (Fin.cons y (Fin.cons x a : Fin (n + 1) → Fin d)) := by
  rw [bri, if_pos (by omega)]
  refine (congrArg (· - _) (brd_cons_cons v a x y)).trans ?_
  simp only [LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem jimboDiag_swap (q qi : R) (x y : Fin d) : jimboDiag qi q x y = jimboDiag q qi y x - (q - qi) := by
  unfold jimboDiag
  rcases lt_trichotomy x y with h | h | h
  · rw [if_neg h.ne, if_pos h, if_neg h.ne', if_neg h.not_gt]; ring
  · subst h; rw [if_pos rfl, if_pos rfl]; ring
  · rw [if_neg h.ne', if_neg h.not_gt, if_neg h.ne, if_pos h]; ring

theorem brd_cons_cons' (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    brd qi q (n + 2) 0 v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) =
      (jimboDiag q qi y x - (q - qi)) * v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) +
        if x = y then 0 else v (Fin.cons y (Fin.cons x a : Fin (n + 1) → Fin d)) := by
  rw [brd_cons_cons, jimboDiag_swap]

theorem bri_cons_cons' (v : Tensor R d (n + 2)) (a : Fin n → Fin d) (x y : Fin d) :
    bri qi q (n + 2) 0 v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) =
      jimboDiag q qi y x * v (Fin.cons x (Fin.cons y a : Fin (n + 1) → Fin d)) +
        if x = y then 0 else v (Fin.cons y (Fin.cons x a : Fin (n + 1) → Fin d)) := by
  rw [bri_cons_cons, jimboDiag_swap]
  ring

/-- Two nested pairs are fixed by a braiding in `V` and the inverse of one in `W`. -/
theorem opW_cup_cup (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    opW R d (m + 2) (n + 2) (brd qi q (n + 2) 0) (cup q (m + 1) (n + 1) (cup q m n v)) =
      opV R d (m + 2) (n + 2) (bri q qi (m + 2) m) (cup q (m + 1) (n + 1) (cup q m n v)) := by
  refine funext (pair_cases fun a x y b => ?_)
  obtain ⟨⟨a, z⟩, rfl⟩ := (snocE d m).surjective a
  obtain ⟨w, b, rfl⟩ : ∃ w b', b = Fin.cons w b' := ⟨b 0, Fin.tail b, (Fin.cons_self_tail b).symm⟩
  rw [snocE_apply, opW_apply, opV_apply, brd_cons_cons', bri_snoc_snoc]
  simp only [cup_apply]
  by_cases h1 : x = y
  · subst h1
    by_cases h2 : z = w
    · subst h2
      by_cases h3 : x = z
      · subst h3; simp
      · simp [h3, Ne.symm h3]
    · simp only [if_neg h2, mul_zero, zero_add, ite_self]
      by_cases h3 : x = w
      · simp [h3, h2]
      · simp [h3]
  · by_cases h2 : z = w
    · subst h2
      by_cases h3 : x = z
      · subst h3; simp [h1, Ne.symm h1]
      · by_cases h4 : y = z
        · subst h4; simp [h1, Ne.symm h1]
        · simp [h1, h3, h4, Ne.symm h4, Ne.symm h3]
    · by_cases h3 : x = w
      · subst h3
        by_cases h4 : z = y
        · subst h4; simp [h2, Ne.symm h2]; ring
        · simp [h4, h2, h1]
      · simp [h1, h3]

theorem cap_cap_apply (v : (Fin (m + 2) → Fin d) × (Fin (n + 2) → Fin d) → R) (a : Fin m → Fin d) (b : Fin n → Fin d) :
    cap q m n (cap q (m + 1) (n + 1) v) (a, b) = ∑ x, ∑ y, cf q x * cf q y *
      v (Fin.snoc (Fin.snoc a x : Fin (m + 1) → Fin d) y, Fin.cons y (Fin.cons x b : Fin (n + 1) → Fin d)) := by
  rw [cap_apply]
  refine sum_congr rfl fun x _ => ?_
  rw [cap_apply, mul_sum]
  exact sum_congr rfl fun y _ => (mul_assoc _ _ _).symm

/-- The transpose of `opW_cup_cup`. -/
theorem cap_cap_opW (v : (Fin (m + 2) → Fin d) × (Fin (n + 2) → Fin d) → R) :
    cap q m n (cap q (m + 1) (n + 1) (opW R d (m + 2) (n + 2) (brd qi q (n + 2) 0) v)) =
      cap q m n (cap q (m + 1) (n + 1) (opV R d (m + 2) (n + 2) (bri q qi (m + 2) m) v)) := by
  funext ⟨a, b⟩
  rw [cap_cap_apply, cap_cap_apply]
  simp only [opW_apply, opV_apply, brd_cons_cons', bri_snoc_snoc, mul_add, sum_add_distrib]
  congr 1
  rw [sum_comm]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  by_cases h : x = y
  · subst h; rfl
  · simp only [if_neg h]; rw [mul_comm (cf q x)]

/-! ## Sums over the letters above and below -/

theorem cf_mul_self (x : Fin d) : cf q x * cf q x = (q ^ 2) ^ (x : ℕ) := by
  rw [cf, ← mul_pow]; congr 1; ring

/-- `jimboDiag` on natural numbers. -/
def ndiag (q qi : R) (x z : ℕ) : R := if x = z then q else if x < z then q - qi else 0

theorem jimboDiag_eq_ndiag (x z : Fin d) : jimboDiag q qi x z = ndiag q qi x z := by
  simp only [jimboDiag, ndiag, Fin.ext_iff, Fin.lt_def]

theorem sum_range_ndiag (hqi : q * qi = 1) (x k : ℕ) :
    ∑ z ∈ range (x + 1 + k), (q ^ 2) ^ z * ndiag q qi x z = qi * (q ^ 2) ^ (x + 1 + k) := by
  induction k with
  | zero =>
    rw [add_zero, sum_range_succ, sum_eq_zero fun z hz => by
      have := mem_range.1 hz
      rw [ndiag, if_neg (by omega), if_neg (by omega), mul_zero], ndiag, if_pos rfl]
    linear_combination -(q ^ 2) ^ x * q * hqi
  | succ k ih =>
    rw [← add_assoc, sum_range_succ, ih, ndiag, if_neg (by omega), if_pos (by omega)]
    linear_combination -(q ^ 2) ^ (x + 1 + k) * q * hqi

theorem sum_jimboDiag (hqi : q * qi = 1) (x : Fin d) :
    ∑ z, cf q z * cf q z * jimboDiag q qi x z = qi * (q ^ 2) ^ d := by
  simp only [cf_mul_self, jimboDiag_eq_ndiag]
  rw [Fin.sum_univ_eq_sum_range fun z => (q ^ 2) ^ z * ndiag q qi x z]
  have := sum_range_ndiag hqi x (d - (x + 1))
  rwa [show (x : ℕ) + 1 + (d - (x + 1)) = d by omega] at this

/-- `ev σ coev` is a scalar. -/
theorem cap_brd_cup (hqi : q * qi = 1) (v : (Fin (m + 1) → Fin d) × (Fin n → Fin d) → R) :
    cap q (m + 1) n (opV R d (m + 2) (n + 1) (brd q qi (m + 2) m) (cup q (m + 1) n v)) = (qi * (q ^ 2) ^ d) • v := by
  funext ⟨a, b⟩
  obtain ⟨⟨a, x⟩, rfl⟩ := (snocE d m).surjective a
  rw [snocE_apply, cap_apply, Pi.smul_apply, smul_eq_mul, ← sum_jimboDiag hqi x, sum_mul]
  refine sum_congr rfl fun z _ => ?_
  rw [opV_apply, brd_snoc_snoc]
  simp only [cup_apply]
  by_cases h : x = z
  · subst h; simp; ring
  · simp [h]; ring

/-- `ev σ*⁻¹ coev` is a scalar. -/
theorem cap_bri_cup (hqi : q * qi = 1) (v : (Fin m → Fin d) × (Fin (n + 1) → Fin d) → R) :
    cap q m (n + 1) (opW R d (m + 1) (n + 2) (bri qi q (n + 2) 0) (cup q m (n + 1) v)) = (qi * (q ^ 2) ^ d) • v := by
  funext ⟨a, b⟩
  obtain ⟨x, b, rfl⟩ : ∃ w b', b = Fin.cons w b' := ⟨b 0, Fin.tail b, (Fin.cons_self_tail b).symm⟩
  rw [cap_apply, Pi.smul_apply, smul_eq_mul, ← sum_jimboDiag hqi x, sum_mul]
  refine sum_congr rfl fun z _ => ?_
  rw [opW_apply, bri_cons_cons']
  simp only [cup_apply]
  by_cases h : x = z
  · subst h; simp; ring
  · simp [Ne.symm h]; ring

theorem sum_between (hqi : q * qi = 1) (x y : Fin d) :
    ∑ z, cf q z * cf q z * (jimboDiag q qi y z * (jimboDiag q qi x z - (q - qi))) =
      if x = y then cf q x * cf q x else 0 := by
  simp only [cf_mul_self, jimboDiag_eq_ndiag]
  rw [Fin.sum_univ_eq_sum_range fun z => (q ^ 2) ^ z * (ndiag q qi y z * (ndiag q qi x z - (q - qi)))]
  have h1 : ∀ z, (x : ℕ) < z → ndiag q qi x z - (q - qi) = 0 := fun z hz => by
    rw [ndiag, if_neg (by omega), if_pos hz, sub_self]
  have h2 : ∀ z, z < (x : ℕ) → ndiag q qi x z - (q - qi) = -(q - qi) := fun z hz => by
    rw [ndiag, if_neg (by omega), if_neg (by omega), zero_sub]
  have h3 : ndiag q qi x x - (q - qi) = qi := by rw [ndiag, if_pos rfl]; ring
  rw [← sum_subset (range_subset_range.2 (Nat.succ_le_of_lt x.2)) fun z _ hz => by
    rw [h1 z (by simpa using hz), mul_zero, mul_zero], sum_range_succ, h3,
    sum_congr rfl fun z hz => by rw [h2 z (mem_range.1 hz), ← mul_assoc], ← sum_mul]
  rcases lt_trichotomy (x : ℕ) y with h | h | h
  · rw [if_neg fun e => h.ne (congrArg Fin.val e), sum_eq_zero fun z hz => by
      have := mem_range.1 hz
      rw [ndiag, if_neg (by omega), if_neg (by omega), mul_zero], ndiag, if_neg (by omega), if_neg (by omega)]
    ring
  · rw [if_pos (Fin.ext h), sum_eq_zero fun z hz => by
      have := mem_range.1 hz
      rw [ndiag, if_neg (by omega), if_neg (by omega), mul_zero], ndiag, if_pos h.symm]
    linear_combination (q ^ 2) ^ (x : ℕ) * hqi
  · have := sum_range_ndiag hqi y (x - (y + 1))
    rw [show (y : ℕ) + 1 + (x - (y + 1)) = x by omega] at this
    rw [if_neg fun e => h.ne' (congrArg Fin.val e), this, ndiag, if_neg (by omega), if_pos h]
    ring

/-- `ev σ* σ⁻¹ coev = coev ev`. -/
theorem cap_bri_bri_cup (hqi : q * qi = 1) (v : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → R) :
    cap q (m + 1) (n + 1) (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0)
      (opV R d (m + 2) (n + 2) (bri q qi (m + 2) m) (cup q (m + 1) (n + 1) v))) = cup q m n (cap q m n v) := by
  refine funext (pair_cases fun a x y b => ?_)
  rw [cap_apply, cup_apply]
  have h : ∀ z, cf q z * opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) (opV R d (m + 2) (n + 2) (bri q qi (m + 2) m)
      (cup q (m + 1) (n + 1) v)) (Fin.snoc (Fin.snoc a x : Fin (m + 1) → Fin d) z,
        Fin.cons z (Fin.cons y b : Fin (n + 1) → Fin d)) =
      cf q z * cf q z * (jimboDiag q qi y z * (jimboDiag q qi x z - (q - qi))) * v (Fin.snoc a x, Fin.cons y b) +
        if x = y then cf q y * (cf q z * v (Fin.snoc a z, Fin.cons z b)) -
          (if x = z then cf q z * cf q z * v (Fin.snoc a z, Fin.cons z b) else 0) else 0 := fun z => by
    rw [opW_apply, bri_cons_cons', opV_apply, opV_apply, bri_snoc_snoc, bri_snoc_snoc]
    simp only [cup_apply]
    by_cases h1 : x = y
    · subst h1
      by_cases h2 : x = z
      · subst h2; simp; ring
      · simp [h2, Ne.symm h2]; ring
    · by_cases h2 : x = z
      · subst h2; simp [h1]; ring
      · by_cases h3 : z = y
        · subst h3; simp [h1]; ring
        · simp [h1, h2, h3]; ring
  rw [sum_congr rfl fun z _ => h z, sum_add_distrib, ← sum_mul, sum_between hqi]
  by_cases h1 : x = y
  · subst h1
    simp only [if_true]
    rw [sum_sub_distrib, sum_ite_eq, if_pos (mem_univ _), ← mul_sum, cap_apply]
    ring
  · simp [h1]

end QOU.SchurWeyl.MixedTensor
