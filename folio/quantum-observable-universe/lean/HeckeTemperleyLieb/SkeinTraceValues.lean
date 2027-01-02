import HeckeTemperleyLieb.JonesClosedBraid
import QOU.BraidsAndKnots.LinkCarrierConway

/-!
# A trace on the Hecke algebra is determined by its values at unlinks

A function `g` on the braids with `m + 1` strands satisfies the skein relation of the Hecke algebra if
`g(β σᵢ γ) − g(β σᵢ⁻¹ γ) = (s − s⁻¹) g(β γ)` (`BraidSkein`). If `g` also does not change under conjugation, it is determined
by its values at the `2^m` increasing products of distinct generators (`BraidSkein.eq_zero_of_increasing`), over every
commutative ring and for every number of strands. It is enough that `g(σᵢ u) = g(u σᵢ)` for all `i` except the last.

The closure of an increasing product of `k` generators is the unlink with `m + 1 − k` components. So the Jones polynomial, the
Conway polynomial and the exponent sum have, at such a product, values which depend only on `m` and `k` (`Increasing.jones`,
`Increasing.conway`, `Increasing.writhe_eq`), and an identity between such functions of the closed braid is a check of `m + 1`
values.

The proof is by induction on the number of strands: the Hecke algebra on `m + 2` strands is spanned by the algebra `H` on
`m + 1` strands and by `H σ H`, `σ` the last generator (`incl_sandwich_induction`).
-/

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.OcneanuTraceAnyRing
  QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R] {s : Rˣ}

/-- The skein relation of the Hecke algebra for functions on braids with a fixed number of strands. -/
def BraidSkein (s : Rˣ) {m : ℕ} (h : Braid m → R) : Prop :=
  ∀ (β γ : Braid m) (i : Fin m), h (β * σ i * γ) - h (β * (σ i)⁻¹ * γ) = ((s : R) - ↑s⁻¹) * h (β * γ)

theorem BraidSkein.mem {m : ℕ} {h : Braid m → R} (hh : BraidSkein s h) : h ∈ SkeinFun (s : R) ↑s⁻¹ (1 : Rˣ) R m :=
  fun β γ i => by simpa only [one_smul, inv_one, smul_eq_mul] using hh β γ i

theorem BraidSkein.act {m : ℕ} {h : Braid m → R} (hh : BraidSkein s h) (b : Braid m) :
    (heckeAct (Units.mul_inv s) m (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) m b : Hecke R (s : R) ↑s⁻¹ m)
      (⟨h, hh.mem⟩ : SkeinFun (s : R) ↑s⁻¹ (1 : Rˣ) R m)).1 1 = h b := by
  rw [heckeAct_rep, one_zpow, one_smul, one_mul]

theorem writhe_cross {m : ℕ} (β γ : Braid m) (i : Fin m) : Multiplicative.toAdd (writhe m (β * σ i * γ))
    = Multiplicative.toAdd (writhe m (β * γ)) + 1 := by
  simp only [_root_.map_mul, toAdd_mul, writhe_σ, toAdd_ofAdd]; ring

theorem writhe_cross_inv {m : ℕ} (β γ : Braid m) (i : Fin m) : Multiplicative.toAdd (writhe m (β * (σ i)⁻¹ * γ))
    = Multiplicative.toAdd (writhe m (β * γ)) - 1 := by
  simp only [_root_.map_mul, _root_.map_inv, toAdd_mul, toAdd_inv, writhe_σ, toAdd_ofAdd]; ring

theorem writhe_mul_comm {m : ℕ} (x y : Braid m) : writhe m (x * y) = writhe m (y * x) := by
  rw [_root_.map_mul, _root_.map_mul, mul_comm]

/-- The increasing products of `k` distinct generators, on `m + 1` strands. -/
inductive Increasing : ∀ m : ℕ, ℕ → Braid m → Prop
  | one : Increasing 0 0 1
  | stab {m k : ℕ} {w : Braid m} : Increasing m k w → Increasing (m + 1) k (QOU.LinkCarrier.stab m w)
  | top {m k : ℕ} {w : Braid m} : Increasing m k w → Increasing (m + 1) (k + 1) (QOU.LinkCarrier.stab m w * σlast m)

