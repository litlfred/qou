import FothLeitner2003.BruhatQuatrisson

/-!
# Proposition 5.1 and Lemma 5.5 of [fothleitner2003] for every `n`

A strictly increasing `e : Fin m → Fin n` gives the block embedding `extG e : Sp(m) → Sp(n)`, its
differential `extL e`, and the restriction `comp e` of an `n × n` matrix to the rows and columns
`e`. Restriction sends `Λ_n` to `Λ_m`, commutes with `Ad` of the block subgroup, and sends
`[Λ_n, Λ_n]` to `[Λ_m, Λ_m]` (`map_comp_Lam`, `comp_Ad`, `map_comp_sch_Lam`). So `κ`, `[κ, κ]` and
`[ℵ, ℵ]` of `Sp(n)` on the block subgroup restrict to those of `Sp(m)`, and a counterexample for
`n = 3` is one for every `n ≥ 3`.

* `prop_5_1_as_printed`, `prop_5_1_false`: **erratum pair E5.4**;
  `alephBracket_eq_zero_iff`: `[ℵ, ℵ] = 0` on `Σ\Sp(n)` exactly for `n ≤ 2`.
* `lemma_5_5_as_printed`, `lemma_5_5_false`: **erratum pair E5.2** (accepted by the author
  2026-12-18), for every `n ≥ 3` and every pair of rows. The defect is `kappaR_extG`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5.
-/

namespace FothLeitner2003.BruhatQuatrisson

open ExteriorAlgebra Quaternion
open Matrix hiding map

variable {K : Type*} [CommRing K]

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-! ### Block embeddings `Sp(m) → Sp(n)` -/

section Block

variable {m n : ℕ} (e : Fin m → Fin n)

/-- The `n × m` matrix whose columns are the basis vectors `e 0, …, e (m-1)`. -/
def P (K : Type*) [CommRing K] {m n : ℕ} (e : Fin m → Fin n) : Matrix (Fin n) (Fin m) ℍ[K] :=
  of fun i a => if i = e a then 1 else 0

/-- `X ↦ X` in the rows and columns `e`, zero elsewhere: the embedding `𝔰𝔭_m → 𝔰𝔭_n`. -/
def extL : Mat K m →ₗ[K] Mat K n where
  toFun X := P K e * X * (P K e)ᴴ
  map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by simp

/-- `g` in the rows and columns `e`, the identity elsewhere: the embedding `Sp(m) → Sp(n)`. -/
def extG (g : Mat K m) : Mat K n := P K e * g * (P K e)ᴴ + (1 - P K e * (P K e)ᴴ)

/-- The submatrix on the rows and columns `e`. -/
def comp : Mat K n →ₗ[K] Mat K m where
  toFun Y := (P K e)ᴴ * Y * P K e
  map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by simp

variable {e}

lemma P_star_mul (he : Function.Injective e) : (P K e)ᴴ * P K e = (1 : Mat K m) := by
  refine Matrix.ext fun a b => ?_
  rw [Matrix.mul_apply, Finset.sum_eq_single (e a)]
  · by_cases h : a = b
    · subst h; simp [P, conjTranspose_apply]
    · simp [P, conjTranspose_apply, h, he.eq_iff]
  · intro i _ hi
    simp [P, conjTranspose_apply, hi]
  · simp

lemma P_star_mul' (he : Function.Injective e) {k : ℕ} (X : Matrix (Fin m) (Fin k) ℍ[K]) :
    (P K e)ᴴ * (P K e * X) = X := by
  rw [← Matrix.mul_assoc, P_star_mul he, Matrix.one_mul]

lemma P_star_extG (he : Function.Injective e) (g : Mat K m) :
    (P K e)ᴴ * extG e g = g * (P K e)ᴴ := by
  rw [extG, Matrix.mul_add, Matrix.mul_sub, Matrix.mul_assoc, P_star_mul' he, P_star_mul' he,
    Matrix.mul_one, sub_self, add_zero]

lemma star_extG (g : Mat K m) : star (extG e g) = extG e (star g) := by
  simp only [extG, star_eq_conjTranspose, conjTranspose_add, conjTranspose_sub,
    conjTranspose_mul, conjTranspose_conjTranspose, conjTranspose_one, Matrix.mul_assoc]

lemma extG_mul (he : Function.Injective e) (g h : Mat K m) :
    extG e g * extG e h = extG e (g * h) := by
  have h : extG e g * extG e h = P K e * g * ((P K e)ᴴ * extG e h) +
      (extG e h - P K e * ((P K e)ᴴ * extG e h)) := by
    conv_lhs => rw [extG]
    simp only [Matrix.add_mul, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc]
  rw [h, P_star_extG he, extG, extG]
  simp only [Matrix.mul_assoc]
  abel

lemma extG_one : extG e (1 : Mat K m) = 1 := by
  rw [extG, Matrix.mul_one]
  abel

lemma extG_mem (he : Function.Injective e) {g : Mat K m} (hg : IsSp g) : IsSp (extG e g) := by
  constructor
  · rw [star_extG, extG_mul he, hg.1, extG_one]
  · rw [star_extG, extG_mul he, hg.2, extG_one]

