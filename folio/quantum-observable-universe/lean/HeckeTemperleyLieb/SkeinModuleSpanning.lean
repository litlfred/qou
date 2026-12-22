import QOU.BraidsAndKnots.LinkCarrierHomfly

/-!
# Every closed braid is a multiple of the unknot in a HOMFLYPT skein module

Bean `qou-r2uk` (spanning half of `prop:skein-generation`, lickorish1997 Ch. 15, on the
braid-closure model `QOU.LinkCarrier.BraidClosure`).

Let `a` be a unit and `z = q − qi` with `q · qi = 1`.  A function `f` from braid closures to a
module is a *skein function* when, for all braids `β, γ` and every crossing `σ`,

  `a • f(β σ γ) − a⁻¹ • f(β σ⁻¹ γ) = z • f(β γ)`.

`mem_span_unknot`: if `z` is a unit, every value of a skein function is a multiple of its value at
the unknot.

## The proof

Fix the number of strands.  Right translation `F ↦ a • F(· σ_i)` preserves the functions on the
braid group that satisfy the skein relation, and on them the relation says exactly that the
operator squares to `z` times itself plus one.  So these operators satisfy the defining relations
of the Hecke algebra, which therefore acts (`heckeAct`); a braid `b` acts by `a^{writhe b}` times
right translation by `b` (`heckeAct_rep`).

The Hecke algebra on `m + 2` strands is spanned by `ι x` and `ι x · σ · ι y`, with `σ` the last
generator and `x, y` from one strand fewer (`incl_sandwich_induction`), and `x, y` may be taken to
be braids (`heckeRep_induction`).  The closure of `x σ y` is conjugate to that of `y x σ`, which
destabilises to `y x`.  The closure of `ι x` is `x` with an extra unlinked strand; the skein
relation at a kink gives `z • f(ι x) = (a − a⁻¹) • f(x)`.  Either way a strand is removed, and
induction ends at the one-strand braid, the unknot.

No diagram and no crossing order enters: the descending-diagram argument is replaced by the
spanning set of the Hecke algebra.
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuTraceAnyRing

variable {R : Type*} [CommRing R] (q qi : R) (a : Rˣ)

/-- Induction for braids: the generators, products and inverses reach every braid. -/
theorem braid_induction {m : ℕ} {P : Braid m → Prop} (hσ : ∀ i, P (σ i)) (h1 : P 1)
    (hmul : ∀ x y, P x → P y → P (x * y)) (hinv : ∀ x, P x → P x⁻¹) (b : Braid m) : P b := by
  have hb : b ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := rels m))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hb using Subgroup.closure_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact hσ i
  | one => exact h1
  | mul x y _ _ hx hy => exact hmul x y hx hy
  | inv x _ hx => exact hinv x hx

