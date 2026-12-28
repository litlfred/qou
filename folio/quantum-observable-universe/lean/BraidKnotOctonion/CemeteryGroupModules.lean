import BraidKnotOctonion.KLRInductionCharacter
import Mathlib.LinearAlgebra.Basis.Fin
import Mathlib.LinearAlgebra.Basis.Prod

/-!
# The cemetery group on graded modules of the KLR algebra

`cemetery_modules`: if the character of `M` lies in the cemetery group, then for every graded `N` with a character the induction
products `M ∘ N` and `N ∘ M` have characters in the cemetery group, and the observation functor vanishes on them.
`coarse_kernel_not_closed_modules`: for the `A∞` quiver the module `L(ab) ⊕ L(ba)⟨1⟩` has `τ = 0`, and its product with `L(c)` has
`τ = 2`. `exists_admissible`: polynomials as they are used here exist. `cemetery_group_modules_every_item` states all of it.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.KLRInductionCharacter

open QOU.BraidsAndKnots.CemeteryGroupInduction QOU.BraidsAndKnots.ShuffleCharacter
open MathlibExt.KLR TensorProduct

section TwoLetters
variable {k : Type*} [CommRing k] {ι : Type*} [DecidableEq ι] (Q : ι → ι → (ℕ × ℕ →₀ k)) (c : ι → ι → ℤ)
variable {a b : ι} (hab : a ≠ b)

theorem eval₂_zero_zero {A : Type*} [Ring A] [Algebra k A] (f : ℕ × ℕ →₀ k) (hf : f (0, 0) = 0) :
    eval₂ f (0 : A) 0 = 0 := by
  unfold eval₂
  refine Finset.sum_eq_zero fun p hp => ?_
  by_cases h1 : p.1 = 0
  · by_cases h2 : p.2 = 0
    · obtain rfl : p = (0, 0) := Prod.ext h1 h2
      exact absurd hf (Finsupp.mem_support_iff.1 hp)
    · simp [zero_pow h2]
  · simp [zero_pow h1]

include hab in
/-- On `L(ab) ⊕ L(ba)` the two idempotents are the projections, the dots and the crossing are `0`. -/
theorem two_relations (h1 : Q a b (0, 0) = 0) (h2 : Q b a (0, 0) = 0) :
    Relations Q ({![a, b], ![b, a]} : Finset (Fin 2 → ι))
      (fun w => if w = ![a, b] then ((1, 0) : k × k) else if w = ![b, a] then (0, 1) else 0) (fun _ => 0) (fun _ => 0) := by
  have hne : (![a, b] : Fin 2 → ι) ≠ ![b, a] := fun h => hab (congrFun h 0)
  refine ⟨fun w => ?_, fun v w hvw => ?_, fun w hw => ?_, ?_, fun _ _ _ _ => rfl, fun _ _ _ => by simp, fun _ _ _ => by simp,
    fun _ _ _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun r hr w => ?_, fun r hr w => ?_, fun r hr w => ?_, fun r hr => absurd hr (by omega)⟩
  · split_ifs <;> simp
  · by_cases h1 : v = ![a, b]
    · have h2 : w ≠ ![a, b] := fun h => hvw (h1.trans h.symm)
      simp only [h1, h2, if_true, if_false]
      split_ifs <;> simp
    · by_cases h3 : v = ![b, a]
      · have h4 : w ≠ ![b, a] := fun h => hvw (h3.trans h.symm)
        simp only [h3, h4, if_true, if_false, hne.symm]
        split_ifs <;> simp
      · simp only [h1, h3, if_false, zero_mul]
  · simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hw
    rw [if_neg hw.1, if_neg hw.2]
  · rw [Finset.sum_insert (by simpa using hne), Finset.sum_singleton, if_pos rfl, if_neg hne.symm, if_pos rfl]
    simp
  · obtain rfl : r = 0 := by omega
    simp only [mul_zero, sub_self, zero_mul]
    split_ifs with h h3 h4
    · subst h3; exact absurd h hab
    · subst h4; exact absurd h hab.symm
    · rfl
    · rfl
  · obtain rfl : r = 0 := by omega
    simp only [mul_zero, sub_self, zero_mul]
    split_ifs with h h3 h4
    · subst h3; exact absurd h hab
    · subst h4; exact absurd h hab.symm
    · rfl
    · rfl
  · obtain rfl : r = 0 := by omega
    simp only [mul_zero, zero_mul]
    split_ifs with h3 h4
    · subst h3; rw [eval₂_zero_zero _ (by simpa using h1), zero_mul]
    · subst h4; rw [eval₂_zero_zero _ (by simpa using h2), zero_mul]
    · rw [mul_zero]