/-- Restriction to the block intertwines `Ad`. -/
lemma comp_Ad (he : Function.Injective e) (g : Mat K m) (X : Mat K n) :
    comp e (Ad (extG e g) X) = Ad g (comp e X) := by
  have h : star (extG e g) * P K e = P K e * star g := by
    have := congrArg conjTranspose (P_star_extG he g)
    rwa [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose] at this
  change (P K e)ᴴ * (extG e g * X * star (extG e g)) * P K e = g * ((P K e)ᴴ * X * P K e) * star g
  calc (P K e)ᴴ * (extG e g * X * star (extG e g)) * P K e =
      ((P K e)ᴴ * extG e g) * X * (star (extG e g) * P K e) := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [P_star_extG he, h]; simp only [Matrix.mul_assoc]

lemma extL_Ad (he : Function.Injective e) (g X : Mat K m) :
    extL e (Ad g X) = Ad (extG e g) (extL e X) := by
  have h1 : extG e g * P K e = P K e * g := by
    rw [extG, Matrix.add_mul, Matrix.sub_mul, Matrix.mul_assoc, Matrix.mul_assoc (P K e) _ (P K e),
      P_star_mul he]
    simp
  have h2 : (P K e)ᴴ * star (extG e g) = star g * (P K e)ᴴ := by rw [star_extG, P_star_extG he]
  change P K e * (g * X * star g) * (P K e)ᴴ = extG e g * (P K e * X * (P K e)ᴴ) * star (extG e g)
  calc P K e * (g * X * star g) * (P K e)ᴴ = (P K e * g) * X * (star g * (P K e)ᴴ) 
      := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [← h1, ← h2]; simp only [Matrix.mul_assoc]

lemma P_mul_single (a b : Fin m) (u : ℍ[K]) :
    P K e * single a b u * (P K e)ᴴ = single (e a) (e b) u := by
  refine Matrix.ext fun i j => ?_
  rw [Matrix.mul_apply, Finset.sum_eq_single b, Matrix.mul_apply, Finset.sum_eq_single a]
  · by_cases h1 : i = e a <;> by_cases h2 : j = e b <;>
      simp [P, conjTranspose_apply, h1, h2, Matrix.single, eq_comm]
  · intro k _ hk
    simp [Matrix.single, hk.symm]
  · simp
  · intro k _ hk
    rw [Matrix.mul_apply, Finset.sum_eq_zero, zero_mul]
    intro l _
    simp [Matrix.single, hk.symm]
  · simp

lemma extL_E (a b : Fin m) (u : ℍ[K]) : extL e (E a b u) = E (e a) (e b) u := by
  change P K e * (single a b u - single b a (star u)) * (P K e)ᴴ = _
  rw [Matrix.mul_sub, Matrix.sub_mul, P_mul_single, P_mul_single]
  rfl

