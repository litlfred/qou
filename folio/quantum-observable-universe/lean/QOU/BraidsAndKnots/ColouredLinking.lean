import QOU.BraidsAndKnots.LinkCarrier
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Coloured linking numbers of a closed braid

Colour the strands of a braid at the top by a function `f : Fin (m + 1) → Γ`. A braid moves the
colours, and each crossing between colours `x`, `y` adds `± w x y`, where `w` is a symmetric
function to an abelian group with `w x x = 0`. This is an action of the braid group on pairs
(colouring, total), `colAct`. The colourings which a braid `b` fixes are the colourings of the
components of its closure, and the total is then `Σ w x y · lk(x, y)` over the pairs of colours,
with `lk(x, y)` the number of signed crossings between the components of colour `x` and those of
colour `y`.

`exists_equiv_of_close_eq`: two braids with the same closure up to the Markov moves have the same
coloured linking numbers: there is a bijection between the fixed colourings which keeps the total
and the set of colours used.
-/

namespace QOU.LinkCarrier

open Finset

variable {Γ A : Type*} [AddCommGroup A] (w : Γ → Γ → A)

/-- A symmetric function on pairs of colours which vanishes on the diagonal. -/
structure IsColourWeight : Prop where
  symm : ∀ x y, w x y = w y x
  diag : ∀ x, w x x = 0

variable {w} (hw : IsColourWeight w)

/-! ## The action -/

section Cross

variable {ι : Type*} [DecidableEq ι]

/-- The crossing of the strands at the places `a` and `b`: the colours change places and the total
grows by their weight. -/
def crossAt (a b : ι) : Equiv.Perm ((ι → Γ) × A) where
  toFun p := (p.1 ∘ Equiv.swap a b, p.2 + w (p.1 a) (p.1 b))
  invFun p := (p.1 ∘ Equiv.swap a b, p.2 - w (p.1 a) (p.1 b))
  left_inv p := by
    ext1
    · funext x; simp
    · simp [hw.symm (p.1 b)]
  right_inv p := by
    ext1
    · funext x; simp
    · simp [hw.symm (p.1 b)]

theorem crossAt_apply (a b : ι) (p : (ι → Γ) × A) :
    crossAt hw a b p = (p.1 ∘ Equiv.swap a b, p.2 + w (p.1 a) (p.1 b)) := rfl

theorem crossAt_braid {a b c : ι} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    crossAt hw a b * crossAt hw b c * crossAt hw a b = crossAt hw b c * crossAt hw a b * crossAt hw b c := by
  ext1 p
  simp only [Equiv.Perm.mul_apply, crossAt_apply, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right,
    Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm]
  ext1
  · funext x
    have h : Equiv.swap a b * Equiv.swap b c * Equiv.swap a b = Equiv.swap b c * Equiv.swap a b * Equiv.swap b c := by
      rw [Equiv.swap_mul_swap_mul_swap hab hac, Equiv.swap_comm a b, Equiv.swap_comm b c,
        Equiv.swap_mul_swap_mul_swap hbc.symm hac.symm, Equiv.swap_comm]
    exact congrArg p.1 (Equiv.congr_fun h x)
  · dsimp only; abel

theorem crossAt_comm {a b c d : ι} (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) :
    crossAt hw a b * crossAt hw c d = crossAt hw c d * crossAt hw a b := by
  ext1 p
  simp only [Equiv.Perm.mul_apply, crossAt_apply, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hac had,
    Equiv.swap_apply_of_ne_of_ne hbc hbd, Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm,
    Equiv.swap_apply_of_ne_of_ne had.symm hbd.symm]
  ext1
  · funext x
    have h : Equiv.swap c d * Equiv.swap a b = Equiv.swap a b * Equiv.swap c d := by
      refine Equiv.Perm.Disjoint.commute fun y => ?_
      by_cases h1 : y = a
      · subst h1; exact Or.inl (Equiv.swap_apply_of_ne_of_ne hac had)
      · by_cases h2 : y = b
        · subst h2; exact Or.inl (Equiv.swap_apply_of_ne_of_ne hbc hbd)
        · exact Or.inr (Equiv.swap_apply_of_ne_of_ne h1 h2)
    exact congrArg p.1 (Equiv.congr_fun h x)
  · dsimp only; abel

end Cross

