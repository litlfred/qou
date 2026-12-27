import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bring's symmetry fixes the ratio of weak isospin to hypercharge

The charges of the five strands are the zero-sum vectors `y : Fin 5 → R`, on which `S₅` acts by
`g · y = sgn(g) (y ∘ g⁻¹)`. By `prop:strand-charges-are-holomorphic-differentials` this is the
action on the holomorphic differentials of Bring's surface. The area `∫ |ω|²` of a differential
does not change under the symmetries of the surface, so it is an invariant symmetric form.

* `form_ratio`: every invariant symmetric form `B` has `10 B(T, T) = 6 B(Y, Y)` and
  `2 B(T, Y) = 0`, where `T = 6 T₃ = (0,0,0,3,-3)` and `Y = 6 × hypercharge = (-2,-2,-2,3,3)`.
  When `2` is regular this is `|T₃|² : |Y|² = 3 : 5` and no mixing (`form_ratio_of_regular`).
* `dotForm`: the sum of the products is such a form, so the statement is not empty.
* `fixed_by_isospin_swap`, `fixed_by_even_colour_isospin`: a charge vector fixed by the isospin
  swap is a multiple of `T₃`; one fixed by the colour rotation and the double swap is a
  multiple of hypercharge.

* `weighted_values`, `weighted_ratio_iff`: with separate weights on colour and on isospin the
  ratio is `3 : 5` exactly when the two weights agree.
* `quantum_trace_ratio_iff`: the weights `[3]/3` and `[2]/2` of the quantum trace agree exactly
  when `q + q⁻¹ = 2`. So for `q > 1` the quantum trace does not give `3 : 5`.

That the gauge couplings are read from the area is a premise and is not used here. No measured
value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.BringAreaWeakAngle

open Equiv

variable {R : Type*} [CommRing R]

/-- The sign-twisted action on charge vectors. -/
def twist (g : Perm (Fin 5)) (y : Fin 5 → R) : Fin 5 → R :=
  fun i => ((Perm.sign g : ℤˣ) : ℤ) * y (g⁻¹ i)

/-- The traceless charge vectors. -/
def ZeroSum (y : Fin 5 → R) : Prop := y 0 + y 1 + y 2 + y 3 + y 4 = 0

/-- `e_i - e_j`. -/
def root (i j : Fin 5) : Fin 5 → R :=
  fun k => (if k = i then 1 else 0) - (if k = j then 1 else 0)

/-- Six times weak isospin. -/
def T : Fin 5 → R := ![0, 0, 0, 3, -3]

/-- Six times hypercharge. -/
def Y : Fin 5 → R := ![-2, -2, -2, 3, 3]

theorem zeroSum_root (i j : Fin 5) : ZeroSum (root i j : Fin 5 → R) := by
  fin_cases i <;> fin_cases j <;> simp [ZeroSum, root]

theorem zeroSum_T : ZeroSum (T : Fin 5 → R) := by simp [ZeroSum, T]

theorem zeroSum_Y : ZeroSum (Y : Fin 5 → R) := by simp [ZeroSum, Y]; ring

/-- A symmetric bilinear form on the traceless charges, invariant under the twisted action of the
swaps, which generate `S₅`. -/
structure InvariantForm (B : (Fin 5 → R) → (Fin 5 → R) → R) : Prop where
  symm : ∀ x y, ZeroSum x → ZeroSum y → B x y = B y x
  add : ∀ x y z, ZeroSum x → ZeroSum y → ZeroSum z → B (x + y) z = B x z + B y z
  smul : ∀ (c : R) x y, ZeroSum x → ZeroSum y → B (c • x) y = c * B x y
  swap : ∀ i j x y, i ≠ j → ZeroSum x → ZeroSum y →
    B (twist (Equiv.swap i j) x) (twist (Equiv.swap i j) y) = B x y

theorem ZeroSum.add {x y : Fin 5 → R} (hx : ZeroSum x) (hy : ZeroSum y) : ZeroSum (x + y) := by
  unfold ZeroSum at *; simp only [Pi.add_apply]; linear_combination hx + hy