lemma comp_extL (he : Function.Injective e) (X : Mat K m) : comp e (extL e X) = X := by
  change (P K e)ᴴ * (P K e * X * (P K e)ᴴ) * P K e = X
  rw [Matrix.mul_assoc (P K e), P_star_mul' he, Matrix.mul_assoc, P_star_mul he, Matrix.mul_one]

lemma comp_lie_extL (he : Function.Injective e) (X Y : Mat K m) :
    comp e ⁅extL e X, extL e Y⁆ = ⁅X, Y⁆ := by
  have h : ∀ X Y : Mat K m, extL e X * extL e Y = extL e (X * Y) := by
    intro X Y
    change P K e * X * (P K e)ᴴ * (P K e * Y * (P K e)ᴴ) = P K e * (X * Y) * (P K e)ᴴ
    rw [Matrix.mul_assoc (P K e * X), Matrix.mul_assoc (P K e) Y, P_star_mul' he]
    simp only [Matrix.mul_assoc]
  rw [Ring.lie_def, h, h, ← map_sub, comp_extL he, Ring.lie_def]

lemma comp_apply (Y : Mat K n) (a b : Fin m) : comp e Y a b = Y (e a) (e b) := by
  change (((P K e)ᴴ * Y * P K e : Mat K m)) a b = _
  rw [Matrix.mul_apply, Finset.sum_eq_single (e b), Matrix.mul_apply, Finset.sum_eq_single (e a)]
  · simp [P, conjTranspose_apply]
  · intro k _ hk
    simp [P, conjTranspose_apply, hk]
  · simp
  · intro k _ hk
    simp [P, hk]
  · simp

lemma comp_E_eq_zero {p q : Fin n} (h : p ∉ Set.range e ∨ q ∉ Set.range e) (u : ℍ[K]) :
    comp e (E p q u) = 0 := by
  refine Matrix.ext fun a b => ?_
  rw [comp_apply]
  rcases h with h | h
  · have h1 : p ≠ e a := fun h' => h ⟨a, h'.symm⟩
    have h2 : p ≠ e b := fun h' => h ⟨b, h'.symm⟩
    simp [E, Matrix.single, h1, h2]
  · have h1 : q ≠ e a := fun h' => h ⟨a, h'.symm⟩
    have h2 : q ≠ e b := fun h' => h ⟨b, h'.symm⟩
    simp [E, Matrix.single, h1, h2]

lemma map_comp_omega (he : Function.Injective e) (a b : Fin m) :
    map (comp e) (omega (e a) (e b)) = (omega a b : ExteriorAlgebra K (Mat K m)) := by
  rw [omega, map_apply_ιMulti, omega]
  congr 1
  funext i
  exact (congrArg (comp e) (extL_E a b _).symm).trans (comp_extL he _)

lemma map_comp_omega_eq_zero {p q : Fin n} (h : p ∉ Set.range e ∨ q ∉ Set.range e) :
    map (comp e) (omega p q : ExteriorAlgebra K (Mat K n)) = 0 := by
  rw [omega, map_apply_ιMulti]
  exact (ιMulti K 4).map_coord_zero 0 (comp_E_eq_zero h _)

/-- Restriction to the block sends `Λ_n` to `Λ_m`. -/
theorem map_comp_Lam (he : StrictMono e) : map (comp e) (Lam K n) = Lam K m := by
  simp only [Lam, map_sum]
  symm
  refine Fintype.sum_of_injective e he.injective _ _ (fun p hp => ?_) fun a => ?_
  · refine Finset.sum_eq_zero fun q _ => ?_
    split_ifs
    · exact map_comp_omega_eq_zero (Or.inl hp)
    · exact map_zero _
  · refine Fintype.sum_of_injective e he.injective _ _ (fun q hq => ?_) fun b => ?_
    · split_ifs
      · exact map_comp_omega_eq_zero (Or.inr hq)
      · exact map_zero _
    · simp only [he.lt_iff_lt]
      split_ifs
      · exact (map_comp_omega he.injective a b).symm
      · exact (map_zero _).symm

lemma map_comp_sch (x y : Fin 4 → Mat K n) : map (comp e) (sch n (ιMulti K 4 x) (ιMulti K 4 y)) =
    ∑ i : Fin 4, ∑ j : Fin 4, (-1 : K) ^ (3 + (i : ℕ) + j) •
      (ι K (comp e ⁅x i, y j⁆) * (ιMulti K 3 (comp e ∘ x ∘ i.succAbove) *
        ιMulti K 3 (comp e ∘ y ∘ j.succAbove))) := by
  rw [sch, SchoutenLie.schouten_ιMulti _ 3 3]
  simp only [map_sum, map_smul, map_mul, map_apply_ι, map_apply_ιMulti]

lemma map_comp_sch_omega (he : Function.Injective e) (p q r s : Fin n) :
    map (comp e) (sch n (omega p q) (omega r s)) =
      sch m (map (comp e) (omega p q)) (map (comp e) (omega (K := K) r s)) := by
  by_cases h1 : p ∉ Set.range e ∨ q ∉ Set.range e
  · rw [map_comp_omega_eq_zero h1, map_zero, LinearMap.zero_apply, omega, omega, map_comp_sch]
    refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
    have h0 : ιMulti (M := Mat K m) K 3 (comp e ∘ (E p q ∘ unit) ∘ i.succAbove) = 0 :=
      (ιMulti K 3).map_coord_zero 0 (comp_E_eq_zero h1 _)
    rw [h0, zero_mul, mul_zero, smul_zero]
  by_cases h2 : r ∉ Set.range e ∨ s ∉ Set.range e
  · rw [map_comp_omega_eq_zero h2, map_zero, omega, omega, map_comp_sch]
    refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
    have h0 : ιMulti (M := Mat K m) K 3 (comp e ∘ (E r s ∘ unit) ∘ j.succAbove) = 0 :=
      (ιMulti K 3).map_coord_zero 0 (comp_E_eq_zero h2 _)
    rw [h0, mul_zero, mul_zero, smul_zero]
  push_neg at h1 h2
  obtain ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩ := h1
  obtain ⟨⟨c, rfl⟩, ⟨d, rfl⟩⟩ := h2
  rw [map_comp_omega he, map_comp_omega he, omega, omega, map_comp_sch, omega, omega, sch,
    SchoutenLie.schouten_ιMulti _ 3 3]
  have h3 : ∀ i j : Fin 4, comp e ⁅(E (e a) (e b) (unit i) : Mat K n),
      (E (e c) (e d) (unit j) : Mat K n)⁆ =
      ⁅(E a b (unit i) : Mat K m), (E c d (unit j) : Mat K m)⁆ := fun i j => by
    rw [← extL_E, ← extL_E, comp_lie_extL he]
  have h4 : ∀ (a b : Fin m) (i : Fin 4), comp e ∘ (E (e a) (e b) ∘ unit) ∘ i.succAbove =
      (E a b ∘ unit : Fin 4 → Mat K m) ∘ i.succAbove := fun a b i => funext fun k =>
    (congrArg (comp e) (extL_E a b _).symm).trans (comp_extL he _)
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
    rw [h4, h4, Function.comp_apply, Function.comp_apply, h3]
    rfl

lemma bilin_sum {ι' A A' : Type*} [Fintype ι'] [Ring A] [Algebra K A] [Ring A'] [Algebra K A']
    (T : A →ₐ[K] A') (S : A →ₗ[K] A →ₗ[K] A) (S' : A' →ₗ[K] A' →ₗ[K] A') (f : ι' → A)
    (h : ∀ a b, T (S (f a) (f b)) = S' (T (f a)) (T (f b))) :
    T (S (∑ a, f a) (∑ a, f a)) = S' (T (∑ a, f a)) (T (∑ a, f a)) := by
  simp only [map_sum, LinearMap.sum_apply, h]

/-- The term of `Λ_n` at a pair of rows. -/
noncomputable def lamTerm (K : Type*) [CommRing K] (n : ℕ) (x : Fin n × Fin n) :
    ExteriorAlgebra K (Mat K n) :=
  if x.1 < x.2 then omega x.1 x.2 else 0

lemma lamTerm_pos {p q : Fin n} (h : p < q) : lamTerm K n (p, q) = omega p q := if_pos h

lemma lamTerm_neg {p q : Fin n} (h : ¬ p < q) : lamTerm K n (p, q) = 0 := if_neg h

lemma Lam_eq_sum : Lam K n = ∑ x, lamTerm K n x := by
  rw [Fintype.sum_prod_type]
  rfl

lemma map_comp_sch_lamTerm (he : Function.Injective e) (x y : Fin n × Fin n) :
    map (comp e) (sch n (lamTerm K n x) (lamTerm K n y)) =
      sch m (map (comp e) (lamTerm K n x)) (map (comp e) (lamTerm K n y)) := by
  obtain ⟨p, q⟩ := x
  obtain ⟨r, s⟩ := y
  by_cases h1 : p < q
  · by_cases h2 : r < s
    · rw [lamTerm_pos h1, lamTerm_pos h2]
      exact map_comp_sch_omega he p q r s
    · rw [lamTerm_neg h2, map_zero, map_zero, map_zero]
  · rw [lamTerm_neg h1, map_zero, LinearMap.zero_apply, map_zero, map_zero, LinearMap.zero_apply]

/-- Restriction to the block sends `[Λ_n, Λ_n]` to `[Λ_m, Λ_m]`. -/
theorem map_comp_sch_Lam (he : StrictMono e) :
    map (comp e) (sch n (Lam K n) (Lam K n)) = sch m (Lam K m) (Lam K m) := by
  have h := bilin_sum (map (comp e)) (sch n) (sch m) (lamTerm K n)
    fun x y => map_comp_sch_lamTerm he.injective x y
  rw [← Lam_eq_sum, map_comp_Lam he] at h
  exact h

lemma map_comp_map_Ad (he : Function.Injective e) (g : Mat K m)
    (x : ExteriorAlgebra K (Mat K n)) :
    map (comp e) (map (Ad (extG e g)) x) = map (Ad g) (map (comp e) x) := by
  rw [← AlgHom.comp_apply, ← AlgHom.comp_apply, map_comp_map, map_comp_map]
  congr 2
  exact LinearMap.ext (comp_Ad he g)

/-- `κ` of `Sp(n)` on the block subgroup restricts to `κ` of `Sp(m)`. -/
theorem map_comp_kappaR (he : StrictMono e) (g : Mat K m) :
    map (comp e) (kappaR (extG e g)) = kappaR g := by
  rw [kappaR, map_sub, map_comp_map_Ad he.injective, map_comp_Lam he, kappaR]

/-- `[κ, κ]` of `Sp(n)` on the block subgroup restricts to `[κ, κ]` of `Sp(m)`. -/
theorem map_comp_kappaBracketR (he : StrictMono e) (g : Mat K m) :
    map (comp e) (kappaBracketR (extG e g)) = kappaBracketR g := by
  rw [kappaBracketR, map_sub, map_comp_map_Ad he.injective, map_comp_sch_Lam he, kappaBracketR]

lemma comp_diagS (he : Function.Injective e) :
    diagS K n ≤ (diagS K m).comap (comp e) := by
  rintro X ⟨h1, h2⟩
  refine ⟨fun a b hab => ?_, fun a => ?_⟩
  · rw [comp_apply]
    exact h1 _ _ (he.ne hab)
  · rw [comp_apply]
    exact h2 _

/-- `[ℵ, ℵ]` on `Σ\Sp(n)` restricts to `[ℵ, ℵ]` on `Σ\Sp(m)`. -/
theorem map_comp_alephBracket (he : StrictMono e) (g : Mat K m) :
    map ((diagS K n).mapQ (diagS K m) (comp e) (comp_diagS he.injective))
      (alephBracket (extG e g)) = alephBracket g := by
  rw [alephBracket, ← AlgHom.comp_apply, map_comp_map, Submodule.mapQ_mkQ, ← map_comp_map,
    AlgHom.comp_apply, map_comp_kappaBracketR he, alephBracket]

end Block

lemma castLE_strictMono {m n : ℕ} (h : m ≤ n) : StrictMono (Fin.castLE h) := fun _ _ h => h

/-- **`[ℵ, ℵ] ≠ 0` on `Σ\Sp(n)` for every `n ≥ 3`** when `4 ≠ 0`: at the permutation matrix of
`(1 2)`. -/
theorem alephBracket_ne_zero {n : ℕ} (hn : 3 ≤ n) (h4 : (4 : K) ≠ 0) :
    alephBracket (extG (Fin.castLE hn) (w K)) ≠ 0 := by
  intro h
  apply alephBracket_w_ne_zero h4
  rw [← map_comp_alephBracket (castLE_strictMono hn), h, map_zero]

/-- **Proposition 5.1 as printed, the integrability claim**: `ℵ` is a quatrisson structure on
`Σ\Sp(n)`, that is, `[ℵ, ℵ] = 0`.
-- Ref: [fothleitner2003, Prop. 5.1]
Erratum: Proposition 5.1 (as printed). False for every `n ≥ 3`: see `prop_5_1_false`. -/
theorem prop_5_1_as_printed (n : ℕ) (g : Mat ℝ n) (hg : IsSp g) : alephBracket g = 0 := by
  sorry

/-- **Proposition 5.1 is false for every `n ≥ 3`.** -/
theorem prop_5_1_false {n : ℕ} (hn : 3 ≤ n) :
    ¬ ∀ g : Mat ℝ n, IsSp g → alephBracket g = 0 := fun h =>
  alephBracket_ne_zero hn (by norm_num)
    (h _ (extG_mem (castLE_strictMono hn).injective w_mem))

/-- **`ℵ` is a quatrisson structure on `Σ\Sp(n)` exactly for `n ≤ 2`.** -/
theorem alephBracket_eq_zero_iff (n : ℕ) :
    (∀ g : Mat ℝ n, IsSp g → alephBracket g = 0) ↔ n ≤ 2 := by
  refine ⟨fun h => ?_, fun hn g _ => ?_⟩
  · by_contra hn
    exact prop_5_1_false (by omega) h
  · interval_cases n
    · have h : Lam ℝ 0 = 0 := by simp [Lam]
      simp [alephBracket, kappaBracketR, h]
    · have h : Lam ℝ 1 = 0 := by simp [Lam]
      simp [alephBracket, kappaBracketR, h]
    · rw [alephBracket, prop_4_1_bracket, map_zero]

/-! ### Lemma 5.5 -/

/-- The real rotation. -/
def rot2 (c s : K) : Mat K 2 := !![(c : ℍ[K]), -(s : ℍ[K]); (s : ℍ[K]), (c : ℍ[K])]

lemma rot2_mem {c s : K} (h : c ^ 2 + s ^ 2 = 1) : IsSp (rot2 c s) := by
  constructor <;>
  · refine Matrix.ext fun i j => ?_
    simp only [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply]
    fin_cases i <;> fin_cases j <;> ext <;> simp [rot2] <;>
      first | linear_combination h | ring

/-- Embeddings compose. -/
lemma P_comp {l m n : ℕ} (e : Fin m → Fin n) (j : Fin l → Fin m) :
    (P K (e ∘ j) : Matrix _ _ ℍ[K]) = P K e * P K j := by
  refine Matrix.ext fun i a => ?_
  rw [Matrix.mul_apply, Finset.sum_eq_single (j a)]
  · simp [P]
  · intro k _ hk
    simp [P, hk]
  · simp

lemma extG_comp {l m n : ℕ} (e : Fin m → Fin n) (j : Fin l → Fin m) (g : Mat K l) : extG (e ∘ j) g = extG e (extG j g) := by
  simp only [extG, P_comp e j, conjTranspose_mul, Matrix.mul_add, Matrix.add_mul,
    Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, Matrix.mul_assoc]
  abel

lemma comp_extL_comp {l m n : ℕ} {e : Fin m → Fin n} {j : Fin l → Fin m}
    (he : Function.Injective e) (X : Mat K l) : comp e (extL (e ∘ j) X) = extL j X := by
  have h : extL (e ∘ j) X = extL e (extL j X) := by
    change P K (e ∘ j) * X * (P K (e ∘ j))ᴴ = P K e * (P K j * X * (P K j)ᴴ) * (P K e)ᴴ
    simp only [P_comp e j, conjTranspose_mul, Matrix.mul_assoc]
  rw [h, comp_extL he]

/-- If a block embedding respects `κ` at `A`, so does its corestriction to a larger block. -/
lemma respects_of_comp {l m n : ℕ} {e : Fin m → Fin n} {j : Fin l → Fin m} (he : StrictMono e)
    {A : Mat K l} (h : kappaR (extG (e ∘ j) A) = map (extL (e ∘ j)) (kappaR A)) :
    kappaR (extG j A) = map (extL j) (kappaR A) := by
  have h1 := congrArg (map (comp e)) h
  rw [extG_comp e j, map_comp_kappaR he, ← AlgHom.comp_apply, map_comp_map] at h1
  rw [h1]
  congr 2
  exact LinearMap.ext (comp_extL_comp he.injective)

/-- The defect of the embedding `f` of `Sp(2)` in the rows `e 0`, `e 1`:
`κ(f(A)) - f_* κ(A) = Ad_{f(A)} Λ' - Λ'` with `Λ' = Λ_n - ω_{e 0, e 1}`. -/
theorem kappaR_extG {n : ℕ} {e : Fin 2 → Fin n} (he : Function.Injective e) (A : Mat K 2) :
    kappaR (extG e A) - map (extL e) (kappaR A) =
      map (Ad (extG e A)) (Lam K n - omega (e 0) (e 1)) - (Lam K n - omega (e 0) (e 1)) := by
  have h2 : Lam K 2 = omega 0 1 := by simp [Lam, Fin.sum_univ_two]
  have hw : map (extL e) (omega 0 1) = (omega (e 0) (e 1) : ExteriorAlgebra K (Mat K n)) := by
    rw [omega, map_apply_ιMulti, omega]
    congr 1
    funext i
    exact extL_E _ _ _
  have h : map (extL e) (map (Ad A) (omega 0 1)) =
      map (Ad (extG e A)) (omega (e 0) (e 1) : ExteriorAlgebra K (Mat K n)) := by
    rw [← hw, ← AlgHom.comp_apply, ← AlgHom.comp_apply, map_comp_map, map_comp_map]
    congr 2
    exact LinearMap.ext (extL_Ad he A)
  rw [kappaR, kappaR, h2, map_sub, h, hw, map_sub]
  abel

/-- The coefficient of the top vector of `⋀ K⁴`. -/
noncomputable def top4 : ExteriorAlgebra K (Fin 4 → K) →ₗ[K] K :=
  liftAlternating (Pi.single 4 Matrix.detRowAlternating)

lemma top4_diag (a b : K) (v : Fin 4 → Fin 4 → K) (h0 : v 0 = ![a, 0, 0, 0])
    (h1 : v 1 = ![0, b, 0, 0]) (h2 : v 2 = ![0, 0, b, 0]) (h3 : v 3 = ![0, 0, 0, b]) :
    top4 (ιMulti K 4 v) = a * b ^ 3 := by
  have hd : Matrix.of v = Matrix.diagonal ![a, b, b, b] := by
    refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal, h0, h1, h2, h3]
  have ht : top4 (ιMulti K 4 v) = Matrix.det (Matrix.of v) := by
    rw [top4, liftAlternating_apply_ιMulti, Pi.single_eq_same]
    exact congrArg Matrix.detRowAlternating rfl
  rw [ht, hd, Matrix.det_diagonal, Fin.prod_univ_four]
  simp
  ring

/-- A linear map to `K⁴` that is `(a · Re, b · Im)` on `V_{pq}` sends `ω_{pq}` to `a b³`. -/
lemma top4_omega (φ : Mat K 3 →ₗ[K] (Fin 4 → K)) (a b : K) (p q : Fin 3)
    (h : ∀ u : ℍ[K], φ (E p q u) = ![a * u.re, b * u.imI, b * u.imJ, b * u.imK]) :
    top4 (map φ (omega p q)) = a * b ^ 3 := by
  rw [omega, map_apply_ιMulti]
  refine top4_diag _ _ _ ?_ ?_ ?_ ?_ <;> refine (h _).trans ?_ <;> simp [unit]

/-- The coordinates `(Re Y_{pq}, Im Y_{rs})`. -/
def pr4 (p q r s : Fin 3) : Mat K 3 →ₗ[K] (Fin 4 → K) where
  toFun Y := ![(Y p q).re, (Y r s).imI, (Y r s).imJ, (Y r s).imK]
  map_add' X Y := by funext i; fin_cases i <;> simp
  map_smul' r X := by funext i; fin_cases i <;> simp

lemma extG_01 (c s : K) : extG ![0, 1] (rot2 c s) =
    (!![(c : ℍ[K]), -(s : ℍ[K]), 0; (s : ℍ[K]), (c : ℍ[K]), 0; 0, 0, 1] : Mat K 3) := by
  refine Matrix.ext fun i j => ?_
  simp only [extG, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two,
    conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [P, rot2]

lemma extG_12 (c s : K) : extG ![1, 2] (rot2 c s) =
    (!![1, 0, 0; 0, (c : ℍ[K]), -(s : ℍ[K]); 0, (s : ℍ[K]), (c : ℍ[K])] : Mat K 3) := by
  refine Matrix.ext fun i j => ?_
  simp only [extG, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two,
    conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [P, rot2]

lemma extG_02 (c s : K) : extG ![0, 2] (rot2 c s) =
    (!![(c : ℍ[K]), 0, -(s : ℍ[K]); 0, 1, 0; (s : ℍ[K]), 0, (c : ℍ[K])] : Mat K 3) := by
  refine Matrix.ext fun i j => ?_
  simp only [extG, Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two,
    conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [P, rot2]

/-- One value of `top4 ∘ pr4` on the defect decides that `κ` is not respected. -/
lemma not_respects {j : Fin 2 → Fin 3} (hj : Function.Injective j) {A : Mat K 2}
    (T : ExteriorAlgebra K (Mat K 3) →ₗ[K] K) {x : K} (hx : x ≠ 0)
    (h : T (map (Ad (extG j A)) (Lam K 3 - omega (j 0) (j 1)) -
      (Lam K 3 - omega (j 0) (j 1))) = x) :
    kappaR (extG j A) ≠ map (extL j) (kappaR A) := by
  intro he
  rw [← kappaR_extG hj, he, sub_self, map_zero] at h
  exact hx h.symm

lemma top4_defect (g : Mat K 3) (φ : Mat K 3 →ₗ[K] (Fin 4 → K)) (p q r s : Fin 3)
    (a b a' b' d d' f f' : K)
    (h1 : ∀ u : ℍ[K], φ (Ad g (E p q u)) = ![a * u.re, b * u.imI, b * u.imJ, b * u.imK])
    (h2 : ∀ u : ℍ[K], φ (Ad g (E r s u)) = ![a' * u.re, b' * u.imI, b' * u.imJ, b' * u.imK])
    (h3 : ∀ u : ℍ[K], φ (E p q u) = ![d * u.re, f * u.imI, f * u.imJ, f * u.imK])
    (h4 : ∀ u : ℍ[K], φ (E r s u) = ![d' * u.re, f' * u.imI, f' * u.imJ, f' * u.imK]) :
    (top4 ∘ₗ (map φ).toLinearMap) (map (Ad g) (omega p q + omega r s) -
      (omega p q + omega r s)) = a * b ^ 3 + a' * b' ^ 3 - (d * f ^ 3 + d' * f' ^ 3) := by
  have hA : ∀ x, map φ (map (Ad g) x) = map (φ ∘ₗ Ad g) x := fun x => by
    rw [← AlgHom.comp_apply, map_comp_map]
  rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply]
  simp only [map_sub, map_add, hA]
  rw [top4_omega (φ ∘ₗ Ad g) a b p q h1, top4_omega (φ ∘ₗ Ad g) a' b' r s h2,
    top4_omega φ d f p q h3, top4_omega φ d' f' r s h4]

lemma ad01_02 (c s : K) (u : ℍ[K]) :
    pr4 1 2 0 2 (Ad (!![(c : ℍ[K]), -(s : ℍ[K]), 0; (s : ℍ[K]), (c : ℍ[K]), 0; 0, 0, 1] : Mat K 3) (E 0 2 u)) =
      ![s * u.re, c * u.imI, c * u.imJ, c * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id01_02 (u : ℍ[K]) :
    pr4 1 2 0 2 (E 0 2 u) = ![0 * u.re, 1 * u.imI, 1 * u.imJ, 1 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

lemma ad01_12 (c s : K) (u : ℍ[K]) :
    pr4 1 2 0 2 (Ad (!![(c : ℍ[K]), -(s : ℍ[K]), 0; (s : ℍ[K]), (c : ℍ[K]), 0; 0, 0, 1] : Mat K 3) (E 1 2 u)) =
      ![c * u.re, -s * u.imI, -s * u.imJ, -s * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id01_12 (u : ℍ[K]) :
    pr4 1 2 0 2 (E 1 2 u) = ![1 * u.re, 0 * u.imI, 0 * u.imJ, 0 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

theorem not_respects_01 {c s : K} (h : c * s * (c ^ 2 - s ^ 2) ≠ 0) :
    kappaR (extG ![0, 1] (rot2 c s) : Mat K 3) ≠
      map (extL ![0, 1]) (kappaR (rot2 c s)) := by
  refine not_respects (by decide) (top4 ∘ₗ (map (pr4 1 2 0 2)).toLinearMap) h ?_
  have hL : Lam K 3 - omega (![0, 1] 0) (![0, 1] 1) =
      omega 0 2 + omega 1 2 := by
    rw [Lam_three]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one]; abel
  rw [hL, extG_01]
  exact (top4_defect _ _ _ _ _ _ s c c (-s) 0 1 1 0 (ad01_02 c s)
    (ad01_12 c s) id01_02 id01_12).trans (by ring)

lemma ad12_01 (c s : K) (u : ℍ[K]) :
    pr4 0 2 0 1 (Ad (!![1, 0, 0; 0, (c : ℍ[K]), -(s : ℍ[K]); 0, (s : ℍ[K]), (c : ℍ[K])] : Mat K 3) (E 0 1 u)) =
      ![s * u.re, c * u.imI, c * u.imJ, c * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id12_01 (u : ℍ[K]) :
    pr4 0 2 0 1 (E 0 1 u) = ![0 * u.re, 1 * u.imI, 1 * u.imJ, 1 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

lemma ad12_02 (c s : K) (u : ℍ[K]) :
    pr4 0 2 0 1 (Ad (!![1, 0, 0; 0, (c : ℍ[K]), -(s : ℍ[K]); 0, (s : ℍ[K]), (c : ℍ[K])] : Mat K 3) (E 0 2 u)) =
      ![c * u.re, -s * u.imI, -s * u.imJ, -s * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id12_02 (u : ℍ[K]) :
    pr4 0 2 0 1 (E 0 2 u) = ![1 * u.re, 0 * u.imI, 0 * u.imJ, 0 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

theorem not_respects_12 {c s : K} (h : c * s * (c ^ 2 - s ^ 2) ≠ 0) :
    kappaR (extG ![1, 2] (rot2 c s) : Mat K 3) ≠
      map (extL ![1, 2]) (kappaR (rot2 c s)) := by
  refine not_respects (by decide) (top4 ∘ₗ (map (pr4 0 2 0 1)).toLinearMap) h ?_
  have hL : Lam K 3 - omega (![1, 2] 0) (![1, 2] 1) =
      omega 0 1 + omega 0 2 := by
    rw [Lam_three]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one]; abel
  rw [hL, extG_12]
  exact (top4_defect _ _ _ _ _ _ s c c (-s) 0 1 1 0 (ad12_01 c s)
    (ad12_02 c s) id12_01 id12_02).trans (by ring)

lemma ad02_01 (c s : K) (u : ℍ[K]) :
    pr4 1 2 0 1 (Ad (!![(c : ℍ[K]), 0, -(s : ℍ[K]); 0, 1, 0; (s : ℍ[K]), 0, (c : ℍ[K])] : Mat K 3) (E 0 1 u)) =
      ![-s * u.re, c * u.imI, c * u.imJ, c * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id02_01 (u : ℍ[K]) :
    pr4 1 2 0 1 (E 0 1 u) = ![0 * u.re, 1 * u.imI, 1 * u.imJ, 1 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

lemma ad02_12 (c s : K) (u : ℍ[K]) :
    pr4 1 2 0 1 (Ad (!![(c : ℍ[K]), 0, -(s : ℍ[K]); 0, 1, 0; (s : ℍ[K]), 0, (c : ℍ[K])] : Mat K 3) (E 1 2 u)) =
      ![c * u.re, -s * u.imI, -s * u.imJ, -s * u.imK] := by
  funext i
  simp only [pr4, Ad, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose, Matrix.mul_apply,
    Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> simp [E, Matrix.single, mul_comm]

lemma id02_12 (u : ℍ[K]) :
    pr4 1 2 0 1 (E 1 2 u) = ![1 * u.re, 0 * u.imI, 0 * u.imJ, 0 * u.imK] := by
  funext i
  fin_cases i <;> simp [pr4, E, Matrix.single]

theorem not_respects_02 {c s : K} (h : -(c * s * (c ^ 2 + s ^ 2)) ≠ 0) :
    kappaR (extG ![0, 2] (rot2 c s) : Mat K 3) ≠
      map (extL ![0, 2]) (kappaR (rot2 c s)) := by
  refine not_respects (by decide) (top4 ∘ₗ (map (pr4 1 2 0 1)).toLinearMap) h ?_
  have hL : Lam K 3 - omega (![0, 2] 0) (![0, 2] 1) =
      omega 0 1 + omega 1 2 := by
    rw [Lam_three]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one]; abel
  rw [hL, extG_02]
  exact (top4_defect _ _ _ _ _ _ (-s) c c (-s) 0 1 1 0 (ad02_01 c s)
    (ad02_12 c s) id02_01 id02_12).trans (by ring)

/-- A pair of rows lies in a triple of rows. -/
lemma exists_triple {n : ℕ} (hn : 3 ≤ n) {e : Fin 2 → Fin n} (he : StrictMono e) :
    ∃ (f : Fin 3 → Fin n) (j : Fin 2 → Fin 3), StrictMono f ∧ e = f ∘ j ∧
      (j = ![0, 1] ∨ j = ![1, 2] ∨ j = ![0, 2]) := by
  have h01 : e 0 < e 1 := he (by decide)
  obtain ⟨t, h0, h1⟩ : ∃ t : Fin n, t ≠ e 0 ∧ t ≠ e 1 := by
    by_contra h
    push_neg at h
    have a := h ⟨0, by omega⟩
    have b := h ⟨1, by omega⟩
    have c := h ⟨2, by omega⟩
    simp only [ne_eq, Fin.ext_iff] at a b c
    omega
  have hm : ∀ {a b c : Fin n}, a < b → b < c → StrictMono ![a, b, c] := by
    intro a b c hab hbc
    refine Fin.strictMono_iff_lt_succ.2 fun i => ?_
    fin_cases i
    · exact hab
    · exact hbc
  rcases lt_or_gt_of_ne h0 with h | h
  · refine ⟨_, _, hm h h01, ?_, Or.inr (Or.inl rfl)⟩
    funext i; fin_cases i <;> rfl
  rcases lt_or_gt_of_ne h1 with h' | h'
  · refine ⟨_, _, hm h h', ?_, Or.inr (Or.inr rfl)⟩
    funext i; fin_cases i <;> rfl
  · refine ⟨_, _, hm h01 h', ?_, Or.inl rfl⟩
    funext i; fin_cases i <;> rfl

/-- **Lemma 5.5 as printed**: the embeddings `f : Sp(2) → Sp(n)` in two rows respect `κ`. (The
paper takes neighbouring rows `r`, `r+1`.)
-- Ref: [fothleitner2003, Lemma 5.5]
Erratum: Lemma 5.5 (as printed), E5.2. False for every `n ≥ 3`: see `lemma_5_5_false`. -/
theorem lemma_5_5_as_printed {n : ℕ} (e : Fin 2 → Fin n) (he : StrictMono e) (A : Mat ℝ 2)
    (hA : IsSp A) : kappaR (extG e A) = map (extL e) (kappaR A) := by
  sorry

/-- **Lemma 5.5 is false for every `n ≥ 3` and every pair of rows**: it fails at the rotation
with entries `3/5, 4/5`. -/
theorem lemma_5_5_false {n : ℕ} (hn : 3 ≤ n) (e : Fin 2 → Fin n) (he : StrictMono e) :
    ¬ ∀ A : Mat ℝ 2, IsSp A → kappaR (extG e A) = map (extL e) (kappaR A) := by
  intro h
  obtain ⟨f, j, hf, rfl, hj⟩ := exists_triple hn he
  have h1 := respects_of_comp hf (h (rot2 (3 / 5) (4 / 5)) (rot2_mem (by norm_num)))
  rcases hj with rfl | rfl | rfl
  · exact not_respects_01 (by norm_num) h1
  · exact not_respects_12 (by norm_num) h1
  · exact not_respects_02 (by norm_num) h1

end FothLeitner2003.BruhatQuatrisson
