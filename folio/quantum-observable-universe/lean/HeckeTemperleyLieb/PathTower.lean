import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.BigOperators

/-!
# The Temperley–Lieb algebras on paths, one block for each end vertex

Let `K` be a commutative ring and let a symmetric graph on a finite vertex set carry units `ν` with
`∑_{x ~ c} ν x ^ 2 = δ ν c ^ 2`. The paths with `n` steps from a base vertex to `c` index the
block `c` of level `n`. Level `n + 1` contains level `n` by keeping the last step (`ext`), and the
new generator `last` moves the vertex before the end. The recursion on the last step makes every
relation a computation at the end of the path.

Goodman, de la Harpe, Jones, *Coxeter graphs and towers of algebras* (1989).
-/

namespace QOU.PathTower

universe u v

open Finset

/-- A symmetric graph with a base vertex and units `ν`, whose squares form an eigenvector of the
adjacency relation with eigenvalue `δ`. -/
structure Data (K : Type v) [CommRing K] (V : Type u) [Fintype V] [DecidableEq V] where
  /-- adjacency -/
  A : V → V → Prop
  dec : ∀ a b, Decidable (A a b)
  symm : ∀ {a b}, A a b → A b a
  /-- the base vertex -/
  base : V
  /-- the amplitudes -/
  ν : V → K
  /-- their inverses -/
  ν' : V → K
  /-- the loop value -/
  δ : K
  inv : ∀ a, ν a * ν' a = 1
  eig : ∀ c, ∑ x : {x // A x c}, ν x ^ 2 = δ * ν c ^ 2

variable {K : Type v} [CommRing K] {V : Type u} [Fintype V] [DecidableEq V] (D : Data K V)

instance (a b : V) : Decidable (D.A a b) := D.dec a b

/-- The paths with `n` steps from the base vertex to `c`; the last step comes first. -/
def P : ℕ → V → Type u
  | 0, c => {_u : PUnit.{u + 1} // c = D.base}
  | n + 1, c => Σ a : {a // D.A a c}, P n a

instance decP : ∀ n c, DecidableEq (P D n c)
  | 0, c => inferInstanceAs (DecidableEq {_u : PUnit.{u + 1} // c = D.base})
  | n + 1, c =>
    haveI := fun a => decP n a
    inferInstanceAs (DecidableEq (Σ a : {a // D.A a c}, P D n a))

instance finP : ∀ n c, Fintype (P D n c)
  | 0, c => inferInstanceAs (Fintype {_u : PUnit.{u + 1} // c = D.base})
  | n + 1, c =>
    haveI := fun a => finP n a
    inferInstanceAs (Fintype (Σ a : {a // D.A a c}, P D n a))

/-- Add a last step. -/
def st {n : ℕ} {a c : V} (h : D.A a c) (p : P D n a) : P D (n + 1) c := ⟨⟨a, h⟩, p⟩

/-- Level `n`: one endomorphism for each end vertex. -/
abbrev Alg (n : ℕ) := ∀ c, Module.End K (P D n c → K)

variable {D}

@[elab_as_elim]
theorem P.cases {n : ℕ} {c : V} {motive : P D (n + 1) c → Prop}
    (h : ∀ a (h : D.A a c) (p : P D n a), motive (st D h p)) (u : P D (n + 1) c) : motive u :=
  h u.1.1 u.1.2 u.2

/-- Paths with different vertices before the end are different. -/
theorem st_ne {n : ℕ} {a b c : V} (h : D.A a c) (h' : D.A b c) (hab : a ≠ b) (p : P D n a)
    (q : P D n b) : st D h p ≠ st D h' q := by
  intro e
  exact hab (congrArg (fun u : P D (n + 1) c => u.1.1) e)

theorem st_inj {n : ℕ} {a c : V} {h h' : D.A a c} {p q : P D n a} : st D h p = st D h' q ↔ p = q := by
  constructor
  · intro e; cases e; rfl
  · rintro rfl; rfl

/-! ## Level `n` inside level `n + 1` -/

/-- Act on the first `n` steps and keep the last one. -/
def extC {n : ℕ} (f : Alg D n) (c : V) : Module.End K (P D (n + 1) c → K) where
  toFun v u := f u.1 (fun q => v ⟨u.1, q⟩) u.2
  map_add' v w := by
    funext u; exact congrFun (map_add (f u.1) (fun q => v ⟨u.1, q⟩) (fun q => w ⟨u.1, q⟩)) u.2
  map_smul' r v := by
    funext u; exact congrFun (map_smul (f u.1) r (fun q => v ⟨u.1, q⟩)) u.2

theorem extC_apply {n : ℕ} (f : Alg D n) {a c : V} (h : D.A a c) (v : P D (n + 1) c → K)
    (p : P D n a) : extC f c v (st D h p) = f a (fun q => v (st D h q)) p := rfl

/-- Level `n` inside level `n + 1`. -/
def ext (n : ℕ) : Alg D n →ₐ[K] Alg D (n + 1) :=
  AlgHom.ofLinearMap
    { toFun := fun f c => extC f c
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } rfl (fun _ _ => rfl)

theorem ext_apply {n : ℕ} (f : Alg D n) {a c : V} (h : D.A a c) (v : P D (n + 1) c → K)
    (p : P D n a) : ext n f c v (st D h p) = f a (fun q => v (st D h q)) p := rfl

/-! ## The new generator -/

/-- The generator that moves the vertex before the end. -/
def last (n : ℕ) : Alg D (n + 2) := fun c =>
  { toFun := fun v u => if h : (u.2.1 : V) = c then
        D.ν u.1 * D.ν' c ^ 2 * ∑ x : {x // D.A x c}, D.ν x * v (st D x.2 (st D (D.symm x.2) (h ▸ u.2.2)))
      else 0
    map_add' := fun v w => by
      funext u; simp only [Pi.add_apply]; split_ifs
      · rw [← mul_add, ← sum_add_distrib]; congr 1; exact sum_congr rfl fun _ _ => by ring
      · ring
    map_smul' := fun r v => by
      funext u; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs
      · rw [mul_sum, mul_sum, mul_sum]; exact sum_congr rfl fun _ _ => by ring
      · ring }

theorem last_apply {n : ℕ} {a c : V} (h : D.A a c) (h' : D.A c a) (p : P D n c)
    (v : P D (n + 2) c → K) : last n c v (st D h (st D h' p)) =
      D.ν a * D.ν' c ^ 2 * ∑ x : {x // D.A x c}, D.ν x * v (st D x.2 (st D (D.symm x.2) p)) := by
  show dite _ _ _ = _
  rw [dif_pos (show ((st D h (st D h' p)).2.1 : V) = c from rfl)]
  rfl

theorem last_apply_ne {n : ℕ} {a b c : V} (hbc : b ≠ c) (h : D.A a c) (h' : D.A b a) (p : P D n b)
    (v : P D (n + 2) c → K) : last n c v (st D h (st D h' p)) = 0 :=
  dif_neg hbc

/-! ## The Temperley–Lieb relations -/

/-- The sum that `last` puts on every neighbour. -/
def nb {n : ℕ} {c : V} (v : P D (n + 2) c → K) (p : P D n c) : K :=
  ∑ x : {x // D.A x c}, D.ν x * v (st D x.2 (st D (D.symm x.2) p))

theorem nb_last {n : ℕ} {c : V} (v : P D (n + 2) c → K) (p : P D n c) :
    nb (last n c v) p = D.δ * nb v p := by
  show ∑ x : {x // D.A x c}, D.ν x * last n c v (st D x.2 (st D (D.symm x.2) p)) = _
  rw [sum_congr rfl fun (x : {x // D.A x c}) _ => show
    D.ν x * last n c v (st D x.2 (st D (D.symm x.2) p)) = D.ν x ^ 2 * (D.ν' c ^ 2 * nb v p) by
      rw [last_apply]; show _ * (_ * nb v p) = _; ring, ← sum_mul, D.eig]
  linear_combination (D.δ * (D.ν c * D.ν' c + 1) * nb v p) * D.inv c

theorem last_sq (n : ℕ) : last (D := D) n * last n = D.δ • last n := by
  funext c; apply LinearMap.ext; intro v; funext u
  induction u using P.cases with | _ a h u =>
  induction u using P.cases with | _ b h' p =>
  show last n c (last n c v) _ = D.δ * last n c v _
  by_cases hbc : b = c
  · subst hbc
    rw [last_apply, last_apply]
    show _ * nb (last n b v) p = _ * (_ * nb v p)
    rw [nb_last]; ring
  · rw [last_apply_ne hbc, last_apply_ne hbc, mul_zero]

theorem last_ext_last (n : ℕ) :
    last (D := D) (n + 1) * ext _ (last n) * last (n + 1) = last (n + 1) := by
  funext c; apply LinearMap.ext; intro v; funext u
  induction u using P.cases with | _ a h u =>
  induction u using P.cases with | _ b h' u =>
  induction u using P.cases with | _ d h'' p =>
  show last (n + 1) c (ext _ (last n) c (last (n + 1) c v)) _ = _
  by_cases hbc : b = c
  · subst hbc
    rw [last_apply, last_apply]
    congr 1
    rw [sum_eq_single (⟨d, h''⟩ : {x // D.A x b})]
    · rw [ext_apply, last_apply]
      rw [sum_eq_single (⟨b, D.symm h''⟩ : {x // D.A x d})]
      · rw [last_apply]
        show _ * (_ * (_ * (_ * nb v (st D h'' p)))) = nb v (st D h'' p)
        linear_combination (nb v (st D h'' p) * (D.ν d ^ 2 * D.ν' d ^ 2) *
          (D.ν b * D.ν' b + 1)) * D.inv b + (nb v (st D h'' p) * (D.ν d * D.ν' d + 1)) * D.inv d
      · rintro ⟨x, hx⟩ - hne
        rw [last_apply_ne (fun e => hne (Subtype.ext e)), mul_zero]
      · simp
    · rintro ⟨x, hx⟩ - hne
      rw [ext_apply, last_apply_ne (fun e => hne (Subtype.ext e.symm)), mul_zero]
    · simp
  · rw [last_apply_ne hbc, last_apply_ne hbc]

theorem ext_last_ext (n : ℕ) :
    ext _ (last (D := D) n) * last (n + 1) * ext _ (last n) = ext _ (last n) := by
  funext c; apply LinearMap.ext; intro v; funext u
  induction u using P.cases with | _ a h u =>
  induction u using P.cases with | _ b h' u =>
  induction u using P.cases with | _ d h'' p =>
  show ext _ (last n) c (last (n + 1) c (ext _ (last n) c v)) _ = _
  rw [ext_apply, ext_apply]
  by_cases hda : d = a
  · subst hda
    rw [last_apply, last_apply]
    congr 1
    rw [sum_eq_single (⟨c, D.symm h⟩ : {x // D.A x d})]
    · rw [last_apply, sum_eq_single (⟨d, h⟩ : {x // D.A x c})]
      · rw [ext_apply, last_apply]
        show _ * (_ * (_ * (_ * nb (fun q => v (st D h q)) p))) = nb (fun q => v (st D h q)) p
        linear_combination (nb (fun q => v (st D h q)) p * (D.ν d ^ 2 * D.ν' d ^ 2) *
          (D.ν c * D.ν' c + 1)) * D.inv c +
          (nb (fun q => v (st D h q)) p * (D.ν d * D.ν' d + 1)) * D.inv d
      · rintro ⟨x, hx⟩ - hne
        rw [ext_apply, last_apply_ne (fun e => hne (Subtype.ext e.symm)), mul_zero]
      · simp
    · rintro ⟨x, hx⟩ - hne
      rw [last_apply_ne (fun e => hne (Subtype.ext e)), mul_zero]
    · simp
  · rw [last_apply_ne hda, last_apply_ne hda]

/-- A sum over the paths with one more step. -/
theorem sum_st {M : Type*} [AddCommMonoid M] {n : ℕ} {c : V} (f : P D (n + 1) c → M) :
    ∑ u, f u = ∑ a : {a // D.A a c}, ∑ p : P D n a, f (st D a.2 p) :=
  Fintype.sum_sigma (fun u : Σ a : {a // D.A a c}, P D n a => f u)

/-- The generator is symmetric for the pairing `∑ v u * w u`, which it turns into a sum of
products. -/
theorem sum_mul_last {n : ℕ} {c : V} (v w : P D (n + 2) c → K) :
    ∑ u, v u * last n c w u = D.ν' c ^ 2 * ∑ p : P D n c, nb v p * nb w p := by
  have h1 : ∀ a : {a // D.A a c}, ∑ u : P D (n + 1) a, v (st D a.2 u) * last n c w (st D a.2 u) =
      ∑ p : P D n c, D.ν' c ^ 2 * (D.ν a * v (st D a.2 (st D (D.symm a.2) p)) * nb w p) := by
    intro a
    rw [sum_st, sum_eq_single (⟨c, D.symm a.2⟩ : {x // D.A x a})]
    · refine sum_congr rfl fun p _ => ?_
      rw [last_apply]
      show _ * (_ * nb w p) = _
      ring
    · rintro ⟨b, hb⟩ - hne
      refine sum_eq_zero fun p _ => ?_
      rw [last_apply_ne (fun e => hne (Subtype.ext e)), mul_zero]
    · simp
  rw [sum_st, sum_congr rfl fun a _ => h1 a, sum_comm, mul_sum]
  refine sum_congr rfl fun p _ => ?_
  rw [← mul_sum, ← sum_mul]; rfl

/-- Operators on the first `n` steps commute with the generator on the last two. -/
theorem last_ext_ext {n : ℕ} (f : Alg D n) :
    last n * ext _ (ext _ f) = ext _ (ext _ f) * last n := by
  funext c; apply LinearMap.ext; intro v; funext u
  induction u using P.cases with | _ a h u =>
  induction u using P.cases with | _ b h' p =>
  show last n c (ext _ (ext _ f) c v) _ = ext _ (ext _ f) c (last n c v) _
  rw [ext_apply, ext_apply]
  by_cases hbc : b = c
  · subst hbc
    simp only [last_apply, ext_apply]
    rw [show (fun q => D.ν a * D.ν' b ^ 2 * ∑ x : {x // D.A x b}, D.ν x *
        v (st D x.2 (st D (D.symm x.2) q))) = (D.ν a * D.ν' b ^ 2) • ∑ x : {x // D.A x b},
        D.ν x • (fun q => v (st D x.2 (st D (D.symm x.2) q))) by
      funext q; simp [Finset.sum_apply]]
    rw [map_smul, map_sum]
    simp only [map_smul, Pi.smul_apply, Finset.sum_apply, smul_eq_mul]
  · rw [last_apply_ne hbc]
    simp only [last_apply_ne hbc]
    exact (congrFun (map_zero (f b)) p).symm
/-! ## All generators -/

/-- The generators of level `n + 1`: the newest one and those of the level below. -/
def gen : ∀ n, Fin n → Alg D (n + 1)
  | 0 => Fin.elim0
  | n + 1 => fun i => Fin.lastCases (last n) (fun i => ext _ (gen n i)) i

theorem gen_last (n : ℕ) : gen (D := D) (n + 1) (Fin.last n) = last n := by
  rw [gen]; exact Fin.lastCases_last

theorem gen_castSucc (n : ℕ) (i : Fin n) :
    gen (D := D) (n + 1) i.castSucc = ext _ (gen n i) := by
  rw [gen]; exact Fin.lastCases_castSucc _

theorem gen_sq : ∀ (n : ℕ) (i : Fin n), gen (D := D) n i * gen n i = D.δ • gen n i
  | n + 1, i => by
    induction i using Fin.lastCases with
    | last => rw [gen_last, last_sq]
    | cast i => rw [gen_castSucc, ← map_mul, gen_sq n i, map_smul]

/-- **The Temperley–Lieb relation for neighbours.** -/
theorem gen_braid : ∀ (n : ℕ) (i j : Fin n), i.val + 1 = j.val →
    gen (D := D) n i * gen n j * gen n i = gen n i ∧ gen (D := D) n j * gen n i * gen n j = gen n j
  | n + 1, i, j, h => by
    obtain ⟨i, rfl⟩ : ∃ k : Fin n, i = k.castSucc := ⟨⟨i, by omega⟩, rfl⟩
    induction j using Fin.lastCases with
    | last =>
      obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by have := i.isLt; omega⟩
      obtain rfl : i = Fin.last n := Fin.ext (by simpa using h)
      rw [gen_castSucc, gen_last, gen_last]
      exact ⟨ext_last_ext n, last_ext_last n⟩
    | cast j =>
      have ih := gen_braid n i j h
      simp only [gen_castSucc, ← map_mul, ih.1, ih.2, and_self]

/-- **Distant generators commute.** -/
theorem gen_comm : ∀ (n : ℕ) (i j : Fin n), i.val + 1 < j.val →
    gen (D := D) n i * gen n j = gen n j * gen n i
  | n + 1, i, j, h => by
    obtain ⟨i, rfl⟩ : ∃ k : Fin n, i = k.castSucc := ⟨⟨i, by omega⟩, rfl⟩
    induction j using Fin.lastCases with
    | last =>
      obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by have := i.isLt; omega⟩
      obtain ⟨i, rfl⟩ : ∃ k : Fin n, i = k.castSucc := ⟨⟨i, by simp at h; omega⟩, rfl⟩
      rw [gen_castSucc, gen_castSucc, gen_last]
      exact (last_ext_ext _).symm
    | cast j => rw [gen_castSucc, gen_castSucc, ← map_mul, gen_comm n i j h, map_mul]

end QOU.PathTower
