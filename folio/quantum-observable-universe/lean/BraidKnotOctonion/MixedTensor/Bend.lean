import BraidKnotOctonion.MixedTensor.Slide
import BraidKnotOctonion.MixedTensor.TraceFormula

/-!
# Bending a letter

Let every operator on `V^{⊗(m+1)} ⊗ W^{⊗n}` that commutes with `U_q(gl_d)` be in the algebra `gen` of the braidings and
`e = coev ∘ ev`. Then for operators `T` on `V^{⊗(m+1)} ⊗ W^{⊗(n+1)}` that commute with `U_q(gl_d)`:

* `exists_mul_cup`: `T ∘ coev = b ∘ coev` for some `b` in `gen`. The last letter of `W` is moved to the source of `T ∘ coev`
  (`bend`), where it is a letter of `V`; the crossing of this letter and `W^{⊗n}` gives an operator on `V^{⊗(m+1)} ⊗ W^{⊗n}`.

The step from `T ∘ coev` to `T e T'` is in `Transpose`.

The base ring is any commutative ring; `q` is a unit and generic (`GenericUnits`: `1 − q^k` is a unit for
`k ≠ 0`). Over a field this is `q ≠ 0` not a root of unity (`notRootOfUnity_iff_genericUnits`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {K : Type*} [CommRing K] {d : ℕ} {m n : ℕ}

/-! ## Weights -/

/-- `f v b` as a sum over the basis. -/
theorem apply_eq_sum {R A B : Type*} [CommRing R] [Fintype A] [DecidableEq A] (f : (A → R) →ₗ[R] (B → R)) (v : A → R) (b : B) :
    f v b = ∑ a, v a * f (Pi.single a 1) b := by
  conv_lhs => rw [← LinearMap.sum_single_apply (fun _ => R) v]
  rw [map_sum, Finset.sum_apply]
  refine sum_congr rfl fun a _ => ?_
  rw [show (Pi.single a (v a) : A → R) = v a • Pi.single a 1 by rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul]
  rfl

/-- For a unit generic `q`, `q^k c = q^l c` with `c ≠ 0` forces `k = l`. -/
private theorem pow_eq_of_mul_eq {q c : K} (hq : IsUnit q) (hgen : GenericParameter.GenericUnits q) (hc : c ≠ 0)
    {k l : ℕ} (h : q ^ k * c = q ^ l * c) : k = l := by
  have key : ∀ k l : ℕ, k ≤ l → q ^ k * c = q ^ l * c → k = l := by
    intro k l hkl h
    obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_le hkl
    rcases Nat.eq_zero_or_pos e with rfl | he
    · rfl
    have hu : IsUnit (1 - q ^ e) := by
      have := hgen (e : ℤ) (by exact_mod_cast he.ne')
      rwa [GenericParameter.rzpow_natCast] at this
    have h0 : (q ^ k * (1 - q ^ e)) * c = 0 := by linear_combination h
    exact absurd ((((hq.pow k).mul hu).mul_right_eq_zero).1 h0) hc
  rcases le_total k l with hkl | hkl
  · exact key k l hkl h
  · exact (key l k hkl h.symm).symm

section Weight

variable {A B : Type*} [Finite A] {q : K} {S : URep K d A} {T : URep K d B} {κ : A → Fin d → ℕ} {κ' : B → Fin d → ℕ}
  (hS : ∀ h a, S.wt h a = ∏ x, h x ^ κ a x) (hT : ∀ h b, T.wt h b = ∏ x, h x ^ κ' b x) {f : (A → K) →ₗ[K] (B → K)}

include hS hT

omit [Finite A] in
/-- A map that commutes with the weights of the invertible diagonal elements preserves the exponents of the weights. -/
theorem exponent_of_wt [DecidableEq A] (hq : IsUnit q) (hgen : GenericParameter.GenericUnits q)
    (H : ∀ h : Fin d → K, (∀ x, IsUnit (h x)) → ∀ v, f (fun a => S.wt h a * v a) = fun b => T.wt h b * f v b) {a : A} {b : B}
    (hab : f (Pi.single a 1) b ≠ 0) : κ a = κ' b := funext fun x => by
  have h1 := congrFun (H (fun y => if y = x then q else 1) (fun y => by by_cases hy : y = x <;> simp [hy, hq]) (Pi.single a 1)) b
  have h2 : (fun a' => S.wt (fun y => if y = x then q else 1) a' * (Pi.single a (1 : K) : A → K) a') =
      S.wt (fun y => if y = x then q else 1) a • Pi.single a 1 := funext fun a' => by
    by_cases h3 : a' = a
    · subst h3; rfl
    · simp [Pi.single_eq_of_ne h3]
  rw [h2, map_smul] at h1
  rw [hS, hT] at h1
  simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true, smul_eq_mul] at h1
  exact pow_eq_of_mul_eq hq hgen hab h1

/-- A map that preserves the exponents of the weights commutes with the weights. -/
theorem wt_of_exponent [DecidableEq A] (H : ∀ a b, f (Pi.single a 1) b ≠ 0 → κ a = κ' b) (h : Fin d → K) (v : A → K) :
    f (fun a => S.wt h a * v a) = fun b => T.wt h b * f v b := by
  have := Fintype.ofFinite A
  funext b
  rw [apply_eq_sum f, apply_eq_sum f v, mul_sum]
  refine sum_congr rfl fun a _ => ?_
  by_cases hab : f (Pi.single a 1) b = 0
  · rw [hab]; ring
  · rw [hS, hT, H a b hab]; ring

end Weight

theorem cowt_eq_prod_pow (h : Fin d → K) (y : Fin d) : cowt h y = ∏ x, h x ^ (if x = y then 0 else 1) := by
  rw [cowt, ← prod_erase univ (a := y) (by rw [if_pos rfl, pow_zero])]
  exact prod_congr rfl fun x hx => by rw [if_neg (ne_of_mem_erase hx), pow_one]

theorem dword_wt (q qi : K) (h : Fin d → K) (b : Fin n → Fin d) :
    (dword q qi n).wt h b = ∏ x, h x ^ ∑ k, if x = b k then 0 else 1 := by
  change ∏ k, cowt h (b k) = _
  simp only [cowt_eq_prod_pow, ← prod_pow_eq_pow_sum]
  exact prod_comm

theorem mixed_wt (q qi : K) (h : Fin d → K) (p : (Fin m → Fin d) × (Fin n → Fin d)) :
    (mixed q qi m n).wt h p = ∏ x, h x ^ (content p.1 x + ∑ k, if x = p.2 k then 0 else 1) := by
  change (∏ k, h (p.1 k)) * (dword q qi n).wt h p.2 = _
  rw [dword_wt, prod_eq_prod_pow_content, ← prod_mul_distrib]
  exact prod_congr rfl fun x _ => (pow_add _ _ _).symm

/-! ## The bent operator -/

section Bend

variable {q qi : K}

theorem mixed_up_snoc (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin m → Fin d) × (Fin (n + 1) → Fin d) → K) (a : Fin m → Fin d) (b : Fin n → Fin d) (y : Fin d) :
    (mixed q qi m (n + 1)).up i j v (a, Fin.snoc b y) =
      kap qi q i j y * (mixed q qi m n).up i j (fun p => v (p.1, Fin.snoc p.2 y)) (a, b) +
        if y = i then v (a, Fin.snoc b j) else 0 := by
  rw [← cowt_kap hqi (ne_of_succ hij)]
  exact congrFun ((mixedSnoc hqi m n).inc_hom.up i j hij v) ((a, b), y)

theorem mixed_dn_snoc (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (v : (Fin m → Fin d) × (Fin (n + 1) → Fin d) → K) (a : Fin m → Fin d) (b : Fin n → Fin d) (y : Fin d) :
    (mixed q qi m (n + 1)).dn i j v (a, Fin.snoc b y) =
      kap qi q i j y * (mixed q qi m n).dn i j (fun p => v (p.1, Fin.snoc p.2 y)) (a, b) +
        if y = j then v (a, Fin.snoc b i) else 0 := by
  rw [← cowt_kap hqi (ne_of_succ hij)]
  exact congrFun ((mixedSnoc hqi m n).inc_hom.dn i j hij v) ((a, b), y)

theorem mixed_wt_snoc (hqi : q * qi = 1) (h : Fin d → K) (a : Fin m → Fin d) (b : Fin n → Fin d) (y : Fin d) :
    (mixed q qi m (n + 1)).wt h (a, Fin.snoc b y) = (mixed q qi m n).wt h (a, b) * cowt h y := by
  have h1 := congrFun ((mixedSnoc hqi m n).inc_hom.wt h fun _ => 1) ((a, b), y)
  change (mixed q qi m (n + 1)).wt h (a, Fin.snoc b y) * 1 = (mixed q qi m n).wt h (a, b) * cowt h y * 1 at h1
  rwa [mul_one, mul_one] at h1

/-- `T ∘ coev`, the last letter of `W` moved to the source. -/
def bend (q qi : K) (T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)) :
    (((Fin m → Fin d) × (Fin n → Fin d)) × Fin d → K) →ₗ[K] ((Fin (m + 1) → Fin d) × (Fin n → Fin d) → K) where
  toFun u p := ∑ y, cf qi y * T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y)
  map_add' u v := funext fun p => by
    rw [Pi.add_apply, ← sum_add_distrib]
    refine sum_congr rfl fun y _ => ?_
    rw [← mul_add]
    exact congrArg _ (congrFun (((T ∘ₗ cup q m n).map_add (fun r => u (r, y)) fun r => v (r, y))) _)
  map_smul' c u := funext fun p => by
    rw [Pi.smul_apply, smul_eq_mul, mul_sum]
    refine sum_congr rfl fun y _ => ?_
    rw [RingHom.id_apply, mul_left_comm]
    exact congrArg _ (congrFun ((T ∘ₗ cup q m n).map_smul c fun r => u (r, y)) _)

theorem map_comb {A B : Type*} (f : (A → K) →ₗ[K] (B → K)) (c : K) (u v : A → K) (p : Prop) [Decidable p] :
    f (fun r => c * u r + if p then v r else 0) = c • f u + if p then f v else 0 := by
  have h : (fun r => c * u r + if p then v r else 0) = c • u + if p then v else 0 := by
    split_ifs <;> rfl
  rw [h, map_add, map_smul]
  split_ifs
  · rfl
  · rw [map_zero]

theorem tens_wt (q qi : K) (h : Fin d → K) (p : ((Fin m → Fin d) × (Fin n → Fin d)) × Fin d) :
    (tens q qi (mixed q qi m n) letter).wt h p =
      ∏ x, h x ^ ((content p.1.1 x + ∑ k, if x = p.1.2 k then 0 else 1) + if x = p.2 then 1 else 0) := by
  change (mixed q qi m n).wt h p.1 * h p.2 = _
  rw [mixed_wt]
  simp only [pow_add, prod_mul_distrib, pow_ite, pow_one, pow_zero, prod_ite_eq', mem_univ, if_true]

theorem bend_wt (hqi : q * qi = 1) {T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)}
    (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) (h : Fin d → K) (hD : IsUnit (∏ y, h y))
    (u : ((Fin m → Fin d) × (Fin n → Fin d)) × Fin d → K) :
    bend q qi T (fun p => (tens q qi (mixed q qi m n) letter).wt h p * u p) =
      fun p => (mixed q qi (m + 1) n).wt h p * bend q qi T u p := by
  funext ⟨a, b⟩
  refine hD.mul_left_cancel ?_
  change (∏ y, h y) * ∑ y, cf qi y * T (cup q m n fun r => (mixed q qi m n).wt h r * h y * u (r, y)) (a, Fin.snoc b y) =
    (∏ y, h y) * ((mixed q qi (m + 1) n).wt h (a, b) * ∑ y, cf qi y * T (cup q m n fun r => u (r, y)) (a, Fin.snoc b y))
  rw [mul_sum, mul_sum, mul_sum]
  refine sum_congr rfl fun y _ => ?_
  have h1 : (fun r => (mixed q qi m n).wt h r * h y * u (r, y)) = h y • fun r => (mixed q qi m n).wt h r * u (r, y) :=
    funext fun r => by rw [Pi.smul_apply, smul_eq_mul]; ring
  have h2 := congrFun (congrArg T (cup_wt q qi h fun r => u (r, y))) (a, Fin.snoc b y)
  rw [hT.wt, map_smul, Pi.smul_apply, smul_eq_mul] at h2
  simp only [mixed_wt_snoc hqi] at h2
  rw [h1, map_smul, map_smul, Pi.smul_apply, smul_eq_mul]
  generalize T (cup q m n fun r => (mixed q qi m n).wt h r * u (r, y)) (a, Fin.snoc b y) = X at *
  generalize T (cup q m n fun r => u (r, y)) (a, Fin.snoc b y) = Y at *
  generalize (mixed q qi (m + 1) n).wt h (a, b) = Z at *
  rw [← mul_cowt h y] at h2 ⊢
  linear_combination -cf qi y * h y * h2

theorem bend_up (hqi : q * qi = 1) {T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)}
    (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (u : ((Fin m → Fin d) × (Fin n → Fin d)) × Fin d → K) :
    bend q qi T ((tens q qi (mixed q qi m n) letter).up i j u) = (mixed q qi (m + 1) n).up i j (bend q qi T u) := by
  funext ⟨a, b⟩
  have h1 : ∀ y, T (cup q m n fun r => (tens q qi (mixed q qi m n) letter).up i j u (r, y)) =
      kap q qi i j y • (mixed q qi (m + 1) (n + 1)).up i j (T (cup q m n fun r => u (r, y))) +
        if y = j then T (cup q m n fun r => u (r, i)) else 0 := fun y => by
    have h2 := map_comb (T ∘ₗ cup q m n) (kap q qi i j y) ((mixed q qi m n).up i j fun r => u (r, y)) (fun r => u (r, i))
      (y = j)
    simp only [LinearMap.comp_apply] at h2
    rw [cup_up hqi hij, hT.up i j hij] at h2
    exact h2
  have h3 := fun y => mixed_up_snoc hqi hij (T (cup q m n fun r => u (r, y))) a b y
  have h4 : (mixed q qi (m + 1) n).up i j (bend q qi T u) (a, b) =
      ∑ y, cf qi y * (mixed q qi (m + 1) n).up i j (fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y)) (a, b) := by
    have h5 : bend q qi T u = ∑ y, cf qi y • fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y) := by
      funext p; rw [Finset.sum_apply]; rfl
    rw [h5, map_sum, Finset.sum_apply]
    exact sum_congr rfl fun y _ => by rw [map_smul]; rfl
  have h6 : ∑ y, cf qi y * (kap q qi i j y * (if y = i then T (cup q m n fun r => u (r, y)) (a, Fin.snoc b j) else 0) +
      if y = j then T (cup q m n fun r => u (r, i)) (a, Fin.snoc b y) else 0) = 0 := by
    simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
    rw [kap_i hij, cf_succ hij]; ring
  rw [h4]
  refine Eq.trans ?_ (add_zero _)
  refine Eq.trans ?_ (congrArg (HAdd.hAdd _) h6)
  rw [← sum_add_distrib]
  change ∑ y, cf qi y * T (cup q m n fun r => (tens q qi (mixed q qi m n) letter).up i j u (r, y)) (a, Fin.snoc b y) = _
  refine sum_congr rfl fun y _ => ?_
  rw [h1, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h3]
  have h7 : (if y = j then T (cup q m n fun r => u (r, i)) else 0) (a, Fin.snoc b y) =
      if y = j then T (cup q m n fun r => u (r, i)) (a, Fin.snoc b y) else 0 := by split_ifs <;> rfl
  rw [h7]
  linear_combination cf qi y *
    (mixed q qi (m + 1) n).up i j (fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y)) (a, b) *
    kap_mul_kap hqi i j y

