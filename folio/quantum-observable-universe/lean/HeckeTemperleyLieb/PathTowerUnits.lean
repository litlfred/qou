import HeckeTemperleyLieb.PathTower
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.Module
import Mathlib.Algebra.Lie.OfAssociative

/-!
# From units on `n + 1` steps to units on `n + 2` steps

A tower of spaces of operators on paths, closed under brackets, under adding a step, and under the
two off-diagonal corners `e X (δ - e)` and `(δ - e) X e` of the newest generator. If such a tower
contains every off-diagonal unit at the vertices next to `c` on level `n + 1`, it contains every
off-diagonal unit at `c` on level `n + 2`.

Why. A unit of level `n + 1` acts on level `n + 2` at every end vertex at once. Multiplied by
`e`, it keeps only the end vertex `c` that equals the vertex before `a`, and there it becomes a sum
over the neighbours of `c`. The bracket with a diagonal difference separates the term at `a` from
the rest. So a single unit appears, and it joins two paths that end at `c`. Units with both
orientations compose, so the paths joined in this way form the classes of an equivalence relation,
and the units of level `n + 1` connect all of them.
-/

namespace QOU.PathTower

open Finset

universe u v
variable {K : Type v} [CommRing K] {V : Type u} [Fintype V] [DecidableEq V] {D : Data K V}

/-- The basis function of a path. -/
def sg {n : ℕ} {c : V} (x : P D n c) : P D n c → K := fun y => if y = x then 1 else 0

theorem sg_self {n : ℕ} {c : V} (x : P D n c) : (sg x : P D n c → K) x = 1 := if_pos rfl

theorem sg_ne {n : ℕ} {c : V} {x y : P D n c} (h : y ≠ x) : (sg x : P D n c → K) y = 0 := if_neg h

