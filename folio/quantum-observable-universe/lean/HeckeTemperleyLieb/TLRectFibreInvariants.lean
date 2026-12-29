import HeckeTemperleyLieb.TLRectFibreComodule
import Mathlib.RingTheory.Finiteness.Nakayama
import Mathlib.RingTheory.Ideal.Quotient.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The invariants of `(K²)^{⊗N}` under `O(SU_p(2))`, over any commutative ring

Let `K` be a commutative ring and `q` a unit. No quantum integer is assumed to be a unit or to be
nonzero, so roots of unity are included.

* `eq_zero_of_ballot`: an invariant vector `y` of `(K²)^{⊗N}` that vanishes on the ballot words
  is zero. (A ballot word is the boundary word of a cup diagram `0 → N`, `balanced (toL x)`.)
* `inv_full_ring`: every invariant vector is a combination of the cup diagrams `ρ(d)`,
  `d : 0 → N`.

**First statement.** The point `α ↦ (e_l ↦ p^l e_l)`, `β ↦ (e_l ↦ e_{l+1})`, `γ ↦ 0` of the
quantum group acts on the free module on `e₀, e₁, …`. Its entries `ES k l`, `k ≥ l`, are the divided
powers `E^{(k−l)}`, up to units. Write `y = y₀ ⊗ e₀ + y₁ ⊗ e₁` in the last letter. If all `E^{(m)}`,
`m ≥ 1`, kill `y`, they kill `y₁`; then `y₁ = 0` by induction, and they kill `y₀`. If `y₀` has
weight `−1` it is zero by `eq_zero_of_neg`: a vector of weight `−n` that is killed by all `E^{(m)}`,
`m ≥ n`, is zero. The proof of that is again an induction on the last letter.

**Second statement.** Evaluate the cup diagrams at the ballot words. This is a linear map from `K^d`
to `K^d`, `d` the number of diagrams. Over every quotient field of `K` it is injective, by the first
statement and by the independence of the diagrams (`rhoM_injective`), hence surjective. By
Nakayama's lemma it is surjective over `K` (`exists_solution_of_maximal`). Subtract a combination of
diagrams with the same values on ballot words.

No measured value enters. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open Coproduct

universe u

variable {K : Type u} [CommRing K]

/-! ## Pulling the comodule property back along a point of the quantum group -/