theorem bend_dn (hqi : q * qi = 1) {T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)}
    (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) {i j : Fin d} (hij : (j : ℕ) = i + 1)
    (u : ((Fin m → Fin d) × (Fin n → Fin d)) × Fin d → K) :
    bend q qi T ((tens q qi (mixed q qi m n) letter).dn i j u) = (mixed q qi (m + 1) n).dn i j (bend q qi T u) := by
  funext ⟨a, b⟩
  have h1 : ∀ y, T (cup q m n fun r => (tens q qi (mixed q qi m n) letter).dn i j u (r, y)) =
      kap q qi i j y • (mixed q qi (m + 1) (n + 1)).dn i j (T (cup q m n fun r => u (r, y))) +
        if y = i then T (cup q m n fun r => u (r, j)) else 0 := fun y => by
    have h2 := map_comb (T ∘ₗ cup q m n) (kap q qi i j y) ((mixed q qi m n).dn i j fun r => u (r, y)) (fun r => u (r, j))
      (y = i)
    simp only [LinearMap.comp_apply] at h2
    rw [cup_dn hqi hij, hT.dn i j hij] at h2
    exact h2
  have h3 := fun y => mixed_dn_snoc hqi hij (T (cup q m n fun r => u (r, y))) a b y
  have h4 : (mixed q qi (m + 1) n).dn i j (bend q qi T u) (a, b) =
      ∑ y, cf qi y * (mixed q qi (m + 1) n).dn i j (fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y)) (a, b) := by
    have h5 : bend q qi T u = ∑ y, cf qi y • fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y) := by
      funext p; rw [Finset.sum_apply]; rfl
    rw [h5, map_sum, Finset.sum_apply]
    exact sum_congr rfl fun y _ => by rw [map_smul]; rfl
  have h6 : ∑ y, cf qi y * (kap q qi i j y * (if y = j then T (cup q m n fun r => u (r, y)) (a, Fin.snoc b i) else 0) +
      if y = i then T (cup q m n fun r => u (r, j)) (a, Fin.snoc b y) else 0) = 0 := by
    simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
    rw [kap_right, cf_succ hij]
    linear_combination -cf qi i * T (cup q m n fun r => u (r, j)) (a, Fin.snoc b i) * hqi
  rw [h4]
  refine Eq.trans ?_ (add_zero _)
  refine Eq.trans ?_ (congrArg (HAdd.hAdd _) h6)
  rw [← sum_add_distrib]
  change ∑ y, cf qi y * T (cup q m n fun r => (tens q qi (mixed q qi m n) letter).dn i j u (r, y)) (a, Fin.snoc b y) = _
  refine sum_congr rfl fun y _ => ?_
  rw [h1, Pi.add_apply, Pi.smul_apply, smul_eq_mul, h3]
  have h7 : (if y = i then T (cup q m n fun r => u (r, j)) else 0) (a, Fin.snoc b y) =
      if y = i then T (cup q m n fun r => u (r, j)) (a, Fin.snoc b y) else 0 := by split_ifs <;> rfl
  rw [h7]
  linear_combination cf qi y *
    (mixed q qi (m + 1) n).dn i j (fun p => T (cup q m n fun r => u (r, y)) (p.1, Fin.snoc p.2 y)) (a, b) *
    kap_mul_kap hqi i j y

