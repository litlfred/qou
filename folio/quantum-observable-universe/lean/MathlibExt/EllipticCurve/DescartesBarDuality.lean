import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Group.Units
import Mathlib.Order.Interval.Set.OrdConnected
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The bar duality of the Descartes family of elliptic curves

`prop:bar-t-duality-aether`. The fibre `E_q`, `q = s²` with `s > 0`, is
`y² = x³ + p(z) x + r(z)` with `z = s - s⁻¹`, `3p(z) = 2z² + z + 2` and
`27 r(z) = 5(4z³ + 3z² + 3z + 4)`. The statements hold over every linearly ordered commutative ring
in which `3` is a unit; the real numbers are the case of the paper. The `j`-invariant is described
by its defining equation `j Δ = -1728 · 4p³`, `Δ = -(4p³ + 27r²)`, so no division is used.
-/

namespace MathlibExt.BarDuality

universe u

variable {K : Type u} [CommRing K]

/-- The coefficient `p(z)`; `e` is the inverse of `3`. -/
def coeffP (e z : K) : K := e * (2 * z ^ 2 + z + 2)

/-- The coefficient `r(z)`; `e` is the inverse of `3`. -/
def coeffR (e z : K) : K := e ^ 3 * (5 * (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4))

/-- The discriminant `Δ = -(4p³ + 27r²)`. -/
def disc (e z : K) : K := -(4 * coeffP e z ^ 3 + 27 * coeffR e z ^ 2)

/-- The parameter `z = s - s⁻¹` of the unit `s`, where `q = s²`. -/
def par (s : Kˣ) : K := (s : K) - ((s⁻¹ : Kˣ) : K)

/-- The affine points of the fibre over `q = s²`. -/
def fibre (e : K) (s : Kˣ) : Set (K × K) :=
  {P | P.2 ^ 2 = P.1 ^ 3 + coeffP e (par s) * P.1 + coeffR e (par s)}

/-- `j` is the `j`-invariant at `z`: `j Δ = -1728 · 4p³`. -/
def IsJ (e z j : K) : Prop := j * disc e z = -(1728 * (4 * coeffP e z ^ 3))

theorem par_inv (s : Kˣ) : par s⁻¹ = -par s := by
  rw [par, par, inv_inv]; ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **`prop:bar-t-duality-aether`, every item.** Let `3e = 1` in the linearly ordered commutative
ring `K`.
* The family: `ι` is an involution, `z(s⁻¹) = -z(s)`, and the fibre over `q⁻¹` is the curve with
  the coefficients `p(-z)`, `r(-z)`.
* Golden nodes: `r` vanishes exactly at `z = -1`, which for a unit `s` is `s² + s - 1 = 0`; there
  `j = 1728`, and `j = 1728` holds nowhere else. The coefficient `r(z(s⁻¹))` vanishes exactly when
  `s² - s - 1 = 0`. If `φ² = φ + 1`, these are `s = φ⁻¹` and `s = φ` for `s > 0`, that is
  `q = φ⁻²` and `q = φ²`.
* The `j`-invariant: it is unique at each `z`, and `j` is the invariant of the fibre over `q⁻¹`
  exactly when it is the invariant at `-z`.
* The band: `Δ < 0` for every `z`. The interval `(φ⁻², φ²)` is mapped onto itself by `ι`, and
  contains every order-connected set of positive units that is invariant under `ι` and does not
  contain `φ²`. -/
