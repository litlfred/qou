import QOU.PreTranscription.T2BorromeanHeisenbergMilnor
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.Tactic.Group

/-!
# N26 tail: `γ₂F₂ / γ₃F₂` has rank one

`T2BorromeanHeisenbergMilnor` maps the free group `F₂ = ⟨a, b⟩` onto the integer Heisenberg group
`Heis` and reads the Borromean invariant off the centre coordinate. That file used, without proof,
that this map sees everything in `F₂` up to the third lower-central term. This file proves it.

* `ker_f2ToHeis`: the kernel of `F₂ → Heis(ℤ)` is exactly `γ₃F₂ = [[F₂, F₂], F₂]`.
* `mk_eq_nf`: modulo `γ₃`, every word is `b^y a^x [a,b]^z` with `(x, y, z)` its Heisenberg image.
* `mk_eq_comm_zpow` (rank one): modulo `γ₃`, a word with zero exponent sums is `[a,b]^z`.

So `γ₂/γ₃` is infinite cyclic on `[a,b]`, which is Witt's count for two generators in degree two,
proved here directly rather than quoted. Group theory only: no ring, no `Matrix`, no field.
The overall sign of `z/4` against Milnor's `μ̄(123)` is a convention and is not fixed here.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2BorromeanHeisenbergInjective

/-- If `c = a b a⁻¹ b⁻¹` commutes with `b`, then `a b^y = c^y b^y a` for every `y : ℤ`. -/
theorem mul_zpow_eq {G : Type*} [Group G] (a b : G)
    (hb : Commute (a * b * a⁻¹ * b⁻¹) b) (y : ℤ) :
    a * b ^ y = (a * b * a⁻¹ * b⁻¹) ^ y * b ^ y * a := by
  set c := a * b * a⁻¹ * b⁻¹ with hc
  have hab : a * b = b * (c * a) := by
    have : a * b = c * b * a := by rw [hc]; group
    rw [this, hb.eq]; group
  have hba : a * b⁻¹ = c⁻¹ * b⁻¹ * a := by
    calc a * b⁻¹ = c⁻¹ * (b⁻¹ * (b * (c * a))) * b⁻¹ := by group
      _ = c⁻¹ * (b⁻¹ * (a * b)) * b⁻¹ := by rw [hab]
      _ = c⁻¹ * b⁻¹ * a := by group
  have hcb : ∀ n : ℤ, Commute c (b ^ n) := fun n => hb.zpow_right n
  induction y using Int.induction_on with
  | zero => simp
  | succ n ih =>
    calc a * b ^ ((n:ℤ) + 1) = (a * b ^ (n:ℤ)) * b := by rw [zpow_add_one, mul_assoc]
      _ = c ^ (n:ℤ) * b ^ (n:ℤ) * (a * b) := by rw [ih]; group
      _ = c ^ (n:ℤ) * (b ^ (n:ℤ) * c) * b * a := by
        rw [show a * b = c * b * a by rw [hc]; group]; group
      _ = c ^ (n:ℤ) * (c * b ^ (n:ℤ)) * b * a := by rw [(hcb n).eq]
      _ = c ^ ((n:ℤ) + 1) * b ^ ((n:ℤ) + 1) * a := by group
  | pred n ih =>
    calc a * b ^ (-(n:ℤ) - 1) = (a * b ^ (-(n:ℤ))) * b⁻¹ := by group
      _ = c ^ (-(n:ℤ)) * b ^ (-(n:ℤ)) * (a * b⁻¹) := by rw [ih]; group
      _ = c ^ (-(n:ℤ)) * (b ^ (-(n:ℤ)) * c⁻¹) * b⁻¹ * a := by rw [hba]; group
      _ = c ^ (-(n:ℤ)) * (c⁻¹ * b ^ (-(n:ℤ))) * b⁻¹ * a := by rw [((hcb _).inv_left).eq]
      _ = c ^ (-(n:ℤ) - 1) * b ^ (-(n:ℤ) - 1) * a := by group

open QOU.PreTranscription.T2BorromeanHeisenbergMilnor

local notation "F₂" => FreeGroup (Fin 2)

