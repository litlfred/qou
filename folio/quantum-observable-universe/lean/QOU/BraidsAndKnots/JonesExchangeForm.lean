import QOU.BraidsAndKnots.ColouredLinking
import Mathlib.Data.Fintype.Pi
import Mathlib.GroupTheory.Perm.Fin

/-!
# Jones 1985, Theorem 7: closed braids which are not closures of `U s⁻¹ V s`

Let `s` be the last generator of the braid group on `n + 1` strands and let `U`, `V` be braids on
the first `n` strands. The strands at the places `n` and `n + 1` cross twice in `U s⁻¹ V s`, once in
`s` and once in `s⁻¹`. So, if the closure has `n + 1` components, two of them have linking number
zero (`colLink_exchange`). A pure braid in which every two strands have positive linking number, for
example a power of the full twist, therefore has a closure which is not the closure of any
`U s⁻¹ V s` (`close_ne_exchange`), and the powers have different closures (`jones_theorem_7`).

Closures are taken up to the Markov moves (`BraidClosure`).
-/

namespace QOU.LinkCarrier

open Finset

/-- The weight on three colours which counts the crossings between the colours `0` and `1`. -/
def pairWeight (x y : Fin 3) : ℤ := if (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) then 1 else 0

theorem isColourWeight_pairWeight : IsColourWeight pairWeight where
  symm := by decide
  diag := by decide

theorem pairWeight_nonneg (x y : Fin 3) : 0 ≤ pairWeight x y := by revert x y; decide

/-- The linking number of the strands of colour `0` with those of colour `1`, counted twice. -/
abbrev pairLink {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Fin 3) : ℤ := colLink isColourWeight_pairWeight b f

/-- The colours after the braid `b`, for three colours. -/
abbrev moved {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Fin 3) : Fin (m + 1) → Fin 3 :=
  colours isColourWeight_pairWeight b f

/-- The braid `U s⁻¹ V s`, for `U`, `V` on the first strands and `s` the last generator. -/
def exchange {k : ℕ} (U V : Braid k) : Braid (k + 1) := stab k U * (σlast k)⁻¹ * stab k V * σlast k

theorem pairLink_eq_zero {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Fin 3) (h : (∀ i, f i ≠ 0) ∨ ∀ i, f i ≠ 1) :
    pairLink b f = 0 := by
  refine (range_colours_and_colLink _ b f).2 fun i j => ?_
  rw [pairWeight, if_neg]
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> rcases h with h | h
  exacts [h _ h1, h _ h2, h _ h2, h _ h1]

