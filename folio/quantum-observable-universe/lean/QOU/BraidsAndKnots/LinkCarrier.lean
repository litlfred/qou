import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic

/-!
# Link carrier: braid closure as a quotient by the Markov moves

Owner, 2026-12-01: *"Mark now, build later"* (classical results). Register:
`computations/probes/mtower/briefs/f14e_link_carrier_register.md`.

The corpus had only ad hoc `B₃` presentations (`QOU/Observations/ConnectorVol41Chain.lean`,
`QOU/StandardModel/PathIntegrals.lean`) and Hecke-side Markov-trace records; Mathlib has no braid groups.
This file adds the general carrier.

* `Braid m`: the Artin braid group on `m + 1` strands, presented on generators `Fin m`.
* `stab m : Braid m →* Braid (m + 1)` (add a strand) and `writhe m : Braid m →* Multiplicative ℤ`
  (exponent sum), with `writhe_stab`, `writhe_σ`, `writhe_conj`.
* `AnyBraid = Σ m, Braid m` (the carrier `⊕_n B_n`), the Markov moves `MarkovStep` (conjugation, positive and
  negative stabilisation), `MarkovEquiv` (their equivalence closure) and `BraidClosure` (the quotient).
* A minimal link type `LinkModel` (a carrier with a closure map, no geometry) and, as `Prop`s with their exact
  statements — **Lean-pending, not axioms** — `MarkovTheorem` and `AlexanderTheorem`.
* Proved, the easy direction: for any Markov trace, the writhe-normalised invariant is constant on Markov
  classes (`MarkovTrace.inv_eq_of_markovEquiv`) and descends to `BraidClosure` (`MarkovTrace.invClosure`).
* Proved, conditionally: `closureEquiv` — if a link model satisfies Markov's and Alexander's theorems, the
  braid closure is equivalent to its carrier.
-/

namespace QOU.LinkCarrier

open FreeGroup

/-- The braid relators on generators `Fin m`: `σᵢσⱼσᵢ(σⱼσᵢσⱼ)⁻¹` for `j = i + 1`, and `σᵢσⱼ(σⱼσᵢ)⁻¹` for
`j ≥ i + 2`. -/
def rels (m : ℕ) : Set (FreeGroup (Fin m)) :=
  {r | ∃ i j : Fin m,
    (i.val + 1 = j.val ∧ r = of i * of j * of i * (of j * of i * of j)⁻¹) ∨
    (i.val + 2 ≤ j.val ∧ r = of i * of j * (of j * of i)⁻¹)}

/-- The Artin braid group on `m + 1` strands. -/
abbrev Braid (m : ℕ) := PresentedGroup (rels m)

/-- The standard generator `σᵢ`. -/
def σ {m : ℕ} (i : Fin m) : Braid m := PresentedGroup.of i

theorem mk_rel_eq_one {m : ℕ} {r : FreeGroup (Fin m)} (hr : r ∈ rels m) :
    (QuotientGroup.mk r : Braid m) = 1 :=
  (QuotientGroup.eq_one_iff r).mpr (Subgroup.subset_normalClosure hr)

