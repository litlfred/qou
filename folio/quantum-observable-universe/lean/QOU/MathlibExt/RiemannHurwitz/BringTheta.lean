import QOU.MathlibExt.RiemannHurwitz.BringRulings

/-!
# The invariant theta characteristic of Bring's curve

A theta characteristic is a divisor class `Θ` with `2 Θ` canonical. On Bring's curve there are three
points `a`, `b`, `c`, fixed by an automorphism of order 5, such that

* `a + 2b + 3c` is canonical;
* `3a + b - c` is a theta characteristic, and all automorphisms leave its class invariant;
* it is the only theta characteristic that the automorphism of order 5 leaves invariant.

## Why

The function field is `k(x, t)` with `t⁵ x² (x - 1) = -(x + 1)`, and the canonical functions are
`1, t, w, tw` with `w = x t²`. So the canonical curve lies on a quadric, and `t` and `w` are the
projections to its two rulings. An automorphism acts linearly on the canonical functions, so it
maps `t` to a Möbius transform of `t` or of `w`, and the same with `w`. The classes `L'` and `L` of
the poles of `t` and `w` are therefore fixed or exchanged. The function `(x - 1) / x²` has the
divisor `5 (L - L')`, so the class `3 L' - 2 L`, which is `3a + b - c`, does not change under the
exchange. The canonical class is `L + L'`.

The uniqueness is `mem_principal_of_two`: if two invariant classes have the same double, their
difference is killed by 2, and also by 5 up to a multiple of a fixed point.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §5.3.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

