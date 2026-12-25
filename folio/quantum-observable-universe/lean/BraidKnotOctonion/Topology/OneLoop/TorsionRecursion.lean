import BraidKnotOctonion.Topology.OneLoop.TestVectors
import Mathlib.Data.Fintype.Perm

/-!
# The torsion of a 2-bridge knot is the derivative of the last segment variable

Let the segment variables satisfy the recursion of the critical point equations and the last equation
`x p = 0`. Move `x 1` by `ε`, and let `δ` be the first-order term of `x p`, the derivative `d x_p / d x_1`. Then for
the adjoint representation of the group of the knot given by the segment variables,

`2 / τ = ± δ` (`Word.hasInvTorsion_holonomy`),

where `τ` is the torsion of Dehn's presentation of the diagram with the bases given by the meridian and the
boundary torus.
Any commutative ring; the factor `2` is not divided.

The proof evaluates the determinant of the definition on test vectors: three for conjugation, three deformations of the
representation, one for `u`, and the unit vectors for the other generators.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ} {A : Type*} [CommRing A]

/-- The coordinates of the square map. -/
abbrev Slot (n : ℕ) := (Gen n × Fin 3) ⊕ Unit

/-- The coordinates by kind. -/
@[elab_as_elim]
theorem slotCases {P : Slot n → Prop} (B0 : P (.inl (.inl 0, 0))) (B1 : P (.inl (.inl 0, 1)))
    (B2 : P (.inl (.inl 0, 2))) (T0 : P (.inl (.inl 1, 0))) (T1 : P (.inl (.inl 1, 1)))
    (T2 : P (.inl (.inl 1, 2))) (S : ∀ k, P (.inl (.inl 2, k))) (R : ∀ i k, P (.inl (.inr i, k)))
    (U : P (.inr ())) (i : Slot n) : P i := by
  rcases i with ⟨i | i, k⟩ | _
  · fin_cases i
    · fin_cases k
      exacts [B0, B1, B2]
    · fin_cases k
      exacts [T0, T1, T2]
    · exact S k
  · exact R i k
  · exact U

/-- The order of the bases that we use: the closing relation goes to the outer region, the data `pi` to the
region below the crossing `0`, the relation of the crossing `0` to the region beside it. -/
def slotEquiv (n : ℕ) : Slot n ≃ (Rel n × Fin 3) ⊕ Fin 3 ⊕ Unit where
  toFun
    | .inl (.inl 0, k) => .inl (.inl 0, k)
    | .inl (.inl 1, k) => .inr (.inl k)
    | .inl (.inl 2, k) => .inl (.inl 1, k)
    | .inl (.inr i, k) => .inl (.inr i, k)
    | .inr () => .inr (.inr ())
  invFun
    | .inl (.inl 0, k) => .inl (.inl 0, k)
    | .inl (.inl 1, k) => .inl (.inl 2, k)
    | .inl (.inr i, k) => .inl (.inr i, k)
    | .inr (.inl k) => .inl (.inl 1, k)
    | .inr (.inr ()) => .inr ()
  left_inv := by
    rintro (⟨i | i, k⟩ | _)
    · fin_cases i <;> rfl
    · rfl
    · rfl
  right_inv := by
    rintro (⟨i | i, k⟩ | _ | _)
    · fin_cases i <;> rfl
    · rfl
    · rfl
    · rfl

/-- **The test vectors**, from the three deformations `c₀, c₁, c₂`. -/
def testVec (r : RegionLabels n (SL2 A)) (c₀ c₁ c₂ : Gen n × Fin 3 → A) : Slot n → Slot n → A
  | .inl (.inl 0, 0) => Sum.elim 0 1
  | .inl (.inl 0, 1) => Sum.elim c₀ 0
  | .inl (.inl 0, 2) => Sum.elim c₁ 0
  | .inl (.inl 1, k) => Sum.elim (dZero r (Pi.single k 1)) 0
  | .inl (.inl 2, k) => Pi.single (.inl (.inl 2, k)) 1
  | .inl (.inr i, k) => Pi.single (.inl (.inr i, k)) 1
  | .inr () => Sum.elim c₂ 0

