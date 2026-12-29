import HeckeTemperleyLieb.TemperleyLiebAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Temperley–Lieb at `δ = ±1`: a Hochschild 2-class that does not vanish

At generic `q` every Hochschild 2-cocycle of `TL_{n+1}(δ)` is a coboundary
(`KaroubiTLRigidity.tl_hh2_bimod_eq_zero`). This file shows that this fails at `δ² = 1`
(`q` a primitive 3rd or 6th root of unity, where `[3] = δ² − 1 = 0`) for three and four strands.

## The construction

At `δ² = 1` the assignments `e_i ↦ δ` and `e_i ↦ 0` both respect the Temperley–Lieb relations,
so they give two characters `χ, χ₀ : TL → K`. Two 2×2 upper-triangular representations

* `φ₁(e_i) = [[δ, p_i], [0, 0]]` (diagonal `χ, χ₀`), and
* `φ₂(e_i) = [[0, q_i], [0, δ]]` (diagonal `χ₀, χ`)

exist whenever `p` and `q` take equal values on non-adjacent generators. Their corner entries
`P` and `Q` are twisted derivations, and the cup product `f(a, b) = P(a) Q(b)` is a Hochschild
2-cocycle with coefficients in the one-dimensional bimodule `K_χ` (both actions through `χ`).
It is the Yoneda product of the two extensions `Ext¹(K_χ, K_χ₀)` and `Ext¹(K_χ₀, K_χ)`.

A coboundary `g` would give, on the generators `e = e_{i₀}`, `e' = e_{i₀+1}`, from the values of
`f` at `(e, e)`, `(e', e')`, `(e, e')` and `(e e', e)` and the relation `e e' e = e`, the equation
`(p_{i₀} − p_{i₀+1}) (q_{i₀} − q_{i₀+1}) = 0`. Choosing `p, q` with that product nonzero gives
a class that is not a coboundary (`hh2_ne_zero`).

## Main statements

* `hh2_ne_zero`: for any `m` generators, any `δ` with `δ² = 1`, and `p, q` constant on
  non-adjacent pairs with `(p_{i₀} − p_{i₀+1})(q_{i₀} − q_{i₀+1}) ≠ 0`, `HH²(TL, K_χ) ≠ 0`.
* `tl3_hh2_ne_zero`, `tl4_hh2_ne_zero`: three strands (`p = q = (1, 0)`) and four strands
  (`p = q = (1, 0, 1)`), over every nontrivial commutative ring.

## Not proved here

From five strands on, `p` constant on non-adjacent pairs forces `p` constant, so this
construction gives nothing there. Marin–Wagner build a non-split square-zero extension of
`TL_n(±1)` by `K_χ` for every `n ≥ 3` (cited below); that is not formalized here.

No `sorry`, no axiom, no `native_decide`.

-- Ref: [marin-wagner2014] I. Marin, E. Wagner, Markov traces on the Birman–Wenzl–Murakami algebras, arXiv:1403.4021, §6.5 (a central extension of the Temperley–Lieb algebra)
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRootOfUnityHH2

open QOU.MathlibExt.TemperleyLieb

variable {K : Type u} [CommRing K]

section Tri

/-- The `(i, j)` entry of an endomorphism of `K²`, as a linear functional. -/
noncomputable def ent (i j : Fin 2) : Module.End K (Fin 2 → K) →ₗ[K] K :=
  LinearMap.proj i ∘ₗ LinearMap.applyₗ (Pi.single j 1)

theorem ent_apply (i j : Fin 2) (X : Module.End K (Fin 2 → K)) :
    ent i j X = X (Pi.single j 1) i := rfl

/-- The upper-triangular endomorphism `[[a, b], [0, c]]` of `K²`. -/
noncomputable def tri (a b c : K) : Module.End K (Fin 2 → K) where
  toFun v := ![a * v 0 + b * v 1, c * v 1]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' s v := by ext i; fin_cases i <;> simp <;> ring

@[simp] theorem ent_tri_00 (a b c : K) : ent 0 0 (tri a b c) = a := by simp [ent_apply, tri]
@[simp] theorem ent_tri_01 (a b c : K) : ent 0 1 (tri a b c) = b := by simp [ent_apply, tri]
@[simp] theorem ent_tri_10 (a b c : K) : ent 1 0 (tri a b c) = 0 := by simp [ent_apply, tri]
@[simp] theorem ent_tri_11 (a b c : K) : ent 1 1 (tri a b c) = c := by simp [ent_apply, tri]

