import MathlibExt.QuantumTensorRule
import Mathlib.Logic.Equiv.Basic
import Mathlib.Data.Fintype.Pi

/-!
# Existence of the modules `L_q(λ)` for `𝔰𝔩_{n+1}`

Let `X` be the set of maps `s : {0, …, n} → {0, 1}`, and `A` a commutative ring. On functions on `X`
let `E_i` and `F_i` be

  `(E_i φ)(s) = φ(s ∘ (i  i+1))` if `s(i) = 1, s(i+1) = 0`, and `0` otherwise,
  `(F_i φ)(s) = φ(s ∘ (i  i+1))` if `s(i) = 0, s(i+1) = 1`, and `0` otherwise.

This is a weight module of `U_q(𝔰𝔩_{n+1})` for every unit `q` (`fock`): the direct sum of the exterior
powers of the vector module, in which only the quantum integers `[1]`, `[0]`, `[−1]` occur. The
indicator function of `(1, …, 1, 0, …, 0)`, with `r` ones, is killed by all `E_i` and has the `r`-th
fundamental weight.

**Theorem** (`exists_highest`). Over a nontrivial commutative ring `K`, for every unit `q` and every
dominant weight `λ` there is a finitely generated highest-weight module of highest weight `λ`, not
zero.

*Proof.* A tensor product of vectors killed by all `E_i` is killed by all `E_i`. Take a product of
fundamental vectors and the submodule that it generates. ∎

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

open TensorProduct

namespace QuantumWeight

namespace QWt

section Fock

variable {n : ℕ}

/-- Exchange of the entries `i` and `i + 1`. -/
def sw (i : Fin n) (s : Fin (n + 1) → Bool) : Fin (n + 1) → Bool :=
  fun p => s (Equiv.swap i.castSucc i.succ p)

/-- `s(i) = 1` and `s(i+1) = 0`. -/
def up (i : Fin n) (s : Fin (n + 1) → Bool) : Prop := s i.castSucc = true ∧ s i.succ = false

/-- `s(i) = 0` and `s(i+1) = 1`. -/
def dn (i : Fin n) (s : Fin (n + 1) → Bool) : Prop := s i.castSucc = false ∧ s i.succ = true

instance (i : Fin n) (s : Fin (n + 1) → Bool) : Decidable (up i s) := by unfold up; infer_instance
instance (i : Fin n) (s : Fin (n + 1) → Bool) : Decidable (dn i s) := by unfold dn; infer_instance

/-- The weight of `s`: `μ_i = s(i) − s(i+1)`. -/
def wt (s : Fin (n + 1) → Bool) (i : Fin n) : ℤ := (s i.castSucc).toNat - (s i.succ).toNat

lemma sw_sw (i : Fin n) (s : Fin (n + 1) → Bool) : sw i (sw i s) = s := by
  funext p; simp [sw]

lemma sw_left (i : Fin n) (s : Fin (n + 1) → Bool) : sw i s i.castSucc = s i.succ := by simp [sw]

lemma sw_right (i : Fin n) (s : Fin (n + 1) → Bool) : sw i s i.succ = s i.castSucc := by simp [sw]

lemma sw_of_ne {i : Fin n} {p : Fin (n + 1)} (s : Fin (n + 1) → Bool) (h1 : (p : ℕ) ≠ i)
    (h2 : (p : ℕ) ≠ i + 1) : sw i s p = s p := by
  rw [sw, Equiv.swap_apply_of_ne_of_ne (fun h => h1 (by rw [h]; rfl))
    (fun h => h2 (by rw [h]; rfl))]

lemma up_sw (i : Fin n) (s : Fin (n + 1) → Bool) : up i (sw i s) ↔ dn i s := by
  rw [up, dn, sw_left, sw_right]; exact and_comm

lemma dn_sw (i : Fin n) (s : Fin (n + 1) → Bool) : dn i (sw i s) ↔ up i s := by
  rw [up, dn, sw_left, sw_right]; exact and_comm

lemma not_up_dn {i : Fin n} {s : Fin (n + 1) → Bool} (h : up i s) : ¬ dn i s := by
  rintro ⟨h1, -⟩; rw [h.1] at h1; exact Bool.noConfusion h1