omit [CommRing R] in
/-- If `g(σᵢ u) = g(u σᵢ)` for all generators but the last, then `g(y u) = g(u y)` for the braids `y` without the last strand. -/
theorem comm_stab {m : ℕ} {g : Braid (m + 1) → R} (hc : ∀ i : Fin (m + 1), i.1 + 1 < m + 1 → ∀ u, g (σ i * u) = g (u * σ i))
    (y : Braid m) : ∀ u, g (QOU.LinkCarrier.stab m y * u) = g (u * QOU.LinkCarrier.stab m y) := by
  have hy : y ∈ Subgroup.closure (Set.range (σ : Fin m → Braid m)) := by
    rw [show Subgroup.closure (Set.range (σ : Fin m → Braid m)) = ⊤ from PresentedGroup.closure_range_of _]; trivial
  induction hy using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    intro u
    rw [stab_σ]
    exact hc i.castSucc (Nat.succ_lt_succ i.2) u
  | one => intro u; rw [_root_.map_one, one_mul, mul_one]
  | mul a b _ _ ha hb => intro u; rw [_root_.map_mul, mul_assoc, ha, mul_assoc, hb, mul_assoc]
  | inv a _ ha =>
    intro u
    have := ha ((QOU.LinkCarrier.stab m a)⁻¹ * u * (QOU.LinkCarrier.stab m a)⁻¹)
    rw [inv_mul_cancel_right, mul_assoc, mul_inv_cancel_left] at this
    rw [_root_.map_inv, this]

