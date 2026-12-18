import QOU.StandardModel.MFWBraidedTraceDegree
import Mathlib.Tactic.Module
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The top `z`-coefficient of a Markov trace on a homogeneous braid word

Bean `qou-7lyl`. Owner 2026-12-13, on how to close the mixed-sign case of the
Morton–Franks–Williams equality: *"Do both 1 and 2"* (cite Cromwell 1989, and prove it
algebraically as a backup) and *"also 3"*. This file is option 2.

## Setting
The setting of `MFWBraidedTraceDegree`: a Hecke-type braid tower `H` (`σᵢ² = z σᵢ + 1`, braid
relations), a Markov trace `T` (`G (m+1) x = δ · G m x`, `G (m+1) (x σ_m y) = a · G m (x y)`), a
`z`-filtration `F` with `z ∈ D 1`, `a ∈ D 0`, `δ ∈ D (−1)`, and a leading-coefficient map
`ρ` (`Symbol`) with `ρ z = 1`. Write `α = ρ a` and `β = ρ δ`.

A braid word is *homogeneous* when each generator occurs with one sign only (Cromwell 1989,
`cromwell1989`). Its *column* `i` is the set of letters with index `i`.

## Result
`homogeneous_top`: for a homogeneous word `ω` of length `k` on `m + 1` strands,

  `ρ (k − m) (G m ω) = ∏_{i < m} t_i`,

where `t_i = β` if column `i` is empty, `t_i = α` if it is positive, and
`t_i = (−1)^{c−1} (α − β)` if it is negative with `c` letters. For the Ocneanu trace at a real
`a > 1` (`β = a − a⁻¹`) the negative factor is `(−1)^{c−1} a⁻¹`: Cromwell's product formula.
`homogeneous_sharp`: when every factor is nonzero, the trace has `z`-degree exactly `k − m`,
i.e. `d(β) = p + m'`, the Morton–Franks–Williams equality on homogeneous words.

## Proof
By induction on the top level. Close the last column `m`, whose letters are all `g = σ_m`
or all `g = σ_m − z = σ_m⁻¹`. Reading the word left to right, the part after the first `g`
is kept as a sum `Σ X g Y` (`Rep`) with `X, Y` of level `m`, up to terms of lower weight.
Multiplying by a lower letter multiplies the `Y`. Multiplying by `g` uses Jones's normal form
for `Y`: a monomial of level `m` either commutes with `g`, and then `g²  = ± z g + 1` applies,
or contains exactly one `σ_{m−1}`, and then `g σ_{m−1} g` is rewritten by the braid relation.
In both cases `Σ X Y` is multiplied by `± z` up to lower terms. Closing `X g Y` gives `a`
(positive column) or `a − z δ` (negative column) times `G m (X Y)`. So the column contributes
`(± z)^{c−1}` times `a` or `a − z δ`, and the word loses its column-`m` letters. No sign
cancellation is involved, which is why homogeneity is the hypothesis.
-/

namespace QOU.StandardModel.MFWBraidedTraceDegree

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {H : HeckeTower R A} {F : ZFiltration R}

/-! ### More closure properties of `S` -/

theorem S.lift {m : ℕ} {k : ℤ} {x : A} (hx : S H F m k x) : S H F (m + 1) k x := by
  induction hx with
  | zero => exact S.zero
  | mon r j ℓ w hr hw h =>
    have := S.mon (H := H) (F := F) (m := m + 1) (k := k) r j (ℓ + 0) (w * seg H m 0) hr
      (NW.ext 0 (by omega) hw) (by push_cast; omega)
    simpa [seg] using this
  | add _ _ ihx ihy => exact S.add ihx ihy

theorem S.mul_seg_lt (hz : H.z ∈ F.D 1) {m m' : ℕ} (hm : m' < m) {k : ℤ} {x : A}
    (hx : S H F m k x) : ∀ d, d ≤ m' + 1 → S H F m (k + d) (x * seg H m' d)
  | 0, _ => by simpa [seg] using hx
  | d + 1, h => by
    have ih := S.mul_seg_lt hz hm hx d (by omega)
    have := ih.mul_sigma hz (i := m' - d) (by omega)
    show S H F m (k + (d + 1 : ℕ)) (x * (seg H m' d * H.σ (m' - d)))
    rw [← mul_assoc]
    exact this.mono (by push_cast; omega)

theorem S.mul_nw (hz : H.z ∈ F.D 1) {m' : ℕ} {u : A} {ℓ : ℕ} (hu : NW H m' u ℓ) :
    ∀ {m : ℕ} {k : ℤ} {x : A}, m' ≤ m → S H F m k x → S H F m (k + ℓ) (x * u) := by
  induction hu with
  | one => intro m k x _ hx; simpa using hx
  | @ext m' u ℓ d hd hu ih =>
    intro m k x hm hx
    have h1 := ih (by omega) hx
    have h2 := S.mul_seg_lt hz (m' := m') (by omega) h1 d hd
    rw [← mul_assoc]
    exact h2.mono (by push_cast; omega)

theorem S.mul (hz : H.z ∈ F.D 1) {m : ℕ} {a b : ℤ} {x y : A} (hx : S H F m a x)
    (hy : S H F m b y) : S H F m (a + b) (x * y) := by
  induction hy with
  | zero => simpa using (S.zero : S H F m (a + b) 0)
  | mon r j ℓ w hr hw h =>
    rw [mul_smul_comm]
    have := S.smul hr (S.mul_nw hz hw le_rfl hx)
    exact this.mono (by omega)
  | add _ _ ihx ihy => rw [mul_add]; exact S.add ihx ihy