variable (h1 : Q a b (0, 0) = 0) (h2 : Q b a (0, 0) = 0)

/-- The module `L(ab) ⊕ L(ba)⟨1⟩`. -/
noncomputable abbrev twoModule : Module (KLRAlgebra Q ({![a, b], ![b, a]} : Finset (Fin 2 → ι))) (k × k) :=
  Module.compHom (k × k) (KLRAlgebra.lift (two_relations Q hab h1 h2)).toRingHom

/-- `L(ab)` has degree `0` and `L(ba)⟨1⟩` has degree `1`. -/
def twoDeg (d : ℤ) : Submodule k (k × k) :=
  if d = 0 then LinearMap.ker (LinearMap.snd k k k) else if d = 1 then LinearMap.ker (LinearMap.fst k k k) else ⊥

theorem mul_mem_twoDeg (d : ℤ) (r x : k × k) (hx : x ∈ twoDeg (k := k) d) : r * x ∈ twoDeg (k := k) d := by
  unfold twoDeg at *
  split_ifs at * with h h'
  · have : x.2 = 0 := hx
    change r.2 * x.2 = 0; rw [this, mul_zero]
  · have : x.1 = 0 := hx
    change r.1 * x.1 = 0; rw [this, mul_zero]
  · rw [(Submodule.mem_bot k).1 hx, mul_zero]; exact Submodule.zero_mem _

theorem two_isScalarTower :
    @IsScalarTower k (KLRAlgebra Q ({![a, b], ![b, a]} : Finset (Fin 2 → ι))) (k × k) _ (twoModule Q hab h1 h2).toSMul _ := by
  letI := twoModule Q hab h1 h2
  refine ⟨fun s r x => ?_⟩
  change KLRAlgebra.lift (two_relations Q hab h1 h2) (s • r) * x = s • (KLRAlgebra.lift (two_relations Q hab h1 h2) r * x)
  rw [map_smul, smul_mul_assoc]