/-- **A point carries comodule maps to comodule maps.** If `φ : A → B` is a `K`-algebra map, a
comodule map for `M` is one for `φ(M)` (entrywise): apply `φ` to the intertwining equations, using
that `φ` is multiplicative on the ordered products `tpow` (no entries are reordered). -/
theorem isComod_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] (φ : A →ₐ[K] B)
    {M : Fin 2 → Fin 2 → A} {n m : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) : IsComod B (fun a b => φ (M a b)) F := by
  rw [isComod_iff] at *
  intro w w'
  have := congrArg φ (hF w w')
  simp only [map_sum, map_smul, map_tpow φ M] at this
  exact this

/-! ## The two points -/

section Points

open QOU.AlgebraicSubstrate

variable (p : Kˣ)

/-- `e_l ↦ p^l e_l`. -/
noncomputable def bA : Module.End K (ℕ →₀ K) :=
  Finsupp.linearCombination K fun l => Finsupp.single l ((p : K) ^ l)

/-- `e_l ↦ p^{−l} e_l`. -/
noncomputable def bD : Module.End K (ℕ →₀ K) :=
  Finsupp.linearCombination K fun l => Finsupp.single l (((p⁻¹ : Kˣ) : K) ^ l)

/-- `e_l ↦ e_{l+1}`. -/
noncomputable def bB : Module.End K (ℕ →₀ K) :=
  Finsupp.linearCombination K fun l => Finsupp.single (l + 1) 1

theorem bA_single (l : ℕ) (c : K) : bA p (Finsupp.single l c) = Finsupp.single l (c * (p : K) ^ l) := by
  simp [bA]
theorem bD_single (l : ℕ) (c : K) :
    bD p (Finsupp.single l c) = Finsupp.single l (c * ((p⁻¹ : Kˣ) : K) ^ l) := by
  simp [bD]
theorem bB_single (l : ℕ) (c : K) : bB (Finsupp.single l c) = Finsupp.single (l + 1) c := by
  simp [bB]

theorem pow_mul_inv_pow (l : ℕ) : (p : K) ^ l * ((p⁻¹ : Kˣ) : K) ^ l = 1 := by
  rw [← mul_pow, Units.mul_inv, one_pow]

theorem borelQuad : OqSU2.IsOqSU2Quadruple (R := K) p (bA p) bB 0 (bD p) where
  ab := by
    refine Finsupp.lhom_ext fun l c => ?_
    simp only [Module.End.mul_apply, LinearMap.smul_apply, bA_single, bB_single,
      Finsupp.smul_single, smul_eq_mul]
    congr 1; ring
  ag := by simp
  bd := by
    refine Finsupp.lhom_ext fun l c => ?_
    simp only [Module.End.mul_apply, LinearMap.smul_apply, bD_single, bB_single,
      Finsupp.smul_single, smul_eq_mul]
    congr 1
    linear_combination (-(c * ((p⁻¹ : Kˣ) : K) ^ l)) * p.mul_inv
  gd := by simp
  bg := by simp
  det_left := by
    have h : bA p * bD p = 1 := by
      refine Finsupp.lhom_ext fun l c => ?_
      simp only [Module.End.mul_apply, bD_single, bA_single, Module.End.one_apply]
      congr 1
      linear_combination c * pow_mul_inv_pow p l
    simp only [mul_zero, smul_zero]
    exact (sub_zero _).trans h
  det_right := by
    have h : bD p * bA p = 1 := by
      refine Finsupp.lhom_ext fun l c => ?_
      simp only [Module.End.mul_apply, bD_single, bA_single, Module.End.one_apply]
      congr 1
      linear_combination c * pow_mul_inv_pow p l
    simp only [mul_zero, smul_zero]
    exact (sub_zero _).trans h

/-- The Borel point `O(SU_p(2)) → End(K^{(ℕ)})`. -/
noncomputable def borelPt : OqSU2 K p →ₐ[K] Module.End K (ℕ →₀ K) :=
  OqSU2.liftQuadruple p _ _ _ _ (borelQuad p)

noncomputable abbrev Mb : Fin 2 → Fin 2 → Module.End K (ℕ →₀ K) :=
  fun a b => borelPt p (oqMatrix p a b)

theorem Mb_apply (a b : Fin 2) : Mb p a b = ![![bA p, bB], ![0, bD p]] a b := by
  fin_cases a <;> fin_cases b <;>
    simp [Mb, oqMatrix, borelPt, OqSU2.liftQuadruple_alpha, OqSU2.liftQuadruple_beta,
      OqSU2.liftQuadruple_gamma, OqSU2.liftQuadruple_delta]

theorem torusQuad : OqSU2.IsOqSU2Quadruple (R := K) (B := LaurentPolynomial K) p
    (LaurentPolynomial.T 1) 0 0 (LaurentPolynomial.T (-1)) where
  ab := by simp
  ag := by simp
  bd := by simp
  gd := by simp
  bg := by simp
  det_left := by
    rw [mul_zero, smul_zero, sub_zero, ← LaurentPolynomial.T_add]; simp
  det_right := by
    rw [mul_zero, smul_zero, sub_zero, ← LaurentPolynomial.T_add]; simp

/-- The torus point `O(SU_p(2)) → K[T, T⁻¹]`. -/
noncomputable def torusPt : OqSU2 K p →ₐ[K] LaurentPolynomial K :=
  OqSU2.liftQuadruple p _ _ _ _ (torusQuad p)

theorem Mt_apply (a b : Fin 2) : torusPt p (oqMatrix p a b) =
    ![![LaurentPolynomial.T 1, 0], ![0, LaurentPolynomial.T (-1)]] a b := by
  fin_cases a <;> fin_cases b <;>
    simp [oqMatrix, torusPt, OqSU2.liftQuadruple_alpha, OqSU2.liftQuadruple_beta,
      OqSU2.liftQuadruple_gamma, OqSU2.liftQuadruple_delta]

end Points

/-! ## Weights -/

/-- The weight of a word: `+1` for each letter `0`, `−1` for each letter `1`. -/
def wtZ : ∀ {n : ℕ}, (Fin n → Fin 2) → ℤ
  | 0, _ => 0
  | _ + 1, w => wtZ (Fin.init w) + if w (Fin.last _) = 0 then 1 else -1

@[simp] theorem wtZ_sn {n : ℕ} (u : Fin n → Fin 2) (a : Fin 2) :
    wtZ (sn u a) = wtZ u + if a = 0 then 1 else -1 := by
  simp only [wtZ, init_sn, sn_last]

theorem tpow_torus (p : Kˣ) : ∀ (n : ℕ) (w v : Fin n → Fin 2),
    tpow (fun a b => torusPt p (oqMatrix p a b)) n w v =
      if w = v then LaurentPolynomial.T (wtZ w) else 0
  | 0, w, v => by simp [wtZ, Subsingleton.elim w v]
  | n + 1, w, v => by
    obtain ⟨u, a, rfl⟩ := exists_sn w
    obtain ⟨u', a', rfl⟩ := exists_sn v
    rw [tpow_sn, tpow_torus p n, Mt_apply]
    by_cases hu : u = u'
    · subst hu
      by_cases ha : a = a'
      · subst ha
        rw [if_pos rfl, if_pos rfl, wtZ_sn, LaurentPolynomial.T_add]
        fin_cases a <;> rfl
      · rw [if_neg (show ¬ sn u a = sn u a' from fun h => ha (sn_inj.mp h).2)]
        fin_cases a <;> fin_cases a' <;> simp at ha ⊢
    · rw [if_neg hu, zero_mul, if_neg (show ¬ sn u a = sn u' a' from fun h => hu (sn_inj.mp h).1)]

/-! ## The divided powers -/

section Divided

variable (p : Kˣ)

/-- `ES k l y`: the `(k, l)` entry of the coaction at the Borel point, contracted with `y`. For
`k ≥ l` it is `E^{(k−l)} y` up to a unit on each weight space; for `k < l` it is zero. -/
noncomputable def ES (k l : ℕ) {n : ℕ} (y : (Fin n → Fin 2) → K) (w : Fin n → Fin 2) : K :=
  ∑ v, y v * (tpow (Mb p) n w v (Finsupp.single l 1)) k

theorem ES_nil (k l : ℕ) (y : (Fin 0 → Fin 2) → K) (w : Fin 0 → Fin 2) :
    ES p k l y w = if l = k then y w else 0 := by
  simp [ES, Finsupp.single_apply, Subsingleton.elim _ w]

theorem ES_sn_zero (k l : ℕ) {n : ℕ} (y : (Fin (n + 1) → Fin 2) → K) (u : Fin n → Fin 2) :
    ES p k l y (sn u 0) = (p : K) ^ l * ES p k l (fun v => y (sn v 0)) u +
      ES p k (l + 1) (fun v => y (sn v 1)) u := by
  unfold ES
  rw [sum_sn, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun v _ => ?_
  have h : ∀ c : K, Finsupp.single l c = c • Finsupp.single l (1 : K) := fun c => by simp
  have ht : ∀ a, tpow (Mb p) (n + 1) (sn u 0) (sn v a) = tpow (Mb p) n u v * Mb p 0 a :=
    fun a => tpow_sn (Mb p) u v 0 a
  simp only [Fin.sum_univ_two, ht, Module.End.mul_apply, Mb_apply]
  (try simp only [Matrix.cons_val_zero, Matrix.cons_val_one, bA_single, bB_single, one_mul])
  rw [h, map_smul, Finsupp.smul_apply, smul_eq_mul]
  ring

theorem ES_sn_one (k l : ℕ) {n : ℕ} (y : (Fin (n + 1) → Fin 2) → K) (u : Fin n → Fin 2) :
    ES p k l y (sn u 1) = ((p⁻¹ : Kˣ) : K) ^ l * ES p k l (fun v => y (sn v 1)) u := by
  unfold ES
  rw [sum_sn, Finset.mul_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  have h : ∀ c : K, Finsupp.single l c = c • Finsupp.single l (1 : K) := fun c => by simp
  have ht : ∀ a, tpow (Mb p) (n + 1) (sn u 1) (sn v a) = tpow (Mb p) n u v * Mb p 1 a :=
    fun a => tpow_sn (Mb p) u v 1 a
  simp only [Fin.sum_univ_two, ht, Module.End.mul_apply, Mb_apply]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, bD_single, one_mul,
    LinearMap.zero_apply, map_zero, Finsupp.coe_zero, Pi.zero_apply, mul_zero, zero_add]
  rw [h, map_smul, Finsupp.smul_apply, smul_eq_mul]
  ring

/-- `y` is killed by the divided powers `E^{(m)}`, `m ≥ n`. -/
def Killed (n : ℕ) {N : ℕ} (y : (Fin N → Fin 2) → K) : Prop :=
  ∃ L, ∀ l ≥ L, ∀ k ≥ l + n, ∀ w, ES p k l y w = 0

variable {p}

theorem Killed.one {n N : ℕ} {y : (Fin (N + 1) → Fin 2) → K} (h : Killed p n y) :
    Killed p n fun v => y (sn v 1) := by
  obtain ⟨L, h⟩ := h
  refine ⟨L, fun l hl k hk u => ?_⟩
  have := h l hl k hk (sn u 1)
  rw [ES_sn_one] at this
  exact ((p⁻¹).isUnit.pow l).mul_right_eq_zero.mp this

/-- If `E^{(m)}` kills `y` for `m ≥ n + 1` and `y₁` for `m ≥ n`, then it kills `y₀` for
`m ≥ n + 1`. -/
theorem Killed.zero {n N : ℕ} {y : (Fin (N + 1) → Fin 2) → K} (h : Killed p (n + 1) y)
    (h1 : Killed p n fun v => y (sn v 1)) : Killed p (n + 1) fun v => y (sn v 0) := by
  obtain ⟨L, h⟩ := h
  obtain ⟨L', h1⟩ := h1
  refine ⟨max L L', fun l hl k hk u => ?_⟩
  have h2 := h l (le_of_max_le_left hl) k hk (sn u 0)
  rw [ES_sn_zero, h1 (l + 1) (le_of_max_le_right hl |>.trans (Nat.le_succ l)) k (by omega) u,
    add_zero] at h2
  exact (p.isUnit.pow l).mul_right_eq_zero.mp h2

/-- If `y₀ = 0` and `E^{(m)}` kills `y` for `m ≥ n + 1`, it kills `y₁` for `m ≥ n`. -/
theorem Killed.one_of_zero {n N : ℕ} {y : (Fin (N + 1) → Fin 2) → K} (h : Killed p (n + 1) y)
    (h0 : ∀ v, y (sn v 0) = 0) : Killed p n fun v => y (sn v 1) := by
  obtain ⟨L, h⟩ := h
  refine ⟨L + 1, fun l hl k hk u => ?_⟩
  obtain ⟨l, rfl⟩ : ∃ m, l = m + 1 := ⟨l - 1, by omega⟩
  have h2 := h l (by omega) k (by omega) (sn u 0)
  rw [ES_sn_zero] at h2
  have h3 : ES p k l (fun v => y (sn v 0)) u = 0 := by simp [ES, h0]
  rwa [h3, mul_zero, zero_add] at h2

theorem Killed.mono {n n' N : ℕ} (hn : n ≤ n') {y : (Fin N → Fin 2) → K} (h : Killed p n y) :
    Killed p n' y := by
  obtain ⟨L, h⟩ := h
  exact ⟨L, fun l hl k hk => h l hl k (by omega)⟩

/-- **A vector killed by `E^{(0)}`** (and all divided powers) is zero. -/
theorem eq_zero_of_killed_zero : ∀ {N : ℕ} (y : (Fin N → Fin 2) → K), Killed p 0 y → y = 0 := by
  intro N
  induction N with
  | zero =>
    rintro y ⟨L, h⟩
    funext w
    simpa [ES_nil] using h L le_rfl L le_rfl w
  | succ N ih =>
    intro y h
    have h1 := ih _ h.one
    have h0 : Killed p 0 fun v => y (sn v 0) := by
      obtain ⟨L, h⟩ := h
      refine ⟨L, fun l hl k hk u => ?_⟩
      have h2 := h l hl k hk (sn u 0)
      have h3 : ES p k (l + 1) (fun v => y (sn v 1)) u = 0 := by rw [h1]; simp [ES]
      rw [ES_sn_zero, h3, add_zero] at h2
      exact (p.isUnit.pow l).mul_right_eq_zero.mp h2
    have h0 := ih _ h0
    funext w
    obtain ⟨u, a, rfl⟩ := exists_sn w
    fin_cases a
    · exact congrFun h0 u
    · exact congrFun h1 u

/-- **No vector of weight `−n` is killed by all `E^{(m)}`, `m ≥ n`.** Over any commutative ring. -/
theorem eq_zero_of_neg : ∀ {N : ℕ} (n : ℕ) (y : (Fin N → Fin 2) → K),
    (∀ w, y w ≠ 0 → wtZ w = -(n : ℤ)) → Killed p n y → y = 0 := by
  intro N
  induction N with
  | zero =>
    intro n y hw h
    funext w
    by_contra hne
    have h1 := hw w hne
    have : n = 0 := by simp only [wtZ] at h1; omega
    subst this
    exact hne (congrFun (eq_zero_of_killed_zero y h) w)
  | succ N ih =>
    intro n y hw h
    cases n with
    | zero => exact eq_zero_of_killed_zero y h
    | succ n =>
      have h0 : (fun v => y (sn v 0)) = 0 := by
        refine ih (n + 2) _ (fun w hne => ?_) ?_
        · have := hw _ hne
          simp only [wtZ_sn, if_true] at this
          push_cast at this ⊢; omega
        · exact Killed.zero (h.mono (Nat.le_succ _)) h.one
      have h1 : (fun v => y (sn v 1)) = 0 := by
        refine ih n _ (fun w hne => ?_) (h.one_of_zero (congrFun h0))
        have := hw _ hne
        simp only [wtZ_sn, one_ne_zero, if_false] at this
        push_cast at this ⊢; omega
      funext w
      obtain ⟨u, a, rfl⟩ := exists_sn w
      fin_cases a
      · exact congrFun h0 u
      · exact congrFun h1 u

end Divided

/-! ## Ballot words -/

/-- The word read from the last letter to the first, `true` for the letter `1`. For a cup diagram
`0 → N` this is the boundary reading of `RTL.TLDiagram`. -/
def toL : ∀ {n : ℕ}, (Fin n → Fin 2) → List Bool
  | 0, _ => []
  | _ + 1, w => (w (Fin.last _) == 1) :: toL (Fin.init w)

@[simp] theorem toL_sn {n : ℕ} (u : Fin n → Fin 2) (a : Fin 2) :
    toL (sn u a) = (a == 1) :: toL u := by
  simp only [toL, init_sn, sn_last]

theorem toL_length : ∀ {n : ℕ} (w : Fin n → Fin 2), (toL w).length = n
  | 0, _ => rfl
  | n + 1, w => by simp [toL, toL_length]

theorem exists_toL : ∀ (l : List Bool), ∃ w : Fin l.length → Fin 2, toL w = l
  | [] => ⟨fun i => i.elim0, rfl⟩
  | b :: l => by
    obtain ⟨w, hw⟩ := exists_toL l
    refine ⟨sn w (if b then 1 else 0), ?_⟩
    show toL (sn w _) = _
    rw [toL_sn, hw]
    cases b <;> simp

theorem toL_injective : ∀ {n : ℕ} {w v : Fin n → Fin 2}, toL w = toL v → w = v
  | 0, _, _, _ => Subsingleton.elim _ _
  | n + 1, w, v, h => by
    obtain ⟨u, a, rfl⟩ := exists_sn w
    obtain ⟨u', a', rfl⟩ := exists_sn v
    rw [toL_sn, toL_sn, List.cons.injEq] at h
    rw [toL_injective h.2]
    congr 1
    have := h.1
    revert this
    fin_cases a <;> fin_cases a' <;> simp

/-- **Vectors killed by the positive divided powers are determined by the ballot words.** -/
theorem eq_zero_of_killed_of_ballot {p : Kˣ} : ∀ {N : ℕ} (c : ℕ) (y : (Fin N → Fin 2) → K),
    (∀ w, y w ≠ 0 → wtZ w = (c : ℤ)) → Killed p 1 y →
      (∀ w, balGo c (toL w) = true → y w = 0) → y = 0 := by
  intro N
  induction N with
  | zero =>
    intro c y hw _ hb
    funext w
    by_contra hne
    have h1 := hw w hne
    have : c = 0 := by simp only [wtZ] at h1; omega
    subst this
    exact hne (hb w rfl)
  | succ N ih =>
    intro c y hw h hb
    have h1 : (fun v => y (sn v 1)) = 0 := by
      refine ih (c + 1) _ (fun w hne => ?_) h.one fun w hw' => hb _ (by
        rw [toL_sn]; cases c <;> exact hw')
      have := hw _ hne
      simp only [wtZ_sn, one_ne_zero, if_false] at this
      push_cast; omega
    have hk : Killed p 0 fun v => y (sn v 1) := by
      rw [h1]; exact ⟨0, fun l _ k _ w => by simp [ES]⟩
    have h0' : Killed p 1 fun v => y (sn v 0) := Killed.zero h hk
    have h0 : (fun v => y (sn v 0)) = 0 := by
      cases c with
      | zero =>
        refine eq_zero_of_neg 1 _ (fun w hne => ?_) h0'
        have := hw _ hne
        simp only [wtZ_sn, if_true] at this
        push_cast at this ⊢; omega
      | succ c =>
        refine ih c _ (fun w hne => ?_) h0' fun w hw' => hb _ (by rw [toL_sn]; exact hw')
        have := hw _ hne
        simp only [wtZ_sn, if_true] at this
        push_cast at this; omega
    funext w
    obtain ⟨u, a, rfl⟩ := exists_sn w
    fin_cases a
    · exact congrFun h0 u
    · exact congrFun h1 u

/-! ## Invariant vectors -/

section Invariants

variable {p : Kˣ}

/-- The empty word. -/
abbrev w0 : Fin 0 → Fin 2 := ![]

/-- **An invariant vector that vanishes on the ballot words is zero.** -/
theorem eq_zero_of_ballot {N : ℕ} {F : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin N → Fin 2) → K)}
    (hF : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F)
    (hb : ∀ w, balanced (toL w) = true → coeff F w w0 = 0) : F = 0 := by
  have hu := isComod_map (B := Module.End K (ℕ →₀ K)) (borelPt p) hF
  have ht := isComod_map (torusPt p) hF
  rw [isComod_iff] at hu ht
  have hy : (fun w => coeff F w w0) = 0 := by
    refine eq_zero_of_killed_of_ballot (p := p) 0 _ (fun w hne => ?_)
      ⟨0, fun l _ k hk w => ?_⟩ hb
    · have h := ht w w0
      have hl : ∑ v, coeff F w v • tpow (fun a b => torusPt p (oqMatrix p a b)) 0 v w0 =
          coeff F w w0 • LaurentPolynomial.T 0 := by
        rw [Fintype.sum_unique, tpow_zero, LaurentPolynomial.T_zero]
        congr 2
      rw [hl] at h
      simp only [tpow_torus, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ,
        if_true] at h
      by_contra h0
      have h2 := congrArg (fun f : LaurentPolynomial K => f.coeff 0) h
      have e1 : ∀ (c : K) (z : ℤ), (c • (LaurentPolynomial.T z : LaurentPolynomial K)).coeff 0 =
          if z = 0 then c else 0 := fun c z => by
        rw [LaurentPolynomial.smul_eq_C_mul, ← LaurentPolynomial.single_eq_C_mul_T,
          AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
      rw [e1, e1, if_pos rfl, if_neg (by simpa using h0)] at h2
      exact hne h2
    · have h := congrArg (fun G => (G (Finsupp.single l (1 : K))) k) (hu w w0)
      simp only [LinearMap.sum_apply, LinearMap.smul_apply, Finsupp.coe_finset_sum,
        Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul, tpow_zero, Module.End.one_apply] at h
      rw [ES]
      refine h.symm.trans ?_
      simp only [Finsupp.single_apply, if_neg (show ¬ l = k by omega), mul_zero,
        Finset.sum_const_zero]
  refine ext_coeff fun w v => ?_
  rw [Subsingleton.elim v w0, coeff_zero]
  exact congrFun hy w

/-- The ballot word of a cup diagram `0 → N`. -/
noncomputable def ballotW {N : ℕ} (d : TLDiagram 0 N) : Fin N → Fin 2 :=
  fun i => if d.w.getD (N - 1 - i.val) false then 1 else 0

theorem toL_ofList : ∀ (N : ℕ) (l : List Bool), l.length = N →
    toL (fun i : Fin N => if l.getD (N - 1 - i.val) false then (1 : Fin 2) else 0) = l
  | 0, l, h => by rw [List.length_eq_zero_iff.mp h]; rfl
  | N + 1, [], h => by simp at h
  | N + 1, b :: l, h => by
    have hl : l.length = N := by simpa using h
    rw [toL]
    congr 1
    · simp only [Fin.val_last, Nat.add_sub_cancel, Nat.sub_self, List.getD_cons_zero]
      cases b <;> simp
    · conv_rhs => rw [← toL_ofList N l hl]
      congr 1
      funext i
      have : N + 1 - 1 - (Fin.castSucc i).val = (N - 1 - i.val) + 1 := by
        have := i.isLt; simp only [Fin.coe_castSucc]; omega
      simp only [Fin.init, this, List.getD_cons_succ]

theorem toL_ballotW {N : ℕ} (d : TLDiagram 0 N) : toL (ballotW d) = d.w :=
  toL_ofList N d.w (by rw [d.len, zero_add])

/-- Every ballot word is the ballot word of a cup diagram. -/
theorem exists_ballotW {N : ℕ} (w : Fin N → Fin 2) (hw : balanced (toL w) = true) :
    ∃ d : TLDiagram 0 N, ballotW d = w :=
  ⟨⟨toL w, by rw [toL_length, zero_add], hw⟩, toL_injective (toL_ballotW _)⟩

variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  (hp : (p : K) = Ring.inverse q)

include hq hδ hp in
/-- A combination of cup diagrams that vanishes on the ballot words is trivial. -/
theorem combination_injective {N : ℕ} (c : TLDiagram 0 N → K)
    (hc : ∀ d', ∑ d, rho q d (ballotW d') w0 * c d = 0) : c = 0 := by
  have h : rhoM q (show obj δ 0 ⟶ obj δ N from c) = 0 := by
    refine eq_zero_of_ballot (p := p)
      (isComod_rhoM_of_intertwines hq hδ hp (oqMatrix_intertwines p) _) fun w hw => ?_
    obtain ⟨d', rfl⟩ := exists_ballotW w hw
    rw [coeff_rhoM, ← hc d']
    exact Finset.sum_congr rfl fun d _ => mul_comm _ _
  exact rhoM_injective hq hδ 0 N (h.trans (rhoM_zero q).symm)

/-- **Surjectivity can be tested modulo the maximal ideals.** If a square system of linear equations
over `K` has only the zero solution over every quotient field `K/m`, it is solvable over `K` for
every right-hand side. (Nakayama's lemma for the cokernel.) -/
theorem exists_solution_of_maximal {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → ι → K)
    (h : ∀ m : Ideal K, m.IsMaximal → ∀ c : ι → K ⧸ m,
      (∀ i, ∑ j, Ideal.Quotient.mk m (a i j) * c j = 0) → c = 0) (y : ι → K) :
    ∃ c : ι → K, ∀ i, ∑ j, a i j * c j = y i := by
  let L : (ι → K) →ₗ[K] (ι → K) := ofCoeff a
  suffices hL : y ∈ LinearMap.range L by
    obtain ⟨c, hc⟩ := hL
    exact ⟨c, fun i => congrFun hc i⟩
  by_contra hy
  let Q := (ι → K) ⧸ LinearMap.range L
  have hI : Module.annihilator K Q ≠ ⊤ := fun e => hy <| by
    have h1 : (1 : K) ∈ Module.annihilator K Q := by rw [e]; trivial
    have h2 := Module.mem_annihilator.mp h1 ((LinearMap.range L).mkQ y)
    rwa [one_smul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at h2
  obtain ⟨m, hm, hIm⟩ := Ideal.exists_le_maximal _ hI
  letI := Ideal.Quotient.field m
  let φ := Ideal.Quotient.mk m
  let Lm : (ι → K ⧸ m) →ₗ[K ⧸ m] (ι → K ⧸ m) := ofCoeff fun i j => φ (a i j)
  have hinj : Function.Injective Lm := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    exact fun c hc => h m hm c fun i => congrFun hc i
  have hsurj : Function.Surjective Lm := LinearMap.injective_iff_surjective.mp hinj
  have hQ : (⊤ : Submodule K Q) ≤ m • ⊤ := by
    rintro z -
    obtain ⟨v, rfl⟩ := (LinearMap.range L).mkQ_surjective z
    obtain ⟨c', hc'⟩ := hsurj fun i => φ (v i)
    choose c hc using fun j => Ideal.Quotient.mk_surjective (I := m) (c' j)
    have hmem : ∀ i, v i - L c i ∈ m := fun i => by
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]
      have h1 : ∑ j, φ (a i j) * c' j = φ (v i) := congrFun hc' i
      rw [show L c i = ∑ j, a i j * c j from rfl, map_sum, ← h1]
      exact Finset.sum_congr rfl fun j _ => by rw [map_mul, hc]
    have h2 : (LinearMap.range L).mkQ v = (LinearMap.range L).mkQ (v - L c) := by
      rw [map_sub, (Submodule.Quotient.mk_eq_zero _ (x := L c)).mpr ⟨c, rfl⟩ |> fun h3 =>
        show (LinearMap.range L).mkQ (L c) = 0 from h3, sub_zero]
    rw [h2, pi_eq_sum_univ' (v - L c), map_sum]
    exact Submodule.sum_mem _ fun i _ => by
      rw [map_smul]
      exact Submodule.smul_mem_smul (hmem i) trivial
  obtain ⟨r, hr, hr0⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul m
    (⊤ : Submodule K Q) Module.Finite.fg_top hQ
  have hrm : r ∈ m := hIm (Module.mem_annihilator.mpr fun z => hr0 z trivial)
  exact hm.ne_top ((Ideal.eq_top_iff_one m).mpr (by simpa using m.sub_mem hrm hr))

include hq in
/-- **The cup diagrams take every system of values at the ballot words.** -/
theorem exists_combination (N : ℕ) (y : TLDiagram 0 N → K) :
    ∃ c : TLDiagram 0 N → K, ∀ d', ∑ d, rho q d (ballotW d') w0 * c d = y d' := by
  refine exists_solution_of_maximal _ (fun m hm c hc => ?_) y
  have hφ : IsUnit (Ideal.Quotient.mk m q) := hq.map _
  refine combination_injective (p := (hφ.unit)⁻¹) hφ rfl ?_ c fun d' => ?_
  · have h2 := Ring.inverse_unit hφ.unit
    rw [hφ.unit_spec] at h2
    exact h2.symm
  · rw [← hc d']
    exact Finset.sum_congr rfl fun d _ => by rw [map_rho _ hq]

include hq hδ hp in
/-- **Every invariant vector is a combination of cup diagrams**, for every unit `q` of every
commutative ring: an `O(SU_p(2))`-comodule map `K → (K²)^{⊗N}` is `ρ(f)` for a morphism
`f : 0 → N` of `TLCat K δ`. -/
theorem inv_full_ring (N : ℕ) (F : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin N → Fin 2) → K))
    (hF : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F) :
    ∃ f : obj δ 0 ⟶ obj δ N, rhoM q f = F := by
  obtain ⟨c, hc⟩ := exists_combination hq N fun d => coeff F (ballotW d) w0
  refine ⟨show obj δ 0 ⟶ obj δ N from c, ?_⟩
  have hG := isComod_rhoM_of_intertwines hq hδ hp (oqMatrix_intertwines p)
    (show obj δ 0 ⟶ obj δ N from c)
  have hD : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p)
      (rhoM q (show obj δ 0 ⟶ obj δ N from c) + (-1 : K) • F) :=
    isComod_add hG (isComod_smul _ hF)
  have h0 := eq_zero_of_ballot hD fun w hw => by
    obtain ⟨d', rfl⟩ := exists_ballotW w hw
    have h1 := hc d'
    rw [coeff_add, coeff_smul, coeff_rhoM, ← h1, neg_one_mul, ← sub_eq_add_neg, sub_eq_zero]
    exact Finset.sum_congr rfl fun d _ => mul_comm _ _
  have h1 : (-1 : K) • F = -F := by ext; simp
  rw [h1, ← sub_eq_add_neg, sub_eq_zero] at h0
  exact h0

end Invariants

end QOU.HeckeTemperleyLieb.TLRectFibre
