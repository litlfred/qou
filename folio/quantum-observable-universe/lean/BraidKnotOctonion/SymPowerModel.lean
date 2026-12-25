import BraidKnotOctonion.GhostWeightModule
import MathlibExt.QuantumCasimir.AllTypes

/-!
# Every simple `𝔰𝔩₂`-module is cut out of a tensor power of `K²` by permutations

`K` is a field of characteristic `0`. On `(K²)^{⊗n}`, with the letters `0, 1` of weight `−1, 1`, the Lie algebra `𝔰𝔩₂`
acts by `e = Σ_x e_x`, `f = Σ_x f_x`.

* `wordRep n`: this module, as a weight module at `q = 1`;
* **`exists_model`**: for every `λ ≥ 0` there are `n ≥ 1` and an idempotent `y`, a combination of permutations of the
  factors, whose image is the simple module of highest weight `λ`.

*Proof.* For `λ ≥ 1` take `n = λ` and the symmetriser. A symmetric tensor is a function of the number `j` of letters
`0`, and the indicator of `j` is `f^j v / j!`, with `v` the word `11…1`; so `v` generates the image. For `λ = 0` take
`n = 2` and the antisymmetriser, whose image is a line. ∎

-- Ref: [kassel1995] Ch. V.4, V.7.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SymPowerModel

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QuantumWeight

variable {R : Type*} [CommRing R] {d n : ℕ}

/-! ### One-letter operators -/

theorem mv_commute {x y : Fin n} (h : x ≠ y) (u v u' v' : Fin d) :
    Commute (mv x u v : Module.End R (Tensor R d n)) (mv y u' v') :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply, mv_apply, mv_apply, mv_apply, mv_apply,
      Function.update_of_ne h.symm, Function.update_of_ne h, Function.update_comm h]
    split_ifs <;> rfl

theorem dg_commute_mv {x y : Fin n} (h : x ≠ y) (c : Fin d → R) (u v : Fin d) :
    Commute (dg x c : Module.End R (Tensor R d n)) (mv y u v) :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [Module.End.mul_apply, Module.End.mul_apply, dg_apply, mv_apply, mv_apply, dg_apply, Function.update_of_ne h]
    split_ifs
    · rfl
    · rw [mul_zero]

theorem permE_mul_mv (π : Equiv.Perm (Fin n)) (x : Fin n) (u v : Fin d) :
    permE R d π * mv x u v = mv (π x) u v * permE R d π :=
  LinearMap.ext fun ψ => funext fun a => by
    change (if a (π x) = v then ψ (Function.update (a ∘ π) x u) else 0) =
      if a (π x) = v then ψ (Function.update a (π x) u ∘ π) else 0
    refine if_congr Iff.rfl (congrArg ψ (funext fun y => ?_)) rfl
    by_cases h : y = x
    · subst h; rw [Function.update_self, Function.comp_apply, Function.update_self]
    · rw [Function.update_of_ne h, Function.comp_apply, Function.comp_apply,
        Function.update_of_ne fun e => h (π.injective e)]

/-- The sum over the sites of a one-letter move. -/
def tot (n : ℕ) (u v : Fin d) : Module.End R (Tensor R d n) := ∑ x, mv x u v

theorem permE_commute_tot (π : Equiv.Perm (Fin n)) (u v : Fin d) : Commute (permE R d π) (tot n u v) := by
  change permE R d π * ∑ x, mv x u v = (∑ x, mv x u v) * permE R d π
  rw [Finset.mul_sum, Finset.sum_mul]
  exact Fintype.sum_equiv π _ _ fun x => permE_mul_mv π x u v

/-- Multiplication by a function of the word. -/
def dw (g : (Fin n → Fin d) → R) : Module.End R (Tensor R d n) where
  toFun ψ a := g a * ψ a
  map_add' _ _ := funext fun _ => mul_add _ _ _
  map_smul' _ _ := funext fun _ => mul_left_comm _ _ _

