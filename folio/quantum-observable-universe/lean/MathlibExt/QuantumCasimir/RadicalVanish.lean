import MathlibExt.QuantumCasimir.Casimir
import MathlibExt.QuantumCasimir.LoweringVanish

/-!
# The radical of Lusztig's form acts by zero

Let the Cartan matrix be of finite type, in the form: for every word `w ≠ ∅` the weight
`β = ∑_{j ∈ w} α_j` has `β_i > 0` for some `i` (Vinberg's condition; for a positive definite form it
holds because `(β, β) > 0`). Let the `q_i − q_i⁻¹` and the quantum integers `[m]_{q_i}`, `m ≠ 0`, be
units.

**Theorem** (`fw_eq_zero`, `ew_eq_zero`). If `x` is in the radical of the form, then `F_x = 0` and
`E_x = 0` on every weight module with finitely many weights.

*Proof.* Let `x` be in the radical, of weight `−β`; induction on the length of the words. `L_i x` and
`R_i x` are in the radical, so `F_{L_i x} = F_{R_i x} = 0`, and `F_x` commutes with all `E_i` by `comm_fw`.
It lowers weights by `β`, and `β_i > 0` for some `i`. So `F_x = 0` by `eq_zero_of_comm`. ∎

The quantum Serre relations are not used. They are a consequence, since the Serre elements lie in the
radical.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Ch. 1, 3
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]

omit [Fintype I] in
/-- The condition on the radical can be checked on the class components. -/
lemma WordForm.induction_radical {N : Type*} [AddCommGroup N] [Module A N] {χ : I → I → Aˣ}
    (hχ : ∀ i j, χ i j = χ j i) (f : (List I →₀ A) →ₗ[A] N)
    (h : ∀ w, ∀ x ∈ G A w, (∀ z, form χ x z = 0) → f x = 0) :
    ∀ x, (∀ z, form χ x z = 0) → f x = 0 := by
  suffices H : ∀ (n : ℕ) (x : List I →₀ A), x.support.card = n → (∀ z, form χ x z = 0) → f x = 0
    from fun x => H _ x rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro x hn hx
    by_cases h0 : x = 0
    · rw [h0, map_zero]
    obtain ⟨w, hw⟩ := Finsupp.support_nonempty_iff.mpr h0
    have h1 : ∀ z, form χ (filt w x) z = 0 := by
      suffices h' : form χ (filt w x) = 0 from fun z => LinearMap.congr_fun h' z
      refine hom_ext fun u => ?_
      rw [form_symm χ hχ]
      change form χ (wd A u) (Finsupp.filter _ x) = 0
      rw [form_filter, form_symm χ hχ, hx, ite_self]
    have h2 : f (filt w x) = 0 := h w _ (filt_mem w x) h1
    have h3 : f (x - filt w x) = 0 := by
      refine ih _ ?_ _ rfl fun z => by rw [map_sub, LinearMap.sub_apply, hx, h1, sub_zero]
      rw [← hn]
      refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨fun u hu => ?_, fun h => ?_⟩)
      · rw [Finsupp.mem_support_iff] at hu ⊢
        intro hu'
        refine hu ?_
        change x u - Finsupp.filter _ x u = 0
        rw [Finsupp.filter_apply, hu', ite_self, sub_zero]
      · rw [← h, Finsupp.mem_support_iff] at hw
        refine hw ?_
        change x w - Finsupp.filter _ x w = 0
        rw [Finsupp.filter_apply, if_pos (List.Perm.refl w), sub_self]
    rw [map_sub, h2, sub_zero] at h3
    exact h3

namespace QPre

variable (ρ : QPre q a d 𝓔) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
  (ha : ∀ i, a i i = 2) (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m))
  (hδ : ∀ i, IsUnit (dl q d i)) (hfin : ∀ w : List I, w ≠ [] → ∃ i, 0 < rt a w i)
  {N : ℕ} (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.ew x = 0)
  (hN' : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0)
include hs ha hU hδ hfin hN hN'

/-- **The radical acts by `0`, through the `F_i`.** -/
theorem fw_eq_zero : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.fw x = 0 := by
  have hχ := bichar_symm q hs
  have hF : ∀ i, ρ.F i ^ N = 0 := fun i => by
    have h := hN' N le_rfl (wd A (List.replicate N i))
      (by simpa using wd_len (A := A) (List.replicate N i))
    rwa [fw_wd, List.map_replicate, List.prod_replicate] at h
  have hE : ∀ i, ρ.E i ^ N = 0 := fun i => by
    have h := hN N le_rfl (wd A (List.replicate N i))
      (by simpa using wd_len (A := A) (List.replicate N i))
    rwa [ew_wd, List.reverse_replicate, List.map_replicate, List.prod_replicate] at h
  refine induction_radical hχ ρ.fw ?_
  suffices H : ∀ (n : ℕ) (w : List I), w.length = n → ∀ x ∈ G A w,
      (∀ z, form (bichar q a d) x z = 0) → ρ.fw x = 0 from fun w => H _ w rfl
  intro n
  induction n with
  | zero =>
    intro w hw x hx h0
    obtain rfl := List.length_eq_zero_iff.mp hw
    have h1 : x = eps x • wd A [] :=
      eq_of_words (f := LinearMap.id) (g := (LinearMap.toSpanSingleton A _ (wd A [])) ∘ₗ eps)
        (fun u hu => by rw [List.perm_nil.mp hu]; simp) hx
    rw [h1, ← form_nil_symm (bichar q a d), h0, zero_smul, map_zero]
  | succ n ih =>
    intro w hw x hx h0
    have hc : ∀ i, ρ.fw (lD (bichar q a d) i x) = 0 ∧ ρ.fw (rD (bichar q a d) i x) = 0 := by
      intro i
      by_cases hi : i ∈ w
      · have h1 := List.perm_cons_erase hi
        have h2 : (w.erase i).length = n := by rw [List.length_erase_of_mem hi, hw]; rfl
        rw [G_perm h1] at hx
        exact ⟨ih _ h2 _ (lD_mem _ hx) fun z => by rw [← form_cons_right _ hχ, h0],
          ih _ h2 _ (rD_mem _ hx) fun z => by rw [← form_snoc_right _ hχ, h0]⟩
      · rw [lD_eq_zero _ hi hx, rD_eq_zero _ hi hx, map_zero]; exact ⟨rfl, rfl⟩
    obtain ⟨i, hi⟩ := hfin w (by rintro rfl; simp at hw)
    refine ρ.eq_zero_of_comm ha hU (hE i) (hF i) hi (fun μ => ρ.fw_P hx μ) ?_
    refine ρ.ext_P fun μ => ?_
    have h1 := ρ.comm_fw ha i hx μ
    rw [(hc i).1, (hc i).2, smul_zero, smul_zero, sub_zero, zero_mul] at h1
    have h2 := (hδ i).smul_eq_zero.mp h1
    rw [sub_mul, sub_eq_zero] at h2
    exact h2.symm

/-- **The radical acts by `0`, through the `E_i`.** -/
theorem ew_eq_zero : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.ew x = 0 := fun x hx => by
  have h := ρ.op.fw_eq_zero hs ha hU hδ hfin
    (fun n hn x hx => by rw [op_ew, hN' n hn x hx, MulOpposite.op_zero])
    (fun n hn x hx => by rw [op_fw, hN n hn x hx, MulOpposite.op_zero]) x hx
  rw [op_fw] at h
  exact MulOpposite.op_injective h

end QPre

end QuantumWeight