theorem S.sub {m : ℕ} {k : ℤ} {x y : A} (hx : S H F m k x) (hy : S H F m k y) :
    S H F m k (x - y) := by
  rw [sub_eq_add_neg]; exact S.add hx (S.neg hy)

theorem S.one (m : ℕ) : S H F m 0 (1 : A) := by
  simpa using S.of_nw (H := H) (F := F) (nw_one m)

theorem S.lvl {m : ℕ} {k : ℤ} {x : A} (hx : S H F m k x) : Lvl H m x := by
  induction hx with
  | zero => simpa using Lvl.smul (H := H) (m := m) (0 : R) Lvl.one
  | mon r j ℓ w hr hw h => exact Lvl.smul r (nw_lvl hw)
  | add _ _ ihx ihy => exact Lvl.add ihx ihy

/-! ### The column letter -/

theorem sigma_comm_lvl {m' : ℕ} {x : A} (hx : Lvl H m' x) {m : ℕ} (hm : m' + 1 ≤ m) :
    H.σ m * x = x * H.σ m := by
  induction hx with
  | one => simp
  | sig i hi => exact (H.far i m (by omega)).symm
  | mul _ _ ihx ihy => rw [← mul_assoc, ihx, mul_assoc, ihy, ← mul_assoc]
  | add _ _ ihx ihy => rw [mul_add, add_mul, ihx, ihy]
  | smul r _ ih => rw [mul_smul_comm, smul_mul_assoc, ih]

theorem letter_comm_lvl (b : Bool) {m' : ℕ} {x : A} (hx : Lvl H m' x) {m : ℕ}
    (hm : m' + 1 ≤ m) : letter H (m, b) * x = x * letter H (m, b) := by
  unfold letter
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, sigma_comm_lvl hx hm]
  · simp only [↓reduceIte, sigma_comm_lvl hx hm]

theorem letter_lvl {m : ℕ} (l : ℕ × Bool) (hl : l.1 < m) : Lvl H m (letter H l) := by
  unfold letter
  split_ifs
  · exact Lvl.sig _ hl
  · rw [sub_eq_add_neg, ← neg_smul]; exact Lvl.add (Lvl.sig _ hl) (Lvl.smul _ Lvl.one)

theorem wordElem_lvl {m : ℕ} (ω : List (ℕ × Bool)) (hω : ∀ l ∈ ω, l.1 < m) :
    Lvl H m (wordElem H ω) := by
  unfold wordElem
  suffices ∀ (ω : List (ℕ × Bool)) (x : A), (∀ l ∈ ω, l.1 < m) → Lvl H m x →
      Lvl H m (ω.foldl (fun x l => x * letter H l) x) from this ω 1 hω Lvl.one
  intro ω
  induction ω with
  | nil => intro x _ hx; simpa using hx
  | cons l ω ih =>
    intro x hω hx
    exact ih _ (fun l' hl' => hω l' (by simp [hl'])) (Lvl.mul hx (letter_lvl l (hω l (by simp))))

/-- `± z`: the coefficient in `g² = (± z) g + 1`. -/
def zs (H : HeckeTower R A) (b : Bool) : R := if b then H.z else -H.z

theorem zs_mem (hz : H.z ∈ F.D 1) (b : Bool) : zs H b ∈ F.D 1 := by
  unfold zs; split_ifs
  · exact hz
  · exact F.neg_mem hz

theorem letter_quad (m : ℕ) (b : Bool) :
    letter H (m, b) * letter H (m, b) = zs H b • letter H (m, b) + 1 := by
  unfold letter zs
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_sub, smul_smul, H.quad, neg_smul]
    module
  · simpa using H.quad m

/-- The braid relation for a column letter: `g σ_m g` in terms of `σ_m g σ_m`. -/
theorem letter_braid (m : ℕ) (b : Bool) :
    letter H (m + 1, b) * H.σ m * letter H (m + 1, b) =
      H.σ m * letter H (m + 1, b) * H.σ m +
        (if b then 0 else (-H.z) • (letter H (m + 1, b) * H.σ m) +
          (-H.z) • (H.σ m * letter H (m + 1, b)) + H.z • 1) := by
  have hb := H.braid m
  have hq := H.quad m
  unfold letter
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
      one_mul, mul_one, smul_sub, smul_smul, neg_smul, hq, hb]
    module
  · simp [hb]

/-- The closing value of a column letter: `a` for `σ_m`, `a − z δ` for `σ_m⁻¹`. -/
def gam (T : MarkovTrace H) (b : Bool) : R := if b then T.a else T.a - H.z * T.δ

theorem gam_mem (T : MarkovTrace H) (hz : H.z ∈ F.D 1) (ha : T.a ∈ F.D 0)
    (hδ : T.δ ∈ F.D (-1)) (b : Bool) : gam T b ∈ F.D 0 := by
  unfold gam; split_ifs
  · exact ha
  · rw [sub_eq_add_neg]
    refine F.add_mem ha (F.neg_mem ?_)
    simpa using F.mul_mem hz hδ

theorem MarkovTrace.map_zero (T : MarkovTrace H) (m : ℕ) : T.G m 0 = 0 := by
  simpa using T.map_smul m 0 0

theorem MarkovTrace.map_sub (T : MarkovTrace H) (m : ℕ) (x y : A) :
    T.G m (x - y) = T.G m x - T.G m y := by
  rw [sub_eq_add_neg, T.map_add, ← neg_one_smul R y, T.map_smul]; ring