theorem ZeroSum.smul {x : Fin 5 → R} (c : R) (hx : ZeroSum x) : ZeroSum (c • x) := by
  unfold ZeroSum at *; simp only [Pi.smul_apply, smul_eq_mul]; linear_combination c * hx

/-- A swap acts on a root by relabelling it and changing its sign. -/
theorem twist_root (i j k l : Fin 5) (h : i ≠ j) :
    twist (Equiv.swap i j) (root k l : Fin 5 → R)
      = root (Equiv.swap i j l) (Equiv.swap i j k) := by
  funext m
  have e : ∀ n, ((Equiv.swap i j) m = n) = (m = (Equiv.swap i j) n) := fun n => by
    rw [← Equiv.symm_swap i j, Equiv.symm_apply_eq, Equiv.symm_swap]
  simp only [twist, root, Perm.sign_swap h, swap_inv, e]
  push_cast
  ring

/-- A charge vector and its image under the swap of `i` and `j` add up to a multiple of the
root. -/
theorem twist_eq (i j : Fin 5) (h : i ≠ j) (v : Fin 5 → R) :
    twist (Equiv.swap i j) v = (v i - v j) • root i j + (-1 : R) • v := by
  funext m
  simp only [twist, root, Perm.sign_swap h, swap_inv, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hi : m = i
  · subst hi; simp [h]; ring
  · by_cases hj : m = j
    · subst hj; simp [hi]; ring
    · simp [hi, hj, swap_apply_of_ne_of_ne hi hj]

section
variable {B : (Fin 5 → R) → (Fin 5 → R) → R} (hB : InvariantForm B)
include hB

theorem add_right {x y z : Fin 5 → R} (hx : ZeroSum x) (hy : ZeroSum y) (hz : ZeroSum z) :
    B z (x + y) = B z x + B z y := by
  rw [hB.symm z _ hz (hx.add hy), hB.add x y z hx hy hz, hB.symm x z hx hz, hB.symm y z hy hz]

theorem smul_right (c : R) {x z : Fin 5 → R} (hx : ZeroSum x) (hz : ZeroSum z) :
    B z (c • x) = c * B z x := by
  rw [hB.symm z _ hz (hx.smul c), hB.smul c x z hx hz, hB.symm x z hx hz]

/-- Pairing with a root reads off the difference of two charges. -/
theorem two_mul_root (i j : Fin 5) (h : i ≠ j) {v : Fin 5 → R} (hv : ZeroSum v) :
    2 * B (root i j) v = (v i - v j) * B (root i j) (root i j) := by
  have hr : ZeroSum (root i j : Fin 5 → R) := zeroSum_root i j
  have e := hB.swap i j (root i j) v h hr hv
  rw [twist_root i j i j h, swap_apply_left, swap_apply_right, twist_eq i j h v,
    add_right hB (hr.smul _) (hv.smul _) hr, smul_right hB _ hr hr, smul_right hB _ hv hr] at e
  linear_combination -e

/-- The roots that lead from colour to isospin have the length of the isospin root. -/
theorem root_norm (i : Fin 5) (h3 : i ≠ 3) (h4 : i ≠ 4) :
    B (root 3 i) (root 3 i) = B (root 3 4) (root 3 4) ∧
      B (root 4 i) (root 4 i) = B (root 3 4) (root 3 4) := by
  have z := zeroSum_root (R := R)
  have n : (root 4 3 : Fin 5 → R) = (-1 : R) • root 3 4 := by
    funext k; simp only [root, Pi.smul_apply, smul_eq_mul]; ring
  constructor
  · have e := hB.swap 4 i _ _ h4.symm (z 4 3) (z 4 3)
    rw [twist_root 4 i 4 3 h4.symm, swap_apply_left,
      swap_apply_of_ne_of_ne (by decide : (3 : Fin 5) ≠ 4) h3.symm] at e
    rw [e, n, hB.smul _ _ _ (z 3 4) ((z 3 4).smul _), smul_right hB _ (z 3 4) (z 3 4)]
    ring
  · have e := hB.swap 3 i _ _ h3.symm (z 3 4) (z 3 4)
    rwa [twist_root 3 i 3 4 h3.symm, swap_apply_left,
      swap_apply_of_ne_of_ne (by decide : (4 : Fin 5) ≠ 3) h4.symm] at e

omit hB in
theorem T_eq : (T : Fin 5 → R) = (3 : R) • root 3 4 := by
  funext k; fin_cases k <;> simp [T, root]

omit hB in
theorem Y_eq : (Y : Fin 5 → R) = root 3 0 + root 3 1 + root 3 2 + root 4 0 + root 4 1 + root 4 2 := by
  funext k; fin_cases k <;> simp [Y, root] <;> ring

/-- **Bring's symmetry fixes the ratio.** For every invariant symmetric form, with `T = 6 T₃` and
`Y` six times hypercharge: `2 B(T,T) = 18 a`, `2 B(Y,Y) = 30 a` and `2 B(T,Y) = 0`, where `a` is
the length of one root. -/
theorem form_ratio :
    2 * B T T = 18 * B (root 3 4) (root 3 4) ∧ 2 * B Y Y = 30 * B (root 3 4) (root 3 4) ∧
      2 * B T Y = 0 := by
  have z := zeroSum_root (R := R)
  have hY : ZeroSum (Y : Fin 5 → R) := zeroSum_Y
  have hT : ZeroSum (T : Fin 5 → R) := zeroSum_T
  have L : ∀ v, ZeroSum v → B T v = 3 * B (root 3 4) v := fun v hv => by
    rw [T_eq, hB.smul _ _ _ (z 3 4) hv]
  have S : B Y Y = B (root 3 0) Y + B (root 3 1) Y + B (root 3 2) Y + B (root 4 0) Y
      + B (root 4 1) Y + B (root 4 2) Y := by
    conv_lhs => rw [show B Y Y = B (root 3 0 + root 3 1 + root 3 2 + root 4 0 + root 4 1
      + root 4 2) Y by rw [← Y_eq]]
    rw [hB.add _ _ _ (((((z 3 0).add (z 3 1)).add (z 3 2)).add (z 4 0)).add (z 4 1)) (z 4 2) hY,
      hB.add _ _ _ ((((z 3 0).add (z 3 1)).add (z 3 2)).add (z 4 0)) (z 4 1) hY,
      hB.add _ _ _ (((z 3 0).add (z 3 1)).add (z 3 2)) (z 4 0) hY,
      hB.add _ _ _ ((z 3 0).add (z 3 1)) (z 3 2) hY, hB.add _ _ _ (z 3 0) (z 3 1) hY]
  have a := fun i (h : i ≠ 3) (h' : i ≠ 4) => root_norm hB i h h'
  have p := fun i j (h : i ≠ j) => two_mul_root hB i j h hY
  have t := two_mul_root hB 3 4 (by decide) hT
  have m := p 3 4 (by decide)
  have p30 := p 3 0 (by decide); have p31 := p 3 1 (by decide); have p32 := p 3 2 (by decide)
  have p40 := p 4 0 (by decide); have p41 := p 4 1 (by decide); have p42 := p 4 2 (by decide)
  rw [(a 0 (by decide) (by decide)).1] at p30
  rw [(a 1 (by decide) (by decide)).1] at p31
  rw [(a 2 (by decide) (by decide)).1] at p32
  rw [(a 0 (by decide) (by decide)).2] at p40
  rw [(a 1 (by decide) (by decide)).2] at p41
  rw [(a 2 (by decide) (by decide)).2] at p42
  have y0 : (Y : Fin 5 → R) 0 = -2 := rfl
  have y1 : (Y : Fin 5 → R) 1 = -2 := rfl
  have y2 : (Y : Fin 5 → R) 2 = -2 := rfl
  have y3 : (Y : Fin 5 → R) 3 = 3 := rfl
  have y4 : (Y : Fin 5 → R) 4 = 3 := rfl
  have t3 : (T : Fin 5 → R) 3 = 3 := rfl
  have t4 : (T : Fin 5 → R) 4 = -3 := rfl
  simp only [y0, y1, y2, y3, y4] at p30 p31 p32 p40 p41 p42 m
  simp only [t3, t4] at t
  refine ⟨?_, ?_, ?_⟩
  · rw [L T hT]; linear_combination 3 * t
  · rw [S]; linear_combination p30 + p31 + p32 + p40 + p41 + p42
  · rw [L Y hY]; linear_combination 3 * m

/-- When `2` is regular: `5 |T₃|² = 3 |Y|²`, and the two charges do not mix. -/
theorem form_ratio_of_regular (h2 : IsRegular (2 : R)) : 5 * B T T = 3 * B Y Y ∧ B T Y = 0 := by
  obtain ⟨t, y, m⟩ := form_ratio hB
  exact ⟨h2.left (by simp only; linear_combination 5 * t - 3 * y),
    h2.left (by simp only; linear_combination m)⟩

/-- **The mixing angle.** Let the couplings be read from the form, `g² · |T|² = g'² · |Y|²`, with
`|Y|²` regular. Then `5 g'² = 3 g²`, so `sin²θ = g'²/(g² + g'²)` satisfies `8 g'² = 3 (g² + g'²)`. -/
theorem weak_angle (h2 : IsRegular (2 : R)) (hr : IsRegular (B Y Y)) (g2 g2' : R)
    (h : g2 * B T T = g2' * B Y Y) : 8 * g2' = 3 * (g2 + g2') := by
  have t := (form_ratio_of_regular hB h2).1
  have e : 5 * g2' = 3 * g2 := hr.right (by simp only; linear_combination g2 * t - 5 * h)
  linear_combination e

end

/-- The sum of the products. -/
def dotForm (x y : Fin 5 → R) : R := x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4

theorem dotForm_invariant : InvariantForm (dotForm (R := R)) where
  symm x y _ _ := by unfold dotForm; ring
  add x y z _ _ _ := by simp only [dotForm, Pi.add_apply]; ring
  smul c x y _ _ := by simp only [dotForm, Pi.smul_apply, smul_eq_mul]; ring
  swap i j x y h _ _ := by
    simp only [dotForm, twist, Perm.sign_swap h, swap_inv]
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | (simp [swap_apply_def]; ring)

theorem dotForm_values : dotForm (T : Fin 5 → R) T = 18 ∧ dotForm (Y : Fin 5 → R) Y = 30 := by
  constructor <;> simp [dotForm, T, Y] <;> norm_num

/-- The sum of the products with weight `w` on the colour strands and `v` on the isospin
strands. -/
def weightedForm (w v : R) (x y : Fin 5 → R) : R :=
  w * (x 0 * y 0 + x 1 * y 1 + x 2 * y 2) + v * (x 3 * y 3 + x 4 * y 4)

theorem weighted_values (w v : R) :
    weightedForm w v T T = 18 * v ∧ weightedForm w v Y Y = 12 * w + 18 * v ∧
      weightedForm w v T Y = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [weightedForm, T, Y] <;> ring

/-- The ratio is `3 : 5` exactly when colour and isospin have the same weight. -/
theorem weighted_ratio_iff (h : IsRegular (36 : R)) (w v : R) :
    5 * weightedForm w v T T = 3 * weightedForm w v Y Y ↔ w = v := by
  obtain ⟨t, y, _⟩ := weighted_values w v
  rw [t, y]
  exact ⟨fun e => h.left (by simp only; linear_combination -e), fun e => by rw [e]; ring⟩

/-- The weights of the quantum trace, cleared by `6`: `2 [3]` on colour and `3 [2]` on isospin,
with `[2] = d` and `[3] = d² - 1`. For `d ≥ 2` they agree only at `d = 2`, that is at `q = 1`. -/
theorem quantum_trace_ratio_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (d : K) (hd : 2 ≤ d) : 2 * (d ^ 2 - 1) = 3 * d ↔ d = 2 := by
  constructor
  · intro e
    have p : (2 * d + 1) * (d - 2) = 0 := by linear_combination e
    rcases mul_eq_zero.mp p with h | h <;> linarith
  · rintro rfl; norm_num

/-- A charge vector fixed by the isospin swap is a multiple of weak isospin. -/
theorem fixed_by_isospin_swap (h2 : IsRegular (2 : R)) (y : Fin 5 → R)
    (h : twist (Equiv.swap 3 4) y = y) : y = y 3 • root 3 4 := by
  rw [twist_eq 3 4 (by decide)] at h
  have e : ∀ k, (y 3 - y 4) * root 3 4 k = 2 * y k := fun k => by
    have := congrFun h k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this
    linear_combination this
  have z : ∀ k, (root 3 4 : Fin 5 → R) k = 0 → y k = 0 := fun k hk => h2.left (by
    simp only; rw [← e k, hk]; ring)
  have e3 := e 3
  have r3 : (root 3 4 : Fin 5 → R) 3 = 1 := by simp [root]
  have r4 : (root 3 4 : Fin 5 → R) 4 = -1 := by simp [root]
  rw [r3] at e3
  funext k
  fin_cases k
  · simpa [root] using z 0 (by simp [root])
  · simpa [root] using z 1 (by simp [root])
  · simpa [root] using z 2 (by simp [root])
  · simp [root]
  · show y 4 = y 3 * root 3 4 4
    rw [r4]; linear_combination -e3

/-- A traceless charge vector fixed by the colour rotations and by the double swap of two colours
and the two isospin states is, up to the factor 3, a multiple of hypercharge. -/
theorem fixed_by_even_colour_isospin (y : Fin 5 → R) (h0 : ZeroSum y)
    (hc : twist (Equiv.swap 0 1 * Equiv.swap 1 2) y = y)
    (hd : twist (Equiv.swap 0 1 * Equiv.swap 3 4) y = y) : (3 : R) • y = y 3 • Y := by
  have c0 := congrFun hc 0; have c1 := congrFun hc 1
  have d3 := congrFun hd 3
  simp [twist, swap_apply_def] at c0 c1 d3
  unfold ZeroSum at h0
  funext k
  have y1 : y 1 = y 0 := c1.symm
  have k0 : 3 * y 0 = y 3 * -2 := by linear_combination h0 - c0 - y1 - d3
  fin_cases k
  · show 3 * y 0 = y 3 * -2
    exact k0
  · show 3 * y 1 = y 3 * -2
    linear_combination k0 + 3 * y1
  · show 3 * y 2 = y 3 * -2
    linear_combination k0 + 3 * c0
  · show 3 * y 3 = y 3 * 3
    ring
  · show 3 * y 4 = y 3 * 3
    linear_combination 3 * d3

/-- `prop:weak-charge-lengths`: the items of the proposition together. -/
theorem weak_charge_lengths :
    (∀ B : (Fin 5 → R) → (Fin 5 → R) → R, InvariantForm B →
      (2 * B T T = 18 * B (root 3 4) (root 3 4) ∧ 2 * B Y Y = 30 * B (root 3 4) (root 3 4) ∧
        2 * B T Y = 0) ∧
      (IsRegular (2 : R) → (5 * B T T = 3 * B Y Y ∧ B T Y = 0) ∧
        (IsRegular (B Y Y) → ∀ g2 g2' : R, g2 * B T T = g2' * B Y Y →
          8 * g2' = 3 * (g2 + g2')))) ∧
    (InvariantForm (dotForm (R := R)) ∧ dotForm (T : Fin 5 → R) T = 18 ∧
      dotForm (Y : Fin 5 → R) Y = 30) ∧
    (IsRegular (36 : R) → ∀ w v : R,
      5 * weightedForm w v T T = 3 * weightedForm w v Y Y ↔ w = v) ∧
    ((IsRegular (2 : R) → ∀ y : Fin 5 → R, twist (Equiv.swap 3 4) y = y →
        y = y 3 • root 3 4) ∧
      ∀ y : Fin 5 → R, ZeroSum y → twist (Equiv.swap 0 1 * Equiv.swap 1 2) y = y →
        twist (Equiv.swap 0 1 * Equiv.swap 3 4) y = y → (3 : R) • y = y 3 • Y) :=
  ⟨fun _ hB => ⟨form_ratio hB, fun h2 => ⟨form_ratio_of_regular hB h2,
      fun hr g2 g2' h => weak_angle hB h2 hr g2 g2' h⟩⟩,
    ⟨dotForm_invariant, dotForm_values⟩, weighted_ratio_iff,
    ⟨fixed_by_isospin_swap, fixed_by_even_colour_isospin⟩⟩

end QOU.StandardModel.BringAreaWeakAngle