theorem tri_apply (a b c : K) (v : Fin 2 → K) : tri a b c v = ![a * v 0 + b * v 1, c * v 1] :=
  rfl

theorem tri_mul (a b c a' b' c' : K) :
    tri a b c * tri a' b' c' = tri (a * a') (a * b' + b * c') (c * c') :=
  LinearMap.ext fun v => funext fun i => by
    fin_cases i <;> simp [Module.End.mul_apply, tri_apply] <;> ring

theorem tri_add (a b c a' b' c' : K) :
    tri a b c + tri a' b' c' = tri (a + a') (b + b') (c + c') :=
  LinearMap.ext fun v => funext fun i => by
    fin_cases i <;> simp [tri_apply] <;> ring

theorem algebraMap_eq_tri (r : K) : algebraMap K (Module.End K (Fin 2 → K)) r = tri r 0 r :=
  LinearMap.ext fun v => funext fun i => by
    fin_cases i <;> simp [tri_apply, Algebra.algebraMap_eq_smul_one]

end Tri

section Reps

variable (δ : K) (hδ : δ * δ = 1) (m : ℕ)

/-- The character `e_i ↦ δ` of `TL_{m+1}(δ)`, valid when `δ² = 1`. -/
noncomputable def chi : TLFin K δ m →ₐ[K] K :=
  lift K δ adjFin (fun _ => δ) (fun _ => by simp)
    (fun _ _ _ => by rw [hδ, one_mul]) (fun _ _ _ => mul_comm _ _)

/-- The character `e_i ↦ 0` of `TL_{m+1}(δ)`. -/
noncomputable def chi0 : TLFin K δ m →ₐ[K] K :=
  lift K δ adjFin (fun _ => 0) (fun _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => rfl)

@[simp] theorem chi_e (i : Fin m) : chi δ hδ m (e K δ adjFin i) = δ := by simp [chi]
@[simp] theorem chi0_e (i : Fin m) : chi0 δ m (e K δ adjFin i) = 0 := by simp [chi0]

variable {m}

/-- Constancy on non-adjacent pairs. -/
def FarConst (p : Fin m → K) : Prop := ∀ i j, ¬ adjFin i j → p i = p j

/-- `e_i ↦ [[δ, p_i], [0, 0]]`. -/
noncomputable def rep1 (p : Fin m → K) (hp : FarConst p) :
    TLFin K δ m →ₐ[K] Module.End K (Fin 2 → K) :=
  lift K δ adjFin (fun i => tri δ (p i) 0)
    (fun i => by rw [tri_mul, algebraMap_eq_tri, tri_mul]; congr 1 <;> ring)
    (fun i j _ => by
      rw [tri_mul, tri_mul]; congr 1
      · linear_combination δ * hδ
      · linear_combination p i * hδ
      · ring)
    (fun i j h => by rw [tri_mul, tri_mul, hp i j h])

/-- `e_i ↦ [[0, q_i], [0, δ]]`. -/
noncomputable def rep2 (q : Fin m → K) (hq : FarConst q) :
    TLFin K δ m →ₐ[K] Module.End K (Fin 2 → K) :=
  lift K δ adjFin (fun i => tri 0 (q i) δ)
    (fun i => by rw [tri_mul, algebraMap_eq_tri, tri_mul]; congr 1 <;> ring)
    (fun i j _ => by
      rw [tri_mul, tri_mul]; congr 1
      · ring
      · linear_combination q i * hδ
      · linear_combination δ * hδ)
    (fun i j h => by rw [tri_mul, tri_mul, hq i j h])

/-- Induction over the Temperley–Lieb algebra: a predicate closed under scalars, generators,
sums and products holds everywhere. -/
theorem tl_induction {C : TLFin K δ m → Prop} (h0 : ∀ r, C (algebraMap K _ r))
    (h1 : ∀ i, C (e K δ adjFin i)) (hmul : ∀ a b, C a → C b → C (a * b))
    (hadd : ∀ a b, C a → C b → C (a + b)) (x : TLFin K δ m) : C x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (Rel K δ (adjFin (n := m))) x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact h0 r
  | grade1 i => exact h1 i
  | mul a b ha hb => simpa using hmul _ _ ha hb
  | add a b ha hb => simpa using hadd _ _ ha hb

/-- `φ₁` is upper triangular with diagonal `(χ, χ₀)`. -/
theorem rep1_eq (p : Fin m → K) (hp : FarConst p) (x : TLFin K δ m) :
    rep1 δ hδ p hp x = tri (chi δ hδ m x) (ent 0 1 (rep1 δ hδ p hp x)) (chi0 δ m x) := by
  induction x using tl_induction δ with
  | h0 r => simp [algebraMap_eq_tri]
  | h1 i => simp [rep1]
  | hmul a b ha hb => rw [map_mul, ha, hb, tri_mul, map_mul, map_mul]; simp
  | hadd a b ha hb => rw [map_add, ha, hb, tri_add, map_add, map_add]; simp

/-- `φ₂` is upper triangular with diagonal `(χ₀, χ)`. -/
theorem rep2_eq (q : Fin m → K) (hq : FarConst q) (x : TLFin K δ m) :
    rep2 δ hδ q hq x = tri (chi0 δ m x) (ent 0 1 (rep2 δ hδ q hq x)) (chi δ hδ m x) := by
  induction x using tl_induction δ with
  | h0 r => simp [algebraMap_eq_tri]
  | h1 i => simp [rep2]
  | hmul a b ha hb => rw [map_mul, ha, hb, tri_mul, map_mul, map_mul]; simp
  | hadd a b ha hb => rw [map_add, ha, hb, tri_add, map_add, map_add]; simp

/-- The corner of `φ₁`, a `(χ, χ₀)`-derivation. -/
noncomputable def P (p : Fin m → K) (hp : FarConst p) : TLFin K δ m →ₗ[K] K :=
  ent 0 1 ∘ₗ (rep1 δ hδ p hp).toLinearMap

/-- The corner of `φ₂`, a `(χ₀, χ)`-derivation. -/
noncomputable def Q (q : Fin m → K) (hq : FarConst q) : TLFin K δ m →ₗ[K] K :=
  ent 0 1 ∘ₗ (rep2 δ hδ q hq).toLinearMap

theorem P_mul (p : Fin m → K) (hp : FarConst p) (a b : TLFin K δ m) :
    P δ hδ p hp (a * b) = chi δ hδ m a * P δ hδ p hp b + P δ hδ p hp a * chi0 δ m b := by
  simp only [P, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul]
  rw [rep1_eq δ hδ p hp a, rep1_eq δ hδ p hp b, tri_mul, ent_tri_01, ent_tri_01, ent_tri_01]

theorem Q_mul (q : Fin m → K) (hq : FarConst q) (a b : TLFin K δ m) :
    Q δ hδ q hq (a * b) = chi0 δ m a * Q δ hδ q hq b + Q δ hδ q hq a * chi δ hδ m b := by
  simp only [Q, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul]
  rw [rep2_eq δ hδ q hq a, rep2_eq δ hδ q hq b, tri_mul, ent_tri_01, ent_tri_01, ent_tri_01]

@[simp] theorem P_e (p : Fin m → K) (hp : FarConst p) (i : Fin m) :
    P δ hδ p hp (e K δ adjFin i) = p i := by simp [P, rep1]

@[simp] theorem Q_e (q : Fin m → K) (hq : FarConst q) (i : Fin m) :
    Q δ hδ q hq (e K δ adjFin i) = q i := by simp [Q, rep2]

/-- The cup product `f(a, b) = P(a) Q(b)`. -/
noncomputable def cup (p q : Fin m → K) (hp : FarConst p) (hq : FarConst q) :
    TLFin K δ m →ₗ[K] TLFin K δ m →ₗ[K] K :=
  (LinearMap.mul K K).compl₁₂ (P δ hδ p hp) (Q δ hδ q hq)

theorem cup_apply (p q : Fin m → K) (hp : FarConst p) (hq : FarConst q) (a b : TLFin K δ m) :
    cup δ hδ p q hp hq a b = P δ hδ p hp a * Q δ hδ q hq b := rfl

/-- **`HH²(TL_{m+1}(δ), K_χ) ≠ 0` at `δ² = 1`.** The cup product `f(a, b) = P(a) Q(b)` is a
Hochschild 2-cocycle with both actions through `χ` (`e_i ↦ δ`), and it is not a coboundary when
`(p_{i₀} − p_{i₀+1}) (q_{i₀} − q_{i₀+1}) ≠ 0`. -/
theorem hh2_ne_zero (p q : Fin m → K) (hp : FarConst p) (hq : FarConst q) (i₀ i₁ : Fin m)
    (hadj : i₀.val + 1 = i₁.val) (hne : (p i₀ - p i₁) * (q i₀ - q i₁) ≠ 0) :
    (∀ a b c, chi δ hδ m a * cup δ hδ p q hp hq b c - cup δ hδ p q hp hq (a * b) c
        + cup δ hδ p q hp hq a (b * c) - cup δ hδ p q hp hq a b * chi δ hδ m c = 0) ∧
    ¬ ∃ g : TLFin K δ m →ₗ[K] K, ∀ a b, cup δ hδ p q hp hq a b
        = chi δ hδ m a * g b - g (a * b) + g a * chi δ hδ m b := by
  refine ⟨fun a b c => ?_, fun ⟨g, hg⟩ => hne ?_⟩
  · simp only [cup_apply, P_mul, Q_mul]; ring
  · set E := e K δ (adjFin (n := m)) i₀
    set F := e K δ (adjFin (n := m)) i₁
    have hsq : ∀ x : TLFin K δ m, x = E ∨ x = F → x * x = δ • x := by
      rintro x (rfl | rfl) <;> rw [e_sq_fin, Algebra.smul_def]
    have hEFE : E * F * E = E := e_adjacent_fin (Or.inl hadj)
    have hA := hg E E
    have hB := hg F F
    have hC := hg E F
    have hD := hg (E * F) E
    rw [hsq E (Or.inl rfl), map_smul] at hA
    rw [hsq F (Or.inr rfl), map_smul] at hB
    rw [hEFE] at hD
    simp only [cup_apply, P_mul, P_e, Q_e, chi_e, chi0_e, map_mul, smul_eq_mul, E, F] at hA hB hC hD
    linear_combination hA + hB - hC - δ * hD
      + (p i₁ * q i₀ - g (e K δ adjFin i₀ * e K δ adjFin i₁) - δ * g (e K δ adjFin i₀)) * hδ

end Reps

section Strands

variable {δ : K} (hδ : δ * δ = 1)

/-- The statement `HH²(TL_{m+1}(δ), K_χ) ≠ 0`: some Hochschild 2-cocycle with both actions
through `χ` is not a coboundary. -/
def HH2NeZero (m : ℕ) : Prop :=
  ∃ f : TLFin K δ m →ₗ[K] TLFin K δ m →ₗ[K] K,
    (∀ a b c, chi δ hδ m a * f b c - f (a * b) c + f a (b * c) - f a b * chi δ hδ m c = 0) ∧
    ¬ ∃ g : TLFin K δ m →ₗ[K] K, ∀ a b, f a b = chi δ hδ m a * g b - g (a * b) + g a * chi δ hδ m b

omit [CommRing K] in
theorem farConst_two (p : Fin 2 → K) : FarConst p := by
  intro i j h
  fin_cases i <;> fin_cases j <;> simp_all [adjFin]

theorem farConst_three : FarConst (![1, 0, 1] : Fin 3 → K) := by
  intro i j h
  fin_cases i <;> fin_cases j <;> simp_all [adjFin]

/-- **Three strands.** `HH²(TL_3(δ), K_χ) ≠ 0` when `δ² = 1`, over every nontrivial `K`. -/
theorem tl3_hh2_ne_zero [Nontrivial K] : HH2NeZero hδ 2 :=
  ⟨_, hh2_ne_zero δ hδ ![1, 0] ![1, 0] (farConst_two _) (farConst_two _) 0 1 rfl
    (by simp)⟩

/-- **Four strands.** `HH²(TL_4(δ), K_χ) ≠ 0` when `δ² = 1`, over every nontrivial `K`. -/
theorem tl4_hh2_ne_zero [Nontrivial K] : HH2NeZero hδ 3 :=
  ⟨_, hh2_ne_zero δ hδ _ _ farConst_three farConst_three 0 1 rfl (by simp)⟩

end Strands

/-! ## Non-vacuity -/

/-- Over `ℚ` at `δ = −1` (`q = e^{2πi/3}`), on four strands. -/
example : HH2NeZero (K := ℚ) (δ := -1) (by norm_num) 3 := tl4_hh2_ne_zero _

/-- Over `ℚ` at `δ = 1` (`q = e^{πi/3}`), on three strands. -/
example : HH2NeZero (K := ℚ) (δ := 1) (by norm_num) 2 := tl3_hh2_ne_zero _

end QOU.HeckeTemperleyLieb.TLRootOfUnityHH2
