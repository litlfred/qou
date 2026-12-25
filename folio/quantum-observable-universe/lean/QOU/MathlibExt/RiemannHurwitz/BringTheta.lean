import QOU.MathlibExt.BringGenus.HulekCraig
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

The points and the divisors have the names of the source. With `X = 2 t⁴ x² / (x + 1)` and `Y = -t³ x` the field is `k(X, Y)`, and `X`,
`Y` satisfy the equation of Hulek and Craig (`HulekCraig.lean`). The points over `x = ∞, 0, 1, -1` are `a`, `b`, `c`, `d`. The source
takes `L = 2d + b`, which is equivalent to `a + 2c` by the divisor of `w`.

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

/-- The four points where `x` is `∞`, `0`, `1`, `-1`, with the orders of `x`, `x - 1` and `x + 1`. -/
theorem model_points {t : E} (hm : IsBringModel k (algebraMap k[X] E X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) : ∃ a b c d : curvePoints k E,
      (a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ a ≠ d ∧ b ≠ d ∧ c ≠ d) ∧
      (a.1 (algebraMap k[X] E X) = -5 ∧ a.1 (algebraMap k[X] E X - 1) = -5 ∧
        a.1 (algebraMap k[X] E X + 1) = -5) ∧
      (b.1 (algebraMap k[X] E X) = 5 ∧ b.1 (algebraMap k[X] E X - 1) = 0 ∧
        b.1 (algebraMap k[X] E X + 1) = 0) ∧
      (c.1 (algebraMap k[X] E X) = 0 ∧ c.1 (algebraMap k[X] E X - 1) = 5 ∧
        c.1 (algebraMap k[X] E X + 1) = 0) ∧
      (d.1 (algebraMap k[X] E X) = 0 ∧ d.1 (algebraMap k[X] E X - 1) = 0 ∧
        d.1 (algebraMap k[X] E X + 1) = 5) ∧
      ∀ ν : curvePoints k E, ν ≠ a → ν ≠ b → ν ≠ c →
        ν.1 (algebraMap k[X] E X) = 0 ∧ ν.1 (algebraMap k[X] E X - 1) = 0 ∧
          (ν ≠ d → ν.1 (algebraMap k[X] E X + 1) = 0) := by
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
  obtain ⟨v₂, -, hv₂, hv₂'⟩ := model_zero hm hζ h2 h5 hx₁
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
  have o2 := ho (Sum.inl v₂)
  have ne : ∀ {P Q : Place (chart₁ k E) (chart₂ k E)} {f : E}, pord P f ≠ pord Q f →
      toPoint P ≠ toPoint Q := fun h e => h (congrFun (congrArg Subtype.val e) _)
  refine ⟨toPoint (Sum.inr u), toPoint (Sum.inl v₀), toPoint (Sum.inl v₁), toPoint (Sum.inl v₂),
    ⟨ne (f := algebraMap k[X] E X) (by omega), ne (f := algebraMap k[X] E X) (by omega),
      ne (f := algebraMap k[X] E X) (by omega), ne (f := algebraMap k[X] E X) (by omega),
      ne (f := algebraMap k[X] E X) (by omega), ne (f := algebraMap k[X] E X - 1) (by omega)⟩,
    ⟨hxu, ?_⟩, ⟨hv₀, ?_⟩, ⟨?_, hv₁, ?_⟩, ⟨?_, ?_, hv₂⟩, ?_⟩
  · change pord (Sum.inr u : Place (chart₁ k E) (chart₂ k E)) _ = _ ∧
      pord (Sum.inr u : Place (chart₁ k E) (chart₂ k E)) _ = _
    omega
  · change pord (Sum.inl v₀ : Place (chart₁ k E) (chart₂ k E)) _ = _ ∧
      pord (Sum.inl v₀ : Place (chart₁ k E) (chart₂ k E)) _ = _
    omega
  · change pord (Sum.inl v₁ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · change pord (Sum.inl v₁ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · change pord (Sum.inl v₂ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · change pord (Sum.inl v₂ : Place (chart₁ k E) (chart₂ k E)) _ = _; omega
  · intro ν ha hb hc
    obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
    rcases P with v | v
    · exact ⟨hv₀' v fun h => hb (by rw [h]), hv₁' v fun h => hc (by rw [h]),
        fun hd => hv₂' v fun h => hd (by rw [h])⟩
    · exact (ha (by rw [huu v])).elim

/-- Three functions with given values at four points and zero elsewhere, as combinations of points. -/
theorem divisors_of_orders {P : Type*} {a b c d : P} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (had : a ≠ d) (hbd : b ≠ d) (hcd : c ≠ d) {f g h : P → ℤ} (ha : f a = -5 ∧ g a = -5 ∧ h a = 2)
    (hb : f b = 5 ∧ g b = 0 ∧ h b = -2) (hc : f c = 0 ∧ g c = 0 ∧ h c = -1)
    (hd : f d = 0 ∧ g d = 5 ∧ h d = 1)
    (ho : ∀ ν, ν ≠ a → ν ≠ b → ν ≠ c → ν ≠ d → f ν = 0 ∧ g ν = 0 ∧ h ν = 0) (ν : P) :
    f ν = ((5 : ℤ) • Finsupp.single b (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ)) ν ∧
    g ν = ((5 : ℤ) • Finsupp.single d (1 : ℤ) - (5 : ℤ) • Finsupp.single a (1 : ℤ)) ν ∧
    h ν = ((2 : ℤ) • Finsupp.single a (1 : ℤ) + Finsupp.single d (1 : ℤ) -
      (2 : ℤ) • Finsupp.single b (1 : ℤ) - Finsupp.single c (1 : ℤ)) ν := by
  simp only [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]
  by_cases h1 : ν = a
  · rw [h1, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hab, Finsupp.single_eq_of_ne hac,
      Finsupp.single_eq_of_ne had]
    omega
  by_cases h2 : ν = b
  · rw [h2, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hab.symm, Finsupp.single_eq_of_ne hbc,
      Finsupp.single_eq_of_ne hbd]
    omega
  by_cases h3 : ν = c
  · rw [h3, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hac.symm,
      Finsupp.single_eq_of_ne hbc.symm, Finsupp.single_eq_of_ne hcd]
    omega
  by_cases h4 : ν = d
  · rw [h4, Finsupp.single_eq_same, Finsupp.single_eq_of_ne had.symm,
      Finsupp.single_eq_of_ne hbd.symm, Finsupp.single_eq_of_ne hcd.symm]
    omega
  have := ho ν h1 h2 h3 h4
  rw [Finsupp.single_eq_of_ne h1, Finsupp.single_eq_of_ne h2, Finsupp.single_eq_of_ne h3,
    Finsupp.single_eq_of_ne h4]
  omega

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
        (3 : ℤ) • Finsupp.single c (1 : ℤ)) ∧
      ∃ d : curvePoints k E, (a ≠ d ∧ b ≠ d ∧ c ≠ d) ∧ ∀ ν : curvePoints k E,
        ν.1 (algebraMap k[X] E X) = ((5 : ℤ) • Finsupp.single b (1 : ℤ) -
          (5 : ℤ) • Finsupp.single a (1 : ℤ)) ν ∧
        ν.1 (algebraMap k[X] E X + 1) = ((5 : ℤ) • Finsupp.single d (1 : ℤ) -
          (5 : ℤ) • Finsupp.single a (1 : ℤ)) ν ∧
        ν.1 t = ((2 : ℤ) • Finsupp.single a (1 : ℤ) + Finsupp.single d (1 : ℤ) -
          (2 : ℤ) • Finsupp.single b (1 : ℤ) - Finsupp.single c (1 : ℤ)) ν := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  obtain ⟨a, b, c, d, ⟨hab, hac, hbc, had, hbd, hcd⟩, ⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, ⟨c1, c2, c3⟩,
    ⟨d1, d2, d3⟩, ho'⟩ := model_points hm hζ
  have ho : ∀ ν : curvePoints k E, ν ≠ a → ν ≠ b → ν ≠ c →
      ν.1 (algebraMap k[X] E X) = 0 ∧ ν.1 (algebraMap k[X] E X - 1) = 0 := fun ν h1 h2 h3 =>
    ⟨(ho' ν h1 h2 h3).1, (ho' ν h1 h2 h3).2.1⟩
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
    fun ν h1 h2 h3 h => by have := (ho ν h1 h2 h3).1; omega⟩, ?_, ?_, ?_, ?_, ?_,
      d, ⟨had, hbd, hcd⟩, ?_⟩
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
  · have ta : a.1 t = 2 := by omega
    have tb : b.1 t = -2 := by omega
    have tc : c.1 t = -1 := by omega
    have td : d.1 t = 1 := by have := hmo d; omega
    refine divisors_of_orders hab hac hbc had hbd hcd (f := fun ν => ν.1 (algebraMap k[X] E X))
      (g := fun ν => ν.1 (algebraMap k[X] E X + 1)) (h := fun ν => ν.1 t) ⟨a1, a3, ta⟩
      ⟨b1, b3, tb⟩ ⟨c1, c3, tc⟩ ⟨d1, d3, td⟩ fun ν h1 h2 h3 h4 => ?_
    obtain ⟨h5, h6, h7⟩ := ho' ν h1 h2 h3
    have h8 := h7 h4
    have := hmo ν
    have h9 : ν.1 t = 0 := by omega
    exact ⟨h5, h8, h9⟩

end model

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  {z : Fin 5 → E}

/-- The invariant theta characteristic in the Kummer model `t⁵ x² (x - 1) = -(x + 1)`, `w = x t²`. The points `a`, `b`, `c`, `d` lie over
`x = ∞, 0, 1, -1`. -/
theorem IsBring.exists_model_theta (hz : IsBring k z) :
    ∃ (σ : E ≃ₐ[k] E) (x t : E) (a b c d : curvePoints k E) (A B C D : curvePoints k E →₀ ℤ),
      orderOf σ = 5 ∧ σ • a = a ∧ (a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧ (a ≠ d ∧ b ≠ d ∧ c ≠ d) ∧
      A = Finsupp.single a 1 ∧ B = Finsupp.single b 1 ∧ C = Finsupp.single c 1 ∧ D = Finsupp.single d 1 ∧
      IsBringModel k x t ∧
      (∀ ν : curvePoints k E, ν.1 x = ((5 : ℤ) • B - (5 : ℤ) • A) ν ∧ ν.1 (x + 1) = ((5 : ℤ) • D - (5 : ℤ) • A) ν ∧
        ν.1 t = ((2 : ℤ) • A + D - (2 : ℤ) • B - C) ν) ∧
      (5 : ℤ) • C - (5 : ℤ) • A ∈ principal k E ∧
      IsCanonicalDivisor k 4 (A + (2 : ℤ) • B + (3 : ℤ) • C) ∧
      (∀ τ : E ≃ₐ[k] E, move τ ((3 : ℤ) • A + B - C) - ((3 : ℤ) • A + B - C) ∈ principal k E) ∧
      ∀ D : curvePoints k E →₀ ℤ, (2 : ℤ) • D - (A + (2 : ℤ) • B + (3 : ℤ) • C) ∈ principal k E →
        move σ D - D ∈ principal k E → D - ((3 : ℤ) • A + B - C) ∈ principal k E := by
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by norm_num⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (cyclotomic 5 k)
      (by rw [degree_cyclotomic]; decide)
    exact ⟨ζ, isRoot_cyclotomic_iff.1 hr⟩
  obtain ⟨x, t, hm, hr⟩ := hz.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨a, b, c, hab, hac, hbc, ⟨a1, a2⟩, pb, pc, dt, dw, hK, d, hd, hdiv⟩ := model_divisors hm hζ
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
  refine ⟨φ (finRotate 5), x, t, a, b, c, d, A, B, C, _, hord, hfix, ⟨hab, hac, hbc⟩, hd, rfl, rfl,
    rfl, rfl, hm, hdiv, pc, hK, all, fun D hD hσ => ?_⟩
  refine mem_principal_of_two hord hq hfix (by norm_num) ?_ ?_
  · rw [mem_classStabilizer, map_sub]
    have := sub_mem hσ rot
    convert this using 1
    abel
  · have := sub_mem hD h2Θ
    convert this using 1
    module

/-- **The points of the plane sextic, the canonical class and the invariant theta characteristic of Bring's curve.** The function field of
Bring's curve is `k(X, Y)` with `X (Y⁵ + 1) + (X Y)² - X⁴ Y - 2 Y³ = 0`, the equation of Hulek and Craig. There are four points `a`, `b`,
`c`, `d` with `div X = 3a + 2b - 4c - d` and `div Y = a - b - 3c + 3d`: the points `[0 : 0 : 1]` and `[0 : 1 : 0]` of the sextic, and the two
points over its singular point `[1 : 0 : 0]`. Let `v₁ = Y³ - X`, `v₂ = X Y² - 1`, `v₃ = Y - X²`, `v₄ = Y (X² - Y)`, with
`v₁ v₂ + v₃ v₄ = 0`, let `L' = 2b + c` be the poles of `v₁ / v₃`, and let `L = 2d + b` be the poles of `v₃ / v₂`, the projections to the two
rulings of this quadric. Then:

* `K = a + 2b + 3c` is a canonical divisor, and it is equivalent to `L + L'`;
* `5 (L' - L)` is the divisor of a function;
* `Θ = 3a + b - c` is a theta characteristic, equivalent to `3 (L' - L) + L`, and every automorphism leaves its class invariant;
* there is an automorphism `σ` of order 5 such that every theta characteristic with a class that `σ` leaves invariant is equivalent to `Θ`.

Cited result: s40879-023-00706-0#proposition:2.8 (part; missing: the statement for the Riemann surface, which is
`RiemannSurfaceField.bring_theta`)

Cited result: s40879-023-00706-0#theorem:5.11 (part; missing: the same statement)

Cited result: s40879-023-00706-0#proposition:5.12 (part; missing: the same statement) -/
theorem IsBring.theta (hz : IsBring k z) :
    ∃ (σ : E ≃ₐ[k] E) (X Y : E) (a b c d : curvePoints k E) (A B C D L L' K Θ : curvePoints k E →₀ ℤ),
      IntermediateField.adjoin k {X, Y} = ⊤ ∧ X * (Y ^ 5 + 1) + (X * Y) ^ 2 - X ^ 4 * Y - 2 * Y ^ 3 = 0 ∧
      (a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧ (a ≠ d ∧ b ≠ d ∧ c ≠ d) ∧
      (A = Finsupp.single a 1 ∧ B = Finsupp.single b 1 ∧ C = Finsupp.single c 1 ∧ D = Finsupp.single d 1) ∧
      (∀ ν : curvePoints k E, ν.1 X = ((3 : ℤ) • A + (2 : ℤ) • B - (4 : ℤ) • C - D) ν ∧
        ν.1 Y = (A - B - (3 : ℤ) • C + (3 : ℤ) • D) ν) ∧
      (L' = (2 : ℤ) • B + C ∧ L = (2 : ℤ) • D + B ∧ K = A + (2 : ℤ) • B + (3 : ℤ) • C ∧ Θ = (3 : ℤ) • A + B - C) ∧
      IsPoleDivisor ((Y ^ 3 - X) / (Y - X ^ 2)) L' ∧ IsPoleDivisor ((Y - X ^ 2) / (X * Y ^ 2 - 1)) L ∧
      IsCanonicalDivisor k 4 K ∧ K - (L + L') ∈ principal k E ∧
      (5 : ℤ) • (L' - L) ∈ principal k E ∧ Θ - ((3 : ℤ) • (L' - L) + L) ∈ principal k E ∧
      (2 : ℤ) • Θ - K ∈ principal k E ∧ (∀ τ : E ≃ₐ[k] E, move τ Θ - Θ ∈ principal k E) ∧
      orderOf σ = 5 ∧ σ • a = a ∧ ∀ D : curvePoints k E →₀ ℤ, (2 : ℤ) • D - K ∈ principal k E →
        move σ D - D ∈ principal k E → D - Θ ∈ principal k E := by
  obtain ⟨σ, x, t, a, b, c, d, A, B, C, D, hσ, hσa, h1, h2, hA, hB, hC, hD, hm, hdiv, pc, hK, hinv, huniq⟩ := hz.exists_model_theta
  have two : (2 : k) ≠ 0 := by norm_num
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero two
  have two' : (2 : E) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k E)).2 two
    rwa [map_ofNat] at this
  -- the functions of the sextic
  obtain ⟨X, hX⟩ : ∃ X, X = 2 * t ^ 4 * x ^ 2 / (x + 1) := ⟨_, rfl⟩
  obtain ⟨Y, hY⟩ : ∃ Y, Y = -(t ^ 3 * x) := ⟨_, rfl⟩
  have hX' : X * (x + 1) = 2 * t ^ 4 * x ^ 2 := by rw [hX, div_mul_cancel₀ _ hx₁]
  have hg : x ^ 2 - 4 * x - 1 ≠ 0 := fun h => hm.trans
    ⟨Polynomial.X ^ 2 - Polynomial.C 4 * Polynomial.X - Polynomial.C 1, fun h0 => by
      have h3 := congrArg (Polynomial.eval 0) h0
      simp at h3, by
      have h4 : algebraMap k E 4 = 4 := map_ofNat _ 4
      simpa [h4] using h⟩
  obtain ⟨r1, r2⟩ := BringHulekCraig.rulings hm.rel hx₁ hX' hY
  have hv := BringHulekCraig.sub_sq_ne_zero hm.rel hx₁ hx ht hg hX' hY
  have e1 : (Y ^ 3 - X) / (Y - X ^ 2) = t := by rw [r1, mul_div_cancel_right₀ _ hv]
  have hw : x * t ^ 2 ≠ 0 := mul_ne_zero hx (pow_ne_zero 2 ht)
  have e2 : (Y - X ^ 2) / (X * Y ^ 2 - 1) = -(x * t ^ 2)⁻¹ := by
    rw [r2, div_neg, div_mul_cancel_right₀ hv]
  -- their orders
  have oC : ∀ (ν : curvePoints k E) (c : k), c ≠ 0 → ν.1 (algebraMap k E c) = 0 := fun ν => ν.2.2.2
  have oX : ∀ ν : curvePoints k E, ν.1 X = 4 * ν.1 t + 2 * ν.1 x - ν.1 (x + 1) := fun ν => by
    have h3 := congrArg ν.1 hX'
    have h4 : X ≠ 0 := by
      rw [hX]; exact div_ne_zero (mul_ne_zero (mul_ne_zero two' (pow_ne_zero 4 ht)) (pow_ne_zero 2 hx)) hx₁
    have h5 : ν.1 (2 : E) = 0 := by have := oC ν 2 two; rwa [map_ofNat] at this
    rw [ν.2.1.mul _ _ h4 hx₁, ν.2.1.mul _ _ (mul_ne_zero two' (pow_ne_zero 4 ht)) (pow_ne_zero 2 hx),
      ν.2.1.mul _ _ two' (pow_ne_zero 4 ht), ν.2.1.pow ht, ν.2.1.pow hx, h5] at h3
    push_cast at h3
    linarith
  have oY : ∀ ν : curvePoints k E, ν.1 Y = 3 * ν.1 t + ν.1 x := fun ν => by
    rw [hY, ν.2.1.neg (mul_ne_zero (pow_ne_zero 3 ht) hx), ν.2.1.mul _ _ (pow_ne_zero 3 ht) hx, ν.2.1.pow ht]
    norm_num
  have ow : ∀ ν : curvePoints k E, ν.1 (x * t ^ 2) = ν.1 x + 2 * ν.1 t := fun ν => by
    rw [ν.2.1.mul _ _ hx (pow_ne_zero 2 ht), ν.2.1.pow ht]; norm_num
  have oi : ∀ ν : curvePoints k E, ν.1 (-(x * t ^ 2)⁻¹) = -(ν.1 x + 2 * ν.1 t) := fun ν => by
    have h3 := congrArg ν.1 (mul_inv_cancel₀ hw)
    rw [ν.2.1.mul _ _ hw (inv_ne_zero hw), ν.2.1.one, ow] at h3
    rw [ν.2.1.neg (inv_ne_zero hw)]
    linarith
  -- relations between the points
  have pw : B + (2 : ℤ) • D - A - (2 : ℤ) • C ∈ principal k E := ⟨_, hw, fun ν => by
    obtain ⟨h3, -, h5⟩ := hdiv ν
    rw [ow, h3, h5]
    simp only [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]
    ring⟩
  have pb : (5 : ℤ) • B - (5 : ℤ) • A ∈ principal k E := ⟨_, hx, fun ν => (hdiv ν).1⟩
  have pd : (5 : ℤ) • D - (5 : ℤ) • A ∈ principal k E := ⟨_, hx₁, fun ν => (hdiv ν).2.1⟩
  have pt : (2 : ℤ) • A + D - (2 : ℤ) • B - C ∈ principal k E := ⟨_, ht, fun ν => (hdiv ν).2.2⟩
  have pX : (3 : ℤ) • A + (2 : ℤ) • B - (4 : ℤ) • C - D ∈ principal k E := by
    have := sub_mem (add_mem ((principal k E).zsmul_mem pt 4) ((principal k E).zsmul_mem pb 2)) pd
    convert this using 1
    module
  have val : ∀ (ν : curvePoints k E), 0 ≤ A ν ∧ 0 ≤ B ν ∧ 0 ≤ C ν ∧ 0 ≤ D ν ∧ (A ν = 0 ∨ B ν = 0 ∧ C ν = 0 ∧ D ν = 0) ∧
      (B ν = 0 ∨ C ν = 0 ∧ D ν = 0) ∧ (C ν = 0 ∨ D ν = 0) := fun ν => by
    have h3 : ∀ p : curvePoints k E, Finsupp.single p (1 : ℤ) ν = 1 ∧ ν = p ∨ Finsupp.single p (1 : ℤ) ν = 0 := fun p => by
      by_cases h : ν = p
      · exact .inl ⟨by rw [h, Finsupp.single_eq_same], h⟩
      · exact .inr (Finsupp.single_eq_of_ne h)
    have h4 : ∀ {p q : curvePoints k E}, p ≠ q →
        Finsupp.single p (1 : ℤ) ν = 0 ∨ Finsupp.single q (1 : ℤ) ν = 0 := fun {p q} hpq => by
      rcases h3 p with ⟨-, h⟩ | h
      · exact .inr (Finsupp.single_eq_of_ne (h ▸ hpq))
      · exact .inl h
    have ha := h3 a; have hb := h3 b; have hc := h3 c; have hd := h3 d
    have ab := h4 h1.1; have ac := h4 h1.2.1; have bc := h4 h1.2.2
    have ad := h4 h2.1; have bd := h4 h2.2.1; have cd := h4 h2.2.2
    rw [hA, hB, hC, hD]
    omega
  refine ⟨σ, X, Y, a, b, c, d, A, B, C, D, _, _, _, _, ?_, ?_, h1, h2, ⟨hA, hB, hC, hD⟩, fun ν => ?_, ⟨rfl, rfl, rfl, rfl⟩,
    fun ν => ?_, fun ν => ?_, hK, ?_, ?_, ?_, ?_, hinv, hσ, hσa, huniq⟩
  · rw [eq_top_iff, ← hm.gen, IntermediateField.adjoin_le_iff]
    have hXS : X ∈ IntermediateField.adjoin k {X, Y} := IntermediateField.subset_adjoin k _ (Set.mem_insert _ _)
    have hYS : Y ∈ IntermediateField.adjoin k {X, Y} :=
      IntermediateField.subset_adjoin k _ (Set.mem_insert_of_mem _ rfl)
    have htS : t ∈ IntermediateField.adjoin k {X, Y} := by
      rw [← e1]; exact div_mem (sub_mem (pow_mem hYS 3) hXS) (sub_mem hYS (pow_mem hXS 2))
    have hxS : x ∈ IntermediateField.adjoin k {X, Y} := by
      have : x = -Y / t ^ 3 := eq_div_of_mul_eq (pow_ne_zero 3 ht) (by rw [hY]; ring)
      rw [this]; exact div_mem (neg_mem hYS) (pow_mem htS 3)
    exact Set.insert_subset hxS (Set.singleton_subset_iff.2 htS)
  · exact BringHulekCraig.sextic_eq_zero hm.rel hx₁ hX' hY
  · obtain ⟨h3, h4, h5⟩ := hdiv ν
    rw [oX, oY, h3, h4, h5]
    simp only [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]
    constructor <;> ring
  · obtain ⟨-, -, h5⟩ := hdiv ν
    have := val ν
    rw [e1, h5]
    simp only [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]
    omega
  · obtain ⟨h3, -, h5⟩ := hdiv ν
    have := val ν
    rw [e2, oi, h3, h5]
    simp only [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]
    omega
  · have := neg_mem pw
    convert this using 1
    module
  · have := sub_mem (add_mem pb pc) ((principal k E).zsmul_mem pd 2)
    convert this using 1
    module
  · have := add_mem ((principal k E).zsmul_mem pt 4) pb
    convert this using 1
    module
  · have := neg_mem pc
    convert this using 1
    module

/-- **The unique invariant theta characteristic.** On Bring's curve there is a divisor class `Θ` with
`2 Θ` canonical that all automorphisms leave invariant. For each subgroup `H` of index at most 2 in
the automorphism group, every theta characteristic that `H` leaves invariant is equivalent to `Θ`.
The automorphism group is `S₅`, so `H` is the whole group or `A₅`.

Cited result: s40879-023-00706-0#corollary:5.10 (part; missing: the statement for
the Riemann surface, which is `RiemannSurfaceField.bring_unique_theta`) -/
theorem IsBring.unique_theta (hz : IsBring k z) :
    ∃ K Θ : curvePoints k E →₀ ℤ, IsCanonicalDivisor k 4 K ∧ (2 : ℤ) • Θ - K ∈ principal k E ∧
      (∀ τ : E ≃ₐ[k] E, move τ Θ - Θ ∈ principal k E) ∧
      ∀ H : Subgroup (E ≃ₐ[k] E), H = ⊤ ∨ H.index = 2 → ∀ D : curvePoints k E →₀ ℤ,
        (2 : ℤ) • D - K ∈ principal k E → (∀ τ ∈ H, move τ D - D ∈ principal k E) →
          D - Θ ∈ principal k E := by
  obtain ⟨σ, _, _, _, _, _, _, _, _, _, _, _, _, K, Θ, -, -, -, -, -, -, -, -, -, hK, -, -, -, h2, hinv,
    hσ, -, huniq⟩ := hz.theta
  refine ⟨K, Θ, hK, h2, hinv, fun H hH D hD hτ => huniq D hD (hτ σ ?_)⟩
  rcases hH with rfl | hH
  · exact Subgroup.mem_top σ
  · have h1 : σ = (σ ^ 2) ^ 3 := by
      have h5 : σ ^ 5 = 1 := hσ ▸ pow_orderOf_eq_one σ
      rw [← pow_mul, show 2 * 3 = 5 + 1 from rfl, pow_succ, h5, one_mul]
    rw [h1]
    exact H.pow_mem (Subgroup.sq_mem_of_index_two hH σ) 3

end RiemannRoch
