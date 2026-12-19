import QOU.StandardModel.RankTwoProductForm
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# Product form on the three-strand gauge model, faithfulness discharged

Bean `qou-ijqk`. `RankTwoProductForm.product_form` assumes that the thirty words
`{1, g, h, gh, hg} × {1, g', h', g'h', h'g', g'h'g'}` are linearly independent. Here that is
proved for the intended model: three strands of `U = V ⊗ W`, with `V` of rank two carrying the
Jimbo crossing with parameter `q` and `W` of rank three carrying it with parameter `p`.

* The flavour space is `Fin 2 × Fin 2 × Fin 2 → R` and the colour space `Fin 3 × Fin 3 × Fin 3 → R`.
  The crossings `c12`, `c23` act on adjacent pairs. The three-strand space of `U` is
  `(Fin 2 × Fin 2 × Fin 2) × (Fin 3 × Fin 3 × Fin 3) → R`, and `Lf`, `Lc` let a flavour and a colour
  operator act on it. They commute.
* `flavour_indep`, `colour_indep`: the five flavour words and the six colour words are linearly
  independent, for every `q`. Each word is the only one, among those not yet shown to vanish,
  with a nonzero coefficient at one entry, and that coefficient is `1`.
* `tens_indep`: products of independent flavour and colour families are independent. This uses
  only linearity.
* `product_form_model`: on this model a gauge crossing `a + b g + c g' + d g g'` that satisfies the
  braid relation with its translate has `a d = b c`. The hypotheses are `q q⁻¹ = 1`, `p p⁻¹ = 1`,
  `q ≠ q⁻¹`, `p ≠ p⁻¹`, `R` a domain. Faithfulness is no longer assumed.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.RankTwoProductFormModel

open Finset QOU.StandardModel.RankTwoColourJunction.ProductForm

variable {R : Type*} [CommRing R]

/-- Three strands of a rank-`d` space. -/
abbrev T3 (d : ℕ) := Fin d × Fin d × Fin d

/-- The Jimbo crossing on one pair `(a, b)`, as a formula in the values `f`. -/
def pairVal (q qi : R) {d : ℕ} (a b : Fin d) (f : Fin d → Fin d → R) : R :=
  if a = b then qi * f a b else if a < b then -(q - qi) * f a b + f b a else f b a

/-- The crossing of strands one and two. -/
def c12 (d : ℕ) (q qi : R) : Module.End R (T3 d → R) where
  toFun f x := pairVal q qi x.1 x.2.1 (fun a b => f (a, b, x.2.2))
  map_add' f g := by funext x; simp only [pairVal, Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by
    funext x; simp only [pairVal, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- The crossing of strands two and three. -/
def c23 (d : ℕ) (q qi : R) : Module.End R (T3 d → R) where
  toFun f x := pairVal q qi x.2.1 x.2.2 (fun b c => f (x.1, b, c))
  map_add' f g := by funext x; simp only [pairVal, Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by
    funext x; simp only [pairVal, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Indicator vector. -/
def ind {d : ℕ} (y : T3 d) : T3 d → R := fun x => if x = y then 1 else 0

set_option maxHeartbeats 2000000 in
theorem hecke12 (d : ℕ) [NeZero d] {q qi : R} (hq : q * qi = 1) :
    c12 d q qi * c12 d q qi = (qi - q) • c12 d q qi + 1 := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    c12, LinearMap.coe_mk, AddHom.coe_mk, pairVal, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy a b with h | h | h
  · simp [h, h.ne, h.not_gt, ne_of_gt h]
  · subst h; simp; grind
  · simp [h, h.ne', h.not_gt]; grind

set_option maxHeartbeats 2000000 in
theorem hecke23 (d : ℕ) [NeZero d] {q qi : R} (hq : q * qi = 1) :
    c23 d q qi * c23 d q qi = (qi - q) • c23 d q qi + 1 := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    c23, LinearMap.coe_mk, AddHom.coe_mk, pairVal, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy b c with h | h | h
  · simp [h, h.ne, h.not_gt, ne_of_gt h]
  · subst h; simp; grind
  · simp [h, h.ne', h.not_gt]; grind

set_option maxHeartbeats 4000000 in
theorem braid2 {q qi : R} (hq : q * qi = 1) : c23 2 q qi * c12 2 q qi * c23 2 q qi =
    c12 2 q qi * c23 2 q qi * c12 2 q qi := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := { decide := true }) [c12, c23, pairVal] <;> (first | ring1 | grind)

set_option maxHeartbeats 4000000 in
theorem braid3 {q qi : R} (hq : q * qi = 1) : c23 3 q qi * c12 3 q qi * c23 3 q qi =
    c12 3 q qi * c23 3 q qi * c12 3 q qi := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := { decide := true }) [c12, c23, pairVal] <;> (first | ring1 | grind)

set_option maxHeartbeats 4000000 in
/-- The Temperley–Lieb relation of the rank-two strand, with parameter `qi`. -/
theorem tl2 {q qi : R} (hq : q * qi = 1) : c12 2 q qi * c23 2 q qi * c12 2 q qi =
    qi • (c12 2 q qi * c23 2 q qi) + qi • (c23 2 q qi * c12 2 q qi) - qi ^ 2 • c12 2 q qi
      - qi ^ 2 • c23 2 q qi + qi ^ 3 • (1 : Module.End R (T3 2 → R)) := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := { decide := true }) [c12, c23, pairVal] <;> grind

section Lifts

variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]