theorem isHom_bend [NeZero d] (hq : IsUnit q) (hgen : GenericParameter.GenericUnits q) (hqi : q * qi = 1)
    {T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)} (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) :
    IsHom (tens q qi (mixed q qi m n) letter) (mixed q qi (m + 1) n) (bend q qi T) where
  up _ _ hij u := bend_up hqi hT hij u
  dn _ _ hij u := bend_dn hqi hT hij u
  wt := wt_of_exponent (tens_wt q qi) (mixed_wt q qi) fun _ _ hab => exponent_of_wt (tens_wt q qi) (mixed_wt q qi) hq hgen
    (fun h hh u => bend_wt hqi hT h
      (Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one fun x _ => hh x) u) hab

/-- **Bending**: `T ∘ coev = b ∘ coev` with `b` in `gen`. -/
theorem exists_mul_cup [NeZero d] (hq : IsUnit q) (hgen : GenericParameter.GenericUnits q) (hqi : q * qi = 1)
    (H : com (mixed (d := d) q qi (m + 1) n) ≤ gen d q qi (m + 1) n)
    {T : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)} (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) :
    ∃ b ∈ gen d q qi (m + 1) (n + 1), ∀ v, T (cup q m n v) = b (cup q m n v) := by
  obtain ⟨b, hb, hs⟩ := bet_slide (d := d) hqi m n
  have hg : bend q qi T ∘ₗ (betS hqi m n).prj ∈ gen d q qi (m + 1) n :=
    H ((isHom_bend hq hgen hqi hT).comp (betS hqi m n).prj_hom)
  refine ⟨ext K d (m + 1) n (bend q qi T ∘ₗ (betS hqi m n).prj) * b, mul_mem (ext_mem hg) hb, fun v =>
    funext (snoc_cases fun a c y => ?_)⟩
  rw [Module.End.mul_apply, ext_apply]
  have h1 : (fun r : (Fin (m + 1) → Fin d) × (Fin n → Fin d) => b (cup q m n v) (r.1, Fin.snoc r.2 y)) =
      cf q y • (betS hqi m n).inc (tl v y) := funext fun r => (hs v y r.1 r.2).symm
  rw [h1, map_smul, LinearMap.comp_apply, (betS hqi m n).prj_inc, Pi.smul_apply, smul_eq_mul]
  have h2 : bend q qi T (tl v y) (a, c) = cf qi y * T (cup q m n v) (a, Fin.snoc c y) := by
    change ∑ z, cf qi z * T (cup q m n fun r => tl v y (r, z)) (a, Fin.snoc c z) = _
    rw [sum_eq_single_of_mem y (mem_univ _) fun z _ hz => ?_]
    · rw [show (fun r => tl v y (r, y)) = v from funext fun r => if_pos rfl]
    · rw [show (fun r => tl v y (r, z)) = 0 from funext fun r => if_neg hz, map_zero, map_zero, Pi.zero_apply, mul_zero]
  rw [h2]
  linear_combination -T (cup q m n v) (a, Fin.snoc c y) * cf_mul_cf hqi y

end Bend

end QOU.SchurWeyl.MixedTensor