/-- **A skein function which commutes with all generators but the last is zero if it is zero at the increasing products.** -/
theorem BraidSkein.eq_zero_of_increasing : ∀ {m : ℕ} {g : Braid m → R}, BraidSkein s g →
    (∀ i : Fin m, i.1 + 1 < m → ∀ u, g (σ i * u) = g (u * σ i)) → (∀ k w, Increasing m k w → g w = 0) → ∀ b, g b = 0 := by
  intro m
  induction m with
  | zero =>
    intro g hh _ h0 b
    rw [← hh.act b]
    obtain ⟨c, hx⟩ := eq_smul_one_zero (s : R) ↑s⁻¹ (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) 0 b : Hecke R (s : R) ↑s⁻¹ 0)
    have e1 := hh.act 1
    rw [_root_.map_one, Units.val_one, h0 0 1 .one] at e1
    rw [hx, map_smul]; exact (congrArg (c * ·) e1).trans (mul_zero _)
  | succ m ih =>
    intro g hh hc h0 b
    have hs := comm_stab hc
    have a1 : ∀ u : Braid m, g (QOU.LinkCarrier.stab m u) = 0 :=
      ih (g := fun u => g (QOU.LinkCarrier.stab m u))
        (fun β γ i => by
          have := hh (QOU.LinkCarrier.stab m β) (QOU.LinkCarrier.stab m γ) i.castSucc
          simpa only [_root_.map_mul, _root_.map_inv, stab_σ] using this)
        (fun i _ u => by simp only [_root_.map_mul]; exact hs _ _) fun k w hw => h0 k _ hw.stab
    have a2 : ∀ u : Braid m, g (QOU.LinkCarrier.stab m u * σlast m) = 0 :=
      ih (g := fun u => g (QOU.LinkCarrier.stab m u * σlast m))
        (fun β γ i => by
          have := hh (QOU.LinkCarrier.stab m β) (QOU.LinkCarrier.stab m γ * σlast m) i.castSucc
          simpa only [_root_.map_mul, _root_.map_inv, stab_σ, mul_assoc] using this)
        (fun i hi u => by
          have hcomm : QOU.LinkCarrier.stab m (σ i) * σlast m = σlast m * QOU.LinkCarrier.stab m (σ i) := by
            rw [stab_σ, σlast]; exact σ_comm _ _ (by simp at hi ⊢; omega)
          simp only [_root_.map_mul]
          rw [mul_assoc, hs, mul_assoc, ← hcomm, mul_assoc]) fun k w hw => h0 (k + 1) _ hw.top
    rw [← hh.act b]
    generalize (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) (m + 1) b : Hecke R (s : R) ↑s⁻¹ (m + 1)) = x
    induction x using incl_sandwich_induction (s : R) ↑s⁻¹ with
    | h0 => simp
    | hadd x y hx hy => rw [map_add]; exact (congrArg₂ (· + ·) hx hy).trans (add_zero _)
    | hsmul c x hx => rw [map_smul]; exact (congrArg (c * ·) hx).trans (mul_zero _)
    | hincl a =>
      induction a using heckeRep_induction (s : R) ↑s⁻¹ (Units.mul_inv s) with
      | hadd x y hx hy => rw [map_add, map_add]; exact (congrArg₂ (· + ·) hx hy).trans (add_zero _)
      | hsmul c x hx => rw [map_smul, map_smul]; exact (congrArg (c * ·) hx).trans (mul_zero _)
      | hb u => rw [← heckeRep_stab, hh.act, a1]
    | hsand x y =>
      induction x using heckeRep_induction (s : R) ↑s⁻¹ (Units.mul_inv s) with
      | hadd x x' hx hx' =>
        rw [map_add, add_mul, add_mul, map_add]; exact (congrArg₂ (· + ·) hx hx').trans (add_zero _)
      | hsmul c x hx =>
        rw [map_smul, smul_mul_assoc, smul_mul_assoc, map_smul]; exact (congrArg (c * ·) hx).trans (mul_zero _)
      | hb x =>
        induction y using heckeRep_induction (s : R) ↑s⁻¹ (Units.mul_inv s) with
        | hadd y y' hy hy' => rw [map_add, mul_add, map_add]; exact (congrArg₂ (· + ·) hy hy').trans (add_zero _)
        | hsmul c y hy => rw [map_smul, mul_smul_comm, map_smul]; exact (congrArg (c * ·) hy).trans (mul_zero _)
        | hb y =>
          have e : heckeIncl R (s : R) ↑s⁻¹ m (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) m x) * top (s : R) ↑s⁻¹ m
              * heckeIncl R (s : R) ↑s⁻¹ m (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) m y)
              = (heckeRep (s : R) ↑s⁻¹ (Units.mul_inv s) (m + 1)
                  (QOU.LinkCarrier.stab m x * σlast m * QOU.LinkCarrier.stab m y) : Hecke R (s : R) ↑s⁻¹ (m + 1)) := by
            rw [_root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, heckeRep_stab, heckeRep_stab, σlast, heckeRep_σ]
          rw [e, hh.act, ← hs, ← mul_assoc, ← _root_.map_mul, a2]

/-! ## The Conway polynomial without division -/