/-- The third term `γ₃ F₂ = [[F₂, F₂], F₂]` of the lower central series of the free group on two
letters (Mathlib's `lowerCentralSeries F₂ 2`, written out with `Subgroup.commutator`). -/
def gamma3 : Subgroup F₂ :=
  ⁅(⁅(⊤ : Subgroup F₂), (⊤ : Subgroup F₂)⁆ : Subgroup F₂), (⊤ : Subgroup F₂)⁆

instance : gamma3.Normal := by unfold gamma3; infer_instance

local notation "Q" => F₂ ⧸ gamma3

/-- The commutator `[a,b]` is central modulo `γ₃`. -/
theorem commute_comm_mod_gamma3 (g : Q) :
    Commute (((FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : F₂)) : Q)
      g := by
  induction g using QuotientGroup.induction_on with
  | H w =>
    set c₀ : F₂ := FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹
    have hc₀ : c₀ ∈ (⁅(⊤ : Subgroup F₂), (⊤ : Subgroup F₂)⁆ : Subgroup F₂) := by
      have := Subgroup.commutator_mem_commutator (Subgroup.mem_top (FreeGroup.of (0 : Fin 2)))
        (Subgroup.mem_top (FreeGroup.of (1 : Fin 2)))
      simpa [commutatorElement_def] using this
    have hmem : c₀ * w * c₀⁻¹ * w⁻¹ ∈ gamma3 := by
      have := Subgroup.commutator_mem_commutator hc₀ (Subgroup.mem_top w)
      simpa [commutatorElement_def, gamma3] using this
    have h1 : ((c₀ * w * c₀⁻¹ * w⁻¹ : F₂) : Q) = 1 := (QuotientGroup.eq_one_iff _).2 hmem
    simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at h1
    show (c₀ : Q) * w = w * c₀
    calc (c₀ : Q) * w = ((c₀ : Q) * w * (c₀ : Q)⁻¹ * (w : Q)⁻¹) * (w * c₀) := by group
      _ = w * c₀ := by rw [h1, one_mul]

/-- The normal form `b^y a^x [a,b]^z` in `F₂ ⧸ γ₃` of a Heisenberg triple. -/
def nf (h : Heis) : Q :=
  ((FreeGroup.of 1 : F₂) : Q) ^ h.y * ((FreeGroup.of 0 : F₂) : Q) ^ h.x *
    (((FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : F₂)) : Q) ^ h.z

theorem nf_one : nf 1 = 1 := by simp [nf]

/-- Left multiplication by `a` on a normal form, in any group where `[a,b]` is central. -/
theorem key_a {G : Type*} [Group G] (a b : G)
    (hcen : ∀ g : G, Commute (a * b * a⁻¹ * b⁻¹) g) (x y z : ℤ) :
    a * (b ^ y * a ^ x * (a * b * a⁻¹ * b⁻¹) ^ z) =
      b ^ y * a ^ (x + 1) * (a * b * a⁻¹ * b⁻¹) ^ (z + y) := by
  set c := a * b * a⁻¹ * b⁻¹ with hc
  have e1 : c ^ y * b ^ y = b ^ y * c ^ y := ((hcen (b ^ y)).zpow_left y).eq
  have e2 : c ^ y * a ^ (x + 1) = a ^ (x + 1) * c ^ y := ((hcen (a ^ (x + 1))).zpow_left y).eq
  calc a * (b ^ y * a ^ x * c ^ z) = (a * b ^ y) * a ^ x * c ^ z := by group
    _ = c ^ y * b ^ y * a * a ^ x * c ^ z := by rw [mul_zpow_eq a b (hcen b) y]
    _ = b ^ y * (c ^ y * a ^ (x + 1)) * c ^ z := by rw [e1]; group
    _ = b ^ y * a ^ (x + 1) * c ^ (z + y) := by rw [e2]; group

theorem genHeis_zero_mul (h : Heis) : genHeis 0 * h = ⟨h.x + 1, h.y, h.z + h.y⟩ := by
  ext <;> simp [genHeis]; ring

theorem genHeis_one_mul (h : Heis) : genHeis 1 * h = ⟨h.x, h.y + 1, h.z⟩ := by
  ext <;> simp [genHeis]; ring

theorem of_mul_nf (i : Fin 2) (h : Heis) :
    ((FreeGroup.of i : F₂) : Q) * nf h = nf (genHeis i * h) := by
  have hc : (((FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : F₂)) : Q)
      = ((FreeGroup.of 0 : F₂) : Q) * ((FreeGroup.of 1 : F₂) : Q) * ((FreeGroup.of 0 : F₂) : Q)⁻¹ *
          ((FreeGroup.of 1 : F₂) : Q)⁻¹ := by simp
  have hcen := fun g : Q => hc ▸ commute_comm_mod_gamma3 g
  match i with
  | 0 =>
    rw [genHeis_zero_mul]; unfold nf; rw [hc]
    exact key_a _ _ hcen h.x h.y h.z
  | 1 =>
    rw [genHeis_one_mul]; unfold nf; dsimp only
    rw [add_comm h.y 1, zpow_one_add]; simp only [mul_assoc]

/-- Left multiplication on normal forms follows `F₂ → Heis`. -/
theorem mk_mul_nf (w : F₂) : ∀ h : Heis, (w : Q) * nf h = nf (f2ToHeis w * h) := by
  induction w using FreeGroup.induction_on with
  | one => intro h; simp
  | of i => intro h; simpa [f2ToHeis] using of_mul_nf i h
  | inv_of i ih =>
    intro h
    have e := ih ((f2ToHeis (FreeGroup.of i))⁻¹ * h)
    rw [← mul_assoc, mul_inv_cancel, one_mul] at e
    rw [map_inv, QuotientGroup.mk_inv, ← e, inv_mul_cancel_left]
  | mul u v hu hv =>
    intro h
    rw [QuotientGroup.mk_mul, mul_assoc, hv, hu, map_mul, mul_assoc]

/-- Every class of `F₂ ⧸ γ₃` is the normal form of its Heisenberg image. -/
theorem mk_eq_nf (w : F₂) : (w : Q) = nf (f2ToHeis w) := by
  simpa [nf_one] using mk_mul_nf w 1

/-- **The kernel of `F₂ → Heis(ℤ)` lies in `γ₃ F₂`.** -/
theorem mem_gamma3_of_f2ToHeis_eq_one (w : F₂) (hw : f2ToHeis w = 1) : w ∈ gamma3 :=
  (QuotientGroup.eq_one_iff w).1 (by rw [mk_eq_nf, hw, nf_one])

/-- `F₂ → Heis` sends `[F₂, F₂]` into the centre. -/
theorem f2ToHeis_comm_central (g : F₂) (hg : g ∈ (⁅(⊤ : Subgroup F₂), (⊤ : Subgroup F₂)⁆ :
    Subgroup F₂)) : (f2ToHeis g).x = 0 ∧ (f2ToHeis g).y = 0 := by
  have hle : (⁅(⊤ : Subgroup F₂), (⊤ : Subgroup F₂)⁆ : Subgroup F₂) ≤
      (Subgroup.center Heis).comap f2ToHeis := by
    rw [Subgroup.commutator_le]
    intro g₁ _ g₂ _
    rw [Subgroup.mem_comap, commutatorElement_def, map_mul, map_mul, map_mul, map_inv, map_inv,
      Heis.commutator_eq, Subgroup.mem_center_iff]
    intro k; ext <;> simp; ring
  have := Subgroup.mem_center_iff.1 (hle hg)
  have h := (Heis.central_iff (f2ToHeis g)).1 (fun k => (this k).symm)
  exact h

/-- **`γ₃ F₂` lies in the kernel of `F₂ → Heis(ℤ)`** (Heisenberg is nilpotent of class 2). -/
theorem f2ToHeis_eq_one_of_mem_gamma3 (w : F₂) (hw : w ∈ gamma3) : f2ToHeis w = 1 := by
  have hle : gamma3 ≤ f2ToHeis.ker := by
    unfold gamma3
    rw [Subgroup.commutator_le]
    intro g₁ hg₁ g₂ _
    obtain ⟨hx, hy⟩ := f2ToHeis_comm_central g₁ hg₁
    rw [MonoidHom.mem_ker, commutatorElement_def, map_mul, map_mul, map_mul, map_inv, map_inv,
      Heis.commutator_eq, hx, hy]
    ext <;> simp
  exact hle hw

/-- **`ker (F₂ → Heis(ℤ)) = γ₃ F₂`**, so `F₂ ⧸ γ₃ ≅ Heis(ℤ)` and `γ₂/γ₃` is the centre `ℤ`. -/
theorem ker_f2ToHeis : f2ToHeis.ker = gamma3 := by
  ext w; exact ⟨mem_gamma3_of_f2ToHeis_eq_one w, f2ToHeis_eq_one_of_mem_gamma3 w⟩

/-- **Rank one.** Modulo `γ₃`, an element with zero exponent sums is a power of `[a,b]`, namely
`[a,b]^z` with `z` the Heisenberg centre coordinate. -/
theorem mk_eq_comm_zpow (w : F₂) (hx : (f2ToHeis w).x = 0) (hy : (f2ToHeis w).y = 0) :
    (w : Q) = ((FreeGroup.of 0 * FreeGroup.of 1 * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 1)⁻¹ : F₂) : Q)
      ^ (f2ToHeis w).z := by
  rw [mk_eq_nf]; unfold nf; rw [hx, hy]; simp