/-- Exchanges at distance at least `2` commute and do not see one another. -/
lemma far {i j : Fin n} (h : (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) (s : Fin (n + 1) → Bool) :
    (up j (sw i s) ↔ up j s) ∧ (dn j (sw i s) ↔ dn j s) ∧ sw i (sw j s) = sw j (sw i s) := by
  have h1 : sw i s j.castSucc = s j.castSucc :=
    sw_of_ne s (by simp; omega) (by simp; omega)
  have h2 : sw i s j.succ = s j.succ := sw_of_ne s (by simp; omega) (by simp; omega)
  refine ⟨by rw [up, up, h1, h2], by rw [dn, dn, h1, h2], funext fun p => ?_⟩
  by_cases hp : (p : ℕ) = i ∨ (p : ℕ) = i + 1
  · have h3 : ∀ t, sw j t p = t p := fun t => sw_of_ne t (by omega) (by omega)
    rw [h3]
    rcases hp with hp | hp
    · obtain rfl : p = i.castSucc := Fin.ext hp
      rw [sw_left, sw_left, sw_of_ne s (by simp; omega) (by simp; omega)]
    · obtain rfl : p = i.succ := Fin.ext hp
      rw [sw_right, sw_right, sw_of_ne s (by simp; omega) (by simp; omega)]
  · push_neg at hp
    rw [sw_of_ne _ hp.1 hp.2]
    by_cases hq : (p : ℕ) = j ∨ (p : ℕ) = j + 1
    · rcases hq with hq | hq
      · obtain rfl : p = j.castSucc := Fin.ext hq
        rw [sw_left, sw_left, h2]
      · obtain rfl : p = j.succ := Fin.ext hq
        rw [sw_right, sw_right, h1]
    · push_neg at hq
      rw [sw_of_ne _ hq.1 hq.2, sw_of_ne _ hq.1 hq.2, sw_of_ne _ hp.1 hp.2]

/-- An exchange changes the weight by the simple root. -/
lemma wt_sw_up {i : Fin n} {s : Fin (n + 1) → Bool} (h : up i s) :
    wt s = wt (sw i s) + root (cartanA n) i := by
  funext j
  rw [Pi.add_apply, root, wt, wt, cartanA]
  obtain ⟨h1, h2⟩ := h
  by_cases e1 : (j : ℕ) = i
  · obtain rfl : j = i := Fin.ext e1
    rw [sw_left, sw_right, h1, h2, if_pos rfl]; rfl
  by_cases e2 : (j : ℕ) + 1 = i
  · have e3 : j.succ = i.castSucc := Fin.ext e2
    rw [if_neg e1, if_pos (Or.inl e2), sw_of_ne (p := j.castSucc) s (by simp; omega)
      (by simp; omega), e3, sw_left, h1, h2]
    simp; ring
  by_cases e4 : (i : ℕ) + 1 = j
  · have e3 : j.castSucc = i.succ := Fin.ext e4.symm
    rw [if_neg e1, if_pos (Or.inr e4), sw_of_ne (p := j.succ) s (by simp; omega)
      (by simp; omega), e3, sw_right, h1, h2]
    simp; ring
  · rw [if_neg e1, if_neg (by omega), sw_of_ne (p := j.castSucc) s (by simp; omega)
      (by simp; omega), sw_of_ne (p := j.succ) s (by simp; omega) (by simp; omega), add_zero]

lemma wt_sw_dn {i : Fin n} {s : Fin (n + 1) → Bool} (h : dn i s) :
    wt s = wt (sw i s) - root (cartanA n) i := by
  have h1 := wt_sw_up ((up_sw i s).mpr h)
  rw [sw_sw] at h1
  rw [h1, add_sub_cancel_right]

variable (A : Type*) [CommRing A]

/-- `φ ↦ (s ↦ φ(s ∘ (i  i+1)) if c(s))`. -/
def hop (c : (Fin (n + 1) → Bool) → Prop) [DecidablePred c] (i : Fin n) :
    Module.End A ((Fin (n + 1) → Bool) → A) where
  toFun φ s := if c s then φ (sw i s) else 0
  map_add' φ ψ := by funext s; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' r φ := by funext s; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

/-- Restriction of functions to the maps of weight `μ`. -/
def wtP (μ : Fin n → ℤ) : Module.End A ((Fin (n + 1) → Bool) → A) where
  toFun φ s := if wt s = μ then φ s else 0
  map_add' φ ψ := by funext s; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' r φ := by funext s; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

variable {A}

lemma hop_apply (c : (Fin (n + 1) → Bool) → Prop) [DecidablePred c] (i : Fin n)
    (φ : (Fin (n + 1) → Bool) → A) (s) : hop A c i φ s = if c s then φ (sw i s) else 0 := rfl

lemma wtP_apply (μ : Fin n → ℤ) (φ : (Fin (n + 1) → Bool) → A) (s) :
    wtP A μ φ s = if wt s = μ then φ s else 0 := rfl

/-- The Serre relations for the exchanges: `x_i² = 0`, `x_i x_j x_i = 0` for neighbours, and distant
exchanges commute. -/
lemma hop_serre (c : Fin n → (Fin (n + 1) → Bool) → Prop) [∀ i, DecidablePred (c i)]
    (hsq : ∀ i s, c i s → ¬ c i (sw i s))
    (hbr : ∀ (i j : Fin n) s, ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) → c i s → c j (sw i s) →
      ¬ c i (sw j (sw i s)))
    (hfar : ∀ (i j : Fin n) s, ((i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) → (c j (sw i s) ↔ c j s))
    (q : Aˣ) {i j : Fin n} (hij : i ≠ j) :
    serre q (1 - cartanA n i j).toNat (hop A (c i) i) (hop A (c j) j) = 0 := by
  have hij' : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
  rw [cartanA, if_neg hij']
  by_cases h : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
  · rw [if_pos h]
    change serre q 2 _ _ = 0
    rw [serre_two_eq]
    have h2 : hop A (c i) i * hop A (c i) i = 0 := LinearMap.ext fun φ => funext fun s => by
      rw [Module.End.mul_apply, hop_apply, hop_apply]
      split_ifs with h1 h2
      · exact absurd h2 (hsq i s h1)
      · rfl
      · rfl
    have h3 : hop A (c i) i * hop A (c j) j * hop A (c i) i = 0 :=
      LinearMap.ext fun φ => funext fun s => by
        rw [Module.End.mul_apply, Module.End.mul_apply, hop_apply, hop_apply, hop_apply]
        split_ifs with h1 h2 h3
        · exact absurd h3 (hbr i j s h h1 h2)
        · rfl
        · rfl
        · rfl
    rw [h3, h2, mul_assoc, h2]; simp
  · rw [if_neg h]
    change serre q 1 _ _ = 0
    rw [serre_one_eq, sub_eq_zero]
    have hf : (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i := by omega
    refine LinearMap.ext fun φ => funext fun s => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, hop_apply, hop_apply, hop_apply, hop_apply]
    simp only [hfar i j s hf, hfar j i s hf.symm, (far hf s).2.2]
    split_ifs <;> rfl

/-- **The Fock module** of `U_q(𝔰𝔩_{n+1})`, over any commutative ring and for any unit `q`. -/
def fock (n : ℕ) (q : Aˣ) :
    QWt q (cartanA n) (fun _ => 1) (Module.End A ((Fin (n + 1) → Bool) → A)) where
  E i := hop A (up i) i
  F i := hop A (dn i) i
  S := Finset.univ.image wt
  P := wtP A
  P_mul μ ν := LinearMap.ext fun φ => funext fun s => by
    rw [Module.End.mul_apply, wtP_apply, wtP_apply]
    by_cases h : μ = ν
    · subst h; rw [if_pos rfl, wtP_apply]; split_ifs <;> rfl
    · rw [if_neg h]
      split_ifs with h1 h2
      · exact absurd (h1.symm.trans h2) h
      · rfl
      · rfl
  P_sum := LinearMap.ext fun φ => funext fun s => by
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_congr rfl fun μ _ => wtP_apply μ φ s,
      Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ s))]
    rfl
  E_P i μ := LinearMap.ext fun φ => funext fun s => by
    rw [Module.End.mul_apply, Module.End.mul_apply, hop_apply, wtP_apply, wtP_apply, hop_apply]
    by_cases h : up i s
    · rw [if_pos h, if_pos h, wt_sw_up h]
      simp only [add_left_inj]
    · rw [if_neg h, if_neg h, ite_self]
  F_P i μ := LinearMap.ext fun φ => funext fun s => by
    rw [Module.End.mul_apply, Module.End.mul_apply, hop_apply, wtP_apply, wtP_apply, hop_apply]
    by_cases h : dn i s
    · rw [if_pos h, if_pos h, wt_sw_dn h]
      simp only [sub_left_inj]
    · rw [if_neg h, if_neg h, ite_self]
  EF i j μ := LinearMap.ext fun φ => funext fun s => by
    have e : ((hop A (up i) i * hop A (dn j) j - hop A (dn j) j * hop A (up i) i) * wtP A μ) φ s
        = (if up i s then (if dn j (sw i s) then wtP A μ φ (sw j (sw i s)) else 0) else 0)
          - (if dn j s then (if up i (sw j s) then wtP A μ φ (sw i (sw j s)) else 0) else 0) := rfl
    rw [e]
    by_cases hij : i = j
    · subst hij
      rw [if_pos rfl]
      simp only [sw_sw, dn_sw, up_sw]
      rw [LinearMap.smul_apply, Pi.smul_apply, wtP_apply]
      by_cases hμ : wt s = μ
      · rw [if_pos hμ, ← hμ, wt, pow_one]
        cases h1 : s i.castSucc <;> cases h2 : s i.succ <;>
          simp [up, dn, h1, h2, qIntZ]
      · rw [if_neg hμ]; simp
    · rw [if_neg hij]
      have hij' : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
      by_cases h : (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i
      · simp only [(far h s).2.1, (far h.symm s).1, (far h s).2.2]
        rw [LinearMap.zero_apply, Pi.zero_apply]
        split_ifs <;> simp
      · have h1 : up i s → ¬ dn j (sw i s) := by
          rintro ⟨h1, h2⟩ ⟨h3, h4⟩
          rcases (show (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i by omega) with h5 | h5
          · have e3 : j.castSucc = i.succ := Fin.ext h5.symm
            rw [e3, sw_right, h1] at h3; exact Bool.noConfusion h3
          · have e3 : j.succ = i.castSucc := Fin.ext h5
            rw [e3, sw_left, h2] at h4; exact Bool.noConfusion h4
        have h2 : dn j s → ¬ up i (sw j s) := by
          rintro ⟨h1, h2⟩ ⟨h3, h4⟩
          rcases (show (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i by omega) with h5 | h5
          · have e3 : i.succ = j.castSucc := Fin.ext h5
            rw [e3, sw_left, h2] at h4; exact Bool.noConfusion h4
          · have e3 : i.castSucc = j.succ := Fin.ext h5.symm
            rw [e3, sw_right, h1] at h3; exact Bool.noConfusion h3
        rw [LinearMap.zero_apply, Pi.zero_apply]
        split_ifs with h3 h4 h5 h6 <;> simp_all
  serre_E i j hij := by
    refine hop_serre up (fun i s h h' => not_up_dn h ((up_sw i s).mp h')) (fun i j s h h1 h2 h3 => ?_)
      (fun i j s h => (far h s).1) _ hij
    rcases h with h | h
    · have e3 : j.castSucc = i.succ := Fin.ext h.symm
      have h4 := h3.1
      rw [sw_of_ne _ (by simp; omega) (by simp; omega), sw_left, h1.2] at h4
      exact Bool.noConfusion h4
    · have e3 : j.succ = i.castSucc := Fin.ext h
      have h4 := h3.2
      rw [sw_of_ne _ (by simp; omega) (by simp; omega), sw_right, h1.1] at h4
      exact Bool.noConfusion h4
  serre_F i j hij := by
    refine hop_serre dn (fun i s h h' => not_up_dn ((dn_sw i s).mp h') h) (fun i j s h h1 h2 h3 => ?_)
      (fun i j s h => (far h s).2.1) _ hij
    rcases h with h | h
    · have h4 := h3.1
      rw [sw_of_ne _ (by simp; omega) (by simp; omega), sw_left, h1.2] at h4
      exact Bool.noConfusion h4
    · have h4 := h3.2
      rw [sw_of_ne _ (by simp; omega) (by simp; omega), sw_right, h1.1] at h4
      exact Bool.noConfusion h4

/-- The indicator function of `(1, …, 1, 0, …, 0)`, with `r` ones. -/
def fundVec (A : Type*) [CommRing A] (n r : ℕ) : (Fin (n + 1) → Bool) → A :=
  Pi.single (fun p => decide ((p : ℕ) < r)) 1

lemma fundVec_ne_zero [Nontrivial A] (r : ℕ) : fundVec A n r ≠ 0 := fun h => by
  have := congrFun h (fun p => decide ((p : ℕ) < r))
  rw [fundVec, Pi.single_eq_same] at this
  exact one_ne_zero this

lemma fock_E_fundVec (q : Aˣ) (r : ℕ) (i : Fin n) : (fock n q).E i (fundVec A n r) = 0 := by
  funext s
  change (if up i s then fundVec A n r (sw i s) else 0) = 0
  split_ifs with h
  · refine Pi.single_eq_of_ne (fun h1 => ?_) _
    have h2 := congrFun h1 i.castSucc
    have h3 := congrFun h1 i.succ
    rw [sw_left, h.2] at h2
    rw [sw_right, h.1] at h3
    simp at h2 h3
    omega
  · rfl

lemma fock_P_fundVec (q : Aˣ) (r : ℕ) :
    (fock n q).P (wt fun p : Fin (n + 1) => decide ((p : ℕ) < r)) (fundVec A n r)
      = fundVec A n r := by
  funext s
  change (if _ then fundVec A n r s else 0) = _
  split_ifs with h
  · rfl
  · have h1 : s ≠ fun p : Fin (n + 1) => decide ((p : ℕ) < r) := fun h1 => h (congrArg wt h1)
    rw [fundVec, Pi.single_eq_of_ne h1]

/-- The weight of `(1, …, 1, 0, …, 0)` with `j + 1` ones is the fundamental weight `ω_j`. -/
lemma wt_fund (j : Fin n) :
    (wt fun p : Fin (n + 1) => decide ((p : ℕ) < (j : ℕ) + 1)) = Pi.single j 1 := by
  funext i
  rw [wt]
  by_cases h : i = j
  · subst h; rw [Pi.single_eq_same]; simp
  · rw [Pi.single_eq_of_ne h]
    have h' : (i : ℕ) ≠ j := fun h' => h (Fin.ext h')
    by_cases h1 : (i : ℕ) < j
    · simp [show (i : ℕ) < j + 1 by omega, h1]
    · simp [show ¬ (i : ℕ) < j + 1 by omega, h1]

end Fock

section Existence

variable {K : Type u} [CommRing K] [Nontrivial K] (q : Kˣ)

/-- A tensor product of vectors killed by all `E_i` is killed by all `E_i`, and weights add. -/
lemma tensor_primitive {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
    {A : Type*} [CommRing A] {q : Aˣ} {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N]
    [Module A N] {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
    (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1) {μ ν : I → ℤ} {v : M} {w : N}
    (hv : ρ.P μ v = v) (hw : σ.P ν w = w) (hvE : ∀ i, ρ.E i v = 0) (hwE : ∀ i, σ.E i w = 0) :
    (ρ.tensor σ hs hd hl).P (μ + ν) (v ⊗ₜ w) = v ⊗ₜ w ∧
      ∀ i, (ρ.tensor σ hs hd hl).E i (v ⊗ₜ w) = 0 := by
  let Φ := Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (M := M) (N := N)
  constructor
  · have h1 := congrArg (fun T => Φ T (v ⊗ₜ w)) (tP_mul' ρ σ (μ + ν) μ ν)
    rw [if_pos rfl] at h1
    have h2 : Φ (ρ.P μ ⊗ₜ σ.P ν) (v ⊗ₜ w) = v ⊗ₜ w := by
      change ρ.P μ v ⊗ₜ σ.P ν w = _
      rw [hv, hw]
    try dsimp only at h1
    rw [map_mul, Module.End.mul_apply, h2] at h1
    exact h1
  · intro i
    change Φ (tE ρ σ i) (v ⊗ₜ w) = 0
    rw [tE, map_add, LinearMap.add_apply]
    change ρ.E i v ⊗ₜ σ.Kz i 1 w + v ⊗ₜ σ.E i w = 0
    rw [hvE, hwE, zero_tmul, tmul_zero, add_zero]

/-- **Existence of `L_q(λ)`** for `𝔰𝔩_{n+1}`: for every unit `q` of a nontrivial commutative ring and
every dominant weight there is a finitely generated nonzero module with this highest weight. -/
theorem exists_highest {n : ℕ} (lam : Fin n → ℕ) :
    ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module K V) (_ : Module.Finite K V)
      (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End K V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v := by
  -- first a vector killed by all `E_i`, in a tensor product of Fock modules
  have key : ∀ (m : ℕ) (lam : Fin n → ℕ), ∑ i, lam i = m →
      ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module K V) (_ : Module.Finite K V)
        (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End K V)) (v : V),
        v ≠ 0 ∧ ρ.P (fun i => (lam i : ℤ)) v = v ∧ ∀ i, ρ.E i v = 0 := by
    intro m
    induction m with
    | zero =>
      intro lam h
      have h0 : ∀ i, lam i = 0 := fun i =>
        (Finset.sum_eq_zero_iff.mp h) i (Finset.mem_univ i)
      refine ⟨_, inferInstance, inferInstance, inferInstance, fock n q, fundVec K n 0,
        fundVec_ne_zero 0, ?_, fock_E_fundVec q 0⟩
      have h1 := fock_P_fundVec (A := K) (n := n) q 0
      have h2 : (wt fun p : Fin (n + 1) => decide ((p : ℕ) < 0)) = fun i => (lam i : ℤ) := by
        funext i; rw [h0, wt]; simp
      rwa [h2] at h1
    | succ m ih =>
      intro lam h
      obtain ⟨j, hj⟩ : ∃ j, lam j ≠ 0 := by
        by_contra h1
        push_neg at h1
        rw [Finset.sum_eq_zero fun i _ => h1 i] at h
        omega
      obtain ⟨V, _, _, _, ρ, v, hv0, hv, hvE⟩ := ih (Function.update lam j (lam j - 1)) (by
        have h1 := Finset.sum_update_of_mem (Finset.mem_univ j) lam (lam j - 1)
        have h2 := Finset.add_sum_erase Finset.univ lam (Finset.mem_univ j)
        rw [Finset.sdiff_singleton_eq_erase] at h1
        omega)
      have h1 := fock_P_fundVec (A := K) (n := n) q (j + 1)
      rw [wt_fund] at h1
      obtain ⟨h2, h3⟩ := tensor_primitive cartanA_symm cartanA_diag cartanA_off hv h1 hvE
        (fock_E_fundVec q (j + 1))
      refine ⟨_, inferInstance, inferInstance, inferInstance, _, v ⊗ₜ fundVec K n (j + 1), ?_, ?_,
        h3⟩
      · intro h4
        let ψ : Module.Dual K ((Fin (n + 1) → Bool) → K) :=
          LinearMap.proj (R := K) (φ := fun _ : Fin (n + 1) → Bool => K)
            (fun p : Fin (n + 1) => decide ((p : ℕ) < j + 1))
        have hψ : ψ (fundVec K n (j + 1)) = 1 := by simp [ψ, fundVec]
        have h6 := congrArg (fun t => TensorProduct.rid K V (ψ.lTensor V t)) h4
        try dsimp only at h6
        rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, hψ, one_smul, map_zero, map_zero] at h6
        exact hv0 h6
      · have h7 : (fun i => (lam i : ℤ)) = (fun i => ((Function.update lam j (lam j - 1) i : ℕ) : ℤ))
            + Pi.single j 1 := ?_
        · rw [h7]; exact h2
        funext i
        rw [Pi.add_apply]
        by_cases hi : i = j
        · subst hi; rw [Function.update_self, Pi.single_eq_same]; omega
        · rw [Function.update_of_ne hi, Pi.single_eq_of_ne hi, add_zero]
  obtain ⟨V, _, _, _, ρ, v, hv0, hv, hvE⟩ := key _ lam rfl
  have hH := restrict_isHighest hv hvE
  have hfin : Module.Finite K (Submodule.span K (Set.range (ρ.word v))) :=
    Module.finite_def.mpr (hH.span ▸ Submodule.fg_span (finite_words hH.P_v (htA n) htA_pos))
  exact ⟨_, inferInstance, inferInstance, hfin, ρ.restrict (stable_span ρ hv hvE), _,
    fun h => hv0 (congrArg Subtype.val h), hH⟩

end Existence

end QWt

end QuantumWeight