/-- A flavour operator acting on the first factor. -/
def Lf (A : Module.End R (X → R)) : Module.End R (X × Y → R) where
  toFun f z := A (fun x' => f (x', z.2)) z.1
  map_add' f g := by
    funext z
    change A ((fun x' => f (x', z.2)) + fun x' => g (x', z.2)) z.1 = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext z
    change A (c • fun x' => f (x', z.2)) z.1 = _
    rw [map_smul]; rfl

/-- A colour operator acting on the second factor. -/
def Lc (B : Module.End R (Y → R)) : Module.End R (X × Y → R) where
  toFun f z := B (fun y' => f (z.1, y')) z.2
  map_add' f g := by
    funext z
    change B ((fun y' => f (z.1, y')) + fun y' => g (z.1, y')) z.2 = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext z
    change B (c • fun y' => f (z.1, y')) z.2 = _
    rw [map_smul]; rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lf_mul (A A' : Module.End R (X → R)) : Lf (Y := Y) (A * A') = Lf A * Lf A' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lc_mul (B B' : Module.End R (Y → R)) : Lc (X := X) (B * B') = Lc B * Lc B' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lf_one : Lf (Y := Y) (1 : Module.End R (X → R)) = 1 := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lc_one : Lc (X := X) (1 : Module.End R (Y → R)) = 1 := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lf_add (A A' : Module.End R (X → R)) : Lf (Y := Y) (A + A') = Lf A + Lf A' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lc_add (B B' : Module.End R (Y → R)) : Lc (X := X) (B + B') = Lc B + Lc B' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lf_sub (A A' : Module.End R (X → R)) : Lf (Y := Y) (A - A') = Lf A - Lf A' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lc_sub (B B' : Module.End R (Y → R)) : Lc (X := X) (B - B') = Lc B - Lc B' := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lf_smul (r : R) (A : Module.End R (X → R)) : Lf (Y := Y) (r • A) = r • Lf A := rfl

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem Lc_smul (r : R) (B : Module.End R (Y → R)) : Lc (X := X) (r • B) = r • Lc B := rfl

/-- A linear map on `X → R` is the sum of its values on indicators. -/
theorem apply_eq_sum (A : Module.End R (X → R)) (u : X → R) (x : X) :
    A u x = ∑ i, u i * A (fun j => if i = j then 1 else 0) x := by
  conv_lhs => rw [LinearMap.pi_apply_eq_sum_univ A u]
  simp [Finset.sum_apply]

/-- Flavour and colour operators commute. -/
theorem Lf_Lc_comm (A : Module.End R (X → R)) (B : Module.End R (Y → R)) :
    Lf A * Lc B = Lc B * Lf A := by
  refine LinearMap.ext fun f => funext fun z => ?_
  change A (fun x' => B (fun y' => f (x', y')) z.2) z.1 =
    B (fun y' => A (fun x' => f (x', y')) z.1) z.2
  have h1 : (fun x' => B (fun y' => f (x', y')) z.2) =
      fun x' => ∑ j, f (x', j) * B (fun k => if j = k then 1 else 0) z.2 := by
    funext x'; exact apply_eq_sum B _ _
  have h2 : (fun y' => A (fun x' => f (x', y')) z.1) =
      fun y' => ∑ i, f (i, y') * A (fun k => if i = k then 1 else 0) z.1 := by
    funext y'; exact apply_eq_sum A _ _
  rw [h1, h2, apply_eq_sum A, apply_eq_sum B]
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  ring

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
/-- A flavour-colour product acts on a product vector factor by factor. -/
theorem LfLc_tens (A : Module.End R (X → R)) (B : Module.End R (Y → R)) (u : X → R) (v : Y → R)
    (x : X) (y : Y) :
    ((Lf A * Lc B : Module.End R (X × Y → R)) (fun z : X × Y => u z.1 * v z.2)) (x, y) =
      A u x * B v y := by
  change A (fun x' => B (fun y' => u x' * v y') y) x = A u x * B v y
  have : (fun x' => B (fun y' => u x' * v y') y) = B v y • u := by
    funext x'
    have e : (fun y' => u x' * v y') = u x' • v := by funext; simp
    rw [e, map_smul]; simp [mul_comm]
  rw [this, map_smul]; simp [mul_comm]

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
/-- **Products of independent families are independent.** Only linearity is used. -/
theorem tens_indep {ι κ : Type*} [Fintype ι] [Fintype κ]
    (A : ι → Module.End R (X → R)) (B : κ → Module.End R (Y → R))
    (hA : ∀ c : ι → R, ∑ i, c i • A i = 0 → ∀ i, c i = 0)
    (hB : ∀ c : κ → R, ∑ j, c j • B j = 0 → ∀ j, c j = 0) :
    LinearIndependent R (fun ij : ι × κ => Lf (A ij.1) * Lc (B ij.2)) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc ij
  have key : ∀ u v x y, ∑ i, ∑ j, c (i, j) * (A i u x * B j v y) = 0 := by
    intro u v x y
    have := congrFun (LinearMap.congr_fun hc (fun z => u z.1 * v z.2)) (x, y)
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, LfLc_tens, Fintype.sum_prod_type, LinearMap.zero_apply, Pi.zero_apply] at this
    exact this
  have hd : ∀ u x j, ∑ i, c (i, j) * A i u x = 0 := by
    intro u x
    refine hB (fun j => ∑ i, c (i, j) * A i u x) ?_
    refine LinearMap.ext fun v => funext fun y => ?_
    have := key u v x y
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, LinearMap.zero_apply, Pi.zero_apply, Finset.sum_mul]
    rw [Finset.sum_comm]; simpa [mul_assoc] using this
  obtain ⟨i, j⟩ := ij
  refine hA (fun i => c (i, j)) ?_ i
  refine LinearMap.ext fun u => funext fun x => ?_
  simpa [LinearMap.sum_apply, Finset.sum_apply] using hd u x j