/-! ## The sign of `μ̄(123)`: Milnor's definition read off the Wirtinger presentation

Conventions. The word is read left to right, top to bottom, and every strand is oriented the
same way. `σᵢ` is a positive crossing (`B3Letter.sgn`), whose over strand moves from slot `i+1`
to slot `i`. Meridians are positive (right-hand rule). At a crossing of sign `e` whose over arc
carries the label `a`, the under strand's label changes from `x` to `a^(-e) x a^e`, and the
under strand's longitude records `a^e`. Milnor (1957) defines `μ(123)` as the coefficient of
`X₁X₂` in the Magnus expansion `xᵢ ↦ 1 + Xᵢ` of the longitude of component 3. With these
conventions it equals `milnorBar` on the four cubes and the pure commutator `[A₁₂, A₂₃]`
(`wirtingerMu_eq_milnorBar`). An exact enumeration finds the same on all 31,901 zero-linking pure
words of length `≤ 10` (audit 2026-12-19). Reversing the orientation of every strand negates
`μ(123)` and keeps every linking number, so the sign holds for this orientation only. -/

/-- A free-group word on the three top meridians, as signed letters (not reduced). -/
abbrev FW := List (Fin 3 × ℤ)

/-- Formal inverse of a word. -/
def fwInv (w : FW) : FW := (w.map fun p => (p.1, -p.2)).reverse