/-- The order of the columns in which the test vectors are triangular. -/
def testPerm (n : ℕ) : Slot n → Slot n
  | .inl (.inl 0, 0) => .inl (.inl 1, 1)
  | .inl (.inl 0, 1) => .inl (.inl 1, 2)
  | .inl (.inl 0, 2) => .inr ()
  | .inl (.inl 1, 0) => .inl (.inl 0, 2)
  | .inl (.inl 1, 1) => .inl (.inl 1, 0)
  | .inl (.inl 1, 2) => .inl (.inl 0, 1)
  | .inl (.inl 2, k) => .inl (.inl 2, k)
  | .inl (.inr i, k) => .inl (.inr i, k)
  | .inr () => .inl (.inl 0, 0)

theorem testPerm_bijective (n : ℕ) : Function.Bijective (testPerm n) := by
  refine Function.Surjective.bijective_of_finite ?_
  rintro (⟨i | i, k⟩ | _)
  · fin_cases i
    · fin_cases k
      exacts [⟨.inr (), rfl⟩, ⟨.inl (.inl 1, 2), rfl⟩, ⟨.inl (.inl 1, 0), rfl⟩]
    · fin_cases k
      exacts [⟨.inl (.inl 1, 1), rfl⟩, ⟨.inl (.inl 0, 0), rfl⟩, ⟨.inl (.inl 0, 1), rfl⟩]
    · exact ⟨.inl (.inl 2, k), rfl⟩
  · exact ⟨.inl (.inr i, k), rfl⟩
  · exact ⟨.inl (.inl 0, 2), rfl⟩

/-- The blocks of the matrix of the test vectors. -/
def testBlock (n : ℕ) : Slot n → Fin 8
  | .inl (.inl 0, 0) => 2
  | .inl (.inl 0, 1) => 3
  | .inl (.inl 0, 2) => 4
  | .inl (.inl 1, 0) => 5
  | .inl (.inl 1, 1) => 6
  | .inl (.inl 1, 2) => 1
  | .inl (.inl 2, _) => 0
  | .inl (.inr _, _) => 0
  | .inr () => 7

/-- The other generators. -/
def restSlot (n : ℕ) : Option (Fin n) × Fin 3 → Slot n
  | (none, k) => .inl (.inl 2, k)
  | (some i, k) => .inl (.inr i, k)

theorem restSlot_injective (n : ℕ) : Function.Injective (restSlot n) := by
  rintro ⟨_ | i, k⟩ ⟨_ | j, l⟩ h <;> simp [restSlot] at h <;> simp [h]