theorem isGraded_two :
    @IsGraded k _ ι _ c Q 2 {![a, b], ![b, a]} (k × k) _ _ (twoModule Q hab h1 h2) (twoDeg (k := k)) := by
  letI := twoModule Q hab h1 h2
  have hz : ∀ d, ∀ r ∈ KLRAlgebra.homog Q ({![a, b], ![b, a]} : Finset (Fin 2 → ι)) c d,
      d ≠ 0 → KLRAlgebra.lift (two_relations Q hab h1 h2) r = 0 := by
    intro d r hr hd
    have h3 : KLRAlgebra.homog Q ({![a, b], ![b, a]} : Finset (Fin 2 → ι)) c d ≤
        LinearMap.ker (KLRAlgebra.lift (two_relations Q hab h1 h2)).toLinearMap := by
      clear hr r
      refine Submodule.span_le.2 ?_
      rintro x ⟨w, hx⟩
      change KLRAlgebra.lift (two_relations Q hab h1 h2) x = 0
      cases hx with
      | e w => exact absurd rfl hd
      | y r hr hx => rw [map_mul, KLRAlgebra.lift_y _ hr, zero_mul]
      | ψ r hr hx => rw [map_mul, KLRAlgebra.lift_ψ _ hr, zero_mul]
    exact h3 hr
  constructor
  · refine isInternal_of_degMap ((Finsupp.lsingle 0 ∘ₗ LinearMap.inl k k k ∘ₗ LinearMap.fst k k k) +
      (Finsupp.lsingle 1 ∘ₗ LinearMap.inr k k k ∘ₗ LinearMap.snd k k k)) (fun d x hx => ?_) ?_
    · change Finsupp.single (0 : ℤ) (x.1, (0 : k)) + Finsupp.single (1 : ℤ) ((0 : k), x.2) = _
      unfold twoDeg at hx
      split_ifs at hx with h h'
      · have e : x.2 = 0 := hx
        have e' : x = (x.1, 0) := Prod.ext rfl e
        rw [e', h]; simp [show ((0 : k), (0 : k)) = 0 from rfl]
      · have e : x.1 = 0 := hx
        have e' : x = (0, x.2) := Prod.ext e rfl
        rw [e', h']; simp [show ((0 : k), (0 : k)) = 0 from rfl]
      · rw [(Submodule.mem_bot k).1 hx]; simp [show ((0 : k), (0 : k)) = 0 from rfl]
    · refine eq_top_iff.2 fun x _ => ?_
      have e : x = (x.1, 0) + (0, x.2) := by simp
      rw [e]
      refine add_mem (Submodule.mem_iSup_of_mem 0 ?_) (Submodule.mem_iSup_of_mem 1 ?_)
      · rw [twoDeg, if_pos rfl]; exact rfl
      · rw [twoDeg, if_neg one_ne_zero, if_pos rfl]; exact rfl
  · intro d d' r x hr hx
    change KLRAlgebra.lift (two_relations Q hab h1 h2) r * x ∈ _
    by_cases hd : d = 0
    · rw [hd, zero_add]; exact mul_mem_twoDeg _ _ _ hx
    · rw [hz d r hr hd, zero_mul]; exact Submodule.zero_mem _

theorem hasCharacter_two :
    @HasCharacter k _ ι _ Q 2 {![a, b], ![b, a]} (k × k) _ _ (twoModule Q hab h1 h2) (twoDeg (k := k))
      [([a, b], 0), ([b, a], 1)] := by
  letI := twoModule Q hab h1 h2
  have hne : (![a, b] : Fin 2 → ι) ≠ ![b, a] := fun h => hab (congrFun h 0)
  refine ⟨Module.Basis.finTwoProd k, ![![a, b], ![b, a]], fun j => ?_, fun j => ?_, fun j => ?_⟩
  · change Fin 2 at j; fin_cases j <;> simp
  · change KLRAlgebra.lift (two_relations Q hab h1 h2) (KLRAlgebra.e Q _ _) * _ = _
    rw [KLRAlgebra.lift_e]
    change Fin 2 at j; fin_cases j
    · simp
    · simp [hne.symm]
  · change Fin 2 at j; fin_cases j
    · change _ ∈ twoDeg 0; rw [twoDeg, if_pos rfl]; simp
    · change _ ∈ twoDeg 1; rw [twoDeg, if_neg one_ne_zero, if_pos rfl]; simp

end TwoLetters

section Modules
attribute [local instance] pairModule pair_isScalarTower
variable {k : Type*} [CommRing k] {ι : Type*} [DecidableEq ι] {Q : ι → ι → (ℕ × ℕ →₀ k)} {c : ι → ι → ℤ} {m n : ℕ}
variable {S₁ : Finset (Fin m → ι)} {S₂ : Finset (Fin n → ι)}
variable {M N : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
variable [Module (KLRAlgebra Q S₁) M] [IsScalarTower k (KLRAlgebra Q S₁) M]
variable [Module (KLRAlgebra Q S₂) N] [IsScalarTower k (KLRAlgebra Q S₂) N]
variable {G₁ : ℤ → Submodule k M} {G₂ : ℤ → Submodule k N}

/-- **The first part of `prop:cemetery-group-emergence`, on modules.** If the character of `M` lies in the cemetery group, then for
every graded `N` with a character the modules `M ∘ N` and `N ∘ M` have characters in the cemetery group, with `τ = 0`. -/
theorem cemetery_modules (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j)) (hc : ∀ i j, c i j = c j i) (hcQ : IsHomog c Q)
    (h₁ : PermClosed S₁) (h₂ : PermClosed S₂) (hG₁ : IsGraded c Q S₁ G₁) (hG₂ : IsGraded c Q S₂ G₂) {χ χ' : Char ι}
    (hχ : HasCharacter Q S₁ G₁ χ) (hχ' : HasCharacter Q S₂ G₂ χ') (hz : Cemetery χ) :
    (∀ S : Finset (Fin (m + n) → ι), PermClosed S → concat S₁ S₂ ⊆ S →
      HasCharacter Q S (M := IndProd Q S h₁ h₂ M N) (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂)) (ind c χ χ') ∧
        Cemetery (ind c χ χ') ∧ tau (ind c χ χ') = 0) ∧
    ∀ S : Finset (Fin (n + m) → ι), PermClosed S → concat S₂ S₁ ⊆ S →
      HasCharacter Q S (M := IndProd Q S h₂ h₁ N M) (indDeg c Q S h₂ h₁ (tensorDeg G₂ G₁)) (ind c χ' χ) ∧
        Cemetery (ind c χ' χ) ∧ tau (ind c χ' χ) = 0 :=
  ⟨fun _ hS hcat => ⟨(hasCharacter_ind hQ0 hQ hc hcQ h₁ h₂ hS hcat hG₁ hG₂ hχ hχ').2, cemetery_ind_left c χ χ' hz,
      tau_eq_zero_of_cemetery _ (cemetery_ind_left c χ χ' hz)⟩,
    fun _ hS hcat => ⟨(hasCharacter_ind hQ0 hQ hc hcQ h₂ h₁ hS hcat hG₂ hG₁ hχ' hχ).2, cemetery_ind_right c χ χ' hz,
      tau_eq_zero_of_cemetery _ (cemetery_ind_right c χ χ' hz)⟩⟩

omit [DecidableEq ι] in
theorem coeff_zero_of_isHomog (hcQ : IsHomog c Q) {i j : ι} (h : c i j ≠ 0) : Q i j (0, 0) = 0 := by
  by_contra h0
  have := hcQ i j (0, 0) (Finsupp.mem_support_iff.2 h0)
  simp at this
  exact h this

theorem permClosed_two (a b : ι) : PermClosed ({![a, b], ![b, a]} : Finset (Fin 2 → ι)) := by
  intro σ w hw
  have key : ∀ σ : Equiv.Perm (Fin 2), σ = 1 ∨ σ = Equiv.swap 0 1 := by decide
  have e : ∀ x y : ι, (![x, y] : Fin 2 → ι) ∘ ⇑(Equiv.swap (0 : Fin 2) 1) = ![y, x] := fun x y => by
    funext i; fin_cases i <;> simp
  simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
  rcases key σ with rfl | rfl <;> rcases hw with rfl | rfl <;> simp [e]

omit [DecidableEq ι] in
theorem permClosed_one (a : ι) : PermClosed ({fun _ => a} : Finset (Fin 1 → ι)) := by
  intro σ w hw
  simp only [Finset.mem_singleton] at hw ⊢
  rw [hw]; rfl

theorem letter_isScalarTower (Q : ι → ι → (ℕ × ℕ →₀ k)) (i : ι) :
    @IsScalarTower k (KLRAlgebra Q ({fun _ => i} : Finset (Fin 1 → ι))) k _ (letterModule Q i).toSMul _ := by
  letI := letterModule Q i
  refine ⟨fun s r x => ?_⟩
  change KLRAlgebra.lift (letter_relations Q i) (s • r) * x = s • (KLRAlgebra.lift (letter_relations Q i) r * x)
  rw [map_smul, smul_mul_assoc]

/-- **The second part, on modules.** For the `A∞` quiver, with any admissible polynomials `Q` over a commutative ring, the module
`M = L(ab) ⊕ L(ba)⟨1⟩`, `a = 1`, `b = 0`, and `L(c)`, `c = 2`: `τ(M) = 0`, `M` is not in the cemetery group, `τ(M ∘ L(c)) = 2`. -/
theorem coarse_kernel_not_closed_modules (Q : ℤ → ℤ → (ℕ × ℕ →₀ k)) (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j))
    (hcQ : IsHomog cartanAInf Q) (S : Finset (Fin (2 + 1) → ℤ)) (hS : PermClosed S)
    (hcat : concat ({![1, 0], ![0, 1]} : Finset (Fin 2 → ℤ)) {fun _ => 2} ⊆ S) :
    letI := twoModule Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide)) (coeff_zero_of_isHomog hcQ (by decide))
    letI := letterModule Q (2 : ℤ)
    letI := two_isScalarTower Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide))
      (coeff_zero_of_isHomog hcQ (by decide))
    letI := letter_isScalarTower Q (2 : ℤ)
    ∃ χ χ' : Char ℤ, HasCharacter Q {![1, 0], ![0, 1]} (twoDeg (k := k)) χ ∧ tau χ = 0 ∧ ¬ Cemetery χ ∧
      HasCharacter Q S (M := IndProd Q S (permClosed_two 1 0) (permClosed_one 2) (k × k) k)
        (indDeg cartanAInf Q S (permClosed_two 1 0) (permClosed_one 2) (tensorDeg twoDeg letterDeg)) χ' ∧ tau χ' = 2 := by
  letI := twoModule Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide)) (coeff_zero_of_isHomog hcQ (by decide))
  letI := letterModule Q (2 : ℤ)
  letI := two_isScalarTower Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide))
    (coeff_zero_of_isHomog hcQ (by decide))
  letI := letter_isScalarTower Q (2 : ℤ)
  have hc : ∀ i j, cartanAInf i j = cartanAInf j i := fun i j => by
    simp only [cartanAInf, eq_comm (a := i) (b := j), or_comm (a := i - j = 1)]
  refine ⟨_, _, hasCharacter_two Q one_ne_zero _ _, coarse_kernel_not_closed.1, fun h => ?_,
    (hasCharacter_ind hQ0 hQ hc hcQ _ _ hS hcat (isGraded_two Q cartanAInf one_ne_zero _ _) (isGraded_letter Q cartanAInf 2)
      (hasCharacter_two Q one_ne_zero _ _) (hasCharacter_letter Q 2)).2, coarse_kernel_not_closed.2.1⟩
  have := h [1, 0]
  revert this; decide