theorem close_letter (T : MarkovTrace H) {m : ℕ} (b : Bool) {X Y : A} (hX : Lvl H m X)
    (hY : Lvl H m Y) : T.G (m + 1) (X * letter H (m, b) * Y) = gam T b * T.G m (X * Y) := by
  unfold letter gam
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte]
    rw [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, T.map_sub,
      T.close_sigma m X Y hX hY, T.map_smul, T.close_id m _ (Lvl.mul hX hY)]
    ring
  · simpa using T.close_sigma m X Y hX hY

/-! ### Sums `Σ X g Y` -/

variable (H F) in
/-- `Rep m g k P Q`: `P = Σ X g Y` and `Q = Σ X Y`, with `X, Y` of level `m` and weights
adding up to at most `k − 1`. -/
inductive Rep (m : ℕ) (g : A) (k : ℤ) : A → A → Prop
  | zero : Rep m g k 0 0
  | mon (X Y : A) (a b : ℤ) (hX : S H F m a X) (hY : S H F m b Y) (hk : a + b + 1 ≤ k) :
      Rep m g k (X * g * Y) (X * Y)
  | add {P Q P' Q' : A} : Rep m g k P Q → Rep m g k P' Q' → Rep m g k (P + P') (Q + Q')

theorem Rep.mul_letter (hz : H.z ∈ F.D 1) {m : ℕ} {g : A} {k : ℤ} {P Q : A}
    (h : Rep H F m g k P Q) {l : ℕ × Bool} (hl : l.1 < m) :
    Rep H F m g (k + 1) (P * letter H l) (Q * letter H l) := by
  induction h with
  | zero => simpa using (Rep.zero : Rep H F m g (k + 1) 0 0)
  | mon X Y a b hX hY hk =>
    rw [mul_assoc (X * g), mul_assoc X Y]
    exact Rep.mon X (Y * letter H l) a (b + 1) hX (hY.mul_letter hz hl) (by omega)
  | add _ _ ih1 ih2 => rw [add_mul, add_mul]; exact Rep.add ih1 ih2

theorem Rep.trace (T : MarkovTrace H) {m : ℕ} {b : Bool} {k : ℤ} {P Q : A}
    (h : Rep H F m (letter H (m, b)) k P Q) : T.G (m + 1) P = gam T b * T.G m Q := by
  induction h with
  | zero => rw [T.map_zero, T.map_zero, mul_zero]
  | mon X Y a b' hX hY hk => exact close_letter T b hX.lvl hY.lvl
  | add _ _ ih1 ih2 => rw [T.map_add, T.map_add, ih1, ih2, mul_add]

