import QOU.BraidsAndKnots.HeckeLowerCentralFiltration

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeTraceCommutator`

The trace of a commutator of two elements close to `1`, and the trace order of the four-strand
Brunnian braid.

## Results

* `trace_commutator` (any ring `A` with `h` central, any cyclic `h`-linear functional `τ`): if
  `u = 1 + hᵃ U` and `v = 1 + hᵇ V` are invertible, then
  `τ(u v u⁻¹ v⁻¹) = τ(1) + h^{2(a+b)} τ([U, V] U u⁻¹ V v⁻¹)`.
  The commutator itself is only `1 + h^{a+b}(…)`; the trace gains the second factor
  `h^{a+b}` because `τ([U, V])`, `τ([U, V] U u⁻¹)` and `τ([U, V] V v⁻¹)` vanish by cyclicity.
  For `a = b = 1` this is the `h⁴` law of `HeckeLowerCentralFiltration`.
* `trace_brunnian4`: for the four-strand Brunnian braid `β₄ = [[σ₁², σ₂²], σ₃²]`
  (`a = 2`, `b = 1`), `τ(β₄) = τ(1) + h⁶ s`.
* `trace_brunnian4_leading`: if `τ` reduces modulo `h` to the Markov trace of `S₄`,
  `w ↦ z^{4 - #cycles(w)}` (the Ocneanu trace does: modulo `h` a Hecke word is its permutation),
  then `s ≡ 2(1 - z²) (mod h)`.
* `trace_brunnian4_exact`: so when `2(1 - z²) ≢ 0` modulo `h` and `h` is not a zero divisor,
  `τ(β₄) - τ(1)` is divisible by `h⁶` and not by `h⁷` (this is `τ(β₄) - 1` for a normalised trace,
  `τ(1) = 1`).
-/

namespace QOU.BraidsAndKnots.HeckeTraceCommutator

open QOU.BraidsAndKnots.HeckeLowerCentralFiltration

variable {A R : Type*} [Ring A] [CommRing R]

theorem hpow_central (hA : A) (hc : ∀ x : A, hA * x = x * hA) (k : ℕ) (x : A) :
    hA ^ k * x = x * hA ^ k :=
  ((Commute.pow_left (show Commute hA x from hc x) k))

/-- **Trace of a commutator.** -/
theorem trace_commutator (hA : A) (hc : ∀ x : A, hA * x = x * hA) (h : R)
    (T : TraceData A R hA h) (u u' v v' U V : A) (a b : ℕ)
    (hu : u = 1 + hA ^ a * U) (hv : v = 1 + hA ^ b * V)
    (hu₁ : u * u' = 1) (hu₂ : u' * u = 1) (hv₁ : v * v' = 1) (hv₂ : v' * v = 1) :
    T.τ (u * v * u' * v') =
      T.τ 1 + h ^ (2 * (a + b)) * T.τ ((U * V - V * U) * U * u' * V * v') := by
  have hp := hpow_central hA hc
  set K := U * V - V * U
  -- `U` commutes with `u⁻¹`, `V` with `v⁻¹`
  have uU : u * U = U * u := by
    rw [hu, add_mul, mul_add, one_mul, mul_one, mul_assoc, ← mul_assoc U, ← hp a U, mul_assoc]
  have vV : v * V = V * v := by
    rw [hv, add_mul, mul_add, one_mul, mul_one, mul_assoc, ← mul_assoc V, ← hp b V, mul_assoc]
  have Uu' : U * u' = u' * U := by
    calc U * u' = u' * u * U * u' := by rw [hu₂, one_mul]
      _ = u' * (u * U) * u' := by noncomm_ring
      _ = u' * U * (u * u') := by rw [uU]; noncomm_ring
      _ = u' * U := by rw [hu₁, mul_one]
  have Vv' : V * v' = v' * V := by
    calc V * v' = v' * v * V * v' := by rw [hv₂, one_mul]
      _ = v' * (v * V) * v' := by noncomm_ring
      _ = v' * V * (v * v') := by rw [vV]; noncomm_ring
      _ = v' * V := by rw [hv₁, mul_one]
  -- `uv = vu + h^{a+b} K`
  have cross : hA ^ a * U * (hA ^ b * V) = hA ^ (a + b) * (U * V) := by
    rw [pow_add, mul_assoc, ← mul_assoc U, ← hp b U]; noncomm_ring
  have cross' : hA ^ b * V * (hA ^ a * U) = hA ^ (a + b) * (V * U) := by
    rw [add_comm, pow_add, mul_assoc, ← mul_assoc V, ← hp a V]; noncomm_ring
  have huv : u * v = v * u + hA ^ (a + b) * K := by
    rw [hu, hv]
    have e1 : (1 + hA ^ a * U) * (1 + hA ^ b * V) =
        1 + hA ^ a * U + hA ^ b * V + hA ^ a * U * (hA ^ b * V) := by noncomm_ring
    have e2 : (1 + hA ^ b * V) * (1 + hA ^ a * U) =
        1 + hA ^ a * U + hA ^ b * V + hA ^ b * V * (hA ^ a * U) := by noncomm_ring
    rw [e1, e2, cross, cross']; simp only [K]; noncomm_ring
  have hc1 : u * v * u' * v' = 1 + hA ^ (a + b) * (K * u' * v') := by
    rw [huv]
    calc (v * u + hA ^ (a + b) * K) * u' * v'
        = v * (u * u') * v' + hA ^ (a + b) * (K * u' * v') := by noncomm_ring
      _ = 1 + hA ^ (a + b) * (K * u' * v') := by rw [hu₁, mul_one, hv₁]
  -- expand `u⁻¹ = 1 - hᵃ U u⁻¹`, `v⁻¹ = 1 - hᵇ V v⁻¹`
  have iu : u' = 1 - hA ^ a * (U * u') := by
    have : (1 + hA ^ a * U) * u' = 1 := hu ▸ hu₁
    rw [add_mul, one_mul] at this; rw [← this]; noncomm_ring
  have iv : v' = 1 - hA ^ b * (V * v') := by
    have : (1 + hA ^ b * V) * v' = 1 := hv ▸ hv₁
    rw [add_mul, one_mul] at this; rw [← this]; noncomm_ring
  have hK : K * u' * v' = K - hA ^ a * (K * U * u') - hA ^ b * (K * V * v') +
      hA ^ (a + b) * (K * U * u' * V * v') := by
    have e : K * u' * v' = K * (1 - hA ^ a * (U * u')) * (1 - hA ^ b * (V * v')) := by
      rw [← iu, ← iv]
    rw [e]
    have m1 : K * (hA ^ a * (U * u')) = hA ^ a * (K * U * u') := by
      rw [← mul_assoc, ← hp a K]; noncomm_ring
    have m2 : K * (hA ^ b * (V * v')) = hA ^ b * (K * V * v') := by
      rw [← mul_assoc, ← hp b K]; noncomm_ring
    have m3 : hA ^ a * (K * U * u') * (hA ^ b * (V * v')) =
        hA ^ (a + b) * (K * U * u' * V * v') := by
      rw [pow_add, mul_assoc, ← mul_assoc (K * U * u'), ← hp b (K * U * u')]; noncomm_ring
    calc K * (1 - hA ^ a * (U * u')) * (1 - hA ^ b * (V * v'))
        = K - K * (hA ^ a * (U * u')) - K * (hA ^ b * (V * v')) +
          K * (hA ^ a * (U * u')) * (hA ^ b * (V * v')) := by noncomm_ring
      _ = _ := by rw [m1, m2, m3]
  -- the three cyclicity cancellations
  have t0 : T.τ K = 0 := by simp only [K]; rw [T.map_sub, T.cyclic, sub_self]
  have t1 : T.τ (K * U * u') = 0 := by
    have : K * U * u' = U * (V * U * u') - V * U * U * u' := by simp only [K]; noncomm_ring
    rw [this, T.map_sub, T.cyclic U, mul_assoc (V * U) U u', Uu', mul_assoc (V * U) u' U, sub_self]
  have t2 : T.τ (K * V * v') = 0 := by
    have : K * V * v' = U * V * V * v' - V * (U * V * v') := by simp only [K]; noncomm_ring
    rw [this, T.map_sub, T.cyclic V, mul_assoc (U * V) V v', mul_assoc (U * V) v' V, ← Vv',
      sub_self]
  rw [hc1, T.map_add, T.map_hpow, hK, T.map_add, T.map_sub, T.map_sub, T.map_hpow, T.map_hpow,
    T.map_hpow, t0, t1, t2]
  ring

/-! ## The four-strand Brunnian braid -/

section Brunnian4

variable (hA : A) (hc : ∀ x : A, hA * x = x * hA) (s₁ s₂ s₃ : A)
  (q₁ : s₁ * s₁ = 1 + hA * s₁) (q₂ : s₂ * s₂ = 1 + hA * s₂) (q₃ : s₃ * s₃ = 1 + hA * s₃)

include hc in
theorem sq_inv (s : A) (q : s * s = 1 + hA * s) :
    s * s * ((s - hA) * (s - hA)) = 1 ∧ (s - hA) * (s - hA) * (s * s) = 1 := by
  have r : s * (s - hA) = 1 := by rw [mul_sub, q, ← hc s]; abel
  have l : (s - hA) * s = 1 := by rw [sub_mul, q]; abel
  constructor
  · calc s * s * ((s - hA) * (s - hA)) = s * (s * (s - hA)) * (s - hA) := by noncomm_ring
      _ = 1 := by rw [r, mul_one, r]
  · calc (s - hA) * (s - hA) * (s * s) = (s - hA) * ((s - hA) * s) * s := by noncomm_ring
      _ = 1 := by rw [l, mul_one, l]

/-- The degree-2 part of `⁅σ₁², σ₂²⁆ = 1 + h² U` (`bracket_expansion`). -/
def bracketU : A :=
  (s₁ * s₂ - s₂ * s₁) + hA * (s₂ - s₁) + hA ^ 2 * (s₁ * s₂ - 1) - hA ^ 3 * s₁

include q₁ q₂ q₃ hc in
/-- **`τ(β₄) = τ(1) + h⁶ s`** for the four-strand Brunnian braid
`β₄ = ⁅⁅σ₁², σ₂²⁆, σ₃²⁆`, with `s = τ([U, σ₃] U c⁻¹ σ₃ e⁻¹)`. -/
theorem trace_brunnian4 (h : R) (T : TraceData A R hA h)
    (br : s₂ * s₁ * s₂ = s₁ * s₂ * s₁) :
    let a := s₁ * s₁; let b := s₂ * s₂; let e := s₃ * s₃
    let a' := (s₁ - hA) * (s₁ - hA); let b' := (s₂ - hA) * (s₂ - hA)
    let e' := (s₃ - hA) * (s₃ - hA)
    let c := a * b * a' * b'; let c' := b * a * b' * a'
    let U := bracketU hA s₁ s₂
    T.τ (c * e * c' * e') =
      T.τ 1 + h ^ 6 * T.τ ((U * s₃ - s₃ * U) * U * c' * s₃ * e') := by
  intro a b e a' b' e' c c' U
  obtain ⟨ia, ia'⟩ := sq_inv hA hc s₁ q₁
  obtain ⟨ib, ib'⟩ := sq_inv hA hc s₂ q₂
  obtain ⟨ie, ie'⟩ := sq_inv hA hc s₃ q₃
  have hu : c = 1 + hA ^ 2 * U := by
    have := bracket_expansion hA s₁ s₂ (hc s₁).symm (hc s₂).symm q₁ q₂ br
    simp only [c, a, b, a', b', U, bracketU]; rw [this]; noncomm_ring
  have hv : e = 1 + hA ^ 1 * s₃ := by rw [pow_one]; exact q₃
  have tele : ∀ x y x' y' : A, y' * y = 1 → x' * x = 1 → y * y' = 1 → x * x' = 1 →
      x * y * x' * y' * (y * x * y' * x') = 1 := by
    intro x y x' y' h1 h2 h3 h4
    calc x * y * x' * y' * (y * x * y' * x') = x * y * x' * (y' * y) * x * y' * x' := by
          noncomm_ring
      _ = x * y * (x' * x) * y' * x' := by rw [h1]; noncomm_ring
      _ = x * (y * y') * x' := by rw [h2]; noncomm_ring
      _ = 1 := by rw [h3, mul_one, h4]
  have hu₁ : c * c' = 1 := tele a b a' b' ib' ia' ib ia
  have hu₂ : c' * c = 1 := tele b a b' a' ia' ib' ia ib
  have := trace_commutator hA hc h T c c' e e' U s₃ 2 1 hu hv hu₁ hu₂ ie ie'
  simpa using this

/-! ### The leading coefficient -/

variable {R₀ : Type*} [CommRing R₀]

/-- The generator `σᵢ₊₁` for the letter `i`. -/
def gen : Fin 3 → A
  | 0 => s₁
  | 1 => s₂
  | 2 => s₃

/-- The product of a word in `σ₁, σ₂, σ₃` (letters `0, 1, 2`). -/
def wordProd : List (Fin 3) → A
  | [] => 1
  | i :: l => gen s₁ s₂ s₃ i * wordProd l

/-- The permutation of `Fin 4` of a word (`σᵢ ↦ (i, i+1)`). -/
def permOf : List (Fin 3) → Fin 4 → Fin 4
  | [] => id
  | i :: l => Equiv.swap (Fin.castSucc i) (Fin.succ i) ∘ permOf l

/-- The number of cycles of a map of `Fin 4` (the orbits, counted by their least element). -/
def ncyc (f : Fin 4 → Fin 4) : ℕ :=
  (List.finRange 4).countP fun i => (List.finRange 4).all fun k => decide (i ≤ f^[k.val] i)

include q₁ q₂ q₃ hc in
/-- **The `h⁶` coefficient of `τ(β₄)` is `2(1 - z²)` modulo `h`**, for any trace that reduces
modulo `h` to the Markov trace `w ↦ z^{4 - #cycles(w)}` of `S₄`. -/
theorem trace_brunnian4_leading (h : R) (T : TraceData A R hA h)
    (br : s₂ * s₁ * s₂ = s₁ * s₂ * s₁) (π : R →+* R₀) (hπ : π h = 0) (z₀ : R₀)
    (hw : ∀ l : List (Fin 3), π (T.τ (wordProd s₁ s₂ s₃ l)) = z₀ ^ (4 - ncyc (permOf l))) :
    ∃ s : R, T.τ ((s₁ * s₁) * (s₂ * s₂) * ((s₁ - hA) * (s₁ - hA)) * ((s₂ - hA) * (s₂ - hA)) *
        (s₃ * s₃) * ((s₂ * s₂) * (s₁ * s₁) * ((s₂ - hA) * (s₂ - hA)) * ((s₁ - hA) * (s₁ - hA))) *
        ((s₃ - hA) * (s₃ - hA))) = T.τ 1 + h ^ 6 * s ∧ π s = 2 * (1 - z₀ ^ 2) := by
  refine ⟨_, trace_brunnian4 hA hc s₁ s₂ s₃ q₁ q₂ q₃ h T br, ?_⟩
  -- congruence modulo `h`
  have cmul : ∀ x x' y y' : A, (∃ r, x = x' + hA * r) → (∃ r, y = y' + hA * r) →
      ∃ r, x * y = x' * y' + hA * r := by
    rintro x x' y y' ⟨r, rfl⟩ ⟨t, rfl⟩
    refine ⟨x' * t + r * y' + r * hA * t, ?_⟩
    rw [add_mul, mul_add, mul_add, ← mul_assoc x' hA, ← hc x']
    noncomm_ring
  have csub : ∀ x x' y y' : A, (∃ r, x = x' + hA * r) → (∃ r, y = y' + hA * r) →
      ∃ r, x - y = x' - y' + hA * r := by
    rintro x x' y y' ⟨r, rfl⟩ ⟨t, rfl⟩; exact ⟨r - t, by noncomm_ring⟩
  have crefl : ∀ x : A, ∃ r, x = x + hA * r := fun x => ⟨0, by simp⟩
  have sq1 : ∀ s : A, s * s = 1 + hA * s → ∃ r, s * s = 1 + hA * r := fun s q => ⟨s, q⟩
  have isq1 : ∀ s : A, s * s = 1 + hA * s → ∃ r, (s - hA) * (s - hA) = 1 + hA * r := by
    intro s q; refine ⟨hA - s, ?_⟩
    calc (s - hA) * (s - hA) = s * s - hA * s - s * hA + hA * hA := by noncomm_ring
      _ = _ := by rw [q, ← hc s]; noncomm_ring
  set U0 := s₁ * s₂ - s₂ * s₁
  have cU : ∃ r, bracketU hA s₁ s₂ = U0 + hA * r :=
    ⟨(s₂ - s₁) + hA * (s₁ * s₂ - 1) - hA ^ 2 * s₁, by simp only [bracketU, U0]; noncomm_ring⟩
  have cc' : ∃ r, (s₂ * s₂) * (s₁ * s₁) * ((s₂ - hA) * (s₂ - hA)) * ((s₁ - hA) * (s₁ - hA)) =
      1 * 1 * 1 * 1 + hA * r :=
    cmul _ _ _ _ (cmul _ _ _ _ (cmul _ _ _ _ (sq1 _ q₂) (sq1 _ q₁)) (isq1 _ q₂)) (isq1 _ q₁)
  have cY := cmul _ _ _ _ (cmul _ _ _ _ (cmul _ _ _ _ (cmul _ _ _ _
    (csub _ _ _ _ (cmul _ _ _ _ cU (crefl s₃)) (cmul _ _ _ _ (crefl s₃) cU)) cU) cc')
    (crefl s₃)) (isq1 _ q₃)
  obtain ⟨r, hr⟩ := cY
  simp only [mul_one] at hr
  rw [hr, T.map_add]
  have : T.τ (hA * r) = h * T.τ r := T.map_h r
  rw [this, map_add, map_mul, hπ, zero_mul, add_zero]
  have hY : (U0 * s₃ - s₃ * U0) * U0 * s₃ =
      wordProd s₁ s₂ s₃ [0, 1, 2, 0, 1, 2] - wordProd s₁ s₂ s₃ [0, 1, 2, 1, 0, 2]
      - wordProd s₁ s₂ s₃ [1, 0, 2, 0, 1, 2] + wordProd s₁ s₂ s₃ [1, 0, 2, 1, 0, 2]
      - wordProd s₁ s₂ s₃ [2, 0, 1, 0, 1, 2] + wordProd s₁ s₂ s₃ [2, 0, 1, 1, 0, 2]
      + wordProd s₁ s₂ s₃ [2, 1, 0, 0, 1, 2] - wordProd s₁ s₂ s₃ [2, 1, 0, 1, 0, 2] := by
    simp only [wordProd, gen, U0, mul_one]
    noncomm_ring
  rw [hY]
  simp only [T.map_add, T.map_sub, map_add, map_sub, hw]
  have e1 : ncyc (permOf [0, 1, 2, 0, 1, 2]) = 2 := by decide
  have e2 : ncyc (permOf [0, 1, 2, 1, 0, 2]) = 2 := by decide
  have e3 : ncyc (permOf [1, 0, 2, 0, 1, 2]) = 2 := by decide
  have e4 : ncyc (permOf [1, 0, 2, 1, 0, 2]) = 2 := by decide
  have e5 : ncyc (permOf [2, 0, 1, 0, 1, 2]) = 2 := by decide
  have e6 : ncyc (permOf [2, 0, 1, 1, 0, 2]) = 4 := by decide
  have e7 : ncyc (permOf [2, 1, 0, 0, 1, 2]) = 4 := by decide
  have e8 : ncyc (permOf [2, 1, 0, 1, 0, 2]) = 2 := by decide
  rw [e1, e2, e3, e4, e5, e6, e7, e8]
  ring

include q₁ q₂ q₃ hc in
/-- **`τ(β₄) - τ(1)` has `h`-adic order exactly 6** when `2(1 - z²) ≢ 0` modulo `h` and `h` is not a
zero divisor. -/
theorem trace_brunnian4_exact (h : R) (T : TraceData A R hA h)
    (br : s₂ * s₁ * s₂ = s₁ * s₂ * s₁) (π : R →+* R₀) (hπ : π h = 0) (z₀ : R₀)
    (hw : ∀ l : List (Fin 3), π (T.τ (wordProd s₁ s₂ s₃ l)) = z₀ ^ (4 - ncyc (permOf l)))
    (hz : 2 * (1 - z₀ ^ 2) ≠ 0) (hreg : ∀ x y : R, h * x = h * y → x = y) :
    let β := (s₁ * s₁) * (s₂ * s₂) * ((s₁ - hA) * (s₁ - hA)) * ((s₂ - hA) * (s₂ - hA)) *
        (s₃ * s₃) * ((s₂ * s₂) * (s₁ * s₁) * ((s₂ - hA) * (s₂ - hA)) * ((s₁ - hA) * (s₁ - hA))) *
        ((s₃ - hA) * (s₃ - hA))
    (∃ s : R, T.τ β - T.τ 1 = h ^ 6 * s) ∧ ¬ ∃ t : R, T.τ β - T.τ 1 = h ^ 7 * t := by
  intro β
  obtain ⟨s, hs, hπs⟩ := trace_brunnian4_leading hA hc s₁ s₂ s₃ q₁ q₂ q₃ h T br π hπ z₀ hw
  refine ⟨⟨s, by rw [hs]; ring⟩, ?_⟩
  rintro ⟨t, ht⟩
  rw [hs, add_sub_cancel_left] at ht
  have hcancel : ∀ n : ℕ, ∀ x y : R, h ^ n * x = h ^ n * y → x = y := by
    intro n; induction n with
    | zero => simp
    | succ n ih => intro x y hxy; exact ih x y (hreg _ _ (by rw [pow_succ] at hxy; linear_combination hxy))
  have : s = h * t := hcancel 6 s (h * t) (by rw [ht]; ring)
  apply hz; rw [← hπs, this, map_mul, hπ, zero_mul]

end Brunnian4

end QOU.BraidsAndKnots.HeckeTraceCommutator