/-- Admissible polynomials for the `A∞` quiver: `u + v` for neighbours, `1` for distant labels, `0` on the diagonal. -/
theorem exists_admissible (k : Type*) [CommRing k] : ∃ Q : ℤ → ℤ → (ℕ × ℕ →₀ k), (∀ i, Q i i = 0) ∧ (∀ i j, Q j i = flip (Q i j)) ∧
    IsHomog cartanAInf Q := by
  refine ⟨fun i j => if i = j then 0 else if i - j = 1 ∨ j - i = 1 then Finsupp.single (1, 0) 1 + Finsupp.single (0, 1) 1
    else Finsupp.single (0, 0) 1, fun i => if_pos rfl, fun i j => ?_, fun i j p hp => ?_⟩
  · by_cases h : i = j
    · simp [h, MathlibExt.KLR.flip]
    · by_cases h' : i - j = 1 ∨ j - i = 1
      · simp [h, Ne.symm h, h', h'.symm, MathlibExt.KLR.flip, Finsupp.mapDomain_add, Finsupp.mapDomain_single, add_comm]
      · have h'' : ¬ (j - i = 1 ∨ i - j = 1) := fun x => h' x.symm
        simp [h, Ne.symm h, h', h'', MathlibExt.KLR.flip, Finsupp.mapDomain_single]
  · by_cases h : i = j
    · simp [h] at hp
    · by_cases h' : i - j = 1 ∨ j - i = 1
      · simp only [h, h', if_true, if_false] at hp
        have := Finsupp.support_add hp
        rcases Finset.mem_union.1 this with q | q <;>
          (obtain rfl := Finset.mem_singleton.1 (Finsupp.support_single_subset q); simp [cartanAInf, h, h'])
      · simp only [h, h', if_false] at hp
        obtain rfl := Finset.mem_singleton.1 (Finsupp.support_single_subset hp)
        simp [cartanAInf, h, h']

/-- **`prop:cemetery-group-emergence` in one statement.** (1) If the character of `M` lies in the cemetery group, then so do the
characters of `M ∘ N` and `N ∘ M` for every graded `N` with a character, and `τ` is `0` on both. (2) For the `A∞` quiver with any
admissible polynomials, `M = L(ab) ⊕ L(ba)⟨1⟩`, `a = 1`, `b = 0`, and `L(c)`, `c = 2`: `τ(M) = 0`, `M` is not in the cemetery group and
`τ(M ∘ L(c)) = 2`. (3) Admissible polynomials exist over every commutative ring. -/
theorem cemetery_group_modules_every_item {k : Type*} [CommRing k] :
    (∀ {ι : Type*} [DecidableEq ι] {Q : ι → ι → (ℕ × ℕ →₀ k)} {c : ι → ι → ℤ} {m n : ℕ} {S₁ : Finset (Fin m → ι)}
      {S₂ : Finset (Fin n → ι)} {M N : Type*} [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]
      [Module (KLRAlgebra Q S₁) M] [IsScalarTower k (KLRAlgebra Q S₁) M] [Module (KLRAlgebra Q S₂) N]
      [IsScalarTower k (KLRAlgebra Q S₂) N] {G₁ : ℤ → Submodule k M} {G₂ : ℤ → Submodule k N},
      (∀ i, Q i i = 0) → (∀ i j, Q j i = flip (Q i j)) → (∀ i j, c i j = c j i) → IsHomog c Q →
      ∀ (h₁ : PermClosed S₁) (h₂ : PermClosed S₂), IsGraded c Q S₁ G₁ → IsGraded c Q S₂ G₂ → ∀ {χ χ' : Char ι},
      HasCharacter Q S₁ G₁ χ → HasCharacter Q S₂ G₂ χ' → Cemetery χ →
      (∀ S : Finset (Fin (m + n) → ι), PermClosed S → concat S₁ S₂ ⊆ S →
        HasCharacter Q S (M := IndProd Q S h₁ h₂ M N) (indDeg c Q S h₁ h₂ (tensorDeg G₁ G₂)) (ind c χ χ') ∧
          Cemetery (ind c χ χ') ∧ tau (ind c χ χ') = 0) ∧
      ∀ S : Finset (Fin (n + m) → ι), PermClosed S → concat S₂ S₁ ⊆ S →
        HasCharacter Q S (M := IndProd Q S h₂ h₁ N M) (indDeg c Q S h₂ h₁ (tensorDeg G₂ G₁)) (ind c χ' χ) ∧
          Cemetery (ind c χ' χ) ∧ tau (ind c χ' χ) = 0) ∧
    (∀ (Q : ℤ → ℤ → (ℕ × ℕ →₀ k)), (∀ i, Q i i = 0) → (∀ i j, Q j i = flip (Q i j)) → ∀ hcQ : IsHomog cartanAInf Q,
      ∀ S : Finset (Fin (2 + 1) → ℤ), PermClosed S →
      concat ({![1, 0], ![0, 1]} : Finset (Fin 2 → ℤ)) {fun _ => 2} ⊆ S →
      letI := twoModule Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide))
        (coeff_zero_of_isHomog hcQ (by decide))
      letI := letterModule Q (2 : ℤ)
      letI := two_isScalarTower Q (a := 1) (b := 0) one_ne_zero (coeff_zero_of_isHomog hcQ (by decide))
        (coeff_zero_of_isHomog hcQ (by decide))
      letI := letter_isScalarTower Q (2 : ℤ)
      ∃ χ χ' : Char ℤ, HasCharacter Q {![1, 0], ![0, 1]} (twoDeg (k := k)) χ ∧ tau χ = 0 ∧ ¬ Cemetery χ ∧
        HasCharacter Q S (M := IndProd Q S (permClosed_two 1 0) (permClosed_one 2) (k × k) k)
          (indDeg cartanAInf Q S (permClosed_two 1 0) (permClosed_one 2) (tensorDeg twoDeg letterDeg)) χ' ∧ tau χ' = 2) ∧
    ∃ Q : ℤ → ℤ → (ℕ × ℕ →₀ k), (∀ i, Q i i = 0) ∧ (∀ i j, Q j i = flip (Q i j)) ∧ IsHomog cartanAInf Q :=
  ⟨fun hQ0 hQ hc hcQ h₁ h₂ hG₁ hG₂ _ _ hχ hχ' hz => cemetery_modules hQ0 hQ hc hcQ h₁ h₂ hG₁ hG₂ hχ hχ' hz,
    fun Q hQ0 hQ hcQ S hS hcat => coarse_kernel_not_closed_modules Q hQ0 hQ hcQ S hS hcat, exists_admissible k⟩

end Modules
end QOU.BraidKnotOctonion.KLRInductionCharacter