/-- One `X g w g` where `w` commutes with `g`: `g² = (± z) g + 1`. -/
theorem core_comm (hz : H.z ∈ F.D 1) (b : Bool) {m : ℕ} {k a : ℤ} {X : A}
    (hX : S H F m a X) {w : A} {ℓ : ℤ} (hw : S H F m ℓ w)
    (hc : letter H (m, b) * w = w * letter H (m, b)) (hk : a + ℓ + 1 ≤ k) :
    ∃ P' Q', Rep H F m (letter H (m, b)) (k + 1) P' Q' ∧
      S H F (m + 1) k (X * letter H (m, b) * w * letter H (m, b) - P') ∧
      S H F m (k - 1) (Q' - zs H b • (X * w)) := by
  set g := letter H (m, b)
  have hXw := S.mul hz hX hw
  refine ⟨(zs H b • (X * w)) * g * 1, (zs H b • (X * w)) * 1,
    Rep.mon _ 1 (1 + (a + ℓ)) 0 (S.smul (zs_mem hz b) hXw) (S.one m) (by omega), ?_, ?_⟩
  · have e : X * g * w * g - zs H b • (X * w) * g * 1 = X * w := by
      rw [mul_assoc X g w, hc, ← mul_assoc, mul_assoc (X * w) g g, letter_quad, mul_add,
        mul_one, mul_smul_comm, mul_one, smul_mul_assoc, add_sub_cancel_left]
    rw [e]
    exact hXw.lift.mono (by omega)
  · rw [mul_one, sub_self]; exact S.zero

/-- One `X g w g` for a normal monomial `w` of level `m`. -/
theorem core_nw (hz : H.z ∈ F.D 1) (b : Bool) {m : ℕ} {k a : ℤ} {X : A}
    (hX : S H F m a X) {w : A} {ℓ : ℕ} (hw : NW H m w ℓ) (hk : a + ℓ + 1 ≤ k) :
    ∃ P' Q', Rep H F m (letter H (m, b)) (k + 1) P' Q' ∧
      S H F (m + 1) k (X * letter H (m, b) * w * letter H (m, b) - P') ∧
      S H F m (k - 1) (Q' - zs H b • (X * w)) := by
  cases hw with
  | one => exact core_comm hz b hX (S.one 0) (by simp) (by push_cast at hk ⊢; omega)
  | @ext m0 u ℓu d hd hu =>
    rcases Nat.eq_zero_or_pos d with rfl | hdpos
    · refine core_comm hz b hX (S.of_nw (NW.ext 0 hd hu))
        (letter_comm_lvl b (Lvl.mul (nw_lvl hu) (Lvl.one)) (by omega)) hk
    · obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
      have he : e ≤ m0 := by omega
      set g := letter H (m0 + 1, b)
      set s := H.σ m0
      set v := seg H (m0 - 1) e
      have hw : u * seg H m0 (e + 1) = u * (s * v) := by rw [seg_succ_eq H m0 e he]
      rw [hw]
      -- weights
      have hu' : S H F (m0 + 1) ℓu u := (S.of_nw (F := F) hu).lift
      have hXu := S.mul hz hX hu'
      have hXus : S H F (m0 + 1) (a + ℓu + 1) (X * u * s) := hXu.mul_sigma hz (by omega)
      have hsv : S H F (m0 + 1) (e + 1) (s * v) := by
        have := S.mul_seg_lt hz (m' := m0) (by omega) (S.one (H := H) (F := F) (m0 + 1)) (e + 1)
          (by omega)
        rw [seg_succ_eq H m0 e he, one_mul] at this
        simpa using this
      have hv : S H F (m0 + 1) e v := by
        have := S.mul_seg_lt hz (m' := m0 - 1) (by omega) (S.one (H := H) (F := F) (m0 + 1)) e
          (by omega)
        simpa using this
      have hXuv : S H F (m0 + 1) (a + ℓu + e) (X * u * v) := by
        have := S.mul hz hXu hv; exact this.mono (by omega)
      -- commutation of `g` past `u` and `v`
      have hgu : g * u = u * g := letter_comm_lvl b (nw_lvl hu) (by omega)
      have hgv : v * g = g * v := (letter_comm_lvl b (seg_lvl' m0 e he) (by omega)).symm
      have hmove : X * g * (u * (s * v)) * g = X * u * (g * s * g) * v := by
        simp only [mul_assoc]
        rw [hgv, ← mul_assoc g u, hgu, mul_assoc u g]
      have hq : s * (s * v) = H.z • (s * v) + v := by
        rw [← mul_assoc, H.quad, add_mul, smul_mul_assoc, one_mul]
      have hlb := letter_braid (H := H) m0 b
      cases b
      · -- negative column
        simp only [Bool.false_eq_true, ↓reduceIte] at hlb
        refine ⟨(X * u * s) * g * (s * v) + ((-H.z) • (X * u)) * g * (s * v) +
            ((-H.z) • (X * u * s)) * g * v,
          (X * u * s) * (s * v) + ((-H.z) • (X * u)) * (s * v) + ((-H.z) • (X * u * s)) * v,
          Rep.add (Rep.add (Rep.mon _ _ _ _ hXus hsv (by push_cast at hk; omega))
            (Rep.mon _ _ _ _ (S.smul (F.neg_mem hz) hXu) hsv (by push_cast at hk; omega)))
            (Rep.mon _ _ _ _ (S.smul (F.neg_mem hz) hXus) hv (by push_cast at hk; omega)),
          ?_, ?_⟩
        · have e1 : X * g * (u * (s * v)) * g - ((X * u * s) * g * (s * v) +
              ((-H.z) • (X * u)) * g * (s * v) + ((-H.z) • (X * u * s)) * g * v) =
              H.z • (X * u * v) := by
            rw [hmove, hlb]
            simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, mul_one]
            abel
          rw [e1]
          have := (S.smul hz hXuv).lift
          exact this.mono (by push_cast at hk; omega)
        · have e2 : (X * u * s) * (s * v) + ((-H.z) • (X * u)) * (s * v) +
              ((-H.z) • (X * u * s)) * v - zs H false • (X * (u * (s * v))) = X * u * v := by
            simp only [zs, Bool.false_eq_true, ↓reduceIte, mul_assoc, smul_mul_assoc]
            rw [hq]
            simp only [mul_add, mul_smul_comm, neg_smul]
            abel
          rw [e2]
          exact hXuv.mono (by push_cast at hk; omega)
      · -- positive column
        simp only [↓reduceIte, add_zero] at hlb
        refine ⟨(X * u * s) * g * (s * v), (X * u * s) * (s * v),
          Rep.mon _ _ _ _ hXus hsv (by push_cast at hk; omega), ?_, ?_⟩
        · have e1 : X * g * (u * (s * v)) * g - (X * u * s) * g * (s * v) = 0 := by
            rw [hmove, hlb]; simp only [mul_assoc]; rw [sub_self]
          rw [e1]; exact S.zero
        · have e2 : (X * u * s) * (s * v) - zs H true • (X * (u * (s * v))) = X * u * v := by
            simp only [zs, ↓reduceIte, mul_assoc]
            rw [hq]
            simp only [mul_add, mul_smul_comm]
            abel
          rw [e2]
          exact hXuv.mono (by push_cast at hk; omega)

/-- Multiplying `Σ X g Y` by `g` multiplies `Σ X Y` by `± z`, up to lower terms. -/
theorem Rep.mul_g (hz : H.z ∈ F.D 1) (b : Bool) {m : ℕ} {k : ℤ} {P Q : A}
    (h : Rep H F m (letter H (m, b)) k P Q) :
    ∃ P' Q', Rep H F m (letter H (m, b)) (k + 1) P' Q' ∧
      S H F (m + 1) k (P * letter H (m, b) - P') ∧
      S H F m (k - 1) (Q' - zs H b • Q) := by
  induction h with
  | zero => exact ⟨0, 0, Rep.zero, by simpa using (S.zero : S H F (m + 1) k 0),
      by simpa using (S.zero : S H F m (k - 1) 0)⟩
  | @add Pa Qa Pb Qb _ _ ih1 ih2 =>
    obtain ⟨P1, Q1, hR1, hP1, hQ1⟩ := ih1
    obtain ⟨P2, Q2, hR2, hP2, hQ2⟩ := ih2
    refine ⟨P1 + P2, Q1 + Q2, Rep.add hR1 hR2, ?_, ?_⟩
    · rw [add_mul, add_sub_add_comm]; exact S.add hP1 hP2
    · rw [smul_add, add_sub_add_comm]; exact S.add hQ1 hQ2
  | mon X Y a b' hX hY hk =>
    induction hY with
    | zero => exact ⟨0, 0, Rep.zero, by simpa using (S.zero : S H F (m + 1) k 0),
        by simpa using (S.zero : S H F m (k - 1) 0)⟩
    | mon r j ℓ w hr hw hjl =>
      obtain ⟨P', Q', hR, hP, hQ⟩ := core_nw hz b (S.smul hr hX) hw (k := k) (by omega)
      refine ⟨P', Q', hR, ?_, ?_⟩
      · have e : X * letter H (m, b) * (r • w) * letter H (m, b) =
            (r • X) * letter H (m, b) * w * letter H (m, b) := by
          simp only [mul_smul_comm, smul_mul_assoc]
        rw [e]; exact hP
      · have e : X * (r • w) = (r • X) * w := by rw [mul_smul_comm, smul_mul_assoc]
        rw [e]; exact hQ
    | add _ _ ih1 ih2 =>
      obtain ⟨P1, Q1, hR1, hP1, hQ1⟩ := ih1
      obtain ⟨P2, Q2, hR2, hP2, hQ2⟩ := ih2
      refine ⟨P1 + P2, Q1 + Q2, Rep.add hR1 hR2, ?_, ?_⟩
      · rw [mul_add, add_mul, add_sub_add_comm]; exact S.add hP1 hP2
      · rw [mul_add, smul_add, add_sub_add_comm]; exact S.add hQ1 hQ2

/-! ### Reading a word with one column at the top level -/

variable (H F) in
/-- The state after reading part of a word on level `m + 1` whose column-`m` letters are all
`letter (m, b)`. `c` letters of column `m` have been read, `k` letters in all, the product so
far is `P`, and `D` is the product of the lower letters only. -/
def St (m : ℕ) (b : Bool) : ℕ → ℤ → A → A → Prop
  | 0, k, P, D => P = D ∧ S H F m k D
  | c + 1, k, P, D => ∃ P' Q', Rep H F m (letter H (m, b)) k P' Q' ∧
      S H F (m + 1) (k - 1) (P - P') ∧ S H F m (k - 2) (Q' - zs H b ^ c • D)

theorem St.low (hz : H.z ∈ F.D 1) {m : ℕ} {b : Bool} {c : ℕ} {k : ℤ} {P D : A}
    (h : St H F m b c k P D) {l : ℕ × Bool} (hl : l.1 < m) :
    St H F m b c (k + 1) (P * letter H l) (D * letter H l) := by
  cases c with
  | zero => obtain ⟨rfl, hD⟩ := h; exact ⟨rfl, hD.mul_letter hz hl⟩
  | succ c =>
    obtain ⟨P', Q', hR, hP, hQ⟩ := h
    refine ⟨P' * letter H l, Q' * letter H l, hR.mul_letter hz hl, ?_, ?_⟩
    · rw [← sub_mul]
      have := hP.mul_letter hz (l := l) (by omega)
      exact this.mono (by omega)
    · rw [← smul_mul_assoc, ← sub_mul]
      have := hQ.mul_letter hz hl
      exact this.mono (by omega)

theorem St.col (hz : H.z ∈ F.D 1) {m : ℕ} {b : Bool} {c : ℕ} {k : ℤ} {P D : A}
    (h : St H F m b c k P D) : St H F m b (c + 1) (k + 1) (P * letter H (m, b)) D := by
  cases c with
  | zero =>
    obtain ⟨rfl, hD⟩ := h
    refine ⟨P * letter H (m, b) * 1, P * 1, Rep.mon P 1 k 0 hD (S.one m) (by omega), ?_, ?_⟩
    · rw [mul_one, sub_self]; exact S.zero
    · rw [mul_one, pow_zero, one_smul, sub_self]; exact S.zero
  | succ c =>
    obtain ⟨P', Q', hR, hP, hQ⟩ := h
    obtain ⟨P'', Q'', hR', hP', hQ'⟩ := hR.mul_g hz b
    refine ⟨P'', Q'', hR', ?_, ?_⟩
    · have e : P * letter H (m, b) - P'' =
          (P - P') * letter H (m, b) + (P' * letter H (m, b) - P'') := by
        rw [sub_mul]; abel
      rw [e]
      refine S.add ?_ (hP'.mono (by omega))
      have := hP.mul_letter hz (l := (m, b)) (by simp)
      exact this.mono (by omega)
    · have e : Q'' - zs H b ^ (c + 1) • D =
          (Q'' - zs H b • Q') + zs H b • (Q' - zs H b ^ c • D) := by
        rw [smul_sub, smul_smul, ← pow_succ']; abel
      rw [e]
      refine S.add (hQ'.mono (by omega)) ?_
      have := S.smul (zs_mem hz b) hQ
      exact this.mono (by omega)

theorem St.fold (hz : H.z ∈ F.D 1) {m : ℕ} {b : Bool} :
    ∀ (ω : List (ℕ × Bool)) {c : ℕ} {k : ℤ} {P D : A},
      (∀ l ∈ ω, l.1 < m ∨ l = (m, b)) → St H F m b c k P D →
      St H F m b (c + (ω.filter (fun l => l.1 = m)).length) (k + ω.length)
        (ω.foldl (fun x l => x * letter H l) P)
        ((ω.filter (fun l => l.1 < m)).foldl (fun x l => x * letter H l) D)
  | [], c, k, P, D, _, h => by simpa using h
  | l :: ω, c, k, P, D, hω, h => by
    have hω' : ∀ l' ∈ ω, l'.1 < m ∨ l' = (m, b) := fun l' hl' => hω l' (by simp [hl'])
    rcases hω l (by simp) with hl | rfl
    · have := St.fold hz ω hω' (h.low hz hl)
      have hne : ¬ l.1 = m := by omega
      simp only [List.foldl_cons, List.filter_cons, hl, hne, decide_true, decide_false,
        ↓reduceIte, List.length_cons]
      rw [show k + ((ω.length + 1 : ℕ) : ℤ) = k + 1 + ω.length by push_cast; ring]
      exact this
    · have := St.fold hz ω hω' (h.col hz)
      simp only [List.foldl_cons, List.filter_cons, lt_irrefl, decide_true, decide_false,
        ↓reduceIte, List.length_cons]
      rw [show k + ((ω.length + 1 : ℕ) : ℤ) = k + 1 + ω.length by push_cast; ring,
        show c + ((ω.filter (fun l => l.1 = m)).length + 1) =
          c + 1 + (ω.filter (fun l => l.1 = m)).length by omega]
      exact this

/-- **The column step.** For a word on level `m + 1` whose `c + 1` column-`m` letters are all
`letter (m, b)`, the trace is `gam b · (± z)^c` times the trace of the word with column `m`
deleted, up to `z`-degree two below the bound. -/
theorem column_step (T : MarkovTrace H) (hz : H.z ∈ F.D 1) (ha : T.a ∈ F.D 0)
    (hδ : T.δ ∈ F.D (-1)) {m : ℕ} (b : Bool) (ω : List (ℕ × Bool))
    (hω : ∀ l ∈ ω, l.1 < m ∨ l = (m, b)) {c : ℕ}
    (hc : (ω.filter (fun l => l.1 = m)).length = c + 1) :
    T.G (m + 1) (wordElem H ω) -
        gam T b * (zs H b ^ c * T.G m (wordElem H (ω.filter (fun l => l.1 < m)))) ∈
      F.D ((ω.length : ℤ) - (m + 1) - 1) := by
  have h0 : St H F m b 0 0 (1 : A) 1 := ⟨rfl, S.one m⟩
  have h := St.fold hz ω hω h0
  rw [hc, zero_add, zero_add] at h
  obtain ⟨P', Q', hR, hP, hQ⟩ := h
  unfold wordElem
  set P := ω.foldl (fun x l => x * letter H l) (1 : A)
  set D := (ω.filter (fun l => l.1 < m)).foldl (fun x l => x * letter H l) (1 : A)
  have e1 : T.G (m + 1) P = T.G (m + 1) (P - P') + gam T b * T.G m Q' := by
    rw [← hR.trace T, ← T.map_add, sub_add_cancel]
  have e2 : T.G m Q' = T.G m (Q' - zs H b ^ c • D) + zs H b ^ c * T.G m D := by
    rw [← T.map_smul, ← T.map_add, sub_add_cancel]
  have e3 : T.G (m + 1) P - gam T b * (zs H b ^ c * T.G m D) =
      T.G (m + 1) (P - P') + gam T b * T.G m (Q' - zs H b ^ c • D) := by
    rw [e1, e2]; ring
  rw [e3]
  refine F.add_mem ?_ ?_
  · have := trace_mem T hz ha hδ (m + 1) hP
    exact F.mono (by push_cast; omega) this
  · have := F.mul_mem (gam_mem T hz ha hδ b) (trace_mem T hz ha hδ m hQ)
    exact F.mono (by omega) this

/-! ### The product formula -/

/-- A braid word is homogeneous when each generator occurs with one sign only. -/
def Homogeneous (ω : List (ℕ × Bool)) : Prop :=
  ∀ l ∈ ω, ∀ l' ∈ ω, l.1 = l'.1 → l.2 = l'.2

/-- Cromwell's column factor: `β` for an empty column, `α` for a positive one, and
`(−1)^{c−1} (α − β)` for a negative one with `c` letters. -/
def colT {B : Type*} [CommRing B] (α β : B) (ω : List (ℕ × Bool)) (i : ℕ) : B :=
  if (ω.filter (fun l => l.1 = i)).length = 0 then β
  else if (i, true) ∈ ω then α
  else (-1) ^ ((ω.filter (fun l => l.1 = i)).length - 1) * (α - β)

theorem length_filter_split (m : ℕ) :
    ∀ (ω : List (ℕ × Bool)), (∀ l ∈ ω, l.1 < m + 1) →
      (ω.filter (fun l => l.1 < m)).length + (ω.filter (fun l => l.1 = m)).length = ω.length
  | [], _ => rfl
  | l :: ω, h => by
    have ih := length_filter_split m ω (fun l' hl' => h l' (by simp [hl']))
    have hl := h l (by simp)
    rcases Nat.lt_or_ge l.1 m with h1 | h1
    · have h2 : ¬ l.1 = m := by omega
      simp [h1, h2]
      omega
    · have h2 : l.1 = m := by omega
      simp [h2]
      omega

section Product

variable {B : Type*} [CommRing B] (Φ : Symbol F B)

theorem Symbol.rho_zero (j : ℤ) : Φ.ρ j 0 = 0 := Φ.vanish j 0 (F.zero_mem _)

theorem Symbol.rho_neg {j : ℤ} {x : R} (hx : x ∈ F.D j) : Φ.ρ j (-x) = -Φ.ρ j x := by
  have := Φ.map_add j x (-x) hx (F.neg_mem hx)
  rw [add_neg_cancel, Φ.rho_zero] at this
  exact (neg_eq_of_add_eq_zero_right this.symm).symm

theorem pow_mem_D {x : R} (hx : x ∈ F.D 1) : ∀ n : ℕ, x ^ n ∈ F.D n
  | 0 => by simpa using F.one_mem
  | n + 1 => by
    rw [pow_succ]
    have := F.mul_mem (pow_mem_D hx n) hx
    push_cast; exact this

theorem Symbol.rho_pow {x : R} (hx : x ∈ F.D 1) : ∀ n : ℕ, Φ.ρ n (x ^ n) = Φ.ρ 1 x ^ n
  | 0 => by simpa using Φ.map_one
  | n + 1 => by
    rw [pow_succ, pow_succ]
    have := Φ.map_mul n 1 _ _ (pow_mem_D hx n) hx
    push_cast
    rw [this, Symbol.rho_pow hx n]

variable (T : MarkovTrace H) (hz : H.z ∈ F.D 1) (ha : T.a ∈ F.D 0) (hδ : T.δ ∈ F.D (-1))
variable (hρz : Φ.ρ 1 H.z = 1)

include hz hρz in
theorem Symbol.rho_zs (b : Bool) : Φ.ρ 1 (zs H b) = if b then 1 else -1 := by
  unfold zs; cases b
  · simp only [Bool.false_eq_true, ↓reduceIte]; rw [Φ.rho_neg hz, hρz]
  · simpa using hρz

include hz ha hδ hρz in
theorem Symbol.rho_gam (b : Bool) :
    Φ.ρ 0 (gam T b) = if b then Φ.ρ 0 T.a else Φ.ρ 0 T.a - Φ.ρ (-1) T.δ := by
  unfold gam; cases b
  · simp only [Bool.false_eq_true, ↓reduceIte]
    have hzδ : H.z * T.δ ∈ F.D 0 := by simpa using F.mul_mem hz hδ
    have hm := Φ.map_mul 1 (-1) _ _ hz hδ
    norm_num at hm
    rw [sub_eq_add_neg, Φ.map_add 0 _ _ ha (F.neg_mem hzδ), Φ.rho_neg hzδ, hm, hρz, one_mul,
      sub_eq_add_neg]
  · rfl

include hz ha hδ hρz in
/-- **Cromwell's product formula, algebraically.** For a homogeneous word of length `k` on
`m + 1` strands, the coefficient `ρ (k − m)` of the trace (the top `z`-coefficient for the
Ocneanu trace) is the product of the column factors. -/
theorem homogeneous_top :
    ∀ (m : ℕ) (ω : List (ℕ × Bool)), (∀ l ∈ ω, l.1 < m) → Homogeneous ω →
      Φ.ρ ((ω.length : ℤ) - m) (T.G m (wordElem H ω)) =
        ∏ i ∈ Finset.range m, colT (Φ.ρ 0 T.a) (Φ.ρ (-1) T.δ) ω i
  | 0, ω, hω, _ => by
    have : ω = [] := List.eq_nil_iff_forall_not_mem.mpr (fun l hl => by
      have := hω l hl; omega)
    subst this
    simp [wordElem, T.map_one, Φ.map_one]
  | m + 1, ω, hω, hhom => by
    rw [Finset.prod_range_succ]
    set α := Φ.ρ 0 T.a
    set β := Φ.ρ (-1) T.δ
    set ω' := ω.filter (fun l => l.1 < m) with hω'def
    have hω' : ∀ l ∈ ω', l.1 < m := fun l hl => by simpa using (List.mem_filter.mp hl).2
    have hhom' : Homogeneous ω' := fun l hl l' hl' =>
      hhom l (List.mem_of_mem_filter hl) l' (List.mem_of_mem_filter hl')
    have ih := homogeneous_top m ω' hω' hhom'
    have hcol : ∀ i ∈ Finset.range m, colT α β ω' i = colT α β ω i := by
      intro i hi
      have hi' : i < m := Finset.mem_range.mp hi
      have hf : ω'.filter (fun l => l.1 = i) = ω.filter (fun l => l.1 = i) := by
        rw [hω'def, List.filter_filter]
        apply List.filter_congr
        intro x _
        by_cases hx : x.1 = i
        · simp [hx, hi']
        · simp [hx]
      have hmem : (i, true) ∈ ω' ↔ (i, true) ∈ ω := by
        rw [hω'def, List.mem_filter]; simp [hi']
      simp only [colT, hf, hmem]
    rw [Finset.prod_congr rfl hcol] at ih
    have hlen := length_filter_split m ω hω
    by_cases h0 : (ω.filter (fun l => l.1 = m)).length = 0
    · have hall : ∀ l ∈ ω, l.1 < m := by
        intro l hl
        rcases Nat.lt_or_ge l.1 m with h | h
        · exact h
        · exfalso
          have h1 : l.1 = m := by have := hω l hl; omega
          have : l ∈ ω.filter (fun l => l.1 = m) := List.mem_filter.mpr ⟨hl, by simpa using h1⟩
          rw [List.length_eq_zero_iff.mp h0] at this
          simp at this
      have hωeq : ω' = ω := List.filter_eq_self.mpr (fun l hl => by simpa using hall l hl)
      rw [hωeq] at ih
      rw [T.close_id m _ (wordElem_lvl ω hall)]
      have hmem := trace_word_mem T hz ha hδ ω hall
      have := Φ.map_mul (-1) (ω.length - m) _ _ hδ hmem
      rw [show (-1 : ℤ) + (ω.length - m) = ω.length - ((m + 1 : ℕ) : ℤ) by push_cast; ring]
        at this
      rw [this, ih, colT, if_pos h0, mul_comm]
    · obtain ⟨c, hc⟩ : ∃ c, (ω.filter (fun l => l.1 = m)).length = c + 1 :=
        ⟨_ - 1, (Nat.succ_pred_eq_of_ne_zero h0).symm⟩
      obtain ⟨l0, hl0f⟩ := List.exists_mem_of_length_pos (l := ω.filter (fun l => l.1 = m))
        (by omega)
      have hl0 : l0 ∈ ω := List.mem_of_mem_filter hl0f
      have hl0m : l0.1 = m := by simpa using (List.mem_filter.mp hl0f).2
      set b := l0.2 with hb
      have hωb : ∀ l ∈ ω, l.1 < m ∨ l = (m, b) := fun l hl => by
        rcases Nat.lt_or_ge l.1 m with h | h
        · exact Or.inl h
        · right
          have h1 : l.1 = m := by have := hω l hl; omega
          exact Prod.ext h1 (hhom l hl l0 hl0 (by rw [h1, hl0m]))
      have hstep := column_step T hz ha hδ b ω hωb hc
      have hGm := trace_word_mem T hz ha hδ ω' hω'
      have hlen' : (ω'.length : ℤ) = ω.length - (c + 1) := by
        have := hlen; rw [hc, ← hω'def] at this; omega
      have hmain : gam T b * (zs H b ^ c * T.G m (wordElem H ω')) ∈
          F.D ((ω.length : ℤ) - ((m + 1 : ℕ) : ℤ)) := by
        have := F.mul_mem (gam_mem T hz ha hδ b)
          (F.mul_mem (pow_mem_D (zs_mem hz b) c) hGm)
        exact F.mono (by push_cast; omega) this
      have key : Φ.ρ ((ω.length : ℤ) - ((m + 1 : ℕ) : ℤ)) (T.G (m + 1) (wordElem H ω)) =
          Φ.ρ 0 (gam T b) * (Φ.ρ c (zs H b ^ c) *
            Φ.ρ ((ω'.length : ℤ) - m) (T.G m (wordElem H ω'))) := by
        have hsplit : T.G (m + 1) (wordElem H ω) =
            (T.G (m + 1) (wordElem H ω) - gam T b * (zs H b ^ c * T.G m (wordElem H ω'))) +
              gam T b * (zs H b ^ c * T.G m (wordElem H ω')) := by ring
        have hlow : T.G (m + 1) (wordElem H ω) - gam T b * (zs H b ^ c * T.G m (wordElem H ω'))
            ∈ F.D ((ω.length : ℤ) - ((m + 1 : ℕ) : ℤ) - 1) := by
          push_cast; exact hstep
        rw [hsplit, Φ.map_add _ _ _ (F.mono (by omega) hlow) hmain, Φ.vanish _ _ hlow, zero_add]
        have h1 := Φ.map_mul c ((ω'.length : ℤ) - m) _ _ (pow_mem_D (zs_mem hz b) c) hGm
        have h2 := Φ.map_mul 0 ((c : ℤ) + ((ω'.length : ℤ) - m)) _ _ (gam_mem T hz ha hδ b)
          (F.mul_mem (pow_mem_D (zs_mem hz b) c) hGm)
        rw [show (0 : ℤ) + ((c : ℤ) + ((ω'.length : ℤ) - m)) =
          (ω.length : ℤ) - ((m + 1 : ℕ) : ℤ) by push_cast; omega] at h2
        rw [h2, h1]
      rw [key, ih, Φ.rho_pow (zs_mem hz b), Φ.rho_zs hz hρz, Φ.rho_gam T hz ha hδ hρz]
      have hcolm : colT α β ω m = if b then α else (-1) ^ c * (α - β) := by
        unfold colT
        rw [if_neg h0, hc]
        cases hbv : b
        · have : (m, true) ∉ ω := fun h => by
            rcases hωb _ h with h' | h'
            · simp at h'
            · simp [hbv] at h'
          simp [this]
        · have : (m, true) ∈ ω := by
            have : l0 = (m, true) := Prod.ext hl0m (by rw [← hb, hbv])
            rw [← this]; exact hl0
          simp [this]
      rw [hcolm]
      cases b <;> simp <;> ring

include hz ha hδ hρz in
/-- **The Morton–Franks–Williams equality on homogeneous words.** When every column factor is
nonzero, the trace of a homogeneous word of length `k` on `m + 1` strands has `z`-degree exactly
`k − m`: it is not in `D (k − m − 1)`. -/
theorem homogeneous_sharp {m : ℕ} (ω : List (ℕ × Bool)) (hω : ∀ l ∈ ω, l.1 < m)
    (hhom : Homogeneous ω)
    (hne : ∏ i ∈ Finset.range m, colT (Φ.ρ 0 T.a) (Φ.ρ (-1) T.δ) ω i ≠ 0) :
    T.G m (wordElem H ω) ∉ F.D ((ω.length : ℤ) - m - 1) := by
  intro hmem
  apply hne
  rw [← homogeneous_top Φ T hz ha hδ hρz m ω hω hhom]
  exact Φ.vanish _ _ hmem

omit [CommRing B] in
/-- The column factors are nonzero when `α`, `β` and `α − β` are (for the Ocneanu trace at a
real `a > 1`: `a`, `a − a⁻¹` and `a⁻¹`). -/
theorem colT_prod_ne_zero {B : Type*} [CommRing B] [NoZeroDivisors B] [Nontrivial B]
    {α β : B} (hα : α ≠ 0) (hβ : β ≠ 0) (hαβ : α - β ≠ 0) (ω : List (ℕ × Bool)) (m : ℕ) :
    ∏ i ∈ Finset.range m, colT α β ω i ≠ 0 := by
  rw [Finset.prod_ne_zero_iff]
  intro i _
  unfold colT
  split_ifs
  · exact hβ
  · exact hα
  · exact mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) hαβ

end Product

end QOU.StandardModel.MFWBraidedTraceDegree