/-- A Conway polynomial on closed braids at `z = s − s⁻¹`: the skein relation `∇(L₊) − ∇(L₋) = z ∇(L₀)`, the value `1` at the
unknot, and the value `0` when an unlinked strand is present. -/
structure IsConway (s : Rˣ) (D : BraidClosure → R) : Prop where
  skein : ∀ (m : ℕ) (β γ : Braid m) (i : Fin m),
    D (close ⟨m, β * σ i * γ⟩) - D (close ⟨m, β * (σ i)⁻¹ * γ⟩) = ((s : R) - ↑s⁻¹) * D (close ⟨m, β * γ⟩)
  unknot : D QOU.LinkCarrier.unknot = 1
  stab : ∀ (m : ℕ) (b : Braid m), D (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = 0

/-- The Conway polynomial of the corpus, where `s − s⁻¹` is a unit. -/
theorem isConway_conway (zinv : R) (hz : ((s : R) - ↑s⁻¹) * zinv = 1) :
    IsConway s (conway (s : R) ↑s⁻¹ zinv (Units.mul_inv s) hz) where
  skein := conway_skein _ _ _ _ _
  unknot := conway_unknot _ _ _ _ _
  stab m b := by
    have h1 := conway_skein (s : R) ↑s⁻¹ zinv (Units.mul_inv s) hz (m + 1) (QOU.LinkCarrier.stab m b) 1 (Fin.last m)
    rw [mul_one, mul_one, mul_one, show close ⟨m + 1, QOU.LinkCarrier.stab m b * σ (Fin.last m)⟩ = close ⟨m, b⟩ from
      Quot.sound (MarkovStep.stabPos m b), show close ⟨m + 1, QOU.LinkCarrier.stab m b * (σ (Fin.last m))⁻¹⟩ = close ⟨m, b⟩
      from Quot.sound (MarkovStep.stabNeg m b), sub_self] at h1
    linear_combination -zinv * h1 - (conway (s : R) ↑s⁻¹ zinv (Units.mul_inv s) hz
      (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩)) * hz

/-! ## The values at the increasing products -/

namespace Increasing

theorem le {m k : ℕ} {w : Braid m} (h : Increasing m k w) : k ≤ m := by
  induction h with
  | one => exact le_rfl
  | stab _ ih => exact ih.trans (Nat.le_succ _)
  | top _ ih => exact Nat.succ_le_succ ih

theorem eq_one {k : ℕ} {w : Braid 0} (h : Increasing 0 k w) : k = 0 ∧ w = 1 := by
  cases h; exact ⟨rfl, rfl⟩

theorem succ_cases {m k : ℕ} {w : Braid (m + 1)} (h : Increasing (m + 1) k w) :
    (∃ v, Increasing m k v ∧ w = QOU.LinkCarrier.stab m v)
      ∨ ∃ j v, k = j + 1 ∧ Increasing m j v ∧ w = QOU.LinkCarrier.stab m v * σlast m := by
  cases h with
  | stab h => exact .inl ⟨_, h, rfl⟩
  | top h => exact .inr ⟨_, _, rfl, h, rfl⟩

theorem writhe_eq {m k : ℕ} {w : Braid m} (h : Increasing m k w) : Multiplicative.toAdd (writhe m w) = k := by
  have hs : ∀ (m : ℕ) (w : Braid m), writhe (m + 1) (QOU.LinkCarrier.stab m w) = writhe m w := fun m w =>
    DFunLike.congr_fun (show (writhe (m + 1)).comp (QOU.LinkCarrier.stab m) = writhe m from
      hom_ext fun i => by rw [MonoidHom.comp_apply, stab_σ, writhe_σ, writhe_σ]) w
  induction h with
  | one => rw [_root_.map_one]; rfl
  | stab _ ih => rw [hs, ih]
  | top _ ih => rw [_root_.map_mul, hs, toAdd_mul, ih, σlast, writhe_σ, toAdd_ofAdd, Nat.cast_succ]

theorem jones {V : BraidClosure → R} (hV : IsJones s V) {m k : ℕ} {w : Braid m} (h : Increasing m k w) :
    V (close ⟨m, w⟩) = (-((s : R) + ↑s⁻¹)) ^ (m - k) := by
  induction h with
  | one => rw [Nat.sub_self, pow_zero]; exact hV.unknot
  | stab h ih => rw [hV.stab, ih, Nat.succ_sub h.le, pow_succ']
  | @top m k w _ ih =>
    rw [show close ⟨m + 1, QOU.LinkCarrier.stab m w * σlast m⟩ = close ⟨m, w⟩ from Quot.sound (MarkovStep.stabPos m w), ih,
      Nat.succ_sub_succ]

theorem conway {D : BraidClosure → R} (hD : IsConway s D) {m k : ℕ} {w : Braid m} (h : Increasing m k w) :
    D (close ⟨m, w⟩) = if k = m then 1 else 0 := by
  induction h with
  | one => exact hD.unknot
  | stab h _ => rw [hD.stab, if_neg (Nat.ne_of_lt (Nat.lt_succ_of_le h.le))]
  | @top m k w _ ih =>
    rw [show close ⟨m + 1, QOU.LinkCarrier.stab m w * σlast m⟩ = close ⟨m, w⟩ from Quot.sound (MarkovStep.stabPos m w), ih]
    simp only [Nat.succ_inj]

end Increasing

end QOU.LinkCarrier