theorem dw_apply (g : (Fin n → Fin d) → R) (ψ : Tensor R d n) (a) : dw g ψ a = g a * ψ a := rfl

theorem dw_mul (g g' : (Fin n → Fin d) → R) : dw g * dw g' = dw fun a => g a * g' a :=
  LinearMap.ext fun _ => funext fun _ => (mul_assoc _ _ _).symm

/-- The weight of a word. -/
def wtW (w : Fin d → ℤ) (a : Fin n → Fin d) : ℤ := ∑ x, w (a x)

theorem wtW_update (w : Fin d → ℤ) (a : Fin n → Fin d) (x : Fin n) (u : Fin d) :
    wtW w (Function.update a x u) = wtW w a - w (a x) + w u := by
  have h : ∀ b : Fin n → Fin d, wtW w b = w (b x) + ∑ y ∈ Finset.univ.erase x, w (b y) := fun b =>
    (Finset.add_sum_erase _ (fun y => w (b y)) (Finset.mem_univ x)).symm
  rw [h, h a, Function.update_self, Finset.sum_congr rfl fun y hy => by
    rw [Function.update_of_ne (Finset.ne_of_mem_erase hy)]]
  ring

/-- The projection to the words of weight `μ`. -/
def pw (w : Fin d → ℤ) (μ : ℤ) : Module.End R (Tensor R d n) := dw fun a => if wtW w a = μ then 1 else 0

theorem pw_apply (w : Fin d → ℤ) (μ : ℤ) (ψ : Tensor R d n) (a) : pw w μ ψ a = if wtW w a = μ then ψ a else 0 := by
  rw [pw, dw_apply, ite_mul, one_mul, zero_mul]

theorem permE_commute_pw (π : Equiv.Perm (Fin n)) (w : Fin d → ℤ) (μ : ℤ) : Commute (permE R d π) (pw w μ) :=
  LinearMap.ext fun ψ => funext fun a => by
    change pw w μ ψ (a ∘ π) = pw w μ (permE R d π ψ) a
    rw [pw_apply, pw_apply]
    exact if_congr (by rw [wtW, wtW]; exact ⟨fun h => (Equiv.sum_comp π fun x => w (a x)).symm.trans h,
      fun h => (Equiv.sum_comp π fun x => w (a x)).trans h⟩) rfl rfl

theorem tot_mul_pw (w : Fin d → ℤ) (u v : Fin d) (μ : ℤ) :
    (tot n u v * pw w μ : Module.End R (Tensor R d n)) = pw w (μ + w v - w u) * tot n u v := by
  rw [tot, Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => LinearMap.ext fun ψ => funext fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, mv_apply, pw_apply, pw_apply, mv_apply, wtW_update]
  by_cases h : a x = v
  · rw [if_pos h, if_pos h, h]; exact if_congr (by omega) rfl rfl
  · rw [if_neg h, if_neg h, ite_self]

theorem tot_commutator (u v : Fin d) : (tot n u v * tot n v u - tot n v u * tot n u v : Module.End R (Tensor R d n)) =
    dw fun a => ∑ x, ((if a x = v then 1 else 0) - if a x = u then 1 else 0) := by
  have e : (tot n u v * tot n v u - tot n v u * tot n u v : Module.End R (Tensor R d n)) =
      ∑ x, (mv x u v * mv x v u - mv x v u * mv x u v) := by
    rw [tot, tot, Finset.sum_mul_sum, Finset.sum_mul_sum, Finset.sum_comm (f := fun x y => mv x v u * mv y u v),
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_eq_single_of_mem x (Finset.mem_univ x) fun y _ hy => ?_
    rw [(mv_commute hy.symm u v v u).eq, sub_self]
  rw [e]
  refine LinearMap.ext fun ψ => funext fun a => ?_
  rw [LinearMap.sum_apply, Finset.sum_apply, dw_apply, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [mv_mv, mv_mv, mv_self, mv_self, dg_sub, dg_apply]

/-! ### The module `(K²)^{⊗n}` -/

/-- The weights `−1, 1` of the letters `0, 1`. -/
def w2 (u : Fin 2) : ℤ := if u = 0 then -1 else 1

/-- The rank-one Cartan datum. -/
abbrev a1 : Fin 1 → Fin 1 → ℤ := fun _ _ => 2

/-- **`(R²)^{⊗n}` as a module of `𝔰𝔩₂`.** -/
def wordRep (R : Type*) [CommRing R] (n : ℕ) : QWt (1 : Rˣ) a1 (fun _ => 1) (Module.End R (Tensor R 2 n)) where
  E _ := tot n 0 1
  F _ := tot n 1 0
  S := Finset.univ.image fun a : Fin n → Fin 2 => fun _ => wtW w2 a
  P μ := pw w2 (μ 0)
  P_mul μ ν := by
    refine LinearMap.ext fun ψ => funext fun a => ?_
    rw [Module.End.mul_apply, pw_apply, pw_apply]
    by_cases h : μ = ν
    · subst h
      rw [if_pos rfl, pw_apply]
      split_ifs <;> rfl
    · rw [if_neg h]
      split_ifs with h1 h2
      · exact absurd (funext fun i => by rw [Subsingleton.elim i 0, ← h1, ← h2]) h
      all_goals rfl
  P_sum := by
    refine LinearMap.ext fun ψ => funext fun a => ?_
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_eq_single fun _ => wtW w2 a]
    · rw [pw_apply, if_pos rfl]; rfl
    · intro μ _ hμ
      rw [pw_apply, if_neg fun h => hμ (funext fun i => by rw [Subsingleton.elim i 0, h])]
    · intro h; exact absurd (Finset.mem_image_of_mem _ (Finset.mem_univ a)) h
  E_P _ μ := by
    rw [tot_mul_pw]
    refine congrArg (pw w2 · * _) ?_
    change μ 0 + 1 - -1 = μ 0 + 2; ring
  F_P _ μ := by
    rw [tot_mul_pw]
    refine congrArg (pw w2 · * _) ?_
    change μ 0 + -1 - 1 = μ 0 - 2; ring
  EF i j μ := by
    rw [if_pos (Subsingleton.elim i j), tot_commutator, one_pow, qIntZ_one, Subsingleton.elim i 0]
    refine LinearMap.ext fun ψ => funext fun a => ?_
    rw [Module.End.mul_apply, dw_apply, LinearMap.smul_apply, Pi.smul_apply, pw_apply, smul_eq_mul]
    split_ifs with h
    · rw [← h, wtW, Int.cast_sum]
      refine congrArg (· * _) (Finset.sum_congr rfl fun x _ => ?_)
      generalize a x = u
      fin_cases u <;> simp [w2]
    · rw [mul_zero, mul_zero]
  serre_E i j h := absurd (Subsingleton.elim i j) h
  serre_F i j h := absurd (Subsingleton.elim i j) h

/-! ### Idempotents that commute with the action -/

/-- What a module needs to be compared with a piece of a tensor power: `y` is an idempotent combination of permutations
of `(K²)^{⊗n}` whose image is generated by a vector of highest weight `lam`. -/
structure Model {K : Type*} [CommRing K] (n lam : ℕ) (y : Module.End K (Tensor K 2 n)) : Prop where
  idem : y * y = y
  mem : y ∈ Submodule.span K (Set.range (permE K 2 (n := n)))
  stable : (wordRep K n).Stable (LinearMap.range y)
  highest : ∃ v : LinearMap.range y, v ≠ 0 ∧ ((wordRep K n).restrict stable).IsHighest (fun _ => (lam : ℤ)) v

/-- A combination of permutations commutes with everything that commutes with the permutations. -/
theorem commute_of_mem_span {y T : Module.End R (Tensor R d n)} (hT : ∀ π, Commute (permE R d π) T)
    (hy : y ∈ Submodule.span R (Set.range (permE R d (n := n)))) : Commute y T := by
  induction hy using Submodule.span_induction with
  | mem x h => obtain ⟨π, rfl⟩ := h; exact hT π
  | zero => exact Commute.zero_left _
  | add x y _ _ hx hy => exact hx.add_left hy
  | smul c x _ hx => exact hx.smul_left c

theorem stable_range {y : Module.End R (Tensor R 2 n)} (hy : y ∈ Submodule.span R (Set.range (permE R 2 (n := n)))) :
    (wordRep R n).Stable (LinearMap.range y) := by
  have key : ∀ T : Module.End R (Tensor R 2 n), (∀ π, Commute (permE R 2 π) T) →
      ∀ x ∈ LinearMap.range y, T x ∈ LinearMap.range y := by
    rintro T hT _ ⟨x, rfl⟩
    exact ⟨T x, LinearMap.congr_fun (commute_of_mem_span hT hy) x⟩
  exact ⟨fun _ => key _ fun π => permE_commute_tot π _ _, fun _ => key _ fun π => permE_commute_tot π _ _,
    fun μ => key _ fun π => permE_commute_pw π _ _⟩

/-! ### Highest weight `n ≥ 1`: the symmetriser -/

/-- The number of letters `0`. -/
def zc (c : Fin n → Fin 2) : ℕ := (Finset.univ.filter fun x => c x = 0).card

theorem zc_update {c : Fin n → Fin 2} {x : Fin n} (h : c x = 0) : zc (Function.update c x 1) + 1 = zc c := by
  have e : (Finset.univ.filter fun y => Function.update c x 1 y = 0) = (Finset.univ.filter fun y => c y = 0).erase x := by
    ext y
    rw [Finset.mem_filter, Finset.mem_erase, Finset.mem_filter]
    by_cases hy : y = x
    · subst hy; simp
    · simp [hy]
  rw [zc, e]
  exact Finset.card_erase_add_one (Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩)

theorem exists_perm_of_zc {c c' : Fin n → Fin 2} (h : zc c = zc c') : ∃ π : Equiv.Perm (Fin n), c ∘ π = c' := by
  have h1 : Fintype.card {x // c' x = 0} = Fintype.card {x // c x = 0} := by
    rw [Fintype.card_subtype, Fintype.card_subtype]; exact h.symm
  let e := Fintype.equivOfCardEq h1
  refine ⟨e.extendSubtype, funext fun x => ?_⟩
  by_cases hx : c' x = 0
  · rw [hx]; exact e.extendSubtype_mem x hx
  · have h2 := e.extendSubtype_not_mem x hx
    have h3 : ∀ u : Fin 2, u ≠ 0 → u = 1 := by decide
    rw [Function.comp_apply, h3 _ h2, h3 _ hx]

/-- The indicator of the words with `j` letters `0`. -/
def ind (R : Type*) [CommRing R] (n j : ℕ) : Tensor R 2 n := fun c => if zc c = j then 1 else 0

theorem tot_ind (j : ℕ) : tot n 1 0 (ind R n j) = ((j + 1 : ℕ) : R) • ind R n (j + 1) := funext fun c => by
  rw [tot, LinearMap.sum_apply, Finset.sum_apply]
  have e : ∀ x, mv x 1 0 (ind R n j) c = if c x = 0 then (if zc c = j + 1 then 1 else 0) else 0 := fun x => by
    rw [mv_apply]
    split_ifs with h
    · exact if_pos (by have := zc_update h; omega)
    · exact if_neg (by have := zc_update h; omega)
    · rfl
  simp only [e]
  rw [← Finset.sum_filter, Finset.sum_const, Pi.smul_apply, ind, smul_eq_mul, nsmul_eq_mul]
  split_ifs with h
  · rw [← h]; rfl
  · rw [mul_zero, mul_zero]

theorem word_ind (j : ℕ) : (wordRep R n).word (ind R n 0) (List.replicate j 0) = ((j.factorial : ℕ) : R) • ind R n j := by
  induction j with
  | zero => rw [Nat.factorial_zero, Nat.cast_one, one_smul]; rfl
  | succ j ih =>
    change tot n 1 0 ((wordRep R n).word (ind R n 0) (List.replicate j 0)) = _
    rw [ih, map_smul, tot_ind, smul_smul, ← Nat.cast_mul, mul_comm, Nat.factorial_succ]

section Char0

variable {K : Type*} [CommRing K] [Algebra ℚ K]

variable (K) in
/-- The symmetriser. -/
noncomputable def symm (n : ℕ) : Module.End K (Tensor K 2 n) :=
  Ring.inverse ((n.factorial : ℕ) : K) • ∑ π : Equiv.Perm (Fin n), permE K 2 π

omit [Algebra ℚ K] in
theorem permE_mul_symm (π : Equiv.Perm (Fin n)) : permE K 2 π * symm K n = symm K n := by
  rw [symm, mul_smul_comm, Finset.mul_sum]
  exact congrArg _ (Fintype.sum_equiv (Equiv.mulLeft π) _ _ fun τ => rfl)

omit [CommRing K] in
/-- In a `ℚ`-algebra every natural number is a unit. -/
theorem natCast_isUnit {K : Type*} [CommRing K] [Algebra ℚ K] (k : ℕ) (hk : k ≠ 0) :
    IsUnit ((k : ℕ) : K) := by
  have h := (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hk : ((k : ℕ) : ℚ) ≠ 0)).map
    (algebraMap ℚ K)
  rwa [map_natCast] at h

theorem fact_unit (n : ℕ) : IsUnit ((n.factorial : ℕ) : K) :=
  natCast_isUnit n.factorial n.factorial_ne_zero

theorem fact_ne [Nontrivial K] (n : ℕ) : ((n.factorial : ℕ) : K) ≠ 0 := (fact_unit n).ne_zero

theorem symm_mul_symm : symm K n * symm K n = symm K n := by
  conv_lhs => enter [1]; rw [symm]
  rw [smul_mul_assoc, Finset.sum_mul]
  simp only [permE_mul_symm]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul K, smul_smul,
    Ring.inverse_mul_cancel _ (fact_unit n), one_smul]

omit [Algebra ℚ K] in
theorem symm_mem : symm K n ∈ Submodule.span K (Set.range (permE K 2 (n := n))) :=
  Submodule.smul_mem _ _ (Submodule.sum_mem _ fun π _ => Submodule.subset_span ⟨π, rfl⟩)

theorem symm_ind (j : ℕ) : symm K n (ind K n j) = ind K n j := by
  have e : ∀ π, permE K 2 π (ind K n j) = ind K n j := fun π => funext fun c => by
    refine if_congr (Eq.congr_left ?_) rfl rfl
    exact Finset.card_equiv π fun x => by simp
  rw [symm, LinearMap.smul_apply, LinearMap.sum_apply]
  simp only [e]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul K, smul_smul,
    Ring.inverse_mul_cancel _ (fact_unit n), one_smul]