theorem sg_st {n : ℕ} {a c : V} (h h' : D.A a c) (x y : P D n a) :
    (sg (st D h x) : P D (n + 1) c → K) (st D h' y) = (sg x : P D n a → K) y := by
  simp only [sg, st_inj]

/-- The unit `|x⟩⟨y|` at the end vertex `c`. -/
def E {n : ℕ} {c : V} (x y : P D n c) : Alg D n :=
  Pi.single c ((LinearMap.proj y : (P D n c → K) →ₗ[K] K).smulRight (sg x))

theorem E_self {n : ℕ} {c : V} (x y : P D n c) (w : P D n c → K) :
    E x y c w = w y • sg x := by
  rw [E, Pi.single_eq_same]; rfl

theorem E_ne {n : ℕ} {c d : V} (hd : d ≠ c) (x y : P D n c) : E x y d = 0 := by
  rw [E, Pi.single_eq_of_ne hd]

/-- Equality at the vertex `c` is enough when both sides vanish elsewhere. -/
theorem alg_ext {n : ℕ} (c : V) {f g : Alg D n} (h : ∀ w, f c w = g c w)
    (h' : ∀ d, d ≠ c → f d = g d) : f = g := by
  funext d
  by_cases hd : d = c
  · subst hd; exact LinearMap.ext h
  · exact h' d hd

theorem E_mul_E {n : ℕ} {c : V} (x y z w : P D n c) :
    E x y * E z w = if y = z then E x w else 0 := by
  refine alg_ext c (fun v => ?_) (fun d hd => ?_)
  · show E x y c (E z w c v) = _
    rw [E_self, E_self]
    split_ifs with h
    · subst h; rw [E_self, Pi.smul_apply, sg_self, smul_eq_mul, mul_one]
    · rw [Pi.smul_apply, sg_ne h, smul_zero, zero_smul]; rfl
  · show E x y d * E z w d = _
    rw [E_ne hd, zero_mul]
    split_ifs
    · rw [E_ne hd]
    · rfl

/-! ## Units with one more step -/

theorem ext_E_self {n : ℕ} {a c : V} (h : D.A a c) (x y : P D n a) (w : P D (n + 1) c → K) :
    ext n (E x y) c w = w (st D h y) • sg (st D h x) := by
  funext u
  induction u using P.cases with | _ b h' p =>
  rw [ext_apply]
  by_cases hb : b = a
  · subst hb
    rw [E_self]
    simp only [Pi.smul_apply, smul_eq_mul, sg_st]
  · rw [E_ne hb, Pi.smul_apply, sg_ne (st_ne h' h hb p x), smul_zero]; rfl

theorem ext_E_of_not {n : ℕ} {a c : V} (h : ¬ D.A a c) (x y : P D n a) : ext n (E x y) c = 0 := by
  apply LinearMap.ext; intro w; funext u
  induction u using P.cases with | _ b h' p =>
  rw [ext_apply, E_ne (fun e => h (by rw [← e]; exact h'))]; rfl

/-- The vector that `last` makes from a path with equal vertices at the end and two before it. -/
def fan {n : ℕ} {c : V} (p : P D n c) : P D (n + 2) c → K :=
  ∑ x : {x // D.A x c}, D.ν x • sg (st D x.2 (st D (D.symm x.2) p))

theorem last_single {n : ℕ} {a c : V} (h : D.A a c) (p : P D n c) :
    last n c (sg (st D h (st D (D.symm h) p))) = (D.ν a * D.ν' c ^ 2) • fan p := by
  funext u
  induction u using P.cases with | _ b k u =>
  induction u using P.cases with | _ d k' q =>
  have key : ∀ (x : {x // D.A x c}), x ≠ ⟨b, k⟩ → ∀ (r : P D (n + 1) b) (r' : P D (n + 1) x),
      (sg (st D x.2 r') : P D (n + 2) c → K) (st D k r) = 0 := fun x hx r r' =>
    sg_ne (st_ne k x.2 (fun e => hx (Subtype.ext e.symm)) _ _)
  rw [Pi.smul_apply, fan, Finset.sum_apply, sum_eq_single (⟨b, k⟩ : {x // D.A x c})
    (fun x _ hx => by rw [Pi.smul_apply, key x hx, smul_zero]) (by simp)]
  by_cases hdc : d = c
  · subst hdc
    rw [last_apply, sum_eq_single (⟨a, h⟩ : {x // D.A x d})
      (fun x _ hx => by
        rw [sg_ne (st_ne x.2 h (fun e => hx (Subtype.ext e)) _ _), mul_zero])
      (by simp)]
    simp only [Pi.smul_apply, smul_eq_mul, sg_st]
    ring
  · rw [last_apply_ne hdc, Pi.smul_apply,
      sg_ne (fun e => st_ne k' (D.symm k) hdc q p (st_inj.1 e))]
    simp

theorem last_single_ne {n : ℕ} {a b c : V} (hbc : b ≠ c) (h : D.A a c) (h' : D.A b a)
    (p : P D n b) : last n c (sg (st D h (st D h' p))) = 0 := by
  funext u
  induction u using P.cases with | _ x k u =>
  induction u using P.cases with | _ d k' q =>
  by_cases hdc : d = c
  · subst hdc
    rw [last_apply]
    refine (mul_eq_zero_of_right _ (sum_eq_zero fun x _ => ?_))
    by_cases hx : (x : V) = a
    · obtain ⟨x, hx'⟩ := x
      subst hx
      rw [sg_ne (fun e => st_ne _ h' (Ne.symm hbc) _ _ (st_inj.1 e)), mul_zero]
    · rw [sg_ne (st_ne x.2 h hx _ _), mul_zero]
  · rw [last_apply_ne hdc]; rfl

/-! ## Towers of operator spaces -/

/-- A tower closed under brackets, under one more step, and under the two off-diagonal corners of
the newest generator. -/
structure Closed (𝓛 : ∀ n, Submodule K (Alg D n)) : Prop where
  lie : ∀ {n} {X Y : Alg D n}, X ∈ 𝓛 n → Y ∈ 𝓛 n → X * Y - Y * X ∈ 𝓛 n
  ext : ∀ {n} {X : Alg D n}, X ∈ 𝓛 n → ext n X ∈ 𝓛 (n + 1)
  left : ∀ {n} {X : Alg D (n + 2)}, X ∈ 𝓛 (n + 2) → last n * X * (D.δ • 1 - last n) ∈ 𝓛 (n + 2)
  right : ∀ {n} {X : Alg D (n + 2)}, X ∈ 𝓛 (n + 2) → (D.δ • 1 - last n) * X * last n ∈ 𝓛 (n + 2)

/-- All off-diagonal units at `c` on level `n`. -/
def OffDiag (𝓛 : ∀ n, Submodule K (Alg D n)) (n : ℕ) (c : V) : Prop :=
  ∀ x y : P D n c, x ≠ y → E x y ∈ 𝓛 n

variable {𝓛 : ∀ n, Submodule K (Alg D n)}

/-- Two paths are joined when both units between them are in the tower. -/
def Joined (𝓛 : ∀ n, Submodule K (Alg D n)) {n : ℕ} {c : V} (x y : P D n c) : Prop :=
  x = y ∨ (E x y ∈ 𝓛 n ∧ E y x ∈ 𝓛 n)

theorem Joined.symm {n : ℕ} {c : V} {x y : P D n c} (h : Joined 𝓛 x y) : Joined 𝓛 y x :=
  h.imp Eq.symm And.symm

theorem Joined.trans (H : Closed 𝓛) {n : ℕ} {c : V} {x y z : P D n c} (h : Joined 𝓛 x y)
    (h' : Joined 𝓛 y z) : Joined 𝓛 x z := by
  by_cases hxz : x = z
  · exact Or.inl hxz
  rcases h with rfl | h
  · exact h'
  rcases h' with rfl | h'
  · exact Or.inr h
  have h1 := H.lie h.1 h'.1
  have h2 := H.lie h'.2 h.2
  rw [E_mul_E, E_mul_E, if_pos rfl, if_neg (Ne.symm hxz), sub_zero] at h1
  rw [E_mul_E, E_mul_E, if_pos rfl, if_neg hxz, sub_zero] at h2
  exact Or.inr ⟨h1, h2⟩

theorem units_of_joined {n : ℕ} {c : V} (h : ∀ x y : P D n c, Joined 𝓛 x y) : OffDiag 𝓛 n c :=
  fun x y hxy => ((h x y).resolve_left hxy).1

theorem diff_mem (H : Closed 𝓛) {n : ℕ} {c : V} (h : OffDiag 𝓛 n c) {x y : P D n c} (hxy : x ≠ y) :
    E x x - E y y ∈ 𝓛 n := by
  have := H.lie (h x y hxy) (h y x (Ne.symm hxy))
  rwa [E_mul_E, E_mul_E, if_pos rfl, if_pos rfl] at this

theorem ext_diff_self {n : ℕ} {a c : V} (h : D.A a c) (x y : P D n a) (w : P D (n + 1) c → K) :
    ext n (E x x - E y y) c w = w (st D h x) • sg (st D h x) - w (st D h y) • sg (st D h y) := by
  rw [map_sub, Pi.sub_apply, LinearMap.sub_apply, ext_E_self, ext_E_self]

theorem fan_apply {n : ℕ} {a c : V} (h : D.A a c) (p : P D n c) :
    (fan p : P D (n + 2) c → K) (st D h (st D (D.symm h) p)) = D.ν a := by
  rw [fan, Finset.sum_apply, sum_eq_single (⟨a, h⟩ : {x // D.A x c})
    (fun x _ hx => by
      rw [Pi.smul_apply, sg_ne (st_ne h x.2 (fun e => hx (Subtype.ext e.symm)) _ _), smul_zero])
    (by simp), Pi.smul_apply, sg_self, smul_eq_mul, mul_one]

theorem fan_apply_ne {n : ℕ} {a b c : V} (hbc : b ≠ c) (h : D.A a c) (h' : D.A b a) (p : P D n c)
    (q : P D n b) : (fan p : P D (n + 2) c → K) (st D h (st D h' q)) = 0 := by
  rw [fan, Finset.sum_apply]
  refine sum_eq_zero fun x _ => ?_
  rw [Pi.smul_apply, sg_ne, smul_zero]
  intro e
  obtain ⟨x, hx⟩ := x
  obtain rfl : a = x := congrArg (fun u : P D (n + 2) c => (u.1.1 : V)) e
  exact st_ne h' (D.symm h) hbc q p (st_inj.1 e)

section Seed

variable {n : ℕ} {a b c : V} (h : D.A a c) (p : P D n c) (h' : D.A b a) (q : P D n b)

/-- The first corner of a unit: at `c` it is a sum over the neighbours of `c`. -/
theorem corner_left (hbc : b ≠ c) :
    last n * ext _ (E (st D (D.symm h) p) (st D h' q)) * (D.δ • 1 - last n) =
      (D.δ * (D.ν a * D.ν' c ^ 2)) • ∑ x : {x // D.A x c}, D.ν x •
        E (st D x.2 (st D (D.symm x.2) p)) (st D h (st D h' q)) := by
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show last n c (ext _ (E _ _) c (D.δ • w - last n c w)) = (D.δ * (D.ν a * D.ν' c ^ 2)) •
      (∑ x : {x // D.A x c}, D.ν x • E (st D x.2 (st D (D.symm x.2) p)) (st D h (st D h' q))) c w
    rw [ext_E_self h, Pi.sub_apply, last_apply_ne hbc, sub_zero, map_smul, last_single,
      Finset.sum_apply, LinearMap.sum_apply, fan]
    simp only [Pi.smul_apply, LinearMap.smul_apply, E_self, smul_sum, smul_smul, smul_eq_mul]
    exact sum_congr rfl fun x _ => by congr 1; ring
  · have h0 : last n d * ext _ (E (st D (D.symm h) p) (st D h' q)) d = 0 := by
      by_cases had : D.A a d
      · refine LinearMap.ext fun w => ?_
        show last n d (ext _ (E _ _) d w) = 0
        rw [ext_E_self had, map_smul, last_single_ne (Ne.symm hd), smul_zero]
      · rw [ext_E_of_not had, mul_zero]
    show last n d * ext _ (E _ _) d * _ = _
    rw [h0, zero_mul, Pi.smul_apply, Finset.sum_apply]
    simp [E_ne hd]

/-- The second corner, with the unit reversed. -/
theorem corner_right (hbc : b ≠ c) :
    (D.δ • 1 - last n) * ext _ (E (st D h' q) (st D (D.symm h) p)) * last n =
      (D.δ * (D.ν a * D.ν' c ^ 2)) • ∑ x : {x // D.A x c}, D.ν x •
        E (st D h (st D h' q)) (st D x.2 (st D (D.symm x.2) p)) := by
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show (D.δ • ext _ (E _ _) c (last n c w) - last n c (ext _ (E _ _) c (last n c w))) = _
    rw [ext_E_self h, map_smul, last_single_ne hbc, smul_zero, sub_zero, last_apply,
      Pi.smul_apply, Finset.sum_apply, LinearMap.smul_apply, LinearMap.sum_apply]
    simp only [Pi.smul_apply, LinearMap.smul_apply, E_self, smul_smul, ← sum_smul]
    congr 1
    simp only [mul_assoc]
  · have h0 : ext _ (E (st D h' q) (st D (D.symm h) p)) d * last n d = 0 := by
      by_cases had : D.A a d
      · refine LinearMap.ext fun w => ?_
        show ext _ (E _ _) d (last n d w) = 0
        rw [ext_E_self had, last_apply_ne (Ne.symm hd), zero_smul]
      · rw [ext_E_of_not had, zero_mul]
    show _ * ext _ (E _ _) d * last n d = _
    rw [mul_assoc, h0, mul_zero, Pi.smul_apply, Finset.sum_apply]
    simp [E_ne hd]

/-- The bracket with a diagonal difference separates the term at `a`. -/
theorem separate_left (hbc : b ≠ c) (T : Alg D (n + 2))
    (hT : T = ∑ x : {x // D.A x c}, D.ν x •
        E (st D x.2 (st D (D.symm x.2) p)) (st D h (st D h' q))) :
    let H := ext _ (E (st D (D.symm h) p) (st D (D.symm h) p) - E (st D h' q) (st D h' q))
    H * T - T * H = D.ν a • E (st D h (st D (D.symm h) p)) (st D h (st D h' q)) + T := by
  intro H
  have hTc : ∀ w, T c w = w (st D h (st D h' q)) • fan p := fun w => by
    rw [hT, Finset.sum_apply, LinearMap.sum_apply, fan, smul_sum]
    exact sum_congr rfl fun x _ => by
      rw [Pi.smul_apply, LinearMap.smul_apply, E_self, smul_comm]
  have hTd : ∀ d, d ≠ c → T d = 0 := fun d hd => by
    rw [hT, Finset.sum_apply]; exact sum_eq_zero fun x _ => by rw [Pi.smul_apply, E_ne hd, smul_zero]
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show H c (T c w) - T c (H c w) = D.ν a • E _ _ c w + T c w
    rw [hTc, hTc, E_self, map_smul]
    simp only [H, ext_diff_self h]
    rw [fan_apply, fan_apply_ne hbc, Pi.sub_apply, Pi.smul_apply, Pi.smul_apply, sg_self,
      sg_ne (fun e => st_ne h' (D.symm h) hbc q p (st_inj.1 e))]
    simp only [smul_eq_mul]
    module
  · show H d * T d - T d * H d = D.ν a • E _ _ d + T d
    rw [hTd d hd, E_ne hd]; simp

theorem separate_right (hbc : b ≠ c) (T : Alg D (n + 2))
    (hT : T = ∑ x : {x // D.A x c}, D.ν x •
        E (st D h (st D h' q)) (st D x.2 (st D (D.symm x.2) p))) :
    let H := ext _ (E (st D (D.symm h) p) (st D (D.symm h) p) - E (st D h' q) (st D h' q))
    T * H - H * T = D.ν a • E (st D h (st D h' q)) (st D h (st D (D.symm h) p)) + T := by
  intro H
  have hTc : ∀ w, T c w = (∑ x : {x // D.A x c}, D.ν x * w (st D x.2 (st D (D.symm x.2) p))) •
      sg (st D h (st D h' q)) := fun w => by
    rw [hT, Finset.sum_apply, LinearMap.sum_apply, sum_smul]
    exact sum_congr rfl fun x _ => by
      rw [Pi.smul_apply, LinearMap.smul_apply, E_self, smul_smul]
  have hTd : ∀ d, d ≠ c → T d = 0 := fun d hd => by
    rw [hT, Finset.sum_apply]; exact sum_eq_zero fun x _ => by rw [Pi.smul_apply, E_ne hd, smul_zero]
  have key : ∀ w : P D (n + 2) c → K, ∑ x : {x // D.A x c}, D.ν x *
      (w (st D h (st D (D.symm h) p)) • sg (st D h (st D (D.symm h) p)) -
        w (st D h (st D h' q)) • sg (st D h (st D h' q)) : P D (n + 2) c → K)
          (st D x.2 (st D (D.symm x.2) p)) = D.ν a * w (st D h (st D (D.symm h) p)) := fun w => by
    rw [sum_eq_single (⟨a, h⟩ : {x // D.A x c}) (fun x _ hx => by
      have hx' : (x : V) ≠ a := fun e => hx (Subtype.ext e)
      rw [Pi.sub_apply, Pi.smul_apply, Pi.smul_apply, sg_ne (st_ne x.2 h hx' _ _),
        sg_ne (st_ne x.2 h hx' _ _), smul_zero, smul_zero, sub_zero, mul_zero]) (by simp)]
    rw [Pi.sub_apply, Pi.smul_apply, Pi.smul_apply, sg_self,
      sg_ne (fun e => st_ne (D.symm h) h' (Ne.symm hbc) p q (st_inj.1 e)), smul_eq_mul, mul_one,
      smul_zero, sub_zero]
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show T c (H c w) - H c (T c w) = D.ν a • E _ _ c w + T c w
    rw [hTc, hTc w, E_self, map_smul]
    simp only [H, ext_diff_self h]
    rw [key, sg_self, sg_ne (fun e => st_ne (D.symm h) h' (Ne.symm hbc) p q (st_inj.1 e))]
    module
  · show T d * H d - H d * T d = D.ν a • E _ _ d + T d
    rw [hTd d hd, E_ne hd]; simp

/-- A path to `a` through `c` and a path to `a` avoiding `c` in its last step are joined at `c`, and
so is every path that leaves `c` and returns. -/
theorem seed (H : Closed 𝓛) (hδ : IsUnit D.δ) (hbc : b ≠ c) (hU : OffDiag 𝓛 (n + 1) a) :
    Joined 𝓛 (st D h (st D (D.symm h) p)) (st D h (st D h' q)) ∧
      ((∑ x : {x // D.A x c}, D.ν x • E (st D x.2 (st D (D.symm x.2) p)) (st D h (st D h' q))) ∈
        𝓛 (n + 2) ∧
      (∑ x : {x // D.A x c}, D.ν x • E (st D h (st D h' q)) (st D x.2 (st D (D.symm x.2) p))) ∈
        𝓛 (n + 2)) := by
  have hpq : st D (D.symm h) p ≠ st D h' q := st_ne _ _ (Ne.symm hbc) _ _
  have hu : ∀ v : V, IsUnit (D.ν v) := fun v => ⟨⟨_, _, D.inv v, by rw [mul_comm]; exact D.inv v⟩, rfl⟩
  have hu' : IsUnit (D.δ * (D.ν a * D.ν' c ^ 2)) :=
    hδ.mul ((hu a).mul ((show IsUnit (D.ν' c) from ⟨⟨_, _, by rw [mul_comm]; exact D.inv c, D.inv c⟩, rfl⟩).pow 2))
  have cancel : ∀ (r : K), IsUnit r → ∀ X : Alg D (n + 2), r • X ∈ 𝓛 (n + 2) → X ∈ 𝓛 (n + 2) := by
    rintro _ ⟨r, rfl⟩ X hX
    have := (𝓛 (n + 2)).smul_mem (↑r⁻¹ : K) hX
    rwa [smul_smul, Units.inv_mul, one_smul] at this
  have h1 := H.left (H.ext (hU _ _ hpq))
  have h2 := H.right (H.ext (hU _ _ (Ne.symm hpq)))
  rw [corner_left h p h' q hbc] at h1
  rw [corner_right h p h' q hbc] at h2
  have h1 := cancel _ hu' _ h1
  have h2 := cancel _ hu' _ h2
  have hd := H.ext (diff_mem H hU hpq)
  have h3 := H.lie hd h1
  have h4 := H.lie h2 hd
  rw [separate_left h p h' q hbc _ rfl] at h3
  rw [separate_right h p h' q hbc _ rfl] at h4
  exact ⟨Or.inr ⟨cancel _ (hu a) _ (((𝓛 _).add_mem_iff_left h1).1 h3),
    cancel _ (hu a) _ (((𝓛 _).add_mem_iff_left h2).1 h4)⟩, h1, h2⟩

end Seed

section Expansion

theorem eq_sum_sg {n : ℕ} {c : V} (w : P D n c → K) : w = ∑ y, w y • sg y := by
  funext z; rw [Finset.sum_apply, sum_eq_single z]
  · rw [Pi.smul_apply, sg_self, smul_eq_mul, mul_one]
  · intro y _ hy; rw [Pi.smul_apply, sg_ne (Ne.symm hy), smul_zero]
  · simp

/-- Every element is the sum of its entries times the units. -/
theorem eq_sum_E {n : ℕ} (X : Alg D n) :
    X = ∑ c, ∑ x : P D n c, ∑ y : P D n c, X c (sg y) x • E x y := by
  funext d
  rw [Finset.sum_apply, sum_eq_single d]
  · refine LinearMap.ext fun w => funext fun u => ?_
    simp only [Finset.sum_apply, LinearMap.sum_apply, Pi.smul_apply, LinearMap.smul_apply, E_self,
      smul_eq_mul]
    rw [sum_eq_single u]
    · conv_lhs => rw [eq_sum_sg w, map_sum, Finset.sum_apply]
      refine sum_congr rfl fun y _ => ?_
      rw [map_smul, Pi.smul_apply, sg_self, smul_eq_mul]; ring
    · intro x _ hx; exact sum_eq_zero fun y _ => by rw [sg_ne (Ne.symm hx)]; ring
    · simp
  · intro c _ hc
    simp only [Finset.sum_apply, Pi.smul_apply, E_ne (Ne.symm hc), smul_zero, sum_const_zero]
  · simp

theorem mul_E {n : ℕ} {c : V} (M : Alg D n) (x y : P D n c) :
    M * E x y = ∑ u, M c (sg x) u • E u y := by
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show M c (E x y c w) = _
    rw [E_self, map_smul, Finset.sum_apply, LinearMap.sum_apply]
    conv_lhs => rw [eq_sum_sg (M c (sg x)), smul_sum]
    refine sum_congr rfl fun u _ => ?_
    rw [Pi.smul_apply, LinearMap.smul_apply, E_self, smul_comm]
  · show M d * E x y d = _
    rw [E_ne hd, mul_zero, Finset.sum_apply]
    exact (sum_eq_zero fun u _ => by rw [Pi.smul_apply, E_ne hd, smul_zero]).symm

theorem E_mul {n : ℕ} {c : V} (M : Alg D n) (x y : P D n c) :
    E x y * M = ∑ v, M c (sg v) y • E x v := by
  refine alg_ext c (fun w => ?_) (fun d hd => ?_)
  · show E x y c (M c w) = _
    rw [E_self, Finset.sum_apply, LinearMap.sum_apply]
    conv_lhs => rw [eq_sum_sg w, map_sum, Finset.sum_apply, sum_smul]
    refine sum_congr rfl fun u _ => ?_
    rw [Pi.smul_apply, LinearMap.smul_apply, E_self, map_smul, Pi.smul_apply, smul_eq_mul, mul_smul,
      smul_comm]
  · show E x y d * M d = _
    rw [E_ne hd, zero_mul, Finset.sum_apply]
    exact (sum_eq_zero fun u _ => by rw [Pi.smul_apply, E_ne hd, smul_zero]).symm

/-- Off-diagonal units and differences of diagonal units give every operator with trace zero in each
block. -/
theorem mem_of_trace {n : ℕ} {S : Submodule K (Alg D n)}
    (hU : ∀ c, ∀ x y : P D n c, x ≠ y → E x y ∈ S ∧ E x x - E y y ∈ S) {X : Alg D n}
    (hX : ∀ c, ∑ x, X c (sg x) x = 0) : X ∈ S := by
  rw [eq_sum_E X]
  refine Submodule.sum_mem _ fun c _ => ?_
  rcases isEmpty_or_nonempty (P D n c) with h | ⟨⟨x₀⟩⟩
  · simp
  have hdiag : ∑ x : P D n c, X c (sg x) x • E x x ∈ S := by
    have e : ∑ x : P D n c, X c (sg x) x • E x x =
        ∑ x : P D n c, X c (sg x) x • (E x x - E x₀ x₀) := by
      simp only [smul_sub, sum_sub_distrib, ← sum_smul, hX c, zero_smul, sub_zero]
    rw [e]
    refine Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ ?_
    by_cases hx : x = x₀
    · rw [hx, sub_self]; exact Submodule.zero_mem _
    · exact (hU c x x₀ hx).2
  have e : ∑ x : P D n c, ∑ y : P D n c, X c (sg y) x • E x y =
      ∑ x : P D n c, X c (sg x) x • E x x +
        ∑ x : P D n c, ∑ y ∈ univ.erase x, X c (sg y) x • E x y := by
    rw [← sum_add_distrib]
    exact sum_congr rfl fun x _ => (add_sum_erase _ _ (mem_univ x)).symm
  rw [e]
  exact Submodule.add_mem _ hdiag (Submodule.sum_mem _ fun x _ => Submodule.sum_mem _ fun y hy =>
    Submodule.smul_mem _ _ (hU c x y (Ne.symm (ne_of_mem_erase hy))).1)

/-- The trace of a block in the coordinates of the paths. -/
theorem trace_eq {n : ℕ} {c : V} (f : Module.End K (P D n c → K)) :
    LinearMap.trace K _ f = ∑ x, f (sg x) x := by
  have hf : f = ∑ x : P D n c, (LinearMap.proj (R := K) (φ := fun _ : P D n c => K) x).smulRight
      (f (sg x)) := by
    refine LinearMap.ext fun w => ?_
    conv_lhs => rw [eq_sum_sg w, map_sum]
    rw [LinearMap.sum_apply]
    exact sum_congr rfl fun x _ => map_smul _ _ _
  conv_lhs => rw [hf, map_sum]
  exact sum_congr rfl fun x _ => LinearMap.trace_smulRight _ _

end Expansion

section Away

variable {m : ℕ} {D : Data K (Fin m)}

variable (D) in
/-- The projection on the blocks other than the block of vertex `1` on three strands. -/
def away : Alg D 3 := fun d => if d.val = 1 then 0 else 1

theorem ext_away_apply {a d : Fin m} (h : D.A a d) (w : P D 4 d → K) (y : P D 3 a) :
    ext 3 (away D) d w (st _ h y) = if a.val = 1 then 0 else w (st _ h y) := by
  rw [ext_apply, away]; split_ifs <;> rfl

end Away

end QOU.PathTower