end Lifts

/-- The flavour words `1, g, h, gh, hg` on three rank-two strands. -/
def fW (q qi : R) : Fin 5 → Module.End R (T3 2 → R)
  | 0 => 1
  | 1 => c12 2 q qi
  | 2 => c23 2 q qi
  | 3 => c12 2 q qi * c23 2 q qi
  | 4 => c23 2 q qi * c12 2 q qi

/-- The colour words `1, g', h', g'h', h'g', g'h'g'` on three rank-three strands. -/
def cW (p pi : R) : Fin 6 → Module.End R (T3 3 → R)
  | 0 => 1
  | 1 => c12 3 p pi
  | 2 => c23 3 p pi
  | 3 => c12 3 p pi * c23 3 p pi
  | 4 => c23 3 p pi * c12 3 p pi
  | 5 => c12 3 p pi * c23 3 p pi * c12 3 p pi

set_option maxHeartbeats 4000000 in
/-- The five flavour words are linearly independent, for every `q`. -/
theorem flavour_indep (q qi : R) (c : Fin 5 → R) (h : ∑ i, c i • fW q qi i = 0) :
    ∀ i, c i = 0 := by
  have h4 : c 4 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 0, 0))) (0, 0, 1)
    simpa [Fin.sum_univ_succ, fW, c12, c23, pairVal, ind] using e
  have h3 : c 3 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 1, 0))) (0, 1, 1)
    simpa [Fin.sum_univ_succ, fW, c12, c23, pairVal, ind, h4] using e
  have h2 : c 2 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (0, 1, 0))) (0, 0, 1)
    simpa [Fin.sum_univ_succ, fW, c12, c23, pairVal, ind, h4, h3] using e
  have h1 : c 1 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 0, 0))) (0, 1, 0)
    simpa [Fin.sum_univ_succ, fW, c12, c23, pairVal, ind, h4, h3, h2] using e
  have h0 : c 0 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (0, 0, 0))) (0, 0, 0)
    simpa [Fin.sum_univ_succ, fW, c12, c23, pairVal, ind, h4, h3, h2, h1] using e
  intro i; fin_cases i <;> assumption