theorem model_symm [Nontrivial K] (n : ℕ) : Model n n (symm K n) where
  idem := symm_mul_symm
  mem := symm_mem
  stable := stable_range symm_mem
  highest := by
    have hz : ∀ j ≤ n, ∃ c : Fin n → Fin 2, zc c = j := fun j hj => by
      obtain ⟨S, -, hS⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n))) (n := j) (by simpa using hj)
      refine ⟨fun x => if x ∈ S then 0 else 1, ?_⟩
      rw [zc, ← hS]
      congr 1; ext x; simp
    have hle : ∀ c : Fin n → Fin 2, zc c ≤ n := fun c => (Finset.card_filter_le _ _).trans (by simp)
    choose! w hw using hz
    refine ⟨⟨ind K n 0, ⟨_, symm_ind 0⟩⟩, fun h => ?_, ⟨Subtype.ext ?_, fun _ => Subtype.ext ?_, ?_⟩⟩
    · have h1 := congrFun (congrArg Subtype.val h) (w 0)
      exact one_ne_zero ((if_pos (hw 0 (Nat.zero_le _))).symm.trans h1)
    · refine funext fun c => ?_
      change pw w2 (n : ℤ) (ind K n 0) c = ind K n 0 c
      rw [pw_apply]
      by_cases h : zc c = 0
      · refine if_pos ?_
        have h1 : ∀ x, c x = 1 := fun x => by
          have h3 : ∀ u : Fin 2, u ≠ 0 → u = 1 := by decide
          exact h3 _ (Finset.filter_eq_empty_iff.1 (Finset.card_eq_zero.1 h) (Finset.mem_univ x))
        simp [wtW, h1, w2]
      · rw [show ind K n 0 c = 0 from if_neg h, ite_self]
    · refine funext fun c => ?_
      change tot n 0 1 (ind K n 0) c = 0
      rw [tot, LinearMap.sum_apply, Finset.sum_apply]
      refine Finset.sum_eq_zero fun x _ => ?_
      rw [mv_apply]
      split_ifs
      · refine if_neg fun h => ?_
        exact Finset.filter_eq_empty_iff.1 (Finset.card_eq_zero.1 h) (Finset.mem_univ x) (Function.update_self _ _ _)
      · rfl
    · refine eq_top_iff.2 fun ⟨ψ, hψ⟩ _ => ?_
      have hsym : ∀ c c', zc c = zc c' → ψ c = ψ c' := by
        intro c c' h
        obtain ⟨π, rfl⟩ := exists_perm_of_zc h
        obtain ⟨φ, rfl⟩ := hψ
        exact (congrFun (LinearMap.congr_fun (permE_mul_symm π) φ) c).symm
      have e : (⟨ψ, hψ⟩ : LinearMap.range (symm K n)) = ∑ j ∈ Finset.range (n + 1), (ψ (w j) * Ring.inverse ((j.factorial : ℕ) : K)) •
          ((wordRep K n).restrict (stable_range symm_mem)).word ⟨ind K n 0, ⟨_, symm_ind 0⟩⟩ (List.replicate j 0) := by
        refine Subtype.ext (funext fun c => ?_)
        rw [AddSubmonoidClass.coe_finset_sum, Finset.sum_apply, Finset.sum_eq_single (zc c)]
        · rw [Submodule.coe_smul, QWt.word_restrict, word_ind, smul_smul, mul_assoc, Ring.inverse_mul_cancel _ (fact_unit _), mul_one,
            Pi.smul_apply, ind, if_pos rfl, smul_eq_mul, mul_one]
          exact hsym _ _ (hw _ (hle c)).symm
        · intro j _ hj
          rw [Submodule.coe_smul, QWt.word_restrict, word_ind, smul_smul, Pi.smul_apply, ind, if_neg hj.symm, smul_zero]
        · intro h; exact absurd (Finset.mem_range.2 (Nat.lt_succ_of_le (hle c))) h
      rw [e]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)