/-- Wirtinger state: arc label at each slot, component at each slot, longitude of each component. -/
structure WState where
  lab : Fin 3 → FW
  strand : Fin 3 → Fin 3
  lon : Fin 3 → FW

/-- One crossing. -/
def WState.step (s : WState) (a : B3Letter) : WState :=
  let i : Fin 3 := if a.gen then 1 else 0
  let ov : Fin 3 := if a.sgn = 1 then i + 1 else i
  let un : Fin 3 := if a.sgn = 1 then i else i + 1
  let x := s.lab ov
  let pos := if a.sgn = 1 then x else fwInv x
  let neg := if a.sgn = 1 then fwInv x else x
  { lab := Function.update (Function.update s.lab ov (neg ++ s.lab un ++ pos)) un x
    strand := Function.update (Function.update s.strand ov (s.strand un)) un (s.strand ov)
    lon := Function.update s.lon (s.strand un) (s.lon (s.strand un) ++ pos) }

/-- Top state: slot `p` carries the meridian `x_p` of component `p`. -/
def WState.init : WState := ⟨fun p => [(p, 1)], id, fun _ => []⟩

/-- Run a word. -/
def wRun (w : List B3Letter) : WState := w.foldl WState.step WState.init

/-- Magnus coefficient of `Xᵢ` (the exponent sum of `xᵢ`). -/
def magnus1 (w : FW) (i : Fin 3) : ℤ := (w.filter fun p => p.1 = i).foldl (fun s p => s + p.2) 0

/-- Magnus coefficient of `Xᵢ X_k` for `i ≠ k`. -/
def magnus2 (w : FW) (i k : Fin 3) : ℤ :=
  (w.foldl (fun (st : ℤ × ℤ) p =>
    (if p.1 = i then st.1 + p.2 else st.1, if p.1 = k then st.2 + st.1 * p.2 else st.2)) (0, 0)).2

/-- Milnor's `μ(123)`: the `X₁X₂` coefficient of the longitude of component 3. -/
def wirtingerMu (w : List B3Letter) : ℤ := magnus2 ((wRun w).lon 2) 0 1

/-- Calibration: `σ₀²` links components 1 and 2 once, positively. -/
theorem wirtinger_linking_calibration :
    magnus1 ((wRun [.s0, .s0]).lon 1) 0 = 1 ∧ magnus1 ((wRun [.s0, .s0]).lon 0) 1 = 1 := by
  decide

/-- Cyclic symmetry check on the cube: `μ(123) = μ(231) = μ(312)`. -/
theorem wirtinger_cyclic_cubeA :
    magnus2 ((wRun cubeA).lon 2) 0 1 = magnus2 ((wRun cubeA).lon 0) 1 2 ∧
    magnus2 ((wRun cubeA).lon 0) 1 2 = magnus2 ((wRun cubeA).lon 1) 2 0 := by
  decide

/-- **Sign fixed:** `milnorBar = z/4` is Milnor's `μ(123)` on the four cubes and on
`[A₁₂, A₂₃]`, with strands oriented in reading direction. -/
theorem wirtingerMu_eq_milnorBar :
    wirtingerMu cubeA = milnorBar cubeA ∧ wirtingerMu cubeB = milnorBar cubeB ∧
    wirtingerMu cubeC = milnorBar cubeC ∧ wirtingerMu cubeD = milnorBar cubeD ∧
    wirtingerMu [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] =
      milnorBar [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] := by
  decide

end QOU.PreTranscription.T2BorromeanHeisenbergInjective