/-- **The determinant of the test vectors.** -/
theorem exists_det_testVec {r : RegionLabels n (SL2 A)} {z ζ : A} (hB : r.outer true = merB)
    (hT : r.top false = para z 0) {c₀ c₁ c₂ : Gen n × Fin 3 → A}
    (h0B : ∀ k, c₀ (.inl 0, k) = 0) (h0T : ∀ k, c₀ (.inl 1, k) = (![0, 0, ζ] : Fin 3 → A) k)
    (h1B : ∀ k, c₁ (.inl 0, k) = 0) (h1T : ∀ k, c₁ (.inl 1, k) = (![1, 0, 0] : Fin 3 → A) k)
    (h2B : ∀ k, c₂ (.inl 0, k) = (![0, 0, 1] : Fin 3 → A) k) (h2T : ∀ k, c₂ (.inl 1, k) = 0) :
    ∃ u : ℤˣ, famDet (testVec r c₀ c₁ c₂) = ((u : ℤ) : A) * (2 * ζ * z) := by
  set C := testVec r c₀ c₁ c₂ with hC
  set σ : Equiv.Perm (Slot n) := Equiv.ofBijective _ (testPerm_bijective n) with hσ
  have hdB : ∀ k l, dZero r (Pi.single l 1) (.inl 0, k) =
      (![![0, 2, 1], ![0, 0, -1], ![0, 0, 0]] : Fin 3 → Fin 3 → A) k l := fun k l => by
    change ((Pi.single l 1 : Fin 3 → A) - Ad (r.outer true) _) k = _
    rw [hB, Ad_apply]
    fin_cases k <;> fin_cases l <;> simp [merB_a, merB_b, merB_c, merB_d]
  have hdT : ∀ k l, dZero r (Pi.single l 1) (.inl 1, k) =
      (![![0, 0, 0], ![z, 0, 0], ![z ^ 2, -(2 * z), 0]] : Fin 3 → Fin 3 → A) k l := fun k l => by
    change ((Pi.single l 1 : Fin 3 → A) - Ad (r.top false) _) k = _
    rw [hT, Ad_apply]
    fin_cases k <;> fin_cases l <;> simp [para_a, para_b, para_c, para_d]
  have htri : ∀ i j, testBlock n j < testBlock n i → C (σ j) i = 0 := by
    intro i j hij
    change testVec r c₀ c₁ c₂ (testPerm n j) i = 0
    induction i using slotCases <;> induction j using slotCases <;>
      first
        | exact absurd hij (lt_irrefl _)
        | (simp [testBlock] at hij; done)
        | simp [testVec, testPerm, hdB, hdT, h0B, h0T, h1B, h1T, h2B, h2T]
  have hdet : famDet (fun j => C (σ j)) = -(2 * ζ * z) := by
    have single : ∀ (k : Fin 8) (j₀ : Slot n), (∀ j, testBlock n j = k ↔ j = j₀) →
        blockDet (fun j => C (σ j)) (testBlock n) k =
          testVec r c₀ c₁ c₂ (testPerm n j₀) j₀ := fun k j₀ h => blockDet_single _ _ k j₀ h
    have hrest : blockDet (fun j => C (σ j)) (testBlock n) 0 = 1 := by
      rw [blockDet_equiv _ _ 0 (restSlot n) (restSlot_injective n)]
      · refine Eq.trans (congrArg famDet ?_) famDet_one
        ext ⟨j, l⟩ ⟨i, k⟩
        change testVec r c₀ c₁ c₂ (testPerm n (restSlot n (j, l))) (restSlot n (i, k)) = _
        rcases i with _ | i <;> rcases j with _ | j <;>
          simp [testVec, testPerm, restSlot, Pi.single_apply]
      · intro j
        induction j using slotCases with
        | S k => exact ⟨fun _ => ⟨(none, k), rfl⟩, fun _ => rfl⟩
        | R i k => exact ⟨fun _ => ⟨(some i, k), rfl⟩, fun _ => rfl⟩
        | _ =>
          constructor
          · intro h; exact absurd h (by simp [testBlock])
          · rintro ⟨⟨_ | i, k⟩, h⟩ <;> simp [restSlot] at h
    rw [famDet_triangular_fintype _ (testBlock n) htri, Fin.prod_univ_eight, hrest,
      single 1 (.inl (.inl 1, 2)) ?_, single 2 (.inl (.inl 0, 0)) ?_, single 3 (.inl (.inl 0, 1)) ?_,
      single 4 (.inl (.inl 0, 2)) ?_, single 5 (.inl (.inl 1, 0)) ?_, single 6 (.inl (.inl 1, 1)) ?_,
      single 7 (.inr ()) ?_]
    · simp [testVec, testPerm, hdB, hdT, h0T, h1T, h2B]; ring
    all_goals
      intro j
      induction j using slotCases <;> simp [testBlock]
  refine ⟨-Equiv.Perm.sign σ, ?_⟩
  have h := famDet_perm σ C
  rw [hdet] at h
  have hs : ((Equiv.Perm.sign σ : ℤ) : A) * ((Equiv.Perm.sign σ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  push_cast
  linear_combination (-((Equiv.Perm.sign σ : ℤ) : A)) * h - famDet C * hs

/-! ## The other generators -/

/-- The generator `t₁` or the region below a crossing. -/
def restGen : Option (Fin n) → Gen n
  | none => .inl 2
  | some i => .inr i

/-- The relation that contains it last. -/
def restRel : Option (Fin n) → Rel n
  | none => .inl 1
  | some i => .inr i

/-- The order of the crossings. -/
def restOrd : Option (Fin n) → ℕ
  | none => 0
  | some i => i.val + 1

theorem restOrd_injective : Function.Injective (restOrd (n := n)) := by
  rintro (_ | i) (_ | j) h <;> simp [restOrd] at h ⊢
  exact Fin.ext h

/-- **The other generators and their relations** form a triangular block with a determinant `± 1`. -/
theorem exists_det_rest (w : Word n) (r : RegionLabels n (SL2 A)) :
    ∃ u : ℤˣ, famDet (fun (j i : Option (Fin n) × Fin 3) =>
      w.dOne r (Pi.single (restGen j.1, j.2) 1) (restRel i.1, i.2)) = ((u : ℤ) : A) := by
  set M := fun (j i : Option (Fin n) × Fin 3) =>
      w.dOne r (Pi.single (restGen j.1, j.2) 1) (restRel i.1, i.2) with hM
  let b : Option (Fin n) × Fin 3 → ℕᵒᵈ := fun i => OrderDual.toDual (restOrd i.1)
  -- The values of a unit vector at the regions.
  have hout : ∀ (j : Option (Fin n) × Fin 3) c,
      (tanLabels (Pi.single (restGen j.1, j.2) (1 : A)) : RegionLabels n _).outer c = 0 := by
    rintro ⟨_ | j, l⟩ c <;> cases c <;> ext k <;> simp [tanLabels, restGen]
  have htopF : ∀ (j : Option (Fin n) × Fin 3),
      (tanLabels (Pi.single (restGen j.1, j.2) (1 : A)) : RegionLabels n _).top false = 0 := by
    rintro ⟨_ | j, l⟩ <;> ext k <;> simp [tanLabels, restGen]
  have htopT : ∀ (j : Fin n) (l : Fin 3),
      (tanLabels (Pi.single (restGen (some j), l) (1 : A)) : RegionLabels n _).top true = 0 := by
    intro j l; ext k; simp [tanLabels, restGen]
  have hreg : ∀ (j : Fin n) (l : Fin 3) (i : Fin (n + 1)), i ≠ j.succ →
      (tanLabels (Pi.single (restGen (some j), l) (1 : A)) : RegionLabels n _).reg i = 0 := by
    intro j l i hi
    cases i using Fin.cases with
    | zero => rfl
    | succ i =>
      have : i ≠ j := fun e => hi (e ▸ rfl)
      ext k; simp [tanLabels, restGen, this]
  have habove : ∀ (j : Fin n) (l : Fin 3) (c : Bool) (i : Fin n), i ≤ j →
      (tanLabels (Pi.single (restGen (some j), l) (1 : A)) : RegionLabels n _).above w c i.succ = 0 := by
    intro j l c i hi
    unfold RegionLabels.above
    split_ifs with h
    · cases c
      · exact htopF (some j, l)
      · exact htopT j l
    · refine hreg j l _ fun e => ?_
      have : w.before c i.succ < i.succ := by
        rcases w.before_cases c i.succ with ⟨h', -⟩ | ⟨-, h', -⟩
        · exact absurd h' h
        · exact h'
      rw [e] at this
      exact absurd (Fin.succ_lt_succ_iff.1 this) (not_lt.2 hi)
  have htri : ∀ i j, b j < b i → M j i = 0 := by
    rintro ⟨i, k⟩ ⟨j, l⟩ hij
    have hij : restOrd i < restOrd j := hij
    rcases j with _ | j
    · exact absurd hij (Nat.not_lt_zero _)
    rcases i with _ | i
    · change crossDefect _ _ _ _ _ _ k = 0
      rw [hout (some j, l), hout (some j, l), htopF (some j, l), htopT]
      simp [crossDefect]
    · have hlt : i < j := Fin.lt_def.2 (by simpa [restOrd] using hij)
      change crossDefect _ _ _ _ _ _ k = 0
      rw [hout (some j, l), habove _ _ _ _ hlt.le, habove _ _ _ _ hlt.le,
        hreg _ _ _ fun e => hlt.ne (Fin.succ_injective _ e)]
      simp [crossDefect]
  rw [famDet_triangular M b htri]
  refine Finset.prod_induction _ (fun x : A => ∃ u : ℤˣ, x = ((u : ℤ) : A)) ?_ ⟨1, by simp⟩ ?_
  · rintro _ _ ⟨u, rfl⟩ ⟨v, rfl⟩
    exact ⟨u * v, by push_cast; rfl⟩
  · intro a ha
    obtain ⟨⟨i, k₀⟩, -, rfl⟩ := Finset.mem_image.1 ha
    rw [blockDet_equiv M b (b (i, k₀)) (fun k : Fin 3 => (i, k)) (fun k l h => (Prod.ext_iff.1 h).2)
      fun j => ⟨fun h => ⟨j.2, Prod.ext (restOrd_injective (OrderDual.toDual.injective h)).symm rfl⟩,
        by rintro ⟨k, rfl⟩; rfl⟩]
    rcases i with _ | i
    · refine ⟨1, ?_⟩
      rw [show (fun l k : Fin 3 => M (none, l) (none, k)) =
        fun l => Ad (r.outer true * (r.top true)⁻¹) (Pi.single l 1) from ?_, famDet_single, det_Ad]
      · simp
      · ext l k
        change crossDefect _ _ _ _ _ _ k = _
        rw [hout (none, l), hout (none, l), htopF (none, l),
          show (tanLabels (Pi.single (restGen none, l) (1 : A)) : RegionLabels n _).top true =
            Pi.single l 1 by ext k; simp [tanLabels, restGen, Pi.single_apply]]
        simp [crossDefect]
    · refine ⟨-1, ?_⟩
      rw [show (fun l k : Fin 3 => M (some i, l) (some i, k)) = fun l =>
        (-Ad (r.above w (w.letter i.succ) i.succ * (r.above w (!w.letter i.succ) i.succ)⁻¹))
          (Pi.single l 1) from ?_, famDet_single, ← neg_one_smul A, LinearMap.det_smul, det_Ad]
      · rcases subsingleton_or_nontrivial A with _ | _
        · exact Subsingleton.elim _ _
        · simp; norm_num
      · ext l k
        change crossDefect _ _ _ _ _ _ k = _
        rw [hout (some i, l), habove _ _ _ _ le_rfl, habove _ _ _ _ le_rfl,
          show (tanLabels (Pi.single (restGen (some i), l) (1 : A)) : RegionLabels n _).reg i.succ =
            Pi.single l 1 by ext k; simp [tanLabels, restGen, Pi.single_apply]]
        simp [crossDefect]

/-! ## The torsion -/

/-- The functional of the meridian, `c ↦ tr (B c(B))`. -/
def meridianForm (r : RegionLabels n (SL2 A)) : (Gen n × Fin 3 → A) →ₗ[A] A :=
  trPair (r.outer true) ∘ₗ LinearMap.funLeft A A fun k => (.inl 0, k)

/-- The blocks of the evaluated square map. -/
def valueBlock (n : ℕ) : Slot n → Fin 6
  | .inl (.inl 0, 0) => 5
  | .inl (.inl 0, 1) => 1
  | .inl (.inl 0, 2) => 2
  | .inl (.inl 1, _) => 0
  | .inl (.inl 2, _) => 4
  | .inl (.inr _, _) => 4
  | .inr () => 3

/-- **The determinant of the square map**, from three deformations `c₀, c₁, c₂` for which only the closing relation
fails, by `(∗, h, 0)`, `(∗, ∗, t)` and any vector, and which change the trace of the meridian by `0, 0, 1`. -/
theorem exists_det_torsionMap (w : Word n) {c : Bool} {T : SL2 A} {z ζ h t : A}
    (hT : T = para z 0) (hr : w.Dehn (w.openLabels merB T)) (hc : w.sg c n (some (w.lt n)) = 1)
    {c₀ c₁ c₂ : Gen n × Fin 3 → A} {l₀ l₁ l₂ : Fin 3 → A}
    (h0B : ∀ k, c₀ (.inl 0, k) = 0) (h0T : ∀ k, c₀ (.inl 1, k) = (![0, 0, ζ] : Fin 3 → A) k)
    (h1B : ∀ k, c₁ (.inl 0, k) = 0) (h1T : ∀ k, c₁ (.inl 1, k) = (![1, 0, 0] : Fin 3 → A) k)
    (h2B : ∀ k, c₂ (.inl 0, k) = (![0, 0, 1] : Fin 3 → A) k) (h2T : ∀ k, c₂ (.inl 1, k) = 0)
    (hd0 : ∀ p, w.dOne (w.openLabels merB T) c₀ p = if p.1 = .inl 0 then l₀ p.2 else 0)
    (hd1 : ∀ p, w.dOne (w.openLabels merB T) c₁ p = if p.1 = .inl 0 then l₁ p.2 else 0)
    (hd2 : ∀ p, w.dOne (w.openLabels merB T) c₂ p = if p.1 = .inl 0 then l₂ p.2 else 0)
    (hl0 : l₀ 1 = h) (hl0' : l₀ 2 = 0) (hl1 : l₁ 2 = t) :
    ∃ u : ℤˣ, ∀ (pi : (Gen n × Fin 3 → A) →ₗ[A] Fin 3 → A) (v : Rel n × Fin 3 → A),
      w.torusClose c merB (w.lev merB T n) (Pi.single 0 1) *
        LinearMap.det (LinearMap.funLeft A A (slotEquiv n) ∘ₗ
          torsionMap (w.dOne (w.openLabels merB T)) (meridianForm (w.openLabels merB T)) pi v) *
        (2 * ζ * z) = ((u : ℤ) : A) * (h * t) *
          LinearMap.det (pi ∘ₗ dZero (w.openLabels merB T)) * w.torus c merB T v := by
  set r := w.openLabels merB T with hrdef
  obtain ⟨u₁, hu₁⟩ := exists_det_testVec (r := r) (z := z) (ζ := ζ) rfl hT h0B h0T h1B h1T h2B h2T
  obtain ⟨u₂, hu₂⟩ := w.exists_det_rest r
  refine ⟨u₁ * u₂, fun pi v => ?_⟩
  set G := LinearMap.funLeft A A (slotEquiv n) ∘ₗ torsionMap (w.dOne r) (meridianForm r) pi v with hG
  let toSlot : Rel n × Fin 3 → Slot n := fun p => (slotEquiv n).symm (.inl p)
  let Φ : (Slot n → A) →ₗ[A] A := w.torus c merB T ∘ₗ LinearMap.funLeft A A toSlot
  let i₀ : Slot n := .inl (.inl 0, 0)
  let C := testVec r c₀ c₁ c₂
  -- The values of the square map.
  have hval : ∀ X a, G (Sum.elim X a) = fun s => Sum.elim (w.dOne r X + a () • v)
      (Sum.elim (pi X) fun _ => meridianForm r X) (slotEquiv n s) := fun X a => rfl
  have hΦ : ∀ X a, Φ (G (Sum.elim X a)) = a () * w.torus c merB T v := fun X a => by
    have e : LinearMap.funLeft A A toSlot (G (Sum.elim X a)) = w.dOne r X + a () • v := by
      ext p
      rw [hval, LinearMap.funLeft_apply]
      change Sum.elim _ _ (slotEquiv n ((slotEquiv n).symm (.inl p))) = _
      rw [Equiv.apply_symm_apply]; rfl
    change w.torus c merB T (LinearMap.funLeft A A toSlot _) = _
    rw [e, map_add, w.torus_dOne hr hc, map_smul, zero_add, smul_eq_mul]
  have hsingle : ∀ p : Gen n × Fin 3, (Pi.single (.inl p) 1 : Slot n → A) =
      Sum.elim (Pi.single p 1) 0 := fun p => by
    ext (q | q) <;> simp [Pi.single_apply]
  have hmer : ∀ X, meridianForm r X = X (.inl 0, 2) := fun X => by
    change trPair merB _ = _
    rw [trPair_apply, merB_a, merB_b, merB_c, merB_d]
    simp [LinearMap.funLeft_apply]
  have hdZ : ∀ l, w.dOne r (dZero r l) = 0 := fun l => w.dOne_dZero hr l
  have hdZB : ∀ l, dZero r l (.inl 0, 2) = 0 := fun l => by
    change (l - Ad merB l) 2 = 0
    rw [Ad_apply]; simp [merB_a, merB_b, merB_c, merB_d]
  set M : Slot n → Slot n → A := fun j i => if i = i₀ then Φ (G (C j)) else G (C j) i with hM
  have htest := famDet_test G Φ C i₀
  -- The columns whose defect is only in the closing relation.
  have hG0 : ∀ (X : Gen n × Fin 3 → A) (l : Fin 3 → A), (∀ p, w.dOne r X p = if p.1 = .inl 0 then l p.2 else 0) →
      (∀ k, G (Sum.elim X 0) (.inl (.inl 0, k)) = l k) ∧
      (∀ k, G (Sum.elim X 0) (.inl (.inl 1, k)) = pi X k) ∧
      (∀ k, G (Sum.elim X 0) (.inl (.inl 2, k)) = 0) ∧
      (∀ i k, G (Sum.elim X 0) (.inl (.inr i, k)) = 0) ∧
      G (Sum.elim X 0) (.inr ()) = X (.inl 0, 2) := fun X l hX => by
    have e : w.dOne r X + (0 : Unit → A) () • v = w.dOne r X := by simp
    refine ⟨fun k => ?_, fun k => ?_, fun k => ?_, fun i k => ?_, ?_⟩ <;> rw [hval, e]
    · exact (hX (.inl 0, k)).trans (if_pos rfl)
    · rfl
    · exact (hX (.inl 1, k)).trans (if_neg (by simp))
    · exact (hX (.inr i, k)).trans (if_neg (by simp))
    · exact hmer X
  obtain ⟨a1, a2, a3, a4, a5⟩ := hG0 c₀ l₀ hd0
  obtain ⟨b1, b2, b3, b4, b5⟩ := hG0 c₁ l₁ hd1
  obtain ⟨d1, d2, d3, d4, d5⟩ := hG0 c₂ l₂ hd2
  have hz := fun l => hG0 (dZero r (Pi.single l 1)) 0 fun p => by rw [hdZ]; simp
  have z1 := fun l => (hz l).1
  have z2 := fun l => (hz l).2.1
  have z3 := fun l => (hz l).2.2.1
  have z4 := fun l => (hz l).2.2.2.1
  have z5 := fun l => (hz l).2.2.2.2
  have hM0 : ∀ j, M j i₀ = Φ (G (C j)) := fun j => by
    exact if_pos rfl
  have hM1 : ∀ i j, i ≠ i₀ → M j i = G (C j) i := fun i j h => if_neg h
  -- The other unit vectors do not meet the meridian.
  have hrow : ∀ (j : Option (Fin n) × Fin 3), C (restSlot n j) =
      Sum.elim (Pi.single (restGen j.1, j.2) 1) 0 := by
    rintro ⟨_ | j, l⟩ <;> exact hsingle _
  have hrestU : ∀ j, G (C (restSlot n j)) (.inr ()) = 0 := fun j => by
    rw [hrow, hval]
    change meridianForm r _ = 0
    rw [hmer]
    rcases j with ⟨_ | j, l⟩ <;> simp [restGen]
  have htri : ∀ i j, valueBlock n j < valueBlock n i → M j i = 0 := by
    intro i j hij
    by_cases hi : i = i₀
    · -- The row of the functional.
      subst hi
      have hj : ∃ X : Gen n × Fin 3 → A, C j = Sum.elim X (0 : Unit → A) := by
        induction j using slotCases with
        | B0 => exact absurd hij (lt_irrefl _)
        | B1 => exact ⟨_, rfl⟩
        | B2 => exact ⟨_, rfl⟩
        | T0 => exact ⟨_, rfl⟩
        | T1 => exact ⟨_, rfl⟩
        | T2 => exact ⟨_, rfl⟩
        | S k => exact ⟨_, hsingle _⟩
        | R i k => exact ⟨_, hsingle _⟩
        | U => exact ⟨_, rfl⟩
      obtain ⟨X, hX⟩ := hj
      rw [hM0, hX, hΦ]; simp
    · rw [hM1 i j hi]
      induction j using slotCases with
      | B0 => exact absurd hij (by have := (valueBlock n i).le_last; simpa [valueBlock] using this)
      | B1 =>
        change G (Sum.elim c₀ 0) i = 0
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | simp [a1, a3, a4, a5, h0B, hl0']
      | B2 =>
        change G (Sum.elim c₁ 0) i = 0
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | simp [b1, b3, b4, b5, h1B]
      | U =>
        change G (Sum.elim c₂ 0) i = 0
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | simp [d1, d3, d4, d5]
      | S k =>
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | exact hrestU (none, k)
      | R j k =>
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | exact hrestU (some j, k)
      | _ =>
        change G (Sum.elim (dZero r (Pi.single _ 1)) 0) i = 0
        induction i using slotCases <;> first
          | exact absurd rfl hi
          | (simp [valueBlock] at hij; done)
          | simp [z1, z3, z4, z5, hdZB]
  have hdet : famDet M = LinearMap.det (pi ∘ₗ dZero r) * h * t * ((u₂ : ℤ) : A) * w.torus c merB T v := by
    have b0 : blockDet M (valueBlock n) 0 = LinearMap.det (pi ∘ₗ dZero r) := by
      rw [blockDet_equiv M _ 0 (fun k : Fin 3 => (.inl (.inl 1, k) : Slot n))
        (fun k l h => by simpa using h)]
      · exact famDet_single (pi ∘ₗ dZero r)
      · intro j
        induction j using slotCases with
        | T0 => exact ⟨fun _ => ⟨0, rfl⟩, fun _ => rfl⟩
        | T1 => exact ⟨fun _ => ⟨1, rfl⟩, fun _ => rfl⟩
        | T2 => exact ⟨fun _ => ⟨2, rfl⟩, fun _ => rfl⟩
        | _ =>
          constructor
          · intro h; exact absurd h (by simp [valueBlock])
          · rintro ⟨k, h⟩; simp at h
    have b4' : blockDet M (valueBlock n) 4 = ((u₂ : ℤ) : A) := by
      rw [blockDet_equiv M _ 4 (restSlot n) (restSlot_injective n), ← hu₂]
      · congr 1
        ext j i
        rw [hM1 _ _ (by rcases i with ⟨_ | i, k⟩ <;> simp [i₀, restSlot]), hrow, hval]
        rcases i with ⟨_ | i, k⟩ <;> simp [restSlot, slotEquiv, restRel]
      · intro j
        induction j using slotCases with
        | S k => exact ⟨fun _ => ⟨(none, k), rfl⟩, fun _ => rfl⟩
        | R i k => exact ⟨fun _ => ⟨(some i, k), rfl⟩, fun _ => rfl⟩
        | _ =>
          constructor
          · intro h; exact absurd h (by simp [valueBlock])
          · rintro ⟨⟨_ | i, k⟩, h⟩ <;> simp [restSlot] at h
    rw [famDet_triangular_fintype M (valueBlock n) htri, Fin.prod_univ_six, b0, b4',
      blockDet_single M _ 1 (.inl (.inl 0, 1)) ?_, blockDet_single M _ 2 (.inl (.inl 0, 2)) ?_,
      blockDet_single M _ 3 (.inr ()) ?_, blockDet_single M _ 5 (.inl (.inl 0, 0)) ?_,
      hM1 _ _ (by simp [i₀]), hM1 _ _ (by simp [i₀]), hM1 _ _ (by simp [i₀]), hM0]
    · have e1 : G (C (.inl (.inl 0, 1))) (.inl (.inl 0, 1)) = h := (a1 1).trans hl0
      have e2 : G (C (.inl (.inl 0, 2))) (.inl (.inl 0, 2)) = t := (b1 2).trans hl1
      have e3 : G (C (.inr ())) (.inr ()) = 1 := d5.trans (h2B 2)
      have e4 : Φ (G (C (.inl (.inl 0, 0)))) = w.torus c merB T v :=
        (hΦ 0 1).trans (one_mul _)
      rw [e1, e2, e3, e4]; ring
    all_goals
      intro j
      induction j using slotCases <;> simp [valueBlock]
  have hΦ₀ : Φ (Pi.single i₀ 1) = w.torusClose c merB (w.lev merB T n) (Pi.single 0 1) := by
    have e : ∀ q : Rel n × Fin 3, LinearMap.funLeft A A toSlot (Pi.single i₀ 1) q =
        (Pi.single (.inl 0, 0) 1 : Rel n × Fin 3 → A) q := fun q => by
      rw [LinearMap.funLeft_apply, Pi.single_apply, Pi.single_apply]
      refine if_congr ?_ rfl rfl
      exact (Equiv.symm_apply_eq _).trans ⟨fun h => Sum.inl_injective h, fun h => by rw [h]; rfl⟩
    change w.torus c merB T _ = _
    rw [show LinearMap.funLeft A A toSlot (Pi.single i₀ 1) = _ from funext e, torus,
      LinearMap.add_apply, LinearMap.add_apply, LinearMap.sum_apply]
    have e0 : LinearMap.funLeft A A (fun k : Fin 3 => ((.inl 0, k) : Rel n × Fin 3))
        (Pi.single (.inl 0, 0) 1) = Pi.single 0 1 := by
      ext k; simp [LinearMap.funLeft_apply, Pi.single_apply]
    have e1 : LinearMap.funLeft A A (fun k : Fin 3 => ((.inl 1, k) : Rel n × Fin 3))
        (Pi.single (.inl 0, 0) 1) = 0 := by
      ext k; simp [LinearMap.funLeft_apply, Pi.single_apply]
    have e2 : ∀ i, LinearMap.funLeft A A (fun k : Fin 3 => ((.inr i, k) : Rel n × Fin 3))
        (Pi.single (.inl 0, 0) 1) = 0 := fun i => by
      ext k; simp [LinearMap.funLeft_apply, Pi.single_apply]
    simp only [LinearMap.comp_apply, e0, e1, e2, map_zero, Finset.sum_const_zero, add_zero]
  rw [hu₁, hΦ₀] at htest
  change famDet M = _ at htest
  rw [hdet] at htest
  have hs : ((u₁ : ℤ) : A) * ((u₁ : ℤ) : A) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  push_cast
  linear_combination (-((u₁ : ℤ) : A)) * htest - (w.torusClose c merB (w.lev merB T n) (Pi.single 0 1) *
    LinearMap.det G * (2 * ζ * z)) * hs

end Word

end QOU.Core.OctahedralGluing