set_option maxHeartbeats 8000000 in
/-- The six colour words are linearly independent, for every `p`. -/
theorem colour_indep (p pi : R) (c : Fin 6 → R) (h : ∑ i, c i • cW p pi i = 0) :
    ∀ i, c i = 0 := by
  have h5 : c 5 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (2, 1, 0))) (0, 1, 2)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind] using e
  have h4 : c 4 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 0, 0))) (0, 0, 1)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind, h5] using e
  have h3 : c 3 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 1, 0))) (0, 1, 1)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind, h5, h4] using e
  have h2 : c 2 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (0, 1, 0))) (0, 0, 1)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind, h5, h4, h3] using e
  have h1 : c 1 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (1, 0, 0))) (0, 1, 0)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind, h5, h4, h3, h2] using e
  have h0 : c 0 = 0 := by
    have e := congrFun (LinearMap.congr_fun h (ind (0, 0, 0))) (0, 0, 0)
    simpa [Fin.sum_univ_succ, cW, c12, c23, pairVal, ind, h5, h4, h3, h2, h1] using e
  intro i; fin_cases i <;> assumption

/-- The three-strand gauge model: flavour crossings with parameter `qi` (eigenvalues `qi`, `-q`)
and colour crossings with parameter `pi`. -/
noncomputable def model {q qi p pi : R} (hq : q * qi = 1) (hp : p * pi = 1) :
    TwoHecke R (Module.End R (T3 2 × T3 3 → R)) where
  q := qi
  qi := q
  p := pi
  pi := p
  g := Lf (c12 2 q qi)
  h := Lf (c23 2 q qi)
  g' := Lc (c12 3 p pi)
  h' := Lc (c23 3 p pi)
  hecke_g := by rw [← Lf_mul, hecke12 2 hq, Lf_add, Lf_smul, Lf_one]
  hecke_h := by rw [← Lf_mul, hecke23 2 hq, Lf_add, Lf_smul, Lf_one]
  hecke_g' := by rw [← Lc_mul, hecke12 3 hp, Lc_add, Lc_smul, Lc_one]
  hecke_h' := by rw [← Lc_mul, hecke23 3 hp, Lc_add, Lc_smul, Lc_one]
  braid := by rw [← Lf_mul, ← Lf_mul, braid2 hq, Lf_mul, Lf_mul]
  braid' := by rw [← Lc_mul, ← Lc_mul, braid3 hp, Lc_mul, Lc_mul]
  tl := by
    rw [← Lf_mul, ← Lf_mul, tl2 hq]
    simp only [Lf_add, Lf_sub, Lf_smul, Lf_mul, Lf_one]
  comm_gg := (Lf_Lc_comm _ _).symm
  comm_gh := (Lf_Lc_comm _ _).symm
  comm_hg := (Lf_Lc_comm _ _).symm
  comm_hh := (Lf_Lc_comm _ _).symm

theorem model_indep {q qi p pi : R} (hq : q * qi = 1) (hp : p * pi = 1) :
    LinearIndependent R (fun ij : Fin 5 × Fin 6 =>
      (model hq hp).wA ij.1 * (model hq hp).wB ij.2) := by
  have hA : ∀ i, (model hq hp).wA i = Lf (fW q qi i) := by
    intro i; fin_cases i <;> rfl
  have hB : ∀ j, (model hq hp).wB j = Lc (cW p pi j) := by
    intro j; fin_cases j <;> rfl
  simp only [hA, hB]
  exact tens_indep _ _ (flavour_indep q qi) (colour_indep p pi)

/-- **Product form on the model, no faithfulness hypothesis.** On three strands of
`U = V ⊗ W` (`V` rank two, `W` rank three, Jimbo crossings), a gauge crossing
`S = a + b g + c g' + d g g'` that satisfies the braid relation with its translate has
`a d = b c`, so it is a product of a flavour and a colour crossing. -/
theorem product_form_model [IsDomain R] {q qi p pi : R} (hq : q * qi = 1) (hp : p * pi = 1)
    (hτ : q - qi ≠ 0) (hπ : p - pi ≠ 0) {a b c d : R}
    (hbr : (model hq hp).S a b c d * (model hq hp).T a b c d * (model hq hp).S a b c d =
      (model hq hp).T a b c d * (model hq hp).S a b c d * (model hq hp).T a b c d) :
    a * d = b * c :=
  (model hq hp).product_form (by simp [model, mul_comm, hq])
    (fun h => hτ (by simp [model] at h; linear_combination -h))
    (fun h => hπ (by simp [model] at h; linear_combination -h))
    (model_indep hq hp) hbr

end QOU.StandardModel.RankTwoProductFormModel