theorem σ_braid {m : ℕ} (i j : Fin m) (h : i.val + 1 = j.val) :
    σ i * σ j * σ i = σ j * σ i * σ j := by
  have := mk_rel_eq_one (m := m) ⟨i, j, Or.inl ⟨h, rfl⟩⟩
  rw [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at this
  exact mul_inv_eq_one.mp this

theorem σ_comm {m : ℕ} (i j : Fin m) (h : i.val + 2 ≤ j.val) : σ i * σ j = σ j * σ i := by
  have := mk_rel_eq_one (m := m) ⟨i, j, Or.inr ⟨h, rfl⟩⟩
  rw [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at this
  exact mul_inv_eq_one.mp this

/-- A hom out of `Braid m` from images of the generators satisfying the braid relations. -/
def lift {m : ℕ} {G : Type*} [Group G] (f : Fin m → G)
    (hb : ∀ i j : Fin m, i.val + 1 = j.val → f i * f j * f i = f j * f i * f j)
    (hc : ∀ i j : Fin m, i.val + 2 ≤ j.val → f i * f j = f j * f i) : Braid m →* G :=
  PresentedGroup.toGroup (rels := rels m) (f := f) (by
    rintro r ⟨i, j, ⟨hij, rfl⟩ | ⟨hij, rfl⟩⟩
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      rw [hb i j hij, mul_inv_cancel]
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      rw [hc i j hij, mul_inv_cancel])

@[simp] theorem lift_σ {m : ℕ} {G : Type*} [Group G] (f : Fin m → G) hb hc (i : Fin m) :
    lift f hb hc (σ i) = f i := by
  unfold lift σ
  exact PresentedGroup.toGroup.of _

/-- Two homs out of `Braid m` that agree on the generators are equal. -/
theorem hom_ext {m : ℕ} {G : Type*} [Group G] {φ ψ : Braid m →* G} (h : ∀ i, φ (σ i) = ψ (σ i)) :
    φ = ψ :=
  PresentedGroup.ext h

/-- Stabilisation: `Braid m →* Braid (m + 1)`, `σᵢ ↦ σᵢ` (a strand is added on the right). -/
def stab (m : ℕ) : Braid m →* Braid (m + 1) :=
  lift (fun i => σ (Fin.castSucc i))
    (fun i j h => σ_braid _ _ (by simpa using h))
    (fun i j h => σ_comm _ _ (by simpa using h))

@[simp] theorem stab_σ (m : ℕ) (i : Fin m) : stab m (σ i) = σ (Fin.castSucc i) := lift_σ _ _ _ _

/-- The new generator `σ_m` of `Braid (m + 1)`, crossing the added strand. -/
def σlast (m : ℕ) : Braid (m + 1) := σ (Fin.last m)

/-- The writhe (exponent sum) `Braid m →* Multiplicative ℤ`. -/
def writhe (m : ℕ) : Braid m →* Multiplicative ℤ :=
  lift (fun _ => Multiplicative.ofAdd 1) (fun _ _ _ => rfl) (fun _ _ _ => rfl)

@[simp] theorem writhe_σ {m : ℕ} (i : Fin m) : writhe m (σ i) = Multiplicative.ofAdd 1 := lift_σ _ _ _ _

theorem writhe_stab (m : ℕ) : (writhe (m + 1)).comp (stab m) = writhe m :=
  hom_ext fun i => by rw [MonoidHom.comp_apply, stab_σ, writhe_σ, writhe_σ]

theorem writhe_stab_apply (m : ℕ) (b : Braid m) : writhe (m + 1) (stab m b) = writhe m b :=
  DFunLike.congr_fun (writhe_stab m) b

theorem writhe_conj {m : ℕ} (g b : Braid m) : writhe m (g * b * g⁻¹) = writhe m b := by
  simp only [_root_.map_mul, _root_.map_inv]
  rw [mul_comm (writhe m g), mul_assoc, mul_inv_cancel, mul_one]

/-- The carrier `⊕_n B_n`: a braid on some number of strands. -/
abbrev AnyBraid := Σ m, Braid m

/-- One Markov move (read left to right as "is moved to"). -/
inductive MarkovStep : AnyBraid → AnyBraid → Prop
  | conj (m : ℕ) (g b : Braid m) : MarkovStep ⟨m, g * b * g⁻¹⟩ ⟨m, b⟩
  | stabPos (m : ℕ) (b : Braid m) : MarkovStep ⟨m + 1, stab m b * σlast m⟩ ⟨m, b⟩
  | stabNeg (m : ℕ) (b : Braid m) : MarkovStep ⟨m + 1, stab m b * (σlast m)⁻¹⟩ ⟨m, b⟩

/-- Markov equivalence: the equivalence relation generated by the Markov moves. -/
def MarkovEquiv : AnyBraid → AnyBraid → Prop := Relation.EqvGen MarkovStep

/-- The braid closure: `⊕_n B_n` modulo the Markov moves. -/
def BraidClosure : Type := Quot MarkovStep

/-- The closure of a braid. -/
def close (a : AnyBraid) : BraidClosure := Quot.mk _ a

theorem close_eq_iff (a b : AnyBraid) : close a = close b ↔ MarkovEquiv a b :=
  ⟨Quot.eqvGen_exact, Quot.eqvGen_sound⟩

/-- A minimal link type: a carrier (links up to isotopy) with a closure map from braids. No geometry is
assumed; the theorems below are statements about such a model. -/
structure LinkModel where
  carrier : Type
  close : AnyBraid → carrier

/-- **Markov's theorem** (statement; Lean-pending): two braids have isotopic closures iff they are Markov
equivalent.

    **Wrapper (2026-12-11).** The paper cites Markov's theorem (`provedIn birman1974`); this declaration is a wrapper around the cited theorem and does not prove it. It is the statement as a `Prop`; only the easy direction is proved in this file. Formalising the cited theorem in Lean is bean `qou-b44n`. -/
def MarkovTheorem (M : LinkModel) : Prop := ∀ a b : AnyBraid, M.close a = M.close b ↔ MarkovEquiv a b

/-- **Alexander's theorem** (statement; Lean-pending): every link is the closure of a braid.

    **Wrapper (2026-12-11).** The paper cites Alexander's theorem (`provedIn alexander1923`); this declaration is a wrapper around the cited theorem and does not prove it. It is the statement as a `Prop`, not a proof. Formalising the cited theorem in Lean is bean `qou-twvk`. -/
def AlexanderTheorem (M : LinkModel) : Prop := Function.Surjective M.close

/-- Given Markov's and Alexander's theorems for a link model, the braid closure IS its carrier. -/
noncomputable def closureEquiv (M : LinkModel) (hM : MarkovTheorem M) (hA : AlexanderTheorem M) :
    BraidClosure ≃ M.carrier :=
  Equiv.ofBijective (Quot.lift M.close fun a b h => (hM a b).mpr (Relation.EqvGen.rel _ _ h))
    ⟨by
      rintro ⟨a⟩ ⟨b⟩ h
      exact Quot.eqvGen_sound ((hM a b).mp h),
     fun x => by
      obtain ⟨a, rfl⟩ := hA x
      exact ⟨Quot.mk _ a, rfl⟩⟩

/-- A Markov trace on the braid groups: a class function on each `Braid m` that scales by `zp` (`zm`) under
positive (negative) stabilisation. -/
structure MarkovTrace (R : Type*) [CommRing R] where
  tr : ∀ m, Braid m → R
  conj : ∀ m (g b : Braid m), tr m (g * b * g⁻¹) = tr m b
  zp : R
  zm : R
  stab_pos : ∀ m (b : Braid m), tr (m + 1) (stab m b * σlast m) = zp * tr m b
  stab_neg : ∀ m (b : Braid m), tr (m + 1) (stab m b * (σlast m)⁻¹) = zm * tr m b

namespace MarkovTrace

variable {R : Type*} [CommRing R] (T : MarkovTrace R)

/-- The writhe-normalised invariant `V(b) = λ^{writhe b} μ^m tr b`. -/
def inv (lam mu : Rˣ) (a : AnyBraid) : R :=
  ((lam ^ Multiplicative.toAdd (writhe a.1 a.2) : Rˣ) : R) * ((mu : R) ^ a.1) * T.tr a.1 a.2

theorem inv_step (lam mu : Rˣ) (h1 : (lam : R) * T.zp * mu = 1) (h2 : ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1)
    {a b : AnyBraid} (h : MarkovStep a b) : T.inv lam mu a = T.inv lam mu b := by
  cases h with
  | conj m g b => simp only [inv, writhe_conj, T.conj]
  | stabPos m b =>
    simp only [inv]
    rw [T.stab_pos, _root_.map_mul, writhe_stab_apply]
    simp only [σlast, writhe_σ, toAdd_mul, toAdd_ofAdd, zpow_add, zpow_one, Units.val_mul, pow_succ]
    linear_combination (((lam ^ Multiplicative.toAdd (writhe m b) : Rˣ) : R) * (mu : R) ^ m * T.tr m b) * h1
  | stabNeg m b =>
    simp only [inv]
    rw [T.stab_neg, _root_.map_mul, _root_.map_inv, writhe_stab_apply]
    simp only [σlast, writhe_σ, toAdd_mul, toAdd_inv, toAdd_ofAdd, ← sub_eq_add_neg, zpow_sub, zpow_one,
      Units.val_mul, pow_succ]
    linear_combination (((lam ^ Multiplicative.toAdd (writhe m b) : Rˣ) : R) * (mu : R) ^ m * T.tr m b) * h2

/-- **The easy direction**: Markov-equivalent braids have the same normalised invariant. -/
theorem inv_eq_of_markovEquiv (lam mu : Rˣ) (h1 : (lam : R) * T.zp * mu = 1)
    (h2 : ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1) {a b : AnyBraid} (h : MarkovEquiv a b) :
    T.inv lam mu a = T.inv lam mu b := by
  induction h with
  | rel _ _ hs => exact T.inv_step lam mu h1 h2 hs
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- The invariant descends to the braid closure. -/
def invClosure (lam mu : Rˣ) (h1 : (lam : R) * T.zp * mu = 1) (h2 : ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1) :
    BraidClosure → R :=
  Quot.lift (T.inv lam mu) fun _ _ h => T.inv_step lam mu h1 h2 h

theorem invClosure_close (lam mu : Rˣ) h1 h2 (a : AnyBraid) :
    T.invClosure lam mu h1 h2 (close a) = T.inv lam mu a := rfl

end MarkovTrace

end QOU.LinkCarrier