/-- **The Hecke algebra is spanned by braids.** -/
theorem heckeRep_induction (hqi : q * qi = 1) (m : ℕ) {P : Hecke R q qi m → Prop}
    (hadd : ∀ x y, P x → P y → P (x + y)) (hsmul : ∀ (c : R) x, P x → P (c • x))
    (hb : ∀ b : Braid m, P (heckeRep q qi hqi m b)) (x : Hecke R q qi m) : P x := by
  have key : ∀ y : Hecke R q qi m, ∀ b : Braid m, P (heckeRep q qi hqi m b * y) := by
    intro y
    have hy : y ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
      rw [adjoin_range_σ_eq_top]; trivial
    have gen : ∀ y : Hecke R q qi m, (∀ b : Braid m, P (heckeRep q qi hqi m b * y)) →
        ∀ w : Hecke R q qi m, (∃ (c : R) (g : Braid m), w = c • (heckeRep q qi hqi m g : Hecke R q qi m)) →
        ∀ b : Braid m, P (heckeRep q qi hqi m b * w * y) := by
      rintro y hy w ⟨c, g, rfl⟩ b
      rw [mul_smul_comm, smul_mul_assoc, ← Units.val_mul, ← map_mul]
      exact hsmul c _ (hy _)
    -- the statement is stable under left multiplication by generators
    suffices H : ∀ y' : Hecke R q qi m, (∀ b : Braid m, P (heckeRep q qi hqi m b * y')) →
        ∀ b : Braid m, P (heckeRep q qi hqi m b * (y * y')) by
      intro b
      have := H 1 (fun b => by rw [mul_one]; exact hb b) b
      rwa [mul_one] at this
    induction hy using Algebra.adjoin_induction with
    | mem w hw =>
        obtain ⟨i, rfl⟩ := hw
        intro y' hy' b
        rw [← mul_assoc]
        exact gen y' hy' _ ⟨1, σ i, by rw [one_smul, heckeRep_σ]⟩ b
    | algebraMap r =>
        intro y' hy' b
        rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, mul_smul_comm]
        exact hsmul r _ (hy' b)
    | add u w _ _ hu hw =>
        intro y' hy' b
        rw [add_mul, mul_add]
        exact hadd _ _ (hu y' hy' b) (hw y' hy' b)
    | mul u w _ _ hu hw =>
        intro y' hy' b
        rw [mul_assoc]
        exact hu _ (hw y' hy') b
  have := key x 1
  rwa [map_one, Units.val_one, one_mul] at this

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- Functions on one braid group that satisfy the skein relation at every crossing. -/
def SkeinFun (M : Type*) [AddCommGroup M] [Module R M] (m : ℕ) : Submodule R (Braid m → M) where
  carrier := {F | ∀ (β γ : Braid m) (i : Fin m),
    a • F (β * σ i * γ) - a⁻¹ • F (β * (σ i)⁻¹ * γ) = (q - qi) • F (β * γ)}
  zero_mem' := fun β γ i => by simp
  add_mem' := fun {F G} hF hG β γ i => by
    simp only [Pi.add_apply, smul_add]
    rw [← hF β γ i, ← hG β γ i]; abel
  smul_mem' := fun c F hF β γ i => by
    simp only [Pi.smul_apply]
    rw [smul_comm a c, smul_comm a⁻¹ c, ← smul_sub, hF β γ i, smul_comm]

variable {q qi a}

/-- Right translation by a crossing, scaled by `a`. -/
def trans {m : ℕ} (i : Fin m) : Module.End R (SkeinFun q qi a M m) where
  toFun F := ⟨fun x => a • F.1 (x * σ i), fun β γ j => by
    have h := F.2 β (γ * σ i) j
    simp only [← mul_assoc] at h ⊢
    rw [smul_comm a⁻¹ a, ← smul_sub, h, smul_comm]⟩
  map_add' F G := by ext x; simp
  map_smul' c F := by ext x; simp [smul_comm a c]

@[simp] theorem trans_apply {m : ℕ} (i : Fin m) (F : SkeinFun q qi a M m) (x : Braid m) :
    (trans i F).1 x = a • F.1 (x * σ i) := rfl

/-- **The Hecke algebra acts on skein functions** by right translation. -/
noncomputable def heckeAct (hqi : q * qi = 1) (m : ℕ) :
    Hecke R q qi m →ₐ[R] Module.End R (SkeinFun q qi a M m) :=
  Hecke.lift R q qi m (trans (q := q) (qi := qi) (a := a) (M := M))
    (fun i => by
      refine LinearMap.ext fun F => Subtype.ext (funext fun x => ?_)
      have h := F.2 (x * σ i) 1 i
      simp only [mul_one, mul_inv_cancel_right] at h
      have h' := congrArg (a • ·) h
      simp only [smul_sub, smul_inv_smul] at h'
      show a • a • F.1 (x * σ i * σ i) = (q - qi) • a • F.1 (x * σ i) + (q * qi) • F.1 x
      rw [hqi, one_smul, smul_comm (q - qi) a, ← h']
      abel)
    (fun i hi => by
      refine LinearMap.ext fun F => Subtype.ext (funext fun x => ?_)
      show a • a • a • F.1 (x * σ i * σ _ * σ i) = a • a • a • F.1 (x * σ _ * σ i * σ _)
      rw [mul_assoc x, mul_assoc x, σ_braid i ⟨i + 1, hi⟩ rfl, ← mul_assoc, ← mul_assoc])
    (fun i j h => by
      refine LinearMap.ext fun F => Subtype.ext (funext fun x => ?_)
      show a • a • F.1 (x * σ i * σ j) = a • a • F.1 (x * σ j * σ i)
      rw [mul_assoc, mul_assoc, σ_comm j i h])

/-- **A braid acts by right translation**, up to the writhe. -/
theorem heckeAct_rep (hqi : q * qi = 1) (m : ℕ) (b : Braid m) (F : SkeinFun q qi a M m)
    (x : Braid m) :
    (heckeAct hqi m (heckeRep q qi hqi m b : Hecke R q qi m) F).1 x
      = a ^ Multiplicative.toAdd (writhe m b) • F.1 (x * b) := by
  induction b using braid_induction generalizing F x with
  | hσ i =>
      rw [heckeRep_σ, heckeAct, Hecke.lift_σ, trans_apply, writhe_σ, toAdd_ofAdd, zpow_one]
  | h1 => simp
  | hmul b c hb hc =>
      rw [map_mul, Units.val_mul, map_mul, Module.End.mul_apply, hb, hc, map_mul, toAdd_mul,
        zpow_add, mul_smul, mul_assoc]
  | hinv b hb =>
      have h := hb (heckeAct hqi m ((heckeRep q qi hqi m b)⁻¹ : (Hecke R q qi m)ˣ) F) (x * b⁻¹)
      rw [← Module.End.mul_apply, ← map_mul, Units.mul_inv, map_one, Module.End.one_apply,
        inv_mul_cancel_right] at h
      rw [map_inv, map_inv, toAdd_inv, zpow_neg, h, inv_smul_smul]

variable (q qi a)

/-- A **skein function** on braid closures: the HOMFLYPT relation at every crossing. -/
def IsSkein (f : BraidClosure → M) : Prop :=
  ∀ (m : ℕ) (β γ : Braid m) (i : Fin m),
    a • f (close ⟨m, β * σ i * γ⟩) - a⁻¹ • f (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = (q - qi) • f (close ⟨m, β * γ⟩)

/-- The unknot: the closure of the braid on one strand. -/
def unknot : BraidClosure := close ⟨0, 1⟩

theorem close_mul_comm {m : ℕ} (b c : Braid m) : close ⟨m, b * c⟩ = close ⟨m, c * b⟩ := by
  have h := Quot.sound (MarkovStep.conj m b (c * b))
  rwa [mul_assoc, mul_inv_cancel_right] at h

variable {q qi a}

/-- A kink: adding an unlinked strand multiplies by `(a − a⁻¹)/z`. -/
theorem IsSkein.stab {f : BraidClosure → M} (hf : IsSkein q qi a f) {m : ℕ} (b : Braid m) :
    (q - qi) • f (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩)
      = a • f (close ⟨m, b⟩) - a⁻¹ • f (close ⟨m, b⟩) := by
  have h := hf (m + 1) (QOU.LinkCarrier.stab m b) 1 (Fin.last m)
  rw [mul_one, mul_one, mul_one] at h
  rw [← h]
  congr 3
  · exact Quot.sound (MarkovStep.stabPos m b)
  · exact Quot.sound (MarkovStep.stabNeg m b)

/-- **Spanning.** If `q − qi` is a unit, every value of a skein function is a multiple of its
value at the unknot. -/
theorem IsSkein.mem_span_unknot {f : BraidClosure → M} (hf : IsSkein q qi a f)
    (hqi : q * qi = 1) (hz : IsUnit (q - qi)) (c : BraidClosure) :
    f c ∈ Submodule.span R {f unknot} := by
  obtain ⟨⟨m, b⟩⟩ := c
  change f (close ⟨m, b⟩) ∈ _
  set N := Submodule.span R {f unknot} with hN
  have hu : ∀ (u : Rˣ) {x : M}, x ∈ N → u • x ∈ N := fun u x hx => N.smul_mem (u : R) hx
  -- it is enough to bound the Hecke action on the function `b ↦ f (close b)`
  have red : ∀ m, (∀ x : Hecke R q qi m, (heckeAct hqi m x
      (⟨fun b => f (close ⟨m, b⟩), hf m⟩ : SkeinFun q qi a M m)).1 1 ∈ N) →
      ∀ b : Braid m, f (close ⟨m, b⟩) ∈ N := by
    intro m h b
    have h' := h (heckeRep q qi hqi m b)
    rw [heckeAct_rep, one_mul] at h'
    simpa using hu (a ^ Multiplicative.toAdd (writhe m b))⁻¹ h'
  induction m with
  | zero =>
      refine red 0 (fun x => ?_) b
      obtain ⟨c, rfl⟩ := eq_smul_one_zero q qi x
      rw [map_smul, map_one]
      exact N.smul_mem c (Submodule.subset_span rfl)
  | succ m ih =>
      refine red (m + 1) (fun x => ?_) b
      induction x using incl_sandwich_induction q qi with
      | h0 => simp
      | hadd x y hx hy => rw [map_add]; exact N.add_mem hx hy
      | hsmul c x hx => rw [map_smul]; exact N.smul_mem c hx
      | hincl x =>
          induction x using heckeRep_induction q qi hqi with
          | hadd x y hx hy => rw [map_add, map_add]; exact N.add_mem hx hy
          | hsmul c x hx => rw [map_smul, map_smul]; exact N.smul_mem c hx
          | hb x =>
              rw [← heckeRep_stab, heckeAct_rep, one_mul]
              refine hu _ ?_
              obtain ⟨u, hu'⟩ := hz
              have h := hf.stab x
              rw [← hu'] at h
              have h2 : (u : R) • f (close ⟨m + 1, QOU.LinkCarrier.stab m x⟩) ∈ N := by
                rw [h]; exact N.sub_mem (hu _ (ih x)) (hu _ (ih x))
              have h3 := hu u⁻¹ h2
              rwa [← Units.smul_def, inv_smul_smul] at h3
      | hsand x y =>
          induction x using heckeRep_induction q qi hqi with
          | hadd x x' hx hx' =>
              rw [map_add, add_mul, add_mul, map_add]; exact N.add_mem hx hx'
          | hsmul c x hx =>
              rw [map_smul, smul_mul_assoc, smul_mul_assoc, map_smul]; exact N.smul_mem c hx
          | hb x =>
              induction y using heckeRep_induction q qi hqi with
              | hadd y y' hy hy' => rw [map_add, mul_add, map_add]; exact N.add_mem hy hy'
              | hsmul c y hy =>
                  rw [map_smul, mul_smul_comm, map_smul]; exact N.smul_mem c hy
              | hb y =>
                  have e : heckeIncl R q qi m (heckeRep q qi hqi m x) * top q qi m
                      * heckeIncl R q qi m (heckeRep q qi hqi m y)
                      = (heckeRep q qi hqi (m + 1) (QOU.LinkCarrier.stab m x * σlast m
                          * QOU.LinkCarrier.stab m y) : Hecke R q qi (m + 1)) := by
                    rw [map_mul, map_mul, Units.val_mul, Units.val_mul, heckeRep_stab,
                      heckeRep_stab, σlast, heckeRep_σ]
                  rw [e, heckeAct_rep, one_mul]
                  refine hu _ ?_
                  show f (close ⟨m + 1, _⟩) ∈ N
                  rw [close_mul_comm, ← mul_assoc, ← map_mul,
                    show close ⟨m + 1, QOU.LinkCarrier.stab m (y * x) * σlast m⟩
                      = close ⟨m, y * x⟩ from Quot.sound (MarkovStep.stabPos m _)]
                  exact ih _

end QOU.LinkCarrier