/-- When the last strand has colour `1`, the strand before it colour `0`, all other strands colour
`2`, and `U s⁻¹ V s` keeps the colours, the crossings between the colours `0` and `1` cancel. -/
theorem colLink_exchange {k : ℕ} (U V : Braid k) (g : Fin (k + 1) → Fin 3) (hg : ∀ i, g i ≠ 1) (h0 : g (Fin.last k) = 0)
    (h0' : ∀ i, i ≠ Fin.last k → g i ≠ 0) (hf : moved (exchange U V) (Fin.snoc g 1) = Fin.snoc g 1) :
    pairLink (exchange U V) (Fin.snoc g 1) = 0 := by
  have hw := isColourWeight_pairWeight
  -- the first `k + 1` colours after `s`, and after `V`
  set g₁ := Function.update g (Fin.last k) 1 with hg₁
  have hg₁0 : ∀ i, g₁ i ≠ 0 := fun i => by
    by_cases hi : i = Fin.last k
    · subst hi; rw [hg₁, Function.update_self]; decide
    · rw [hg₁, Function.update_of_ne hi]; exact h0' i hi
  set g₂ := moved V g₁ with hg₂
  have hr {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Fin 3) (i) : ∃ j, moved b f i = f j := by
    have : moved b f i ∈ Set.range f := (range_colours_and_colLink hw b f).1 ▸ Set.mem_range_self i
    obtain ⟨j, hj⟩ := this; exact ⟨j, hj.symm⟩
  have hr' {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Fin 3) (i) : ∃ j, f i = moved b f j := by
    have : f i ∈ Set.range (moved b f) := (range_colours_and_colLink hw b f).1 ▸ Set.mem_range_self i
    obtain ⟨j, hj⟩ := this; exact ⟨j, hj.symm⟩
  set g₃ := Function.update g₂ (Fin.last k) 0 with hg₃
  have key : colAct hw (k + 1) (exchange U V) (Fin.snoc g 1, 0)
      = (Fin.snoc (moved U g₃) (g₂ (Fin.last k)), 1 - pairWeight (g₂ (Fin.last k)) 0 + pairLink U g₃) := by
    rw [exchange, map_mul, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
      colAct_σlast, h0, colAct_stab, colAct_apply hw V, colAct_σlast_inv, colAct_stab, colAct_apply hw U]
    refine Prod.ext rfl ?_
    have hV : pairLink V g₁ = 0 := pairLink_eq_zero V g₁ (Or.inl hg₁0)
    change 0 + pairWeight 0 1 + pairLink V g₁ - _ + _ = _
    rw [hV, show pairWeight 0 1 = 1 by decide]; ring_nf; rfl
  have hfix : (Fin.snoc (moved U g₃) (g₂ (Fin.last k)) : Fin (k + 2) → Fin 3) = Fin.snoc g 1 :=
    (congrArg Prod.fst key).symm.trans hf
  have h1 : g₂ (Fin.last k) = 1 := by simpa using congrFun hfix (Fin.last _)
  have hU : moved U g₃ = g := by
    funext i; simpa using congrFun hfix i.castSucc
  have h3 : ∀ i, g₃ i ≠ 1 := fun i hi => by
    obtain ⟨j, hj⟩ := hr' U g₃ i
    exact hg j (by rw [← hU, ← hj, hi])
  refine (congrArg Prod.snd key).trans ?_
  dsimp only
  rw [h1, pairLink_eq_zero U g₃ (Or.inr h3)]; decide

/-- **A pure braid with nonzero linking numbers is not Markov equivalent to a braid `U s⁻¹ V s`.**
Here `b` is a braid on `k + 2` strands which keeps every colouring, and in which the strands of
colour `0` have a nonzero total linking number with those of colour `1` for every colouring that
uses both colours. -/
theorem close_ne_exchange {k : ℕ} {b : Braid (k + 1)} (hpure : ∀ f, moved b f = f)
    (hlink : ∀ f, 0 ∈ Set.range f → 1 ∈ Set.range f → pairLink b f ≠ 0) (U V : Braid k) :
    close ⟨k + 1, b⟩ ≠ close ⟨k + 1, exchange U V⟩ := by
  intro h
  obtain ⟨e, he⟩ := exists_equiv_of_close_eq isColourWeight_pairWeight h
  -- every colouring is fixed by `U s⁻¹ V s`, by counting
  have hall : ∀ f, moved (exchange U V) f = f := by
    let i : (Fin (k + 2) → Fin 3) → (Fin (k + 2) → Fin 3) := fun f => (e ⟨f, hpure f⟩).1
    have hi : Function.Injective i := fun f f' hff => by
      have := e.injective (Subtype.ext hff); exact congrArg Subtype.val this
    intro f
    obtain ⟨f', rfl⟩ := (Finite.injective_iff_surjective.1 hi) f
    exact (e ⟨f', hpure f'⟩).2
  let g : Fin (k + 1) → Fin 3 := Function.update (fun _ => 2) (Fin.last k) 0
  have hg0 : g (Fin.last k) = 0 := Function.update_self _ _ _
  have hg2 : ∀ i, i ≠ Fin.last k → g i = 2 := fun i hi => Function.update_of_ne hi _ _
  have h0 : pairLink (exchange U V) (Fin.snoc g 1) = 0 := by
    refine colLink_exchange U V g (fun i => ?_) hg0 (fun i hi => by rw [hg2 i hi]; decide) (hall _)
    by_cases hi : i = Fin.last k
    · rw [hi, hg0]; decide
    · rw [hg2 i hi]; decide
  let F : FixedColouring isColourWeight_pairWeight (⟨k + 1, exchange U V⟩ : AnyBraid) := ⟨Fin.snoc g 1, hall _⟩
  obtain ⟨h1, h2⟩ := he (e.symm F)
  rw [e.apply_symm_apply] at h1 h2
  refine hlink (e.symm F).1 (h2 ▸ ?_) (h2 ▸ ?_) (h1.symm.trans h0)
  · exact ⟨(Fin.last k).castSucc, by change (Fin.snoc g 1 : Fin (k + 2) → Fin 3) _ = 0; rw [Fin.snoc_castSucc, hg0]⟩
  · exact ⟨Fin.last _, by change (Fin.snoc g 1 : Fin (k + 2) → Fin 3) _ = 1; rw [Fin.snoc_last]⟩

/-! ## The full twist -/

/-- The braid `σ₀ σ₁ ⋯`, in which the last strand crosses all others. -/
def rotBraid : (m : ℕ) → Braid m
  | 0 => 1
  | m + 1 => stab m (rotBraid m) * σlast m

theorem colAct_rotBraid {Γ A : Type*} [AddCommGroup A] {w : Γ → Γ → A} (hw : IsColourWeight w) :
    ∀ (m : ℕ) (f : Fin (m + 1) → Γ) (z : A), colAct hw m (rotBraid m) (f, z)
      = (f ∘ (finRotate (m + 1)).symm, z + ∑ i : Fin m, w (f i.castSucc) (f (Fin.last m)))
  | 0, f, z => by
    simp only [rotBraid, map_one, Equiv.Perm.one_apply, univ_eq_empty, sum_empty, add_zero]
    refine Prod.ext (funext fun x => congrArg f (Subsingleton.elim (α := Fin 1) _ _)) rfl
  | m + 1, f, z => by
    have hf : f = Fin.snoc (Fin.init f) (f (Fin.last _)) := (Fin.snoc_init_self f).symm
    have hrot (n : ℕ) (g : Fin (n + 1) → Γ) :
        g ∘ (finRotate (n + 1)).symm = Fin.cons (g (Fin.last n)) (Fin.init g) := by
      have h := Fin.snoc_eq_cons_rotate (Fin.init g) (g (Fin.last n))
      rw [Fin.snoc_init_self] at h
      funext x
      conv_lhs => rw [h]
      simp
    rw [rotBraid, map_mul, Equiv.Perm.mul_apply]
    conv_lhs => rw [hf]
    rw [colAct_σlast, colAct_stab, colAct_rotBraid hw m, hrot, hrot]
    refine Prod.ext ?_ ?_
    · dsimp only
      rw [Function.update_self, Fin.init_update_last, ← Fin.cons_snoc_eq_snoc_cons]
      congr 1
      exact Fin.snoc_init_self (Fin.init f)
    · dsimp only
      rw [Function.update_self, Fin.sum_univ_castSucc, add_assoc, add_comm (w _ _)]
      refine congrArg (z + ·) (congrArg₂ (· + ·) (sum_congr rfl fun i _ => ?_) rfl)
      rw [Function.update_of_ne (Fin.castSucc_lt_last i).ne]; rfl

/-- The full twist: the first power of `rotBraid` which is a pure braid. -/
noncomputable def fullTwist (m : ℕ) : Braid m := rotBraid m ^ orderOf (finRotate (m + 1)).symm

theorem moved_rotBraid_pow {m : ℕ} (f : Fin (m + 1) → Fin 3) (j : ℕ) :
    moved (rotBraid m ^ j) f = f ∘ ((finRotate (m + 1)).symm ^ j : Equiv.Perm _) := by
  induction j with
  | zero => simp [moved, colours]
  | succ j ih =>
    rw [pow_succ', moved, colours_mul, show colours _ (rotBraid m ^ j) f = _ from ih, colours, colAct_rotBraid,
      pow_succ]
    rfl

theorem pairLink_rotBraid_pow {m : ℕ} (f : Fin (m + 1) → Fin 3) (N : ℕ) : pairLink (rotBraid m ^ N) f
    = ∑ j ∈ range N, ∑ i : Fin m, pairWeight (f (((finRotate (m + 1)).symm ^ j : Equiv.Perm _) i.castSucc))
      (f (((finRotate (m + 1)).symm ^ j : Equiv.Perm _) (Fin.last m))) := by
  induction N with
  | zero => simp [colLink]
  | succ N ih =>
    rw [pow_succ', pairLink, colLink_mul, sum_range_succ, show colLink _ (rotBraid m ^ N) f = _ from ih,
      show colours _ (rotBraid m ^ N) f = _ from moved_rotBraid_pow f N, colLink, colAct_rotBraid, zero_add]
    rfl

theorem moved_fullTwist {m : ℕ} (f : Fin (m + 1) → Fin 3) : moved (fullTwist m) f = f := by
  rw [fullTwist, moved_rotBraid_pow, pow_orderOf_eq_one]; rfl

theorem pairLink_fullTwist_pos {k : ℕ} {f : Fin (k + 2) → Fin 3} (h0 : 0 ∈ Set.range f) (h1 : 1 ∈ Set.range f) :
    0 < pairLink (fullTwist (k + 1)) f := by
  obtain ⟨a, ha⟩ := h0
  obtain ⟨b, hb⟩ := h1
  set r : Equiv.Perm (Fin (k + 2)) := (finRotate (k + 2)).symm with hr
  have hc : r.IsCycle := isCycle_finRotate.inv
  have hs (x) : r x ≠ x := by
    have : x ∈ (finRotate (k + 2)).support := by rw [support_finRotate]; exact mem_univ x
    rw [← Equiv.Perm.support_inv] at this
    exact Equiv.Perm.mem_support.1 this
  obtain ⟨j, hj⟩ := hc.exists_pow_eq (hs (Fin.last _)) (hs a)
  rw [fullTwist, pairLink_rotBraid_pow]
  refine sum_pos' (fun _ _ => sum_nonneg fun _ _ => pairWeight_nonneg _ _)
    ⟨j % orderOf r, mem_range.2 (Nat.mod_lt _ (orderOf_pos r)), ?_⟩
  rw [← hr, pow_mod_orderOf, hj, ha]
  have hne : (r ^ j)⁻¹ b ≠ Fin.last _ := fun h => by
    rw [Equiv.Perm.inv_eq_iff_eq, hj] at h
    rw [h, ha] at hb; exact absurd hb (by decide)
  obtain ⟨i, hi⟩ := Fin.exists_castSucc_eq.2 hne
  refine sum_pos' (fun _ _ => pairWeight_nonneg _ _) ⟨i, mem_univ i, ?_⟩
  rw [hi, Equiv.Perm.inv_def, Equiv.apply_symm_apply, hb]; decide

theorem moved_pow {m : ℕ} {b : Braid m} (hb : ∀ f, moved b f = f) (r : ℕ) (f : Fin (m + 1) → Fin 3) :
    moved (b ^ r) f = f := by
  induction r with
  | zero => simp [moved, colours]
  | succ r ih => rw [pow_succ', moved, colours_mul, show colours _ (b ^ r) f = f from ih]; exact hb f

theorem pairLink_pow {m : ℕ} {b : Braid m} (hb : ∀ f, moved b f = f) (r : ℕ) (f : Fin (m + 1) → Fin 3) :
    pairLink (b ^ r) f = r * pairLink b f := by
  induction r with
  | zero => simp [colLink]
  | succ r ih =>
    rw [pow_succ', pairLink, colLink_mul, show colLink _ (b ^ r) f = _ from ih,
      show colours _ (b ^ r) f = f from moved_pow hb r f]
    push_cast; ring

/-- The powers of a pure braid with positive linking numbers have different closures. -/
theorem close_pow_injective {k : ℕ} {b : Braid (k + 1)} (hb : ∀ f, moved b f = f)
    (hpos : ∀ f, 0 ∈ Set.range f → 1 ∈ Set.range f → 0 < pairLink b f) :
    Function.Injective fun r : ℕ => close ⟨k + 1, b ^ (r + 1)⟩ := by
  have hlt (r r' : ℕ) (hr : r < r') : close ⟨k + 1, b ^ (r + 1)⟩ ≠ close ⟨k + 1, b ^ (r' + 1)⟩ := by
    intro h
    obtain ⟨e, he⟩ := exists_equiv_of_close_eq isColourWeight_pairWeight h
    let S : Set (Fin (k + 2) → Fin 3) := {f | 0 ∈ Set.range f ∧ 1 ∈ Set.range f}
    have hS : S.Nonempty := ⟨Fin.cons 0 fun _ => 1, ⟨0, rfl⟩, ⟨1, rfl⟩⟩
    obtain ⟨f, hf, hmin⟩ := Set.exists_min_image S (pairLink b) S.toFinite hS
    obtain ⟨h1, h2⟩ := he ⟨f, moved_pow hb _ f⟩
    set g := (e ⟨f, moved_pow hb _ f⟩).1
    have hg : g ∈ S := ⟨h2 ▸ hf.1, h2 ▸ hf.2⟩
    have h1' : pairLink (b ^ (r' + 1)) g = pairLink (b ^ (r + 1)) f := h1
    rw [pairLink_pow hb, pairLink_pow hb] at h1'
    have h3 := hmin g hg
    have h4 := hpos g hg.1 hg.2
    have h5 : (r : ℤ) < r' := by exact_mod_cast hr
    push_cast at h1'
    nlinarith
  intro r r' h
  rcases lt_trichotomy r r' with hr | hr | hr
  · exact absurd h (hlt r r' hr)
  · exact hr
  · exact absurd h.symm (hlt r' r hr)

/-- **Jones 1985, Theorem 7**: for every `n ≥ 1` there are infinitely many closures of braids on
`n + 1` strands (here `n = k + 1`) which are not closures of braids `U s⁻¹ V s`, with `U`, `V` on
the first `n` strands and `s` the last generator.

Cited result: s0273-0979-1985-15304-2#theorem:7 (closed-braid form) -/
theorem jones_theorem_7 (k : ℕ) : Set.Infinite {c : BraidClosure | (∃ b : Braid (k + 1), c = close ⟨k + 1, b⟩) ∧
    ∀ U V : Braid k, c ≠ close ⟨k + 1, stab k U * (σlast k)⁻¹ * stab k V * σlast k⟩} := by
  have hb := moved_fullTwist (m := k + 1)
  refine Set.infinite_of_injective_forall_mem
    (close_pow_injective hb fun f h0 h1 => pairLink_fullTwist_pos h0 h1) fun r => ⟨⟨_, rfl⟩, fun U V => ?_⟩
  refine close_ne_exchange (moved_pow hb _) (fun f h0 h1 => ?_) U V
  rw [pairLink_pow hb]
  have := pairLink_fullTwist_pos h0 h1
  positivity

end QOU.LinkCarrier