/-! ### Highest weight `0`: the antisymmetriser -/

variable (K) in
/-- The antisymmetriser of two factors. -/
noncomputable def alt : Module.End K (Tensor K 2 2) :=
  Ring.inverse (2 : K) • (permE K 2 1 - permE K 2 (Equiv.swap 0 1))

/-- `e₁ ⊗ e₀ − e₀ ⊗ e₁`. -/
def altv (K : Type*) [CommRing K] : Tensor K 2 2 := fun c => if c 0 = c 1 then 0 else if c 0 = 1 then 1 else -1

omit [Algebra ℚ K] in
theorem alt_apply (ψ : Tensor K 2 2) :
    alt K ψ = (Ring.inverse 2 * (ψ ![1, 0] - ψ ![0, 1])) • altv K := funext fun c => by
  have h : ∃ u v, c = ![u, v] := ⟨c 0, c 1, funext fun i => by fin_cases i <;> rfl⟩
  obtain ⟨u, v, rfl⟩ := h
  have hs : ![u, v] ∘ Equiv.swap (0 : Fin 2) 1 = ![v, u] := funext fun i => by fin_cases i <;> rfl
  change Ring.inverse (2 : K) * (ψ ![u, v] - ψ (![u, v] ∘ Equiv.swap (0 : Fin 2) 1)) = _
  rw [hs, Pi.smul_apply, smul_eq_mul, mul_assoc]
  refine congrArg (Ring.inverse (2 : K) * ·) ?_
  fin_cases u <;> fin_cases v <;> simp [altv]

