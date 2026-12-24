import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.Ideal.Quotient.Operations
import MathlibExt.AssociatorGammaRelations
import MathlibExt.FreeAlgebraTriangularOperators
import QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA

/-!
# The hexagon forces the even depth-one values of an associator

Let `Φ ∈ ℚ⟨A, B⟩` be a Drinfeld associator modulo degree `N` (`FormalBridgeA.IsAssociatorMod`: inversion,
pentagon and hexagon in every algebra where words of length `N` vanish). For `k ≥ 1` with `2k + 1 < N` the
coefficient of `A^{2k−1} B` in `Φ` is `B_{2k} / (2 (2k)!)` (`depthOne_eq_bernoulli`). For the
Knizhnik–Zamolodchikov associator this is Euler's formula for `ζ(2k)`. The result is due to Drinfeld (1991);
the corpus cited it from Enriquez (2006).

**The idea.** Evaluate `Φ` at operators `(u, v) ↦ (p u + m v, 0)` on `S²`, written `aff p m 0`. Products of
these are easy: the value of `Φ` is `aff 1 m' 1` with `m'` linear in the two entries `m`
(`exists_eval_unipotent`). The diagonal is `1` because the pentagon makes `Φ` trivial on commuting arguments
(`eval_eq_one_of_commute`).

* At the pair `(aff x 0 0, aff 0 1 0)` the entry is `q(x) = Σ_j c_j x^j`, with `c_j` the coefficient of
  `A^j B` (`eval_entry_eq_depthSeries`).
* Take `t₁₂, t₂₃, t₁₃` with diagonals `x, −x, 0` and sum zero. The hexagon becomes one linear equation
  between `q(x) − q(−x)`, elementary series and the entry `G(x)` at the diagonals `(x, −x)`
  (`hexagon_entry`).
* `G` is odd (`entry_neg`). The equations at `x` and `−x` therefore eliminate it, and with
  `D = q(x) − q(−x)` leave `x D (e^x − 1) = (x/2)(e^x + 1) − (e^x − 1)` (`series_identity`). This is the
  generating function of the Bernoulli numbers.

Only the commuting case of the pentagon is used, and group-likeness is not assumed. Choosing a diagonal `0`
costs one degree, hence `2k + 1 < N` and not `2k < N`; for a sequence of associators, one for each `N`, nothing
is lost (`isDepthOneHexagon`).

-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that is closely
--   connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991), formula (2.15) and §5.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HAdicDrinfeld.DepthOneHexagon

open QOU.BraidsAndKnots.RationalAssociator (eval eval_X eval_Y DK3 DK4 Pentagon)
open QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA (expHalfT TruncWords IsAssociatorMod)
open FreeAlgebra.Triangular
open Finset

section Affine

variable {S : Type} [CommRing S] [Algebra ℚ S]

/-- `FreeAlgebra.Triangular.exists_eval_aff` for the evaluation `eval` of associators. -/
theorem exists_eval_eq_aff (a b : S) (F : FreeAlgebra ℚ (Fin 2)) :
    ∃ φ P Q ε : S, ∀ α β : S, eval (aff a α 0) (aff b β 0) F = aff φ (α * P + β * Q) ε :=
  exists_eval_aff a b F