/-- The action of braids on coloured strands with a running total. -/
def colAct (m : ℕ) : Braid m →* Equiv.Perm ((Fin (m + 1) → Γ) × A) :=
  lift (fun i => crossAt hw i.castSucc i.succ)
    (fun i j h => by
      have e : i.succ = j.castSucc := Fin.ext (by simpa using h)
      try dsimp only
      rw [e]
      exact crossAt_braid hw (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega))
    (fun i j h => crossAt_comm hw (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))

@[simp] theorem colAct_σ {m : ℕ} (i : Fin m) : colAct hw m (σ i) = crossAt hw i.castSucc i.succ := lift_σ _ _ _ _

theorem mem_closure_σ {m : ℕ} (b : Braid m) : b ∈ Subgroup.closure (Set.range (σ (m := m))) := by
  have : Subgroup.closure (Set.range (σ (m := m))) = ⊤ := PresentedGroup.closure_range_of _
  rw [this]; trivial

/-- The colours after the braid `b`. -/
def colours {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Γ) : Fin (m + 1) → Γ := (colAct hw m b (f, 0)).1

/-- The weighted crossing number of the braid `b` with the colours `f`. -/
def colLink {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Γ) : A := (colAct hw m b (f, 0)).2

theorem colAct_apply {m : ℕ} (b : Braid m) (f : Fin (m + 1) → Γ) (z : A) :
    colAct hw m b (f, z) = (colours hw b f, z + colLink hw b f) := by
  have key : ∀ (f : Fin (m + 1) → Γ) (z y : A),
      colAct hw m b (f, z + y) = ((colAct hw m b (f, z)).1, (colAct hw m b (f, z)).2 + y) := by
    induction mem_closure_σ b using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx; intro f z y
      rw [colAct_σ, crossAt_apply, crossAt_apply]
      exact Prod.ext rfl (by dsimp only; abel)
    | one => intro f z y; simp
    | mul a b _ _ ha hb =>
      intro f z y
      rw [map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hb, ha]
    | inv a _ ha =>
      intro f z y
      rw [map_inv, Equiv.Perm.inv_eq_iff_eq, ha, Prod.mk.eta, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  have h := key f 0 z
  rw [zero_add] at h
  rw [h, add_comm z]; rfl

theorem colours_mul {m : ℕ} (a b : Braid m) (f : Fin (m + 1) → Γ) :
    colours hw (a * b) f = colours hw a (colours hw b f) := by
  rw [colours, map_mul, Equiv.Perm.mul_apply, colAct_apply hw b, colAct_apply hw a]

theorem colLink_mul {m : ℕ} (a b : Braid m) (f : Fin (m + 1) → Γ) :
    colLink hw (a * b) f = colLink hw b f + colLink hw a (colours hw b f) := by
  rw [colLink, map_mul, Equiv.Perm.mul_apply, colAct_apply hw b, colAct_apply hw a, zero_add]

/-- A braid permutes the colours, and the total is zero when the colours in use have weight zero. -/
theorem range_colours_and_colLink {m : ℕ} (b : Braid m) : ∀ f : Fin (m + 1) → Γ,
    Set.range (colours hw b f) = Set.range f ∧ ((∀ i j, w (f i) (f j) = 0) → colLink hw b f = 0) := by
  have h1 : ∀ f : Fin (m + 1) → Γ, colours hw (1 : Braid m) f = f ∧ colLink hw (1 : Braid m) f = 0 := fun f => by
    simp [colours, colLink]
  induction mem_closure_σ b using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx; intro f
    rw [colours, colLink, colAct_σ, crossAt_apply]
    exact ⟨(Equiv.swap _ _).surjective.range_comp f, fun h => by simp [h]⟩
  | one => exact fun f => ⟨by rw [(h1 f).1], fun _ => (h1 f).2⟩
  | mul a b _ _ ha hb =>
    intro f
    refine ⟨by rw [colours_mul, (ha _).1, (hb f).1], fun h => ?_⟩
    rw [colLink_mul, (hb f).2 h, zero_add]
    refine (ha _).2 fun i j => ?_
    obtain ⟨i', hi⟩ := (hb f).1 ▸ Set.mem_range_self (f := colours hw b f) i
    obtain ⟨j', hj⟩ := (hb f).1 ▸ Set.mem_range_self (f := colours hw b f) j
    rw [← hi, ← hj]; exact h _ _
  | inv a _ ha =>
    intro f
    have e : colours hw a (colours hw a⁻¹ f) = f := by rw [← colours_mul, mul_inv_cancel, (h1 f).1]
    have hr : Set.range (colours hw a⁻¹ f) = Set.range f := by rw [← (ha _).1, e]
    refine ⟨hr, fun h => ?_⟩
    have h2 := colLink_mul hw a a⁻¹ f
    rw [mul_inv_cancel, (h1 f).2, (ha _).2 (fun i j => ?_), add_zero] at h2
    · exact h2.symm
    · obtain ⟨i', hi⟩ := hr ▸ Set.mem_range_self (f := colours hw a⁻¹ f) i
      obtain ⟨j', hj⟩ := hr ▸ Set.mem_range_self (f := colours hw a⁻¹ f) j
      rw [← hi, ← hj]; exact h _ _

/-! ## Stabilisation -/

theorem colAct_stab {m : ℕ} (b : Braid m) : ∀ (f : Fin (m + 1) → Γ) (c : Γ) (z : A),
    colAct hw (m + 1) (stab m b) (Fin.snoc f c, z)
      = (Fin.snoc (colAct hw m b (f, z)).1 c, (colAct hw m b (f, z)).2) := by
  induction mem_closure_σ b using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx; intro f c z
    rw [stab_σ, colAct_σ, colAct_σ, crossAt_apply, crossAt_apply]
    refine Prod.ext (funext fun x => ?_) ?_
    · refine Fin.lastCases ?_ (fun x => ?_) x
      · simp only [Function.comp_apply, Fin.snoc_last]
        rw [Equiv.swap_apply_of_ne_of_ne, Fin.snoc_last] <;> simp [Fin.ext_iff] <;> omega
      · simp only [Function.comp_apply, Fin.snoc_castSucc]
        rw [← Fin.castSucc_succ i, (Fin.castSucc_injective _).swap_apply, Fin.snoc_castSucc]
    · dsimp only
      rw [← Fin.castSucc_succ i, Fin.snoc_castSucc, Fin.snoc_castSucc]
  | one => intro f c z; simp
  | mul a b _ _ ha hb =>
    intro f c z
    rw [map_mul, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hb, ha]
  | inv a _ ha =>
    intro f c z
    rw [map_inv, map_inv, map_inv, Equiv.Perm.inv_eq_iff_eq, ha, Prod.mk.eta, Equiv.Perm.inv_def, Equiv.apply_symm_apply]

theorem colAct_σlast {m : ℕ} (f : Fin (m + 1) → Γ) (c : Γ) (z : A) : colAct hw (m + 1) (σlast m) (Fin.snoc f c, z)
    = (Fin.snoc (Function.update f (Fin.last m) c) (f (Fin.last m)), z + w (f (Fin.last m)) c) := by
  rw [σlast, colAct_σ, crossAt_apply]
  refine Prod.ext (funext fun x => ?_) ?_
  · refine Fin.lastCases ?_ (fun x => ?_) x
    · simp only [Function.comp_apply, ← Fin.succ_last, Equiv.swap_apply_right, Fin.snoc_castSucc]
      rw [Fin.succ_last, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      by_cases hx : x = Fin.last m
      · subst hx; rw [Equiv.swap_apply_left, Function.update_self, Fin.succ_last, Fin.snoc_last]
      · rw [Equiv.swap_apply_of_ne_of_ne, Function.update_of_ne hx, Fin.snoc_castSucc]
        · exact fun h => hx (Fin.castSucc_injective _ h)
        · rw [Fin.succ_last]; exact (Fin.castSucc_lt_last x).ne
  · dsimp only
    rw [Fin.snoc_castSucc, Fin.succ_last, Fin.snoc_last]

theorem colAct_σlast_inv {m : ℕ} (f : Fin (m + 1) → Γ) (c : Γ) (z : A) :
    colAct hw (m + 1) (σlast m)⁻¹ (Fin.snoc f c, z)
      = (Fin.snoc (Function.update f (Fin.last m) c) (f (Fin.last m)), z - w (f (Fin.last m)) c) := by
  rw [map_inv, Equiv.Perm.inv_eq_iff_eq, colAct_σlast]
  simp [hw.symm c]

/-- A crossing of two strands of the same colour does nothing. -/
theorem colAct_σlast_self {m : ℕ} (f : Fin (m + 1) → Γ) (z : A) (s : Braid (m + 1)) (hs : s = σlast m ∨ s = (σlast m)⁻¹) :
    colAct hw (m + 1) s (Fin.snoc f (f (Fin.last m)), z) = (Fin.snoc f (f (Fin.last m)), z) := by
  rcases hs with rfl | rfl
  · rw [colAct_σlast, hw.diag, add_zero, Function.update_eq_self]
  · rw [colAct_σlast_inv, hw.diag, sub_zero, Function.update_eq_self]

/-! ## Invariance under the Markov moves -/

/-- The colourings of the components of the closure of a braid. -/
def FixedColouring (a : AnyBraid) : Type _ := {f : Fin (a.1 + 1) → Γ // colours hw a.2 f = f}

/-- Two braids with the same coloured linking numbers. -/
def SameColLink (a b : AnyBraid) : Prop :=
  ∃ e : FixedColouring hw a ≃ FixedColouring hw b, ∀ f,
    colLink hw b.2 (e f).1 = colLink hw a.2 f.1 ∧ Set.range (e f).1 = Set.range f.1

theorem colAct_fixed {m : ℕ} {b : Braid m} {f : Fin (m + 1) → Γ} (h : colours hw b f = f) (z : A) :
    colAct hw m b (f, z) = (f, z + colLink hw b f) := by rw [colAct_apply, h]

theorem sameColLink_conj {m : ℕ} (g b : Braid m) : SameColLink hw ⟨m, g * b * g⁻¹⟩ ⟨m, b⟩ := by
  have h1 (g : Braid m) (f : Fin (m + 1) → Γ) : colours hw g (colours hw g⁻¹ f) = f := by
    rw [← colours_mul, mul_inv_cancel]; simp [colours]
  have h2 (g : Braid m) (f : Fin (m + 1) → Γ) : colours hw g⁻¹ (colours hw g f) = f := by
    simpa using h1 g⁻¹ f
  refine ⟨⟨fun f => ⟨colours hw g⁻¹ f.1, ?_⟩, fun f => ⟨colours hw g f.1, ?_⟩, fun f => Subtype.ext (h1 g f.1),
    fun f => Subtype.ext (h2 g f.1)⟩, fun f => ⟨?_, (range_colours_and_colLink hw g⁻¹ f.1).1⟩⟩
  · have h := congrArg (colours hw g⁻¹) f.2
    rwa [colours_mul, colours_mul, h2] at h
  · change colours hw (g * b * g⁻¹) (colours hw g f.1) = _
    rw [colours_mul, colours_mul, h2, f.2]
  · have hf : colours hw (g * b * g⁻¹) f.1 = f.1 := f.2
    have hb : colours hw b (colours hw g⁻¹ f.1) = colours hw g⁻¹ f.1 := by
      have h := congrArg (colours hw g⁻¹) hf
      rwa [colours_mul, colours_mul, h2] at h
    change colLink hw b (colours hw g⁻¹ f.1) = colLink hw (g * b * g⁻¹) f.1
    have h := colLink_mul hw g g⁻¹ f.1
    rw [mul_inv_cancel, show colLink hw (1 : Braid m) f.1 = 0 by simp [colLink]] at h
    rw [colLink_mul, colLink_mul, hb]
    rw [add_left_comm, ← h, add_zero]

theorem sameColLink_stab {m : ℕ} (b : Braid m) (s : Braid (m + 1)) (hs : s = σlast m ∨ s = (σlast m)⁻¹) :
    SameColLink hw ⟨m + 1, stab m b * s⟩ ⟨m, b⟩ := by
  have hup (f : Fin (m + 1) → Γ) (z : A) : colAct hw (m + 1) (stab m b * s) (Fin.snoc f (f (Fin.last m)), z)
      = (Fin.snoc (colours hw b f) (f (Fin.last m)), z + colLink hw b f) := by
    rw [map_mul, Equiv.Perm.mul_apply, colAct_σlast_self hw f z s hs, colAct_stab, colAct_apply]
  have hlast (f : Fin (m + 1) → Γ) (c : Γ) (h : colours hw (stab m b * s) (Fin.snoc f c) = Fin.snoc f c) :
      c = f (Fin.last m) := by
    have h' := congrFun h (Fin.last _)
    rw [Fin.snoc_last, colours, map_mul, Equiv.Perm.mul_apply] at h'
    rcases hs with rfl | rfl
    · rw [colAct_σlast, colAct_stab] at h'; dsimp only at h'; rw [Fin.snoc_last] at h'; exact h'.symm
    · rw [colAct_σlast_inv, colAct_stab] at h'; dsimp only at h'; rw [Fin.snoc_last] at h'; exact h'.symm
  have hsnoc (F : FixedColouring hw (⟨m + 1, stab m b * s⟩ : AnyBraid)) :
      Fin.snoc (Fin.init F.1) (Fin.init F.1 (Fin.last m)) = F.1 := by
    have h : colours hw (stab m b * s) (Fin.snoc (Fin.init F.1) (F.1 (Fin.last _)))
        = Fin.snoc (Fin.init F.1) (F.1 (Fin.last _)) := by rw [Fin.snoc_init_self]; exact F.2
    rw [← hlast _ _ h, Fin.snoc_init_self]
  have hF (F : FixedColouring hw (⟨m + 1, stab m b * s⟩ : AnyBraid)) :
      (Fin.snoc (colours hw b (Fin.init F.1)) (Fin.init F.1 (Fin.last m)), (0 : A) + colLink hw b (Fin.init F.1))
        = (F.1, (0 : A) + colLink hw (stab m b * s) F.1) := by
    have h := hup (Fin.init F.1) 0
    rw [hsnoc F, colAct_fixed hw F.2] at h
    exact h.symm
  refine ⟨⟨fun F => ⟨Fin.init F.1, ?_⟩, fun f => ⟨Fin.snoc f.1 (f.1 (Fin.last m)), ?_⟩, fun F => Subtype.ext (hsnoc F),
    fun f => Subtype.ext (Fin.init_snoc (α := fun _ => Γ) (f.1 (Fin.last m)) f.1)⟩, fun F => ⟨?_, ?_⟩⟩
  · have h := congrArg Fin.init (congrArg Prod.fst (hF F))
    rwa [Fin.init_snoc] at h
  · change (colAct hw (m + 1) (stab m b * s) (Fin.snoc f.1 (f.1 (Fin.last m)), 0)).1 = _
    rw [hup]; exact congrArg (fun g : Fin (m + 1) → Γ => (Fin.snoc g (f.1 (Fin.last m)) : Fin (m + 2) → Γ)) f.2
  · exact add_left_cancel (congrArg Prod.snd (hF F))
  · change Set.range (Fin.init F.1) = Set.range F.1
    apply Set.Subset.antisymm
    · rintro _ ⟨i, rfl⟩; exact ⟨i.castSucc, rfl⟩
    · rintro _ ⟨i, rfl⟩
      refine Fin.lastCases ?_ (fun j => ⟨j, rfl⟩) i
      refine ⟨Fin.last m, ?_⟩
      conv_rhs => rw [← hsnoc F, Fin.snoc_last]

/-- **Coloured linking numbers are an invariant of the closed braid**, up to the Markov moves. -/
theorem exists_equiv_of_close_eq {a b : AnyBraid} (h : close a = close b) : SameColLink hw a b := by
  rw [close_eq_iff] at h
  induction h with
  | rel _ _ hs =>
    cases hs with
    | conj m g b => exact sameColLink_conj hw g b
    | stabPos m b => exact sameColLink_stab hw b _ (Or.inl rfl)
    | stabNeg m b => exact sameColLink_stab hw b _ (Or.inr rfl)
  | refl => exact ⟨Equiv.refl _, fun f => ⟨rfl, rfl⟩⟩
  | symm _ _ _ ih =>
    obtain ⟨e, he⟩ := ih
    exact ⟨e.symm, fun f => by have := he (e.symm f); rw [e.apply_symm_apply] at this; exact ⟨this.1.symm, this.2.symm⟩⟩
  | trans _ _ _ _ _ ih1 ih2 =>
    obtain ⟨e, he⟩ := ih1; obtain ⟨e', he'⟩ := ih2
    exact ⟨e.trans e', fun f => ⟨(he' (e f)).1.trans (he f).1, (he' (e f)).2.trans (he f).2⟩⟩

end QOU.LinkCarrier