theorem bar_t_duality_every_item {e : K} (he : 3 * e = 1) :
    (∀ s : Kˣ, s⁻¹⁻¹ = s ∧ (s⁻¹) ^ 2 = (s ^ 2)⁻¹ ∧ par s⁻¹ = -par s ∧
      fibre e s⁻¹ = {P : K × K | P.2 ^ 2 = P.1 ^ 3 + coeffP e (-par s) * P.1 + coeffR e (-par s)}) ∧
    ((∀ z : K, coeffR e z = 0 ↔ z = -1) ∧
      (∀ s : Kˣ, coeffR e (par s) = 0 ↔ (s : K) ^ 2 + s - 1 = 0) ∧
      (∀ s : Kˣ, coeffR e (par s⁻¹) = 0 ↔ (s : K) ^ 2 - s - 1 = 0) ∧
      (∀ z : K, IsJ e z 1728 ↔ z = -1) ∧
      ∀ φ : Kˣ, 0 < (φ : K) → (φ : K) ^ 2 = φ + 1 → ∀ s : Kˣ, 0 < (s : K) →
        (coeffR e (par s) = 0 ↔ s ^ 2 = (φ ^ 2)⁻¹) ∧ (coeffR e (par s⁻¹) = 0 ↔ s ^ 2 = φ ^ 2)) ∧
    ((∀ z j j' : K, IsJ e z j → IsJ e z j' → j = j') ∧
      ∀ (s : Kˣ) (j : K), IsJ e (par s⁻¹) j ↔ IsJ e (-par s) j) ∧
    ((∀ z : K, 0 < coeffP e z ∧ disc e z < 0) ∧
      ∀ φ : Kˣ, 0 < (φ : K) → (φ : K) ^ 2 = φ + 1 →
        (∀ q : Kˣ, q⁻¹ ∈ Set.Ioo ((φ ^ 2)⁻¹) (φ ^ 2) ↔ q ∈ Set.Ioo ((φ ^ 2)⁻¹) (φ ^ 2)) ∧
        ∀ I : Set Kˣ, I.OrdConnected → (∀ q ∈ I, 0 < (q : K)) → (∀ q ∈ I, q⁻¹ ∈ I) →
          φ ^ 2 ∉ I → I ⊆ Set.Ioo ((φ ^ 2)⁻¹) (φ ^ 2)) := by
  have he0 : 0 < e := by
    by_contra h
    push_neg at h
    linarith
  have hP : ∀ z : K, 0 < coeffP e z := fun z => by
    have : 0 < 2 * z ^ 2 + z + 2 := by nlinarith [sq_nonneg (z + 1), sq_nonneg z]
    exact mul_pos he0 this
  have hD : ∀ z : K, disc e z < 0 := fun z => by
    have h1 := pow_pos (hP z) 3
    have h2 := sq_nonneg (coeffR e z)
    rw [disc]; linarith
  have hR : ∀ z : K, coeffR e z = 0 ↔ z = -1 := fun z => by
    have hq : 0 < 4 * z ^ 2 - z + 4 := by nlinarith [sq_nonneg (z - 1), sq_nonneg z]
    constructor
    · intro h
      have h' : (e ^ 3 * 5 * (4 * z ^ 2 - z + 4)) * (z + 1) = 0 := by
        rw [← h, coeffR]; ring
      have h5 : 0 < e ^ 3 * 5 * (4 * z ^ 2 - z + 4) := by positivity
      have := (mul_eq_zero.mp h').resolve_left h5.ne'
      linear_combination this
    · rintro rfl; rw [coeffR]; ring
  have hs : ∀ s : Kˣ, par s = -1 ↔ (s : K) ^ 2 + s - 1 = 0 := fun s => by
    have hu : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
    constructor
    · intro h
      have h : (s : K) - ((s⁻¹ : Kˣ) : K) = -1 := h
      linear_combination (s : K) * h + hu
    · intro h
      show (s : K) - ((s⁻¹ : Kˣ) : K) = -1
      linear_combination ((s⁻¹ : Kˣ) : K) * h - ((s : K) + 1) * hu
  have hs' : ∀ s : Kˣ, par s⁻¹ = -1 ↔ (s : K) ^ 2 - s - 1 = 0 := fun s => by
    have hu : (s : K) * ((s⁻¹ : Kˣ) : K) = 1 := s.mul_inv
    rw [par_inv]
    constructor
    · intro h
      have h : -((s : K) - ((s⁻¹ : Kˣ) : K)) = -1 := h
      linear_combination (-(s : K)) * h + hu
    · intro h
      show -((s : K) - ((s⁻¹ : Kˣ) : K)) = -1
      linear_combination (-((s⁻¹ : Kˣ) : K)) * h + ((s : K) - 1) * hu
  have key : ∀ φ : Kˣ, 0 < (φ : K) → (φ : K) ^ 2 = φ + 1 → ∀ s : Kˣ, 0 < (s : K) →
      (coeffR e (par s⁻¹) = 0 ↔ s ^ 2 = φ ^ 2) := by
    intro φ hφ0 hφ s hs0
    rw [hR, hs']
    constructor
    · intro h
      have h' : ((s : K) - φ) * ((s : K) + φ - 1) = 0 := by linear_combination h - hφ
      have h1 : 1 < (φ : K) := by nlinarith
      have h2 : (s : K) + φ - 1 ≠ 0 := by
        have : 0 < (s : K) + φ - 1 := by linarith
        exact this.ne'
      have : s = φ := Units.ext (sub_eq_zero.mp ((mul_eq_zero.mp h').resolve_right h2))
      rw [this]
    · intro h
      have h' : (s : K) ^ 2 = (φ : K) ^ 2 := by
        have := congrArg Units.val h
        rwa [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val] at this
      have : (s : K) = φ := (pow_left_inj₀ hs0.le hφ0.le two_ne_zero).mp h'
      rw [this, hφ]; ring
  refine ⟨fun s => ⟨inv_inv s, inv_pow s 2, par_inv s, by rw [fibre, par_inv]⟩,
    ⟨hR, fun s => (hR _).trans (hs s), fun s => (hR _).trans (hs' s), fun z => ?_, ?_⟩,
    ⟨fun z j j' h h' => ?_, fun s j => by rw [par_inv]⟩, ⟨fun z => ⟨hP z, hD z⟩, ?_⟩⟩
  · rw [← hR, IsJ, disc]
    constructor
    · intro h
      have h' : 46656 * coeffR e z ^ 2 = 0 := by linear_combination -h
      have h'' := (mul_eq_zero.mp h').resolve_left (by norm_num)
      exact pow_eq_zero_iff two_ne_zero |>.mp h''
    · intro h; rw [h]; ring
  · intro φ hφ0 hφ s hs0
    refine ⟨?_, key φ hφ0 hφ s hs0⟩
    have h := key φ hφ0 hφ s⁻¹ (Units.inv_pos.mpr hs0)
    rw [inv_inv] at h
    rw [h, inv_pow, inv_eq_iff_eq_inv]
  · have h0 : (j - j') * disc e z = 0 := by
      have h : j * disc e z = _ := h
      have h' : j' * disc e z = _ := h'
      rw [sub_mul, h, h', sub_self]
    exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right (hD z).ne)
  · intro φ hφ0 hφ
    -- comparison of units and of their inverses
    have cmp : ∀ a b : Kˣ, 0 < (a : K) → 0 < (b : K) → a < b → b⁻¹ < a⁻¹ := by
      intro a b ha hb hab
      have ha' : 0 < ((a⁻¹ : Kˣ) : K) := Units.inv_pos.mpr ha
      have hb' : 0 < ((b⁻¹ : Kˣ) : K) := Units.inv_pos.mpr hb
      have hab : (a : K) < b := hab
      show ((b⁻¹ : Kˣ) : K) < ((a⁻¹ : Kˣ) : K)
      have h := mul_lt_mul_of_pos_right hab (mul_pos ha' hb')
      have e1 : (a : K) * (((a⁻¹ : Kˣ) : K) * ((b⁻¹ : Kˣ) : K)) = ((b⁻¹ : Kˣ) : K) := by
        rw [← mul_assoc, a.mul_inv, one_mul]
      have e2 : (b : K) * (((a⁻¹ : Kˣ) : K) * ((b⁻¹ : Kˣ) : K)) = ((a⁻¹ : Kˣ) : K) := by
        rw [mul_left_comm, b.mul_inv, mul_one]
      rwa [e1, e2] at h
    have hg0 : 0 < ((φ ^ 2 : Kˣ) : K) := by
      rw [Units.val_pow_eq_pow_val]; exact pow_pos hφ0 2
    have hg0' : 0 < (((φ ^ 2)⁻¹ : Kˣ) : K) := Units.inv_pos.mpr hg0
    have hg1 : (1 : Kˣ) < φ ^ 2 := by
      show ((1 : Kˣ) : K) < ((φ ^ 2 : Kˣ) : K)
      rw [Units.val_pow_eq_pow_val, hφ, Units.val_one]; linarith
    have dir : ∀ q : Kˣ, q ∈ Set.Ioo ((φ ^ 2)⁻¹) (φ ^ 2) → q⁻¹ ∈ Set.Ioo ((φ ^ 2)⁻¹) (φ ^ 2) := by
      intro q hq
      have hq0 : 0 < (q : K) := lt_trans hg0' hq.1
      refine ⟨cmp _ _ hq0 hg0 hq.2, ?_⟩
      have := cmp _ _ hg0' hq0 hq.1
      rwa [inv_inv] at this
    refine ⟨fun q => ⟨fun h => ?_, dir q⟩, fun I hI hpos hinv hnot q hq => ?_⟩
    · have := dir _ h
      rwa [inv_inv] at this
    · -- an element that is at least `φ²` gives `φ² ∈ I`
      have up : ∀ q ∈ I, q < φ ^ 2 := by
        intro q hq
        by_contra h
        have h : φ ^ 2 ≤ q := not_lt.mp h
        have h1 : (1 : Kˣ) < q := lt_of_lt_of_le hg1 h
        have h2 := cmp 1 q (by rw [Units.val_one]; exact one_pos) (hpos q hq) h1
        rw [inv_one] at h2
        exact hnot (hI.out (hinv q hq) hq ⟨(h2.trans hg1).le, h⟩)
      refine ⟨?_, up q hq⟩
      have h3 := cmp _ _ (hpos _ (hinv q hq)) hg0 (up _ (hinv q hq))
      rwa [inv_inv] at h3

end MathlibExt.BarDuality