section model

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- The three points where `x` is `∞`, `0`, `1`, with the orders of `x` and `x - 1`. -/
theorem model_points {t : E} (hm : IsBringModel k (algebraMap k[X] E X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) : ∃ a b c : curvePoints k E, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      (a.1 (algebraMap k[X] E X) = -5 ∧ a.1 (algebraMap k[X] E X - 1) = -5) ∧
      (b.1 (algebraMap k[X] E X) = 5 ∧ b.1 (algebraMap k[X] E X - 1) = 0) ∧
      (c.1 (algebraMap k[X] E X) = 0 ∧ c.1 (algebraMap k[X] E X - 1) = 5) ∧
      ∀ ν : curvePoints k E, ν ≠ a → ν ≠ b → ν ≠ c →
        ν.1 (algebraMap k[X] E X) = 0 ∧ ν.1 (algebraMap k[X] E X - 1) = 0 := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  have ho := fun p => model_orders (isNormVal_pord p) (pord_const' p) hm h2 hx hx₁ hx₂ ht
  obtain ⟨u, -, huu, hu⟩ := model_infinity hm hζ h2 h5
  obtain ⟨v₀, -, hv₀, hv₀'⟩ := model_zero hm hζ h2 h5 hx (fun _ => rfl) fun v => by
    have h1 := pord_x_nonneg v
    have h2 := ho (Sum.inl v)
    omega
  obtain ⟨v₁, -, hv₁, hv₁'⟩ := model_zero hm hζ h2 h5 hx₂
    (fun v => by
      have h1 := pord_x_neg v
      have h2 := ho (Sum.inr v)
      omega)
    fun v => by
      have h1 := pord_x_nonneg v
      have h2 := ho (Sum.inl v)
      omega
  have hxu : pord (Sum.inr u : Place (chart₁ k E) (chart₂ k E)) (algebraMap k[X] E X) = -5 := by
    have e := dcoeff_pdiv (k := k) (algebraMap k[X] E X) (Sum.inr u)
    change (pdiv (chart₁ k E) (chart₂ k E) (algebraMap k[X] E X)).2 u = _ at e
    rw [hu, Finsupp.single_eq_same] at e
    omega
  have ou := ho (Sum.inr u)
  have o0 := ho (Sum.inl v₀)
  have o1 := ho (Sum.inl v₁)
  have ne : ∀ {P Q : Place (chart₁ k E) (chart₂ k E)}, pord P (algebraMap k[X] E X) ≠
      pord Q (algebraMap k[X] E X) → toPoint P ≠ toPoint Q := fun h e =>
    h (congrFun (congrArg Subtype.val e) _)
  refine ⟨toPoint (Sum.inr u), toPoint (Sum.inl v₀), toPoint (Sum.inl v₁), ne (by omega),
    ne (by omega), ne (by omega), ⟨hxu, ?_⟩, ⟨hv₀, ?_⟩, ⟨?_, hv₁⟩, ?_⟩
  · change pord (Sum.inr u : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · change pord (Sum.inl v₀ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · change pord (Sum.inl v₁ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · intro ν ha hb hc
    obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
    rcases P with v | v
    · exact ⟨hv₀' v fun h => hb (by rw [h]), hv₁' v fun h => hc (by rw [h])⟩
    · exact (ha (by rw [huu v])).elim

/-- The divisors of the model. -/
theorem model_divisors {t : E} (hm : IsBringModel k (algebraMap k[X] E X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) : ∃ a b c : curvePoints k E, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      (a.1 (algebraMap k[X] E X) = -5 ∧ ∀ ν : curvePoints k E, ν.1 (algebraMap k[X] E X) = -5 →
        ν = a) ∧
      (5 : ℤ) • Finsupp.single b (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ) ∈ principal k E ∧
      (5 : ℤ) • Finsupp.single c (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ) ∈ principal k E ∧
      IsPoleDivisor t ((2 : ℤ) • Finsupp.single b (1 : ℤ) + Finsupp.single c (1 : ℤ)) ∧
      IsPoleDivisor (algebraMap k[X] E X * t ^ 2)
        (Finsupp.single a (1 : ℤ) + (2 : ℤ) • Finsupp.single c (1 : ℤ)) ∧
      IsCanonicalDivisor k 4 (Finsupp.single a (1 : ℤ) + (2 : ℤ) • Finsupp.single b (1 : ℤ) +
        (3 : ℤ) • Finsupp.single c (1 : ℤ)) := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  obtain ⟨a, b, c, hab, hac, hbc, ⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩, ho⟩ := model_points hm hζ
  have hmo := fun ν : curvePoints k E => model_orders ν.2.1 ν.2.2.2 hm h2 hx hx₁ hx₂ ht
  have ma := hmo a
  have mb := hmo b
  have mc := hmo c
  have hw : ∀ ν : curvePoints k E, ν.1 (algebraMap k[X] E X * t ^ 2) =
      ν.1 (algebraMap k[X] E X) + 2 * ν.1 t := fun ν => by
    rw [ν.2.1.mul _ _ hx (pow_ne_zero 2 ht), ν.2.1.pow ht]; norm_num
  have cases : ∀ {p : curvePoints k E → Prop}, p a → p b → p c →
      (∀ ν, ν ≠ a → ν ≠ b → ν ≠ c → p ν) → ∀ ν, p ν := fun {p} pa pb pc h ν => by
    by_cases h1 : ν = a
    · rwa [h1]
    by_cases h2 : ν = b
    · rwa [h2]
    by_cases h3 : ν = c
    · rwa [h3]
    exact h ν h1 h2 h3
  have val : ∀ p q r : ℤ, ∀ ν : curvePoints k E, (p • Finsupp.single a (1 : ℤ) +
      q • Finsupp.single b (1 : ℤ) + r • Finsupp.single c (1 : ℤ)) ν =
      p * Finsupp.single a (1 : ℤ) ν + q * Finsupp.single b (1 : ℤ) ν +
        r * Finsupp.single c (1 : ℤ) ν := fun p q r ν => rfl
  have va : ∀ p q r : ℤ, (p • Finsupp.single a (1 : ℤ) + q • Finsupp.single b (1 : ℤ) +
      r • Finsupp.single c (1 : ℤ)) a = p := fun p q r => by
    rw [val, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hab, Finsupp.single_eq_of_ne hac]
    ring
  have vb : ∀ p q r : ℤ, (p • Finsupp.single a (1 : ℤ) + q • Finsupp.single b (1 : ℤ) +
      r • Finsupp.single c (1 : ℤ)) b = q := fun p q r => by
    rw [val, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hab.symm,
      Finsupp.single_eq_of_ne hbc]
    ring
  have vc : ∀ p q r : ℤ, (p • Finsupp.single a (1 : ℤ) + q • Finsupp.single b (1 : ℤ) +
      r • Finsupp.single c (1 : ℤ)) c = r := fun p q r => by
    rw [val, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hac.symm,
      Finsupp.single_eq_of_ne hbc.symm]
    ring
  have vo : ∀ p q r : ℤ, ∀ ν : curvePoints k E, ν ≠ a → ν ≠ b → ν ≠ c →
      (p • Finsupp.single a (1 : ℤ) + q • Finsupp.single b (1 : ℤ) +
        r • Finsupp.single c (1 : ℤ)) ν = 0 := fun p q r ν h1 h2 h3 => by
    rw [val, Finsupp.single_eq_of_ne h1, Finsupp.single_eq_of_ne h2, Finsupp.single_eq_of_ne h3]
    ring
  refine ⟨a, b, c, hab, hac, hbc, ⟨a1, cases (fun _ => rfl) (fun h => by omega) (fun h => by omega)
    fun ν h1 h2 h3 h => by have := (ho ν h1 h2 h3).1; omega⟩, ?_, ?_, ?_, ?_, ?_⟩
  · rw [show (5 : ℤ) • Finsupp.single b (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ) =
      (-5 : ℤ) • Finsupp.single a (1 : ℤ) + (5 : ℤ) • Finsupp.single b (1 : ℤ) +
        (0 : ℤ) • Finsupp.single c (1 : ℤ) by module]
    exact ⟨_, hx, cases (by rw [va, a1]) (by rw [vb, b1]) (by rw [vc, c1])
      fun ν h1 h2 h3 => by rw [vo _ _ _ ν h1 h2 h3, (ho ν h1 h2 h3).1]⟩
  · rw [show (5 : ℤ) • Finsupp.single c (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ) =
      (-5 : ℤ) • Finsupp.single a (1 : ℤ) + (0 : ℤ) • Finsupp.single b (1 : ℤ) +
        (5 : ℤ) • Finsupp.single c (1 : ℤ) by module]
    exact ⟨_, hx₂, cases (by rw [va, a2]) (by rw [vb, b2]) (by rw [vc, c2])
      fun ν h1 h2 h3 => by rw [vo _ _ _ ν h1 h2 h3, (ho ν h1 h2 h3).2]⟩
  · rw [show (2 : ℤ) • Finsupp.single b (1 : ℤ) + Finsupp.single c (1 : ℤ) =
      (0 : ℤ) • Finsupp.single a (1 : ℤ) + (2 : ℤ) • Finsupp.single b (1 : ℤ) +
        (1 : ℤ) • Finsupp.single c (1 : ℤ) by module]
    refine cases (by rw [va]; omega) (by rw [vb]; omega) (by rw [vc]; omega) fun ν h1 h2 h3 => ?_
    rw [vo _ _ _ ν h1 h2 h3]
    have := ho ν h1 h2 h3
    have := hmo ν
    omega
  · rw [show Finsupp.single a (1 : ℤ) + (2 : ℤ) • Finsupp.single c (1 : ℤ) =
      (1 : ℤ) • Finsupp.single a (1 : ℤ) + (0 : ℤ) • Finsupp.single b (1 : ℤ) +
        (2 : ℤ) • Finsupp.single c (1 : ℤ) by module]
    refine cases (by rw [va, hw]; omega) (by rw [vb, hw]; omega) (by rw [vc, hw]; omega)
      fun ν h1 h2 h3 => ?_
    rw [vo _ _ _ ν h1 h2 h3, hw]
    have := ho ν h1 h2 h3
    have := hmo ν
    omega
  · rw [show Finsupp.single a (1 : ℤ) + (2 : ℤ) • Finsupp.single b (1 : ℤ) +
      (3 : ℤ) • Finsupp.single c (1 : ℤ) = (1 : ℤ) • Finsupp.single a (1 : ℤ) +
        (2 : ℤ) • Finsupp.single b (1 : ℤ) + (3 : ℤ) • Finsupp.single c (1 : ℤ) by module]
    obtain ⟨W, hRR, -, -, hL, hbase⟩ := model_canonical hm hζ h2 h5
    rw [(model_genus hm hζ h2 h5).1] at hRR
    refine isCanonicalDivisor_of_places (W' := W) (fun P => ?_) hRR
    have hwP : pord P (algebraMap k[X] E X * t ^ 2) = _ := hw (toPoint P)
    have hw3 : pord P (algebraMap k[X] E X * t ^ 3) =
        (toPoint P).1 (algebraMap k[X] E X) + 3 * (toPoint P).1 t := by
      rw [(isNormVal_pord P).mul _ _ hx (pow_ne_zero 3 ht), (isNormVal_pord P).pow ht]; rfl
    have h10 : pord P (1 : E) = 0 := (isNormVal_pord P).one
    have mem : ∀ i, -dcoeff W P ≤ pord P (eig (algebraMap k[X] E X) t i) := fun i => by
      have hne : eig (algebraMap k[X] E X) t i ≠ 0 := by
        fin_cases i
        · exact one_ne_zero
        · exact ht
        · exact mul_ne_zero hx (pow_ne_zero 2 ht)
        · exact mul_ne_zero hx (pow_ne_zero 3 ht)
      exact (mem_L_iff_pord hne).1 (by rw [hL]; exact Submodule.subset_span ⟨i, rfl⟩) P
    have m0 : -dcoeff W P ≤ pord P (1 : E) := mem 0
    have m1 : -dcoeff W P ≤ (toPoint P).1 t := mem 1
    have m2 : -dcoeff W P ≤ pord P (algebraMap k[X] E X * t ^ 2) := mem 2
    have m3 : -dcoeff W P ≤ pord P (algebraMap k[X] E X * t ^ 3) := mem 3
    have hb : pord P (1 : E) = -dcoeff W P ∨ (toPoint P).1 t = -dcoeff W P ∨
        pord P (algebraMap k[X] E X * t ^ 2) = -dcoeff W P ∨
        pord P (algebraMap k[X] E X * t ^ 3) = -dcoeff W P := by
      obtain ⟨i, hi⟩ := hbase P
      match i, hi with
      | 0, hi => exact .inl hi
      | 1, hi => exact .inr (.inl hi)
      | 2, hi => exact .inr (.inr (.inl hi))
      | 3, hi => exact .inr (.inr (.inr hi))
    rw [hwP] at m2 hb
    rw [hw3] at m3 hb
    rw [h10] at m0 hb
    clear hwP hw3 mem
    generalize toPoint P = ν at m1 m2 m3 hb ⊢
    by_cases h1 : ν = a
    · rw [h1] at m1 m2 m3 hb ⊢
      rw [va]; omega
    by_cases h2 : ν = b
    · rw [h2] at m1 m2 m3 hb ⊢
      rw [vb]; omega
    by_cases h3 : ν = c
    · rw [h3] at m1 m2 m3 hb ⊢
      rw [vc]; omega
    rw [vo _ _ _ ν h1 h2 h3]
    have := ho ν h1 h2 h3
    have := hmo ν
    omega

end model

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  {z : Fin 5 → E}

/-- **The canonical class and the invariant theta characteristic of Bring's curve.** There are three
points `a`, `b`, `c`, the poles of two functions `t` and `w` of degree 3, and an automorphism `σ` of
order 5 such that:

* `a + 2b + 3c` is a canonical divisor, and it is equivalent to `L + L'`, with `L' = 2b + c` the
  poles of `t` and `L = a + 2c` the poles of `w`;
* `5 (L' - L)` is the divisor of a function;
* `Θ = 3a + b - c` is a theta characteristic, equivalent to `3 (L' - L) + L`, and every
  automorphism leaves its class invariant;
* a theta characteristic with a class that `σ` leaves invariant is equivalent to `Θ`.

Cited result: s40879-023-00706-0#proposition:2.8 (part; missing: that `a`, `b`, `c` are the points
with these names in the source, and that the meromorphic functions on the Riemann surface of Bring's
curve are this function field)

Cited result: s40879-023-00706-0#theorem:5.11 (part; missing: the same two statements)

Cited result: s40879-023-00706-0#proposition:5.12 (part; missing: the same two statements, and that
`2d + b`, which is `L` in the source, is equivalent to `a + 2c`) -/
theorem IsBring.theta (hz : IsBring k z) :
    ∃ (σ : E ≃ₐ[k] E) (t w : E) (a b c : curvePoints k E) (A B C L L' K Θ : curvePoints k E →₀ ℤ),
      orderOf σ = 5 ∧ σ • a = a ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      A = Finsupp.single a 1 ∧ B = Finsupp.single b 1 ∧ C = Finsupp.single c 1 ∧
      L' = (2 : ℤ) • B + C ∧ L = A + (2 : ℤ) • C ∧
      K = A + (2 : ℤ) • B + (3 : ℤ) • C ∧ Θ = (3 : ℤ) • A + B - C ∧
      IsPoleDivisor t L' ∧ IsPoleDivisor w L ∧
      IsCanonicalDivisor k 4 K ∧ K - (L + L') ∈ principal k E ∧
      (5 : ℤ) • (L' - L) ∈ principal k E ∧ Θ - ((3 : ℤ) • (L' - L) + L) ∈ principal k E ∧
      (2 : ℤ) • Θ - K ∈ principal k E ∧ (∀ τ : E ≃ₐ[k] E, move τ Θ - Θ ∈ principal k E) ∧
      ∀ D : curvePoints k E →₀ ℤ, (2 : ℤ) • D - K ∈ principal k E →
        move σ D - D ∈ principal k E → D - Θ ∈ principal k E := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by norm_num⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (cyclotomic 5 k)
      (by rw [degree_cyclotomic]; decide)
    exact ⟨ζ, isRoot_cyclotomic_iff.1 hr⟩
  obtain ⟨x, t, hm, hr⟩ := hz.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨a, b, c, hab, hac, hbc, ⟨a1, a2⟩, pb, pc, dt, dw, hK⟩ := model_divisors hm hζ
  obtain ⟨φ, hφ, hquot⟩ := hz.quotient_table
  obtain ⟨-, -, -, ht0⟩ := hm.ne_zero h2
  set x := algebraMap k[X] E X with hx
  set A : curvePoints k E →₀ ℤ := Finsupp.single a 1 with hA
  set B : curvePoints k E →₀ ℤ := Finsupp.single b 1 with hB
  set C : curvePoints k E →₀ ℤ := Finsupp.single c 1 with hC
  set w := x * t ^ 2 with hw
  -- the rotation
  obtain ⟨r1, r2⟩ := action_rot hz hζ hr h2 h5 (hφ (finRotate 5))
  have hζ0 : algebraMap k E ζ ≠ 0 := (_root_.map_ne_zero _).2 (hζ.ne_zero (by norm_num))
  have hσx : φ (finRotate 5) x = x := by
    rw [map_mul, map_pow, r1] at r2
    refine mul_right_cancel₀ (pow_ne_zero 2 (mul_ne_zero hζ0 ht0)) ?_
    rw [r2]; ring
  have hcyc : (finRotate 5).cycleType = {5} := by decide
  have hord : orderOf (φ (finRotate 5)) = 5 := by
    rw [φ.orderOf_eq, ← Equiv.Perm.lcm_cycleType, hcyc]; rfl
  have hq := (hquot (finRotate 5) ({5}, 4, 0) (by simp) hcyc).2
  have hfix : φ (finRotate 5) • a = a := a2 _ (by
    have := smul_apply_apply (φ (finRotate 5)) a x
    rw [hσx] at this
    rw [this, a1])
  -- the functions are not constant
  have nc : ∀ {f : E} {D : curvePoints k E →₀ ℤ} (ν : curvePoints k E), IsPoleDivisor f D →
      D ν ≠ 0 → ∀ c : k, f ≠ algebraMap k E c := fun {f D} ν hD hν c hc => hν (by
    rw [hD, hc]
    by_cases h0 : c = 0
    · rw [h0, map_zero, ν.2.2.1]; rfl
    · rw [ν.2.2.2 c h0]; rfl)
  have nt : ∀ c : k, t ≠ algebraMap k E c := nc b dt (by
    change (2 : ℤ) * B b + C b ≠ 0
    rw [hB, hC, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hbc]; norm_num)
  have nw : ∀ c : k, w ≠ algebraMap k E c := nc a dw (by
    change A a + (2 : ℤ) * C a ≠ 0
    rw [hA, hC, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hac]; norm_num)
  have h2Θ : (2 : ℤ) • ((3 : ℤ) • A + B - C) - (A + (2 : ℤ) • B + (3 : ℤ) • C) ∈
      principal k E := by
    have := neg_mem pc
    convert this using 1
    module
  -- the classes of the two rulings
  have inv : ∀ τ : E ≃ₐ[k] E,
      (move τ ((2 : ℤ) • B + C) - ((2 : ℤ) • B + C) ∈ principal k E ∧
        move τ (A + (2 : ℤ) • C) - (A + (2 : ℤ) • C) ∈ principal k E) ∨
      (move τ ((2 : ℤ) • B + C) - (A + (2 : ℤ) • C) ∈ principal k E ∧
        move τ (A + (2 : ℤ) • C) - ((2 : ℤ) • B + C) ∈ principal k E) →
      move τ ((3 : ℤ) • A + B - C) - ((3 : ℤ) • A + B - C) ∈ principal k E := by
    intro τ h
    have m1 := move_mem_principal τ pb
    have m2 := move_mem_principal τ pc
    simp only [map_sub, map_add, map_zsmul] at h m1 m2 ⊢
    generalize move τ A = A' at *
    generalize move τ B = B' at *
    generalize move τ C = C' at *
    have hz := fun n : ℤ => fun {D} (hD : D ∈ principal k E) => (principal k E).zsmul_mem hD n
    rcases h with ⟨h1, h3⟩ | ⟨h1, h3⟩
    · have := add_mem (add_mem (sub_mem (hz 3 h3) (hz 2 h1)) (sub_mem m1 m2)) (sub_mem pc pb)
      convert this using 1
      module
    · have := add_mem (add_mem (sub_mem (hz 3 h3) (hz 2 h1)) (sub_mem m1 m2)) pb
      convert this using 1
      module
  have rot : φ (finRotate 5) ∈ classStabilizer ((3 : ℤ) • A + B - C) := by
    refine inv _ (.inl ⟨dt.mobius (dt.move _) nt (p := ζ) (q := 0) (r := 0) (s := 1) ?_ ?_,
      dw.mobius (dw.move _) nw (p := ζ ^ 2) (q := 0) (r := 0) (s := 1) ?_ ?_⟩)
    · rw [mul_one, mul_zero, sub_zero]; exact hζ.ne_zero (by norm_num)
    · rw [r1, map_zero, map_one]; ring
    · rw [mul_one, mul_zero, sub_zero]; exact pow_ne_zero 2 (hζ.ne_zero (by norm_num))
    · rw [r2, map_zero, map_one, map_pow]; ring
  have flip : φ BringPlaneSextic.flipPerm ∈ classStabilizer ((3 : ℤ) • A + B - C) := by
    obtain ⟨f1, f2⟩ := action_flip hz hζ hr h2 h5 (hφ BringPlaneSextic.flipPerm) rfl
    have hc := cyclo_five hζ
    have h25 : (25 : k) ≠ 0 := by norm_num
    have g : (ζ ^ 2 + ζ ^ 3) ^ 2 + (ζ ^ 2 + ζ ^ 3) - 1 = 0 := by
      linear_combination (ζ ^ 2 + ζ - 1 : k) * hc
    refine inv _ (.inl ⟨dt.mobius (dt.move _) nt (p := 2 * (ζ ^ 2 + ζ ^ 3) + 1)
      (q := -(ζ ^ 2 + ζ ^ 3 + 3)) (r := -(ζ ^ 2 + ζ ^ 3 + 3)) (s := -(2 * (ζ ^ 2 + ζ ^ 3) + 1))
      (fun h0 => h25 ?_) ?_, dw.mobius (dw.move _) nw (p := 2 * (ζ ^ 2 + ζ ^ 3) + 1)
      (q := 2 - (ζ ^ 2 + ζ ^ 3)) (r := 2 - (ζ ^ 2 + ζ ^ 3)) (s := -(2 * (ζ ^ 2 + ζ ^ 3) + 1))
      (fun h0 => h25 ?_) ?_⟩)
    · generalize ζ ^ 2 + ζ ^ 3 = u at g h0
      linear_combination (u - 2) * h0 + (5 * u - 5) * g
    · simp only [map_add, map_neg, map_mul, map_pow, map_ofNat, map_one]
      linear_combination f1
    · generalize ζ ^ 2 + ζ ^ 3 = u at g h0
      linear_combination -(u + 3) * h0 + (-5 * u - 10) * g
    · simp only [map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, map_one]
      linear_combination f2
  have turn : φ BringPlaneSextic.turnPerm ∈ classStabilizer ((3 : ℤ) • A + B - C) := by
    obtain ⟨f1, f2⟩ := action_turn hz hζ hr h2 h5 (hφ BringPlaneSextic.turnPerm)
    refine inv _ (.inr ⟨dw.mobius (dt.move _) nw (p := 0) (q := -1) (r := 1) (s := 0) ?_ ?_,
      dt.mobius (dw.move _) nt (p := 1) (q := 0) (r := 0) (s := 1) ?_ ?_⟩)
    · norm_num
    · rw [map_zero, map_one, map_neg, map_one]; linear_combination f1
    · norm_num
    · rw [f2, map_zero, map_one]; ring
  have all : ∀ τ : E ≃ₐ[k] E, τ ∈ classStabilizer ((3 : ℤ) • A + B - C) := by
    intro τ
    have h1 : (⊤ : Subgroup (Equiv.Perm (Fin 5))) ≤
        (classStabilizer ((3 : ℤ) • A + B - C)).comap φ.toMonoidHom := by
      rw [← BringPlaneSextic.closure_eq_top, Subgroup.closure_le]
      rintro _ (rfl | rfl | rfl)
      exacts [rot, flip, turn]
    have := h1 (Subgroup.mem_top (φ.symm τ))
    rw [Subgroup.mem_comap] at this
    simpa using this
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  refine ⟨φ (finRotate 5), t, w, a, b, c, A, B, C, _, _, _, _, hord, hfix, hab, hac, hbc, rfl, rfl,
    rfl, rfl, rfl, rfl, rfl, dt, dw, hK, ?_, ?_, ?_, h2Θ, all, fun D hD hσ => ?_⟩
  · convert zero_mem (principal k E) using 1
    module
  · have := sub_mem (add_mem pb pb) pc
    convert this using 1
    module
  · have := neg_mem pb
    convert this using 1
    module
  · refine mem_principal_of_two hord hq hfix (by norm_num) ?_ ?_
    · rw [mem_classStabilizer, map_sub]
      have := sub_mem hσ rot
      convert this using 1
      abel
    · have := sub_mem hD h2Θ
      convert this using 1
      module

/-- **The unique invariant theta characteristic.** On Bring's curve there is a divisor class `Θ` with
`2 Θ` canonical that all automorphisms leave invariant. For each subgroup `H` of index at most 2 in
the automorphism group, every theta characteristic that `H` leaves invariant is equivalent to `Θ`.
The automorphism group is `S₅`, so `H` is the whole group or `A₅`.

Cited result: s40879-023-00706-0#corollary:5.10 (part; missing: that the meromorphic functions on
the Riemann surface of Bring's curve are this function field) -/
theorem IsBring.unique_theta (hz : IsBring k z) :
    ∃ K Θ : curvePoints k E →₀ ℤ, IsCanonicalDivisor k 4 K ∧ (2 : ℤ) • Θ - K ∈ principal k E ∧
      (∀ τ : E ≃ₐ[k] E, move τ Θ - Θ ∈ principal k E) ∧
      ∀ H : Subgroup (E ≃ₐ[k] E), H = ⊤ ∨ H.index = 2 → ∀ D : curvePoints k E →₀ ℤ,
        (2 : ℤ) • D - K ∈ principal k E → (∀ τ ∈ H, move τ D - D ∈ principal k E) →
          D - Θ ∈ principal k E := by
  obtain ⟨σ, _, _, _, _, _, _, _, _, _, _, K, Θ, hσ, -, -, -, -, -, -, -, -, -, -, -, -, -, hK, -, -,
    -, h2, hinv, huniq⟩ := hz.theta
  refine ⟨K, Θ, hK, h2, hinv, fun H hH D hD hτ => huniq D hD (hτ σ ?_)⟩
  rcases hH with rfl | hH
  · exact Subgroup.mem_top σ
  · have h1 : σ = (σ ^ 2) ^ 3 := by
      have h5 : σ ^ 5 = 1 := hσ ▸ pow_orderOf_eq_one σ
      rw [← pow_mul, show 2 * 3 = 5 + 1 from rfl, pow_succ, h5, one_mul]
    rw [h1]
    exact H.pow_mem (Subgroup.sq_mem_of_index_two hH σ) 3

end RiemannRoch