theorem alt_altv : alt K (altv K) = altv K := by
  rw [alt_apply]
  have : (Ring.inverse 2 * (altv K ![1, 0] - altv K ![0, 1]) : K) = 1 := by
    simp [altv]; rw [one_add_one_eq_two]
    exact_mod_cast Ring.inverse_mul_cancel _ (natCast_isUnit (K := K) 2 two_ne_zero)
  rw [this, one_smul]

omit [Algebra ℚ K] in
theorem alt_mem : alt K ∈ Submodule.span K (Set.range (permE K 2 (n := 2))) :=
  Submodule.smul_mem _ _ (Submodule.sub_mem _ (Submodule.subset_span ⟨_, rfl⟩) (Submodule.subset_span ⟨_, rfl⟩))

theorem model_alt [Nontrivial K] : Model 2 0 (alt K) where
  idem := LinearMap.ext fun ψ => by
    rw [Module.End.mul_apply, congrArg (alt K) (alt_apply ψ), map_smul, alt_altv, ← alt_apply]
  mem := alt_mem
  stable := stable_range alt_mem
  highest := by
    refine ⟨⟨altv K, ⟨_, alt_altv⟩⟩, fun h => ?_, ⟨Subtype.ext ?_, fun _ => Subtype.ext ?_, ?_⟩⟩
    · have h1 := congrFun (congrArg Subtype.val h) ![1, 0]
      simp [altv] at h1
    · refine funext fun c => ?_
      change pw w2 0 (altv K) c = altv K c
      rw [pw_apply, altv, wtW, Fin.sum_univ_two]
      generalize c 0 = u; generalize c 1 = v
      fin_cases u <;> fin_cases v <;> simp [w2]
    · refine funext fun c => ?_
      change tot 2 0 1 (altv K) c = 0
      rw [tot, LinearMap.sum_apply, Finset.sum_apply, Fin.sum_univ_two, mv_apply, mv_apply, altv, altv]
      simp only [Function.update_self, Function.update_of_ne (show (1 : Fin 2) ≠ 0 by decide),
        Function.update_of_ne (show (0 : Fin 2) ≠ 1 by decide)]
      generalize c 0 = u; generalize c 1 = v
      fin_cases u <;> fin_cases v <;> simp
    · refine eq_top_iff.2 fun ⟨ψ, hψ⟩ _ => ?_
      obtain ⟨φ, rfl⟩ := hψ
      have e : (⟨alt K φ, ⟨φ, rfl⟩⟩ : LinearMap.range (alt K)) = (Ring.inverse 2 * (φ ![1, 0] - φ ![0, 1])) •
          ((wordRep K 2).restrict (stable_range alt_mem)).word ⟨altv K, ⟨_, alt_altv⟩⟩ [] := Subtype.ext (alt_apply φ)
      rw [e]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)

/-- **Every simple module is cut out of a tensor power of `K²` by a combination of permutations.** -/
theorem exists_model [Nontrivial K] (lam : ℕ) : ∃ (r : ℕ) (y : Module.End K (Tensor K 2 (r + 1))), Model (r + 1) lam y := by
  rcases lam with _ | r
  · exact ⟨1, _, model_alt⟩
  · exact ⟨r, _, model_symm (r + 1)⟩

end Char0

end QOU.SchurWeyl.SymPowerModel