omit [Algebra ℚ S] in
theorem truncWords_small {x : S} {n : ℕ} (hx : x ^ n = 0) : TruncWords (n + 1) (small x) := by
  have key : ∀ l : List (TriOp S), l ≠ [] → (∀ T ∈ l, T ∈ small x) →
      ∃ s m : S, l.prod = aff (x ^ l.length * s) (x ^ (l.length - 1) * m) 0 := by
    intro l
    induction l with
    | nil => intro h; exact absurd rfl h
    | cons T l ih =>
      intro _ hl
      obtain ⟨s, m, rfl⟩ := hl T (by simp)
      rcases l with _ | ⟨T', l⟩
      · exact ⟨s, m, by simp⟩
      · obtain ⟨s', m', h⟩ := ih (by simp) fun U hU => hl U (List.mem_cons_of_mem _ hU)
        refine ⟨s * s', s * m', ?_⟩
        rw [List.prod_cons, h, aff_mul]
        congr 1
        · simp only [List.length_cons]; ring
        · simp only [List.length_cons, Nat.add_sub_cancel]; ring
        · ring
  intro l hl h
  obtain ⟨s, m, h'⟩ := key l (by rintro rfl; simp at hl) h
  rw [h', hl, Nat.add_sub_cancel, pow_succ, hx, aff_zero]
  simp

theorem TruncWords.mono {R : Type*} [Ring R] {N : ℕ} {A B : Set R} (h : TruncWords N B) (hAB : A ⊆ B) :
    TruncWords N A := fun l hl hA => h l hl fun x hx => hAB (hA x hx)

/-- **The pentagon makes an associator trivial on commuting arguments.** -/
theorem eval_eq_one_of_commute {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (h : IsAssociatorMod N Φ)
    {R : Type} [Ring R] [Algebra ℚ R] {a b : R} (hab : Commute a b)
    (hT : TruncWords N ({0, a, b} : Set R)) : eval a b Φ = 1 := by
  have hz : ∀ c d : R, c ∈ ({0, a, b} : Set R) → d ∈ ({0, a, b} : Set R) →
      eval c d Φ * eval d c Φ = 1 := fun c d hc hd =>
    h.inversion R c d (TruncWords.mono hT (by rintro _ (rfl | rfl) <;> assumption))
  have m0 : (0 : R) ∈ ({0, a, b} : Set R) := by simp
  have ma : a ∈ ({0, a, b} : Set R) := by simp
  have mb : b ∈ ({0, a, b} : Set R) := by simp
  have hsub : ∀ {s : Set R}, (∀ y ∈ s, y ∈ ({0, a, b} : Set R)) → TruncWords N s :=
    fun hs => TruncWords.mono hT hs
  have p0 := h.pentagon R 0 0 0 0 0 0 (hsub (by simp)) (by constructor <;> simp)
  have p1 := h.pentagon R 0 a 0 0 0 b (hsub (by simp)) (by constructor <;> simp [hab, hab.symm])
  have p2 := h.pentagon R 0 a 0 0 b 0 (hsub (by simp)) (by constructor <;> simp [hab])
  have p3 := h.pentagon R a 0 0 0 0 0 (hsub (by simp)) (by constructor <;> simp)
  simp only [Pentagon, add_zero, zero_add] at p0 p1 p2 p3
  have u0 : eval (0 : R) 0 Φ = 1 := by
    have e := hz 0 0 m0 m0
    have : eval (0 : R) 0 Φ * eval (0 : R) 0 Φ * eval (0 : R) 0 Φ =
      eval (0 : R) 0 Φ * eval (0 : R) 0 Φ := p0.symm
    rw [e, one_mul] at this; exact this
  rw [u0] at p1 p2 p3
  simp only [one_mul, mul_one] at p1 p2 p3
  -- `p1 : φ(a,b) = φ(0,b) φ(a,b)`
  have ub : eval 0 b Φ = 1 := by
    have e := congrArg (· * eval b a Φ) p1
    simp only [mul_assoc, hz a b ma mb, mul_one] at e
    exact e.symm
  have ua : eval a 0 Φ = 1 := by
    have e := congrArg (· * eval 0 a Φ) p3
    simp only [mul_assoc, hz a 0 ma m0, mul_one] at e
    exact e.symm
  rw [ub, ua, one_mul] at p2
  exact p2.symm

/-- At diagonals that are multiples of `x`, the associator is unipotent and its entry is linear. -/
theorem exists_eval_unipotent {n : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (h : IsAssociatorMod (n + 1) Φ)
    {x : S} (hx : x ^ n = 0) (s t : S) : ∃ P Q : S, ∀ α β : S,
      eval (aff (x * s) α 0) (aff (x * t) β 0) Φ = aff 1 (α * P + β * Q) 1 := by
  obtain ⟨φ, P, Q, ε, hF⟩ := exists_eval_eq_aff (x * s) (x * t) Φ
  have h1 : eval (aff (x * s) 0 0) (aff (x * t) 0 0) Φ = 1 :=
    eval_eq_one_of_commute h (commute_aff (by ring)) (TruncWords.mono (truncWords_small hx) (by
      rintro _ (rfl | rfl | rfl)
      · exact ⟨0, 0, by rw [mul_zero, aff_zero]⟩
      · exact ⟨s, 0, rfl⟩
      · exact ⟨t, 0, rfl⟩))
  rw [hF, aff_one] at h1
  obtain ⟨rfl, -, rfl⟩ := aff_inj h1
  exact ⟨P, Q, hF⟩

/-- The series `(e^{p/2} − 1)/p`, truncated: `Σ_{i<n} p^i / (2^{i+1} (i+1)!)`. -/
def expQuot (n : ℕ) (p : S) : S := ∑ i ∈ range n, ((2 ^ (i + 1) * (i + 1).factorial : ℕ) : ℚ)⁻¹ • p ^ i

omit [Algebra ℚ S] in
theorem aff_pow_succ (p β : S) (i : ℕ) : aff p β 0 ^ (i + 1) = aff (p ^ (i + 1)) (p ^ i * β) 0 := by
  induction i with
  | zero => simp
  | succ i ih => rw [pow_succ, ih, aff_mul]; congr 1 <;> ring

theorem expHalfT_aff (n : ℕ) (p β : S) :
    expHalfT (n + 1) (aff p β 0) = aff (expHalfT (n + 1) p) (β * expQuot n p) 1 := by
  induction n with
  | zero => simp [expHalfT, expQuot, aff_one]
  | succ n ih =>
    have e1 : ∀ {R : Type} [Ring R] [Algebra ℚ R] (y : R), expHalfT (n + 1 + 1) y =
        expHalfT (n + 1) y + ((2 ^ (n + 1) * (n + 1).factorial : ℕ) : ℚ)⁻¹ • y ^ (n + 1) := fun y => by
      rw [expHalfT, sum_range_succ]; rfl
    rw [e1, ih, e1, aff_pow_succ, aff_smul, aff_add, expQuot, expQuot, sum_range_succ]
    congr 1
    · rw [mul_add, mul_smul_comm, mul_comm β (p ^ n)]
    · simp

theorem mul_expQuot (n : ℕ) (p : S) : p * expQuot n p = expHalfT (n + 1) p - 1 := by
  rw [expHalfT, sum_range_succ', expQuot, mul_sum]
  simp [pow_succ']

section Equations

variable {n : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} {x : S}

omit [Algebra ℚ S] in
theorem truncWords_of_small (hx : x ^ n = 0) {A : Set (TriOp S)} (hA : A ⊆ small x) :
    TruncWords (n + 1) A := TruncWords.mono (truncWords_small hx) hA

/-- **The hexagon at the diagonals `x, −x, 0`.** -/
theorem hexagon_entry (h : IsAssociatorMod (n + 1) Φ) (hx : x ^ n = 0) {q q' G : S}
    (hq : eval (aff x 0 0) (aff 0 1 0) Φ = aff 1 q 1)
    (hq' : eval (aff (-x) 0 0) (aff 0 1 0) Φ = aff 1 q' 1)
    (hG : eval (aff x 0 0) (aff (-x) 1 0) Φ = aff 1 G 1) :
    q - q' - expQuot n 0 + expQuot n (-x) + expHalfT (n + 1) (-x) * G = 0 := by
  have sm : ∀ s m : S, aff (x * s) m 0 ∈ small x := fun s m => ⟨s, m, rfl⟩
  have s0 : ∀ m : S, aff 0 m 0 ∈ small x := fun m => ⟨0, m, by rw [mul_zero]⟩
  have s1 : ∀ m : S, aff x m 0 ∈ small x := fun m => ⟨1, m, by rw [mul_one]⟩
  have s2 : ∀ m : S, aff (-x) m 0 ∈ small x := fun m => ⟨-1, m, by rw [mul_neg_one]⟩
  -- `Φ(t₁₃, t₁₂)`
  obtain ⟨P₀, Q₀, h₀⟩ := exists_eval_unipotent h hx 0 1
  rw [mul_zero, mul_one] at h₀
  have i₀ := h.inversion _ (aff x 0 0) (aff 0 1 0)
    (truncWords_of_small hx (by rintro _ (rfl | rfl); exacts [s1 _, s0 _]))
  rw [hq, h₀, aff_mul, aff_one] at i₀
  have e₀ : P₀ = -q := by linear_combination (aff_inj i₀).2.1
  -- `Φ(t₂₃, t₁₃)`
  obtain ⟨P₁, Q₁, h₁⟩ := exists_eval_unipotent h hx (-1) 0
  rw [mul_zero, mul_neg_one] at h₁
  have hQ₁ : Q₁ = q' := by
    have := (h₁ 0 1).symm.trans hq'
    linear_combination (aff_inj this).2.1
  have hP₁ : P₁ = 0 := by
    have hc : eval (aff (-x) 1 0) (aff 0 0 0) Φ = 1 :=
      eval_eq_one_of_commute h (commute_aff (by ring)) (truncWords_of_small hx (by
        rintro _ (rfl | rfl | rfl)
        exacts [by rw [aff_zero]; exact s0 _, s2 _, s0 _]))
    rw [h₁, aff_one] at hc
    linear_combination (aff_inj hc).2.1
  have H := h.hexagon _ (aff x 0 0) (aff 0 (-1) 0) (aff (-x) 1 0)
    (truncWords_of_small hx (by rintro _ (rfl | rfl | rfl); exacts [s1 _, s0 _, s2 _]))
    (by constructor <;> simp only [aff_add, add_zero] <;> exact commute_aff (by ring))
  rw [aff_add, add_zero, zero_add, neg_add_cancel, h₀, h₁, hG, expHalfT_aff, expHalfT_aff, expHalfT_aff,
    aff_mul, aff_mul, aff_mul, aff_mul] at H
  have e := (aff_inj H).2.1
  have ez : expHalfT (n + 1) (0 : S) = 1 := by
    have := mul_expQuot n (0 : S); rw [zero_mul] at this; linear_combination -this
  rw [ez, e₀, hP₁, hQ₁] at e
  linear_combination -e

/-- The entry at the diagonals `x, −x` is odd in `x`. -/
theorem entry_neg (h : IsAssociatorMod (n + 1) Φ) (hx : x ^ n = 0) {G G' : S}
    (hG : eval (aff x 0 0) (aff (-x) 1 0) Φ = aff 1 G 1)
    (hG' : eval (aff (-x) 0 0) (aff x 1 0) Φ = aff 1 G' 1) : G' = -G := by
  have s0 : ∀ m : S, aff 0 m 0 ∈ small x := fun m => ⟨0, m, by rw [mul_zero]⟩
  have s1 : ∀ m : S, aff x m 0 ∈ small x := fun m => ⟨1, m, by rw [mul_one]⟩
  have s2 : ∀ m : S, aff (-x) m 0 ∈ small x := fun m => ⟨-1, m, by rw [mul_neg_one]⟩
  obtain ⟨P, Q, hPQ⟩ := exists_eval_unipotent h hx (-1) 1
  rw [mul_one, mul_neg_one] at hPQ
  have hQ : Q = G' := by
    have := (hPQ 0 1).symm.trans hG'
    linear_combination (aff_inj this).2.1
  have hP : P = -G := by
    have i := h.inversion _ (aff x 0 0) (aff (-x) 1 0)
      (truncWords_of_small hx (by rintro _ (rfl | rfl); exacts [s1 _, s2 _]))
    rw [hG, hPQ, aff_mul, aff_one] at i
    linear_combination (aff_inj i).2.1
  have hc : eval (aff (-x) 1 0) (aff x (-1) 0) Φ = 1 :=
    eval_eq_one_of_commute h (commute_aff (by ring)) (truncWords_of_small hx (by
      rintro _ (rfl | rfl | rfl)
      exacts [by rw [aff_zero]; exact s0 _, s2 _, s1 _]))
  rw [hPQ, aff_one] at hc
  linear_combination hP - hQ - (aff_inj hc).2.1

end Equations

end Affine

section Series

open PowerSeries (coeff C X exp rescale)
open scoped PowerSeries Nat

variable {S : Type} [CommRing S] [Algebra ℚ S] (π : ℚ⟦X⟧ →ₐ[ℚ] S)

/-- `FreeAlgebra.Triangular.entry_eq_depthSeries` for the evaluation `eval` of associators. -/
theorem eval_entry_eq_depthSeries (τ : ℚ) (F : FreeAlgebra ℚ (Fin 2)) :
    (eval (aff (π (C τ * X)) 0 0) (aff 0 1 0) F (0, 1)).1 = π (depthSeries τ F) :=
  entry_eq_depthSeries π τ F

/-- A truncated power sum is the image of its series when `π` kills `X^n`. -/
theorem sum_smul_pow_eq {n m : ℕ} (hπ : π (X ^ n) = 0) (hnm : n ≤ m) (τ : ℚ) (c : ℕ → ℚ) :
    ∑ i ∈ range m, c i • π (C τ * X) ^ i = π (PowerSeries.mk fun i => τ ^ i * c i) := by
  have hd : (X : ℚ⟦X⟧) ^ n ∣ (PowerSeries.mk fun i => τ ^ i * c i) -
      ∑ i ∈ range m, C (c i * τ ^ i) * X ^ i := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro j hj
    simp only [map_sub, PowerSeries.coeff_mk, map_sum, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow,
      mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq, if_pos (mem_range.mpr (by omega))]
    ring
  obtain ⟨g, hg⟩ := hd
  have h := congrArg π hg
  rw [map_mul, hπ, zero_mul, map_sub, sub_eq_zero] at h
  rw [h, map_sum]
  refine sum_congr rfl fun i _ => ?_
  have e : (C (c i * τ ^ i) * X ^ i : ℚ⟦X⟧) = c i • (C τ * X) ^ i := by
    rw [PowerSeries.smul_eq_C_mul, mul_pow, map_mul, map_pow]; ring
  rw [e, map_smul, map_pow]

/-- The series `(e^{X/2} − 1)/X` at `τ X`. -/
noncomputable def quotSeries (τ : ℚ) : ℚ⟦X⟧ :=
  PowerSeries.mk fun i => τ ^ i * ((2 ^ (i + 1) * (i + 1).factorial : ℕ) : ℚ)⁻¹

theorem mul_quotSeries (τ : ℚ) : C τ * X * quotSeries τ = rescale (τ / 2) (exp ℚ) - 1 := by
  ext j
  rw [mul_assoc, PowerSeries.coeff_C_mul]
  rcases j with _ | j
  · rw [map_sub, PowerSeries.coeff_rescale]; simp
  · rw [PowerSeries.coeff_succ_X_mul]
    simp [quotSeries, PowerSeries.coeff_exp, PowerSeries.coeff_one, pow_succ, div_pow]
    ring

theorem expHalfT_eq {n : ℕ} (hπ : π (X ^ n) = 0) (τ : ℚ) :
    expHalfT (n + 1) (π (C τ * X)) = π (rescale (τ / 2) (exp ℚ)) := by
  rw [expHalfT, sum_smul_pow_eq π hπ (Nat.le_succ n) τ fun i => ((2 ^ i * i.factorial : ℕ) : ℚ)⁻¹]
  congr 1
  ext j
  simp [PowerSeries.coeff_exp, div_pow]
  ring

theorem expQuot_eq {n : ℕ} (hπ : π (X ^ n) = 0) (τ : ℚ) : expQuot n (π (C τ * X)) = π (quotSeries τ) :=
  sum_smul_pow_eq π hπ le_rfl τ fun i => ((2 ^ (i + 1) * (i + 1).factorial : ℕ) : ℚ)⁻¹

/-- **The hexagon in series form**: with `D = Σ_{j odd} 2 c_j X^j`,
`X D (e^X − 1) = (X/2)(e^X + 1) − (e^X − 1)` modulo `X^{n+1}`. -/
theorem series_identity_of_ker {n : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (h : IsAssociatorMod (n + 1) Φ)
    (hπ : π (X ^ n) = 0) (hker : ∀ f, π f = 0 → X ^ n ∣ f) :
    (X : ℚ⟦X⟧) ^ (n + 1) ∣ X * (depthSeries 1 Φ - depthSeries (-1) Φ) * (exp ℚ - 1) -
      C (1 / 2 : ℚ) * X * (exp ℚ + 1) + (exp ℚ - 1) := by
  have hx : (π X) ^ n = 0 := by rw [← map_pow, hπ]
  have hx' : (-π X) ^ n = 0 := by rw [neg_pow, hx, mul_zero]
  have t1 : π (C (1 : ℚ) * X) = π X := by simp
  have t2 : π (C (-1 : ℚ) * X) = -π X := by simp
  have t0 : π (C (0 : ℚ) * X) = 0 := by simp
  -- the entries
  have ent : ∀ τ : ℚ, eval (aff (π (C τ * X)) 0 0) (aff 0 1 0) Φ = aff 1 (π (depthSeries τ Φ)) 1 := by
    intro τ
    obtain ⟨P, Q, hPQ⟩ := exists_eval_unipotent h hx (π (C τ)) 0
    rw [mul_zero, mul_comm, ← map_mul] at hPQ
    have e := eval_entry_eq_depthSeries π τ Φ
    rw [hPQ] at e ⊢
    rw [← e]
    congr 1
    simp
  have q1 := ent 1
  have q2 := ent (-1)
  rw [t1] at q1
  rw [t2] at q2
  obtain ⟨P, Q, hPQ⟩ := exists_eval_unipotent h hx 1 (-1)
  obtain ⟨P', Q', hPQ'⟩ := exists_eval_unipotent h hx (-1) 1
  rw [mul_one, mul_neg_one] at hPQ hPQ'
  have g1 := hPQ 0 1
  have g2 := hPQ' 0 1
  rw [zero_mul, one_mul, zero_add] at g1 g2
  have hQ := entry_neg h hx g1 g2
  have e1 := hexagon_entry h hx q1 q2 g1
  have e2 := hexagon_entry h hx' q2 (by rw [neg_neg]; exact q1) (by rw [neg_neg]; exact g2)
  rw [neg_neg] at e2
  have v0 := expQuot_eq π hπ 0
  have v1 := expQuot_eq π hπ 1
  have v2 := expQuot_eq π hπ (-1)
  have w1 := expHalfT_eq π hπ 1
  have w2 := expHalfT_eq π hπ (-1)
  rw [t0] at v0
  rw [t1] at v1 w1
  rw [t2] at v2 w2
  rw [v0, v2, w2] at e1
  rw [v0, v1, w1, hQ] at e2
  -- relations between the series
  set E := rescale (1 / 2 : ℚ) (exp ℚ) with hE
  set E' := rescale (-1 / 2 : ℚ) (exp ℚ) with hE'
  have r1 : E * E' = 1 := by
    rw [hE, hE', PowerSeries.exp_mul_exp_eq_exp_add, show (1 / 2 : ℚ) + -1 / 2 = 0 by norm_num]
    simp
  have r2 : E * E = exp ℚ := by
    rw [hE, PowerSeries.exp_mul_exp_eq_exp_add, show (1 / 2 : ℚ) + 1 / 2 = 1 by norm_num]
    simp
  have m1 := mul_quotSeries 1
  have m2 := mul_quotSeries (-1)
  have m0 : quotSeries 0 = C (1 / 2 : ℚ) := by
    ext j
    rcases j with _ | j <;> simp [quotSeries, PowerSeries.coeff_C]
  rw [← hE] at m1
  rw [← hE'] at m2
  rw [m0] at e1 e2
  set D := depthSeries 1 Φ - depthSeries (-1) Φ with hD
  have key : π (-D - C (1 / 2 : ℚ) + quotSeries 1 +
      exp ℚ * (D - C (1 / 2 : ℚ) + quotSeries (-1))) = 0 := by
    have r1' : π E * π E' = 1 := by rw [← map_mul, r1, map_one]
    rw [← r2, hD]
    simp only [map_add, map_sub, map_neg, map_mul]
    linear_combination π E * π E * e1 + e2 - π E * Q * r1'
  obtain ⟨g, hg⟩ := hker _ key
  refine ⟨g, ?_⟩
  rw [pow_succ']
  simp only [map_one, map_neg, one_mul] at m1 m2
  linear_combination X * hg - m1 + exp ℚ * m2 - E' * r2 + E * r1

theorem series_identity {n : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (h : IsAssociatorMod (n + 1) Φ) :
    (X : ℚ⟦X⟧) ^ (n + 1) ∣ X * (depthSeries 1 Φ - depthSeries (-1) Φ) * (exp ℚ - 1) -
      C (1 / 2 : ℚ) * X * (exp ℚ + 1) + (exp ℚ - 1) :=
  series_identity_of_ker (Ideal.Quotient.mkₐ ℚ (Ideal.span {(X : ℚ⟦X⟧) ^ n})) h
    (Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self _))
    fun _ hf => Ideal.mem_span_singleton.mp (Ideal.Quotient.eq_zero_iff_mem.mp hf)

/-- **The hexagon forces the even depth-one values** (Drinfeld 1991; Enriquez 2006): for an associator
modulo degree `N` and `2k + 1 < N`, the coefficient of `A^{2k−1} B` is `B_{2k} / (2 (2k)!)`. -/
theorem depthOne_eq_bernoulli {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (h : IsAssociatorMod N Φ) {k : ℕ}
    (hk : 1 ≤ k) (hN : 2 * k + 1 < N) :
    2 * ((2 * k)! : ℚ) * depthOne Φ (2 * k - 1) = bernoulli (2 * k) := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  have hd := series_identity h
  have hB := AssociatorGamma.evenBernoulli_mul (K := ℚ)
  have hU : exp ℚ - 1 = X * PowerSeries.mk fun i => coeff (i + 1) (exp ℚ) := by
    ext j
    rcases j with _ | j
    · simp
    · rw [PowerSeries.coeff_succ_X_mul]; simp [PowerSeries.coeff_one]
  have hu : IsUnit (PowerSeries.mk fun i => coeff (i + 1) (exp ℚ) : ℚ⟦X⟧) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]
    simp [PowerSeries.coeff_exp]
  set U : ℚ⟦X⟧ := PowerSeries.mk fun i => coeff (i + 1) (exp ℚ)
  set T := X * (depthSeries 1 Φ - depthSeries (-1) Φ) + AssociatorGamma.evenBernoulli with hT
  have hTU : (X : ℚ⟦X⟧) ^ (n + 1) ∣ X * (T * U) := by
    convert hd using 1
    simp only [Algebra.algebraMap_self, RingHom.id_apply] at hB
    linear_combination hB - T * hU
  rw [pow_succ', mul_dvd_mul_iff_left PowerSeries.X_ne_zero, hu.dvd_mul_right,
    PowerSeries.X_pow_dvd_iff] at hTU
  have hc := hTU (2 * k) (by omega)
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have e2 : 2 * (j + 1) - 1 = 2 * j + 1 := by omega
  have e3 : 2 * (j + 1) = 2 * j + 1 + 1 := by ring
  have hodd : (-1 : ℚ) ^ (2 * j + 1) = -1 := Odd.neg_one_pow ⟨j, rfl⟩
  have hb := AssociatorGamma.factorial_mul_coeff_bernoulliPowerSeries (K := ℚ) (2 * (j + 1))
  have hS : coeff (2 * (j + 1)) (AssociatorGamma.evenBernoulli : ℚ⟦X⟧) =
      -coeff (2 * (j + 1)) (bernoulliPowerSeries ℚ) := by
    rw [AssociatorGamma.evenBernoulli, PowerSeries.coeff_mk, if_pos ⟨even_two_mul _, by omega⟩]
  rw [hT, map_add, hS] at hc
  rw [e2]
  have hX : coeff (2 * (j + 1)) (X * (depthSeries 1 Φ - depthSeries (-1) Φ)) =
      2 * depthOne Φ (2 * j + 1) := by
    rw [e3, PowerSeries.coeff_succ_X_mul, map_sub]
    simp only [coeff_depthSeries, hodd, one_pow]
    ring
  rw [hX] at hc
  simp only [Algebra.algebraMap_self, RingHom.id_apply] at hb
  linear_combination ((2 * (j + 1))! : ℚ) * hc + hb

/-- Along a compatible sequence of associators, one for each `N`, the values `z n = −(coefficient of
`A^{n−1} B`)` satisfy the depth-one hexagon condition with `μ = 1`, and so the formal reflection identity. -/
theorem isDepthOneHexagon {Φ : ℕ → FreeAlgebra ℚ (Fin 2)} (h : ∀ N, IsAssociatorMod N (Φ N)) {z : ℕ → ℚ}
    (hz : ∀ n N, 1 ≤ n → n < N → z n = -depthOne (Φ N) (n - 1)) :
    AssociatorGamma.IsDepthOneHexagon 1 z ∧ AssociatorGamma.ReflectionIdentity 1 z := by
  have H : AssociatorGamma.IsDepthOneHexagon (1 : ℚ) z := fun k hk => by
    rw [hz (2 * k) (2 * k + 2) (by omega) (by omega), one_pow]
    have := depthOne_eq_bernoulli (h (2 * k + 2)) hk (by omega)
    simp only [Algebra.algebraMap_self, RingHom.id_apply]
    linear_combination -this
  exact ⟨H, AssociatorGamma.reflection_of_hexagon H⟩

end Series

end QOU.BraidsAndKnots.HAdicDrinfeld.DepthOneHexagon
