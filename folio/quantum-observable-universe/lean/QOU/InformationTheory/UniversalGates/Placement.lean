import QOU.InformationTheory.UniversalGates.Circuits
import QOU.InformationTheory.QubitPlacement

/-!
# Kernels placed on more wires

Placing a kernel on chosen wires respects products, Pauli strings and product states.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R] {k n : ℕ}

/-- Kernels on fewer wires compose before or after they are placed. -/
lemma placeKernel_kmul {σ : Fin k → Fin n} (hσ : Function.Injective σ)
    (κ κ' : BitVec k → BitVec k → R) :
    placeKernel σ (kmul κ κ') = kmul (placeKernel σ κ) (placeKernel σ κ') := by
  have hk : ∀ {m : ℕ} (ρ ρ' : BitVec m → BitVec m → R) (Φ : RealQState R m) (x : BitVec m),
      applyRealOp (kmul ρ ρ') Φ x = applyRealOp ρ (applyRealOp ρ' Φ) x := by
    intro m ρ ρ' Φ x
    simp only [applyRealOp, kmul, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _
  have hb : ∀ (ρ : BitVec n → BitVec n → R) (x y : BitVec n),
      applyRealOp ρ (basisState y) x = ρ x y := by
    intro ρ x y; simp [applyRealOp, basisState]
  funext x y
  rw [← hb (placeKernel σ (kmul κ κ')), ← hb (kmul _ _), hk, ← glueBits_self hσ x,
    applyRealOp_placeKernel hσ, applyRealOp_placeKernel hσ, hk]
  congr 1
  funext y'
  exact (applyRealOp_placeKernel hσ _ _ _ _).symm

lemma placeKernel_delta (σ : Fin k → Fin n) :
    (placeKernel σ fun x y => if x = y then 1 else 0 : BitVec n → BitVec n → R) =
      fun x y => if x = y then 1 else 0 := by
  funext x y
  unfold placeKernel
  have h : x = y ↔ (∀ j, (∀ i, σ i ≠ j) → x j = y j) ∧ x ∘ σ = y ∘ σ := by
    constructor
    · rintro rfl; exact ⟨fun _ _ => rfl, rfl⟩
    · rintro ⟨h1, h2⟩
      funext j
      by_cases hj : ∃ i, σ i = j
      · obtain ⟨i, rfl⟩ := hj; exact congrFun h2 i
      · push_neg at hj; exact h1 j hj
  rw [if_congr h rfl rfl, ite_and]

lemma pauli_swap (a b x y : BitVec n) :
    (pauli a b y x : R) = sdot a b * pauli a b x y := by
  simp only [pauli, sdot, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  cases x i <;> cases y i <;> cases a i <;> cases b i <;> simp [sgn]

lemma pauli_place {σ : Fin k → Fin n} (hσ : Function.Injective σ)
    {a b : BitVec n} (h : ∀ j, (∀ i, σ i ≠ j) → a j = false ∧ b j = false) :
    (pauli a b : BitVec n → BitVec n → R) = placeKernel σ (pauli (a ∘ σ) (b ∘ σ)) := by
  funext x y
  unfold placeKernel
  split_ifs with hxy
  · refine (Fintype.prod_of_injective σ hσ _ _ (fun j hj => ?_) fun i => rfl).symm
    have hj' : ∀ i, σ i ≠ j := fun i hi => hj ⟨i, hi⟩
    simp [(h j hj').1, (h j hj').2, hxy j hj', sgn]
  · push_neg at hxy
    obtain ⟨j, hj, hne⟩ := hxy
    exact Finset.prod_eq_zero (Finset.mem_univ j) (by simp [(h j hj).1, hne])

lemma exists_wires {l : ℕ} (hl : 2 ≤ l) (hln : l ≤ n) {i j : Fin n} (hij : i ≠ j) :
    ∃ σ : Fin l → Fin n, Function.Injective σ ∧ (∃ p, σ p = i) ∧ ∃ q, σ q = j := by
  let p : Fin l := ⟨0, by omega⟩
  let q : Fin l := ⟨1, by omega⟩
  let τ := Equiv.swap (Fin.castLE hln p) i
  let ρ := Equiv.swap (τ (Fin.castLE hln q)) j
  have hτ : τ (Fin.castLE hln p) = i := Equiv.swap_apply_left _ _
  refine ⟨fun x => ρ (τ (Fin.castLE hln x)),
    ρ.injective.comp (τ.injective.comp (Fin.castLE_injective hln)), ⟨p, ?_⟩, ⟨q, ?_⟩⟩
  · change ρ (τ (Fin.castLE hln p)) = i
    rw [hτ]
    refine Equiv.swap_apply_of_ne_of_ne (fun h => ?_) hij
    have := Fin.castLE_injective hln (τ.injective (hτ.trans h))
    simp [p, q] at this
  · exact Equiv.swap_apply_left _ _

/-- A real gate with extra wires is the real form of a complex gate with one extra wire less. -/
lemma encodeRealGate_real {r a : ℕ} (U : BitVec r → BitVec r → R) :
    encodeRealGate (m := r + a)
      (fun x y => ((placeKernel (Fin.castAdd a) U x y : R), (0 : R))) =
      placeKernel (Fin.castAdd (a + 1)) U := by
  funext z w
  have hi : ∀ z : BitVec (r + a + 1), initBits z ∘ Fin.castAdd a =
      z ∘ (Fin.castAdd (a + 1) : Fin r → Fin (r + (a + 1))) := fun z => by
    funext i; rfl
  have hc : (∀ j : Fin (r + (a + 1)), (∀ i, Fin.castAdd (a + 1) i ≠ j) → z j = w j) ↔
      z (Fin.last (r + a)) = w (Fin.last (r + a)) ∧
        ∀ j : Fin (r + a), (∀ i, Fin.castAdd a i ≠ j) → initBits z j = initBits w j := by
    constructor
    · refine fun h => ⟨h _ fun i hi => ?_, fun j hj => h _ fun i hi => hj i ?_⟩
      · have := congrArg Fin.val hi; simp at this; omega
      · have := congrArg Fin.val hi; exact Fin.ext (by simpa using this)
    · rintro ⟨h1, h2⟩ j hj
      induction j using Fin.lastCases with
      | last => exact h1
      | cast j => exact h2 j fun i hi => hj i (by rw [← hi]; rfl)
  change _ = if (∀ j : Fin (r + (a + 1)), (∀ i, Fin.castAdd (a + 1) i ≠ j) → z j = w j) then
    U (z ∘ Fin.castAdd (a + 1)) (w ∘ Fin.castAdd (a + 1)) else 0
  rw [if_congr hc rfl rfl]
  unfold encodeRealGate placeKernel
  simp only [hi]
  cases hz : z (Fin.last (r + a)) <;> cases hw : w (Fin.last (r + a)) <;> simp

lemma applyRealOp_tensor {r a : ℕ} (U : BitVec r → BitVec r → R) (ξ : RealQState R r)
    (Ψ : RealQState R a) :
    applyRealOp (placeKernel (Fin.castAdd a) U) (tensor ξ Ψ) = tensor (applyRealOp U ξ) Ψ := by
  have hσ := Fin.castAdd_injective r a
  funext x
  have h := applyRealOp_placeKernel hσ U (tensor ξ Ψ) x (x ∘ Fin.castAdd a)
  rw [glueBits_self hσ] at h
  rw [h]
  simp only [tensor, applyRealOp, Finset.sum_mul]
  refine Finset.sum_congr rfl fun y _ => ?_
  have h1 : (fun i => glueBits (Fin.castAdd a) x y (Fin.castAdd a i)) = y :=
    funext (glueBits_apply hσ x y)
  have h2 : (fun i => glueBits (Fin.castAdd a) x y (Fin.natAdd r i)) =
      fun i => x (Fin.natAdd r i) :=
    funext fun i => glueBits_off _ _ fun i' hi => by
      have := congrArg Fin.val hi; simp at this; omega
  rw [h1, h2, mul_assoc]; rfl

/-- The gates of the theorems are orthogonal. -/
lemma isOrthogonal_of_pair {g : RealGate R} (hg : IsOrthogonal g.kernel) {S : Bool → Bool → R}
    (hS : IsRealGate S) : ∀ g' ∈ ({g, oneGate S} : Set (RealGate R)), IsOrthogonal g'.kernel := by
  rintro g' (rfl | rfl)
  · exact hg
  · exact isOrthogonal_one hS

end QOU.InformationTheory.ToffoliHadamard.Universal
