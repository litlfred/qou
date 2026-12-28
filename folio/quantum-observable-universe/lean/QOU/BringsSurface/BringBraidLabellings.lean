import MathlibExt.EquivariantTubeHom
import QOU.BraidsAndKnots.BraidTubes
import QOU.BringsSurface.HurwitzBoundAndTriangleGroups

set_option autoImplicit false

/-!
# Braid labellings of Bring's surface that respect its icosahedral symmetry

`Δ(2,5,5) = ⟨x, y | x², y⁵, (xy)⁵⟩` is the orbifold group of `𝓑 → 𝓑 / A₅`, and the fundamental
group `K` of Bring's surface `𝓑` is the kernel of `Δ(2,5,5) → A₅`. It does not depend on the map
(`ker_eq`). A homomorphism `f : K → B_n` is `A₅`-equivariant if every `δ` has some braid `b` with
`f (δ k δ⁻¹) = b f(k) b⁻¹` for all `k`.

* `exists_nontrivial`: there is a non-trivial one for every `n ≥ 10`.
* `exists_nonabelian`: there is one with non-commutative image for every `n ≥ 30`.

**The idea.** For `n = 10` there are five tubes of two strands, one for each point on which `A₅`
acts. For `n = 30` there are ten tubes of three strands, one for each *pair* of points. The
stabiliser of a pair is the preimage of `S₃`, the orbifold group of a torus with two cone points of
order two. It maps to `B₃` modulo the full twist: both cone points go to conjugates `s`, `g s g⁻¹`
of the half twist, and the product of the two is the commutator `[s, g]`, which is what the torus
needs. The elements of order two of `Δ(2,5,5)` therefore act on a tube by a half twist, whose square
is central but not trivial.

To get braids and not only braids modulo full twists, `g` has exponent sum zero. Then the loops of
`K` go to the commutator subgroup modulo full twists (`phi_ker`): after a character that kills `g`
only the sign remains with which `A₅` permutes the ordered pairs (`phi_pairs`). The commutator
subgroup meets the full twists trivially (`tw_inf`), so the lift is unique, and unique lifts are
equivariant (`exists_equivariant`).

-- Ref: audit `docs/audits/2026-12-14-e4-reducible-centralisers.md`, bean `qou-60sp`.
-/

namespace QOU.BringsSurface.BringBraidLabellings

open QOU.BringsSurface.HurwitzBoundAndTriangleGroups MathlibExt.EquivariantTubeHom
  QOU.MathlibExt.Braid QOU.BraidsAndKnots.BraidTubes

/-! ### The surface group of Bring's surface -/

/-- The orbifold group of `𝓑 → 𝓑 / A₅`. -/
abbrev Delta : Type := VonDyckGroup 2 5 5

abbrev x : Delta := vdGenA 2 5 5
abbrev y : Delta := vdGenB 2 5 5

/-- The double transposition `(1 3)(2 4)`. -/
def ax : Equiv.Perm (Fin 5) := Equiv.swap 1 3 * Equiv.swap 2 4

/-- The five-cycle `i ↦ i + 1`. -/
def ay : Equiv.Perm (Fin 5) := finRotate 5

/-- `Δ(2,5,5) → A₅`. -/
def toA5 : Delta →* Equiv.Perm (Fin 5) :=
  vonDyckLift (x := ax) (y := ay) (by decide) (by decide) (by decide)

@[simp] theorem toA5_x : toA5 x = ax := vonDyckLift_vdGenA _ _ _
@[simp] theorem toA5_y : toA5 y = ay := vonDyckLift_vdGenB _ _ _

/-- The fundamental group of Bring's surface, as the kernel of `Δ(2,5,5) → A₅`. -/
abbrev K : Subgroup Delta := toA5.ker

/-- Induction over the words in `x` and `y`. -/
theorem word_induction {P : Delta → Prop} (hx : P x) (hy : P y) (h1 : P 1)
    (hm : ∀ a b, P a → P b → P (a * b)) (d : Delta) : P d := by
  have hd : d ∈ Subgroup.closure ({x, y} : Set Delta) := by
    rw [closure_vdGen]; trivial
  induction hd using Subgroup.closure_induction'' with
  | mem a ha => rcases ha with rfl | rfl <;> assumption
  | inv_mem a ha =>
    rcases ha with rfl | rfl
    · rwa [show x⁻¹ = x from inv_eq_of_mul_eq_one_left (by rw [← pow_two]; exact vdGenA_pow 2 5 5)]
    · rw [show y⁻¹ = y * (y * (y * y)) from inv_eq_of_mul_eq_one_left (by
        have := vdGenB_pow 2 5 5
        simpa only [pow_succ, pow_zero, one_mul, mul_assoc] using this)]
      exact hm _ _ hy (hm _ _ hy (hm _ _ hy hy))
  | one => exact h1
  | mul a b _ _ ha hb => exact hm a b ha hb

/-! ### Ten tubes, one for each pair of points -/

/-- The ten pairs of points of `Fin 5`, numbered `01, 02, 03, 04, 12, 13, 14, 23, 24, 34`. -/
def pr : Fin 5 → Fin 5 → Fin 10 :=
  ![![0, 0, 1, 2, 3], ![0, 0, 4, 5, 6], ![1, 4, 0, 7, 8], ![2, 5, 7, 0, 9], ![3, 6, 8, 9, 0]]

theorem pr_surj : ∀ i : Fin 10, ∃ a b, a ≠ b ∧ pr a b = i := by decide

/-- `x` on the pairs. -/
def bx : Equiv.Perm (Fin 10) :=
  ⟨![2, 3, 0, 1, 9, 5, 7, 6, 8, 4], ![2, 3, 0, 1, 9, 5, 7, 6, 8, 4], by decide, by decide⟩

/-- `y` on the pairs. -/
def yp : Equiv.Perm (Fin 10) :=
  ⟨![4, 5, 6, 0, 7, 8, 1, 9, 2, 3], ![3, 6, 8, 9, 0, 1, 2, 4, 5, 7], by decide, by decide⟩

theorem bx_inv : bx⁻¹ 0 = 2 ∧ bx⁻¹ 1 = 3 ∧ bx⁻¹ 2 = 0 ∧ bx⁻¹ 3 = 1 ∧ bx⁻¹ 4 = 9 ∧
    bx⁻¹ 5 = 5 ∧ bx⁻¹ 6 = 7 ∧ bx⁻¹ 7 = 6 ∧ bx⁻¹ 8 = 8 ∧ bx⁻¹ 9 = 4 := by
  decide

theorem bxy_inv : (bx * yp)⁻¹ 0 = 8 ∧ (bx * yp)⁻¹ 1 = 9 ∧ (bx * yp)⁻¹ 2 = 3 ∧ (bx * yp)⁻¹ 3 = 6 ∧
    (bx * yp)⁻¹ 4 = 7 ∧
    (bx * yp)⁻¹ 5 = 1 ∧ (bx * yp)⁻¹ 6 = 4 ∧ (bx * yp)⁻¹ 7 = 2 ∧ (bx * yp)⁻¹ 8 = 5 ∧
    (bx * yp)⁻¹ 9 = 0 := by
  decide

theorem bxyy_inv : (bx * yp * yp)⁻¹ 1 = 7 ∧ (bx * yp * yp)⁻¹ 7 = 8 := by
  decide

theorem bxii_inv : (bx * yp⁻¹ * yp⁻¹)⁻¹ 1 = 4 ∧
    (bx * yp⁻¹ * yp⁻¹)⁻¹ 4 = 0 := by
  decide

section Wreath
variable {Q : Type*} [Group Q] (s g : Q) (hs : s * s = 1)

/-- The labels of `x` on the ten pairs. -/
def ux : Fin 10 → Q :=
  ![1, g, 1, g⁻¹, s * g * s, g * s * g⁻¹, s, s, s, s * g⁻¹ * s]

def wx : Wr Q (Fin 10) := ⟨ux s g, bx⟩
def wy : Wr Q (Fin 10) := ⟨1, yp⟩

/-- The labels of a power, one factor at a time. -/
theorem pow_left {I : Type*} (u : I → Q) (p : Equiv.Perm I) (n : ℕ) (i : I) :
    ((⟨u, p⟩ : Wr Q I) ^ (n + 1)).left i =
      u i * ((⟨u, p⟩ : Wr Q I) ^ n).left (p⁻¹ i) := by
  rw [pow_succ']; rfl

theorem pow_left_zero {I : Type*} (w : Wr Q I) (i : I) : (w ^ 0).left i = 1 := rfl

theorem pow_right {I : Type*} (w : Wr Q I) (n : ℕ) : (w ^ n).right = w.right ^ n :=
  map_pow SemidirectProduct.rightHom w n

theorem mul_one_left {I : Type*} (u : I → Q) (p r : Equiv.Perm I) :
    (⟨u, p⟩ : Wr Q I) * ⟨1, r⟩ = ⟨u, p * r⟩ :=
  SemidirectProduct.ext (funext fun _ => mul_one _) rfl

include hs in
theorem wx_sq : wx s g ^ 2 = 1 := by
  have h : ∀ a, s * (s * a) = a := fun a => by rw [← mul_assoc, hs, one_mul]
  rw [pow_two]
  refine SemidirectProduct.ext (funext fun i => ?_) (show bx * bx = 1 by decide)
  show ux s g i * ux s g (bx⁻¹ i) = 1
  fin_cases i <;> simp [ux, bx_inv, mul_assoc, h, hs]

theorem wy_pow : (wy : Wr Q (Fin 10)) ^ 5 = 1 := by
  have h : (wy : Wr Q (Fin 10)) = SemidirectProduct.inr yp := rfl
  rw [h, ← map_pow, show yp ^ 5 = 1 by decide, map_one]

include hs in
theorem wxy_pow : (wx s g * wy) ^ 5 = 1 := by
  have h : ∀ a, s * (s * a) = a := fun a => by rw [← mul_assoc, hs, one_mul]
  rw [wx, wy, mul_one_left]
  refine SemidirectProduct.ext (funext fun i => ?_)
    ((pow_right _ 5).trans (show (bx * yp) ^ 5 = 1 by decide))
  simp only [pow_left, pow_left_zero]
  fin_cases i <;> simp [ux, bxy_inv, mul_assoc, h, hs, -mul_inv_rev]

/-- `Δ(2,5,5)` acting on ten copies of `Q`. -/
def Phi : Delta →* Wr Q (Fin 10) :=
  vonDyckLift (x := wx s g) (y := wy) (wx_sq s g hs) wy_pow (wxy_pow s g hs)

theorem phi_x : Phi s g hs x = wx s g := vonDyckLift_vdGenA _ _ _
theorem phi_y : Phi s g hs y = wy := vonDyckLift_vdGenB _ _ _

/-- The sign attached to an ordered pair. -/
def lam {A : Type*} [Group A] (t : A) (a b : Fin 5) : A :=
  if b - a = 2 ∨ b - a = 4 then t else 1

variable {A : Type*} [CommGroup A] (χ : Q →* A) (hg : χ g = 1)

include hg in
/-- After a character that kills `g`, the action on the ten pairs is the action of `A₅` on the
ordered pairs, with a sign when the order is reversed. -/
theorem phi_pairs (d : Delta) : ∀ a b, a ≠ b →
    (Phi s g hs d).right (pr a b) = pr (toA5 d a) (toA5 d b) ∧
    χ ((Phi s g hs d).left (pr (toA5 d a) (toA5 d b))) * lam (χ s) a b =
      lam (χ s) (toA5 d a) (toA5 d b) := by
  have h2 : χ s * χ s = 1 := by rw [← map_mul, hs, map_one]
  induction d using word_induction with
  | hx =>
    rw [phi_x, toA5_x]
    intro a b hab
    refine ⟨(show ∀ a b, a ≠ b → bx (pr a b) = pr (ax a) (ax b) by decide) a b hab, ?_⟩
    fin_cases a <;> fin_cases b <;> first
      | exact absurd rfl hab
      | simp +decide [wx, ux, pr, ax, lam, hg, h2, Equiv.swap_apply_def]
  | hy =>
    rw [phi_y, toA5_y]
    intro a b hab
    refine ⟨(show ∀ a b, a ≠ b → yp (pr a b) = pr (ay a) (ay b) by decide) a b hab, ?_⟩
    have : ay b - ay a = b - a := by revert a b; decide
    simp [wy, lam, this]
  | h1 => intro a b _; simp
  | hm d e hd he =>
    intro a b hab
    obtain ⟨h3, h4⟩ := he a b hab
    obtain ⟨h5, h6⟩ := hd (toA5 e a) (toA5 e b) fun h => hab ((toA5 e).injective h)
    refine ⟨by rw [map_mul, map_mul]; exact (congrArg _ h3).trans h5, ?_⟩
    simp only [map_mul, SemidirectProduct.mul_left, Pi.mul_apply, mulAutArrow_apply,
      Equiv.Perm.mul_apply]
    rw [← h5, Equiv.Perm.inv_def, Equiv.symm_apply_apply, h5, mul_assoc, h4, h6]

include hg in
theorem phi_ker {d : Delta} (hd : d ∈ K) :
    (Phi s g hs d).right = 1 ∧ ∀ i, χ ((Phi s g hs d).left i) = 1 := by
  have hd' : toA5 d = 1 := hd
  constructor
  · ext1 i
    obtain ⟨a, b, hab, rfl⟩ := pr_surj i
    rw [(phi_pairs s g hs χ hg d a b hab).1, hd']; rfl
  · intro i
    obtain ⟨a, b, hab, rfl⟩ := pr_surj i
    have := (phi_pairs s g hs χ hg d a b hab).2
    rw [hd'] at this
    exact mul_eq_right.1 this

set_option maxRecDepth 4000 in
theorem ax_ay_inv : (ax * ay⁻¹ * ay⁻¹) ^ 3 = 1 := by decide

/-- Two loops on Bring's surface. -/
def k₁ : K := ⟨(x * y * y) ^ 3, by
  show toA5 _ = 1
  rw [map_pow, map_mul, map_mul, toA5_x, toA5_y]; decide⟩
def k₂ : K := ⟨(x * y⁻¹ * y⁻¹) ^ 3, by
  show toA5 _ = 1
  rw [map_pow, map_mul, map_mul, map_inv, toA5_x, toA5_y, ax_ay_inv]⟩

theorem phi_k₁ : (Phi s g hs k₁).left 1 = g := by
  show (Phi s g hs ((x * y * y) ^ 3)).left 1 = _
  rw [map_pow, map_mul, map_mul, phi_x, phi_y, wx, wy, mul_one_left, mul_one_left]
  simp only [pow_left, pow_left_zero, bxyy_inv]
  simp [ux, mul_assoc, hs]

theorem phi_k₂ : (Phi s g hs k₂).left 1 = g * s * g * s := by
  show (Phi s g hs ((x * y⁻¹ * y⁻¹) ^ 3)).left 1 = _
  have e : (wy : Wr Q (Fin 10))⁻¹ = ⟨1, yp⁻¹⟩ :=
    (map_inv (SemidirectProduct.inr (φ := mulAutArrow (G := Equiv.Perm (Fin 10)) (A := Fin 10)
      (M := Q))) yp).symm
  rw [map_pow, map_mul, map_mul, map_inv, phi_x, phi_y, e, wx, mul_one_left, mul_one_left]
  simp only [pow_left, pow_left_zero, bxii_inv]
  simp [ux, mul_assoc]

end Wreath

/-! ### The labelling by braids -/

/-- The half twist on three strands. -/
def S₃ : BraidGroup 2 := σ 0 * σ 1 * σ 0

/-- The full twist on three strands. -/
def Z₃ : BraidGroup 2 := (σ 0 * σ 1) ^ 3

theorem braid₃ : (σ 0 * σ 1 * σ 0 : BraidGroup 2) = σ 1 * σ 0 * σ 1 := by
  have := PresentedGroup.one_of_mem (rels := braidRelators 2) (Or.inr ⟨0, by decide, rfl⟩)
  simp only [map_mul, map_inv] at this
  exact mul_inv_eq_one.1 this

theorem sq_S₃ : S₃ * S₃ = Z₃ := by
  have h := braid₃
  calc S₃ * S₃ = σ 0 * σ 1 * σ 0 * (σ 1 * σ 0 * σ 1) := by rw [← h]; rfl
    _ = Z₃ := by simp only [Z₃, pow_succ, pow_zero, one_mul, mul_assoc]

/-- A braid of exponent sum zero that does not commute with its conjugate by the half twist. -/
def g₃ : BraidGroup 2 := σ 0 * σ 1 * S₃ * (σ 0 * σ 1) * S₃ * (σ 0 * σ 1) * (Z₃ ^ 2)⁻¹

theorem conj_gen (i : Fin 2) : Commute (σ i) Z₃ := by
  have h := braid₃
  have h0 : S₃ * σ 0 = σ 1 * S₃ := by
    calc S₃ * σ 0 = σ 1 * σ 0 * σ 1 * σ 0 := by rw [S₃, h]
      _ = σ 1 * S₃ := by simp only [S₃, mul_assoc]
  have h1 : S₃ * σ 1 = σ 0 * S₃ := by
    calc S₃ * σ 1 = σ 0 * (σ 1 * σ 0 * σ 1) := by simp only [S₃, mul_assoc]
      _ = σ 0 * S₃ := by rw [← h]; rfl
  show σ i * Z₃ = Z₃ * σ i
  rw [← sq_S₃]
  fin_cases i
  · show σ 0 * (S₃ * S₃) = S₃ * S₃ * σ 0
    rw [mul_assoc, h0, ← mul_assoc, ← mul_assoc, h1]
  · show σ 1 * (S₃ * S₃) = S₃ * S₃ * σ 1
    rw [mul_assoc, h1, ← mul_assoc, ← mul_assoc, h0]

theorem central_Z₃ (b : BraidGroup 2) : Commute b Z₃ := by
  have : (MulAut.conj Z₃).toMonoidHom = MonoidHom.id (BraidGroup 2) := hom_ext fun i => by
    show Z₃ * σ i * Z₃⁻¹ = σ i
    rw [← (conj_gen i).eq, mul_inv_cancel_right]
  exact (mul_inv_eq_iff_eq_mul.1 (DFunLike.congr_fun this b)).symm

/-- The powers of the full twist. -/
abbrev Tw : Subgroup (BraidGroup 2) := Subgroup.zpowers Z₃

instance : Tw.Normal := ⟨fun n hn b => by
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.1 hn
  rw [((central_Z₃ b).zpow_right m).eq, mul_inv_cancel_right]
  exact Subgroup.zpow_mem_zpowers _ _⟩

theorem tw_inf : Tw ⊓ commutator (BraidGroup 2) = ⊥ := by
  rw [eq_bot_iff]
  rintro b ⟨hb, hc⟩
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.1 hb
  have h : exponentSum 2 (Z₃ ^ m) = 1 := Abelianization.commutator_subset_ker (exponentSum 2) hc
  have h6 : exponentSum 2 Z₃ = Multiplicative.ofAdd 6 := by
    rw [Z₃, map_pow, map_mul, exponentSum_σ, exponentSum_σ]; rfl
  rw [map_zpow, h6, ← ofAdd_zsmul, ofAdd_eq_one, smul_eq_mul] at h
  have : m = 0 := by omega
  rw [this, zpow_zero]; exact Subgroup.one_mem _

theorem g₃_mem : g₃ ∈ commutator (BraidGroup 2) := by
  rw [← Abelianization.ker_of]
  show Abelianization.of g₃ = 1
  have h : Abelianization.of (σ 0 : BraidGroup 2) = Abelianization.of (σ 1) := by
    have := congrArg Abelianization.of braid₃
    simp only [map_mul] at this
    rw [mul_right_comm, mul_comm (Abelianization.of (σ 1)) (Abelianization.of (σ 0)),
      mul_right_comm] at this
    exact mul_left_cancel (mul_right_cancel ((mul_right_comm _ _ _).trans
      (this.trans (mul_right_comm _ _ _))))
  simp only [g₃, S₃, Z₃, map_mul, map_inv, map_pow, h, ← pow_two]
  group

/-- A five-cycle. -/
def c₅ : Equiv.Perm (Fin 5) :=
  ⟨![2, 0, 4, 1, 3], ![1, 3, 0, 4, 2], by decide, by decide⟩

/-- The braids on three strands as permutations of five points. -/
def five : BraidGroup 2 →* Equiv.Perm (Fin 5) :=
  PresentedGroup.toGroup (f := ![ay, c₅]) <| by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · omega
    · obtain rfl : i = 0 := by omega
      simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      exact show ay * c₅ * ay * (c₅ * ay * c₅)⁻¹ = 1 by decide

@[simp] theorem five_zero : five (σ 0) = ay := PresentedGroup.toGroup.of _
@[simp] theorem five_one : five (σ 1) = c₅ := PresentedGroup.toGroup.of _

theorem five_Z : five Z₃ = 1 := by
  rw [Z₃, map_pow, map_mul, five_zero, five_one]; decide

/-- The image of the half twist. -/
def cS : Equiv.Perm (Fin 5) := ay * c₅ * ay

/-- The image of `g₃`. -/
def cg : Equiv.Perm (Fin 5) := ay * c₅ * cS * (ay * c₅) * cS * (ay * c₅)

theorem five_S : five S₃ = cS := by rw [S₃, map_mul, map_mul, five_zero, five_one]; rfl

theorem five_g : five g₃ = cg := by
  simp only [g₃, map_mul, map_inv, map_pow, five_Z, five_S, five_zero, five_one, one_pow, inv_one,
    mul_one]
  rfl

abbrev s₀ : BraidGroup 2 ⧸ Tw := QuotientGroup.mk S₃
abbrev g₀ : BraidGroup 2 ⧸ Tw := QuotientGroup.mk g₃

theorem s₀_sq : s₀ * s₀ = 1 := by
  show (QuotientGroup.mk (S₃ * S₃) : BraidGroup 2 ⧸ Tw) = 1
  rw [sq_S₃]; exact (QuotientGroup.eq_one_iff _).2 (Subgroup.mem_zpowers _)

set_option maxRecDepth 4000 in
theorem cg_cS : cg * (cg * cS * cg * cS) ≠ cg * cS * cg * cS * cg := by decide

theorem not_commute : g₀ * (g₀ * s₀ * g₀ * s₀) ≠ g₀ * s₀ * g₀ * s₀ * g₀ := by
  let F : BraidGroup 2 ⧸ Tw →* Equiv.Perm (Fin 5) := QuotientGroup.lift Tw five <| by
    intro b hb
    obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.1 hb
    show five (Z₃ ^ m) = 1
    rw [map_zpow, five_Z, one_zpow]
  intro h
  have h' := congrArg F h
  simp only [map_mul] at h'
  have h2 : cg * (cg * cS * cg * cS) = cg * cS * cg * cS * cg := by
    rw [← five_S, ← five_g]; exact h'
  exact cg_cS h2

/-- **A non-commutative symmetric labelling of Bring's surface by braids.** For every `L ≥ 29`
there is an `A₅`-equivariant homomorphism from the fundamental group of Bring's surface to the
braid group on `L + 1` strands whose image is not commutative. -/
theorem exists_nonabelian_tubes (L : ℕ) (hL' : 10 * (2 + 1) ≤ L + 1) :
    ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ (∃ k l, f k * f l ≠ f l * f k) ∧
      ∀ k, ∃ a : Fin 10 → BraidGroup 2, f k = MonoidHom.noncommPiCoprod (tube hL') (tube_commute hL') a := by
  let χ : BraidGroup 2 ⧸ Tw →* Abelianization (BraidGroup 2 ⧸ Tw) := Abelianization.of
  have hg : χ g₀ = 1 := by
    have : g₀ ∈ (commutator (BraidGroup 2)).map (QuotientGroup.mk' Tw) := ⟨g₃, g₃_mem, rfl⟩
    have h : (commutator (BraidGroup 2)).map (QuotientGroup.mk' Tw) ≤ χ.ker := by
      rw [Subgroup.map_le_iff_le_comap]
      exact Abelianization.commutator_subset_ker (χ.comp (QuotientGroup.mk' Tw))
    exact h this
  obtain ⟨f, hf, ha⟩ := exists_equivariant (Z := Tw) (C := commutator (BraidGroup 2)) tw_inf
    (tube hL') (tube_commute hL') (exists_perm hL') K (Phi s₀ g₀ s₀_sq)
    (fun k hk => (phi_ker s₀ g₀ s₀_sq χ hg hk).1) (fun k hk i => by
      have h := (phi_ker s₀ g₀ s₀_sq χ hg hk).2 i
      have h' : (Phi s₀ g₀ s₀_sq k).left i ∈ commutator (BraidGroup 2 ⧸ Tw) := by
        rw [← Abelianization.ker_of]; exact h
      rw [commutator_def, ← MonoidHom.range_eq_top.2 (QuotientGroup.mk'_surjective Tw),
        MonoidHom.range_eq_map, ← Subgroup.map_commutator] at h'
      obtain ⟨c, hc, e⟩ := h'
      exact ⟨c, hc, e⟩)
  refine ⟨f, hf, ⟨k₁, k₂, fun h => ?_⟩, fun k => (ha k).imp fun _ h => h.2.2⟩
  obtain ⟨a, -, ha1, ha2⟩ := ha k₁
  obtain ⟨b, -, hb1, hb2⟩ := ha k₂
  rw [ha2, hb2, ← map_mul, ← map_mul] at h
  have h1 := congrArg (QuotientGroup.mk (s := Tw)) (congrFun (tubes_injective hL' h) 1)
  simp only [Pi.mul_apply, QuotientGroup.mk_mul, ha1, hb1, phi_k₁, phi_k₂] at h1
  exact not_commute h1

/-- The same without the tubes. -/
theorem exists_nonabelian (L : ℕ) (hL : 29 ≤ L) :
    ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ ∃ k l, f k * f l ≠ f l * f k :=
  (exists_nonabelian_tubes L (by omega)).imp fun _ h => ⟨h.1, h.2.1⟩

/-! ### Five tubes, one for each point -/

section Five
variable {Q : Type*} [Group Q] (g : Q)

/-- The labels of `x` on the five points. -/
def vx : Fin 5 → Q := ![1, g, 1, g⁻¹, 1]

theorem ax_inv : ax⁻¹ 0 = 0 ∧ ax⁻¹ 1 = 3 ∧ ax⁻¹ 2 = 4 ∧ ax⁻¹ 3 = 1 ∧ ax⁻¹ 4 = 2 := by decide

theorem axy_inv : (ax * ay)⁻¹ 0 = 4 ∧ (ax * ay)⁻¹ 1 = 2 ∧ (ax * ay)⁻¹ 2 = 3 ∧
    (ax * ay)⁻¹ 3 = 0 ∧ (ax * ay)⁻¹ 4 = 1 := by decide

theorem axyy_inv : (ax * ay * ay)⁻¹ 0 = 3 ∧ (ax * ay * ay)⁻¹ 3 = 4 := by decide

theorem vx_sq : (⟨vx g, ax⟩ : Wr Q (Fin 5)) ^ 2 = 1 := by
  refine SemidirectProduct.ext (funext fun i => ?_)
    ((pow_right _ 2).trans (show ax ^ 2 = 1 by decide))
  simp only [pow_left, pow_left_zero]
  fin_cases i <;> simp [vx, ax_inv]

theorem vy_pow : (⟨1, ay⟩ : Wr Q (Fin 5)) ^ 5 = 1 := by
  refine SemidirectProduct.ext (funext fun i => ?_)
    ((pow_right _ 5).trans (show ay ^ 5 = 1 by decide))
  simp only [pow_left, pow_left_zero]; simp

theorem vxy_pow : ((⟨vx g, ax⟩ : Wr Q (Fin 5)) * ⟨1, ay⟩) ^ 5 = 1 := by
  rw [mul_one_left]
  refine SemidirectProduct.ext (funext fun i => ?_)
    ((pow_right _ 5).trans (show (ax * ay) ^ 5 = 1 by decide))
  simp only [pow_left, pow_left_zero]
  fin_cases i <;> simp [vx, axy_inv, -mul_inv_rev]

/-- `Δ(2,5,5)` acting on five copies of `Q`. -/
def Psi : Delta →* Wr Q (Fin 5) := vonDyckLift (vx_sq g) vy_pow (vxy_pow g)

theorem psi_x : Psi g x = ⟨vx g, ax⟩ := vonDyckLift_vdGenA _ _ _
theorem psi_y : Psi g y = ⟨1, ay⟩ := vonDyckLift_vdGenB _ _ _

theorem psi_right (d : Delta) : (Psi g d).right = toA5 d := by
  induction d using word_induction with
  | hx => rw [psi_x, toA5_x]
  | hy => rw [psi_y, toA5_y]
  | h1 => simp
  | hm a b ha hb => rw [map_mul, map_mul, SemidirectProduct.mul_right, ha, hb]

theorem psi_k₁ : (Psi g k₁).left 0 = g⁻¹ := by
  show (Psi g ((x * y * y) ^ 3)).left 0 = _
  rw [map_pow, map_mul, map_mul, psi_x, psi_y, mul_one_left, mul_one_left]
  simp only [pow_left, pow_left_zero, axyy_inv]
  simp [vx]

end Five

/-- **Non-trivial symmetric labellings from ten strands on.** For every `L ≥ 9` there is a
non-trivial `A₅`-equivariant homomorphism from the fundamental group of Bring's surface to the
braid group on `L + 1` strands. -/
theorem exists_nontrivial_tubes (L : ℕ) (hL' : 5 * (1 + 1) ≤ L + 1) :
    ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ (∃ k, f k ≠ 1) ∧
      ∀ k, ∃ a : Fin 5 → BraidGroup 1, f k = MonoidHom.noncommPiCoprod (tube hL') (tube_commute hL') a := by
  obtain ⟨f, hf, ha⟩ := exists_equivariant (Z := ⊥) (C := ⊤) (bot_inf_eq _)
    (tube hL') (tube_commute hL') (exists_perm hL') K (Psi (QuotientGroup.mk (σ 0)))
    (fun k hk => (psi_right _ k).trans hk)
    (fun k _ i => (QuotientGroup.mk_surjective _).imp fun c h => ⟨trivial, h⟩)
  refine ⟨f, hf, ⟨k₁, fun h => ?_⟩, fun k => (ha k).imp fun _ h => h.2.2⟩
  obtain ⟨a, -, ha1, ha2⟩ := ha k₁
  have h0 : a = 1 := tubes_injective hL' (by rw [← ha2, h, map_one])
  have h1 := ha1 0
  rw [psi_k₁, h0] at h1
  have h2 : (σ 0 : BraidGroup 1) ∈ (⊥ : Subgroup (BraidGroup 1)) :=
    (QuotientGroup.eq_one_iff _).1 (inv_eq_one.1 h1.symm)
  have h3 := congrArg (exponentSum 1) (Subgroup.mem_bot.1 h2)
  rw [exponentSum_σ, (exponentSum 1).map_one] at h3
  exact absurd (congrArg Multiplicative.toAdd h3) (by decide)

/-- The same without the tubes. -/
theorem exists_nontrivial (L : ℕ) (hL : 9 ≤ L) :
    ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ ∃ k, f k ≠ 1 :=
  (exists_nontrivial_tubes L (by omega)).imp fun _ h => ⟨h.1, h.2.1⟩

/-! ### The surface group does not depend on the map to `A₅` -/

/-- An element of order five of `S₅` is conjugate to `i ↦ i + 1`. -/
theorem conj_ay {p : Equiv.Perm (Fin 5)} (h : p ^ 5 = 1) (h1 : p ≠ 1) :
    ∃ t, t * p * t⁻¹ = ay := by
  have o : ∀ q : Equiv.Perm (Fin 5), q ^ 5 = 1 → q ≠ 1 → q.IsCycle ∧ q.support.card = 5 := by
    intro q hq hq1
    have e : orderOf q = 5 := orderOf_eq_prime hq hq1
    have c : q.IsCycle := Equiv.Perm.isCycle_of_prime_order'' (by simpa using Nat.prime_five)
      (by simpa using e)
    exact ⟨c, by rw [← c.orderOf, e]⟩
  have hy := o ay (by decide) (by decide)
  have hp := o p h h1
  exact isConj_iff.1 (hp.1.isConj hy.1 (hp.2.trans hy.2.symm))

set_option maxRecDepth 8000 in
theorem conj_ax : ∀ p : Equiv.Perm (Fin 5), p * p = 1 → p ≠ 1 → (p * ay) ^ 5 = 1 →
    ∃ i : Fin 5, ay ^ (i : ℕ) * p * (ay ^ (i : ℕ))⁻¹ = ax := by decide

/-- **The surface group is the kernel of every map to `S₅` with non-commutative image.** So it does
not depend on the way in which `A₅` acts. -/
theorem ker_eq (φ : Delta →* Equiv.Perm (Fin 5)) (h : ∃ a b, φ a * φ b ≠ φ b * φ a) :
    φ.ker = K := by
  have hx2 : φ x ^ 2 = 1 := by rw [← map_pow, vdGenA_pow, map_one]
  have hy5 : φ y ^ 5 = 1 := by rw [← map_pow, vdGenB_pow, map_one]
  have hxy : (φ x * φ y) ^ 5 = 1 := by rw [← map_mul, ← map_pow, vdGenAB_pow, map_one]
  have hx1 : φ x ≠ 1 := by
    intro e
    have : ∀ d, φ d ∈ Subgroup.zpowers (φ y) := fun d => by
      induction d using word_induction with
      | hx => rw [e]; exact Subgroup.one_mem _
      | hy => exact Subgroup.mem_zpowers _
      | h1 => rw [map_one]; exact Subgroup.one_mem _
      | hm a b ha hb => rw [map_mul]; exact Subgroup.mul_mem _ ha hb
    obtain ⟨a, b, hab⟩ := h
    obtain ⟨m, hm⟩ := Subgroup.mem_zpowers_iff.1 (this a)
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.1 (this b)
    exact hab (by rw [← hm, ← hn, ← zpow_add, ← zpow_add, add_comm])
  have hy1 : φ y ≠ 1 := fun e => hx1 <| by
    rw [e, mul_one] at hxy
    calc φ x = φ x ^ 5 * ((φ x ^ 2)⁻¹) ^ 2 := by group
      _ = 1 := by rw [hxy, hx2]; simp
  obtain ⟨t, ht⟩ := conj_ay hy5 hy1
  obtain ⟨i, hi⟩ := conj_ax (t * φ x * t⁻¹)
    (by rw [show t * φ x * t⁻¹ * (t * φ x * t⁻¹) = t * φ x ^ 2 * t⁻¹ by
      rw [pow_two]; group, hx2]; group)
    (fun e => hx1 (by simpa using e))
    (by rw [← ht, show t * φ x * t⁻¹ * (t * φ y * t⁻¹) = t * (φ x * φ y) * t⁻¹ by group, conj_pow,
      hxy]; group)
  -- after a conjugation the two maps agree
  have key : (MulAut.conj (ay ^ (i : ℕ) * t)).toMonoidHom.comp φ = toA5 := MonoidHom.ext fun d => by
    induction d using word_induction with
    | hx =>
      rw [toA5_x, ← hi]
      show ay ^ (i : ℕ) * t * φ x * (ay ^ (i : ℕ) * t)⁻¹ = _
      group
    | hy =>
      rw [toA5_y]
      show ay ^ (i : ℕ) * t * φ y * (ay ^ (i : ℕ) * t)⁻¹ = _
      calc _ = ay ^ (i : ℕ) * (t * φ y * t⁻¹) * (ay ^ (i : ℕ))⁻¹ := by group
        _ = ay := by rw [ht]; group
    | h1 => rw [map_one, map_one]
    | hm a b ha hb =>
      exact (MonoidHom.map_mul _ a b).trans
        ((congrArg₂ _ ha hb).trans (map_mul toA5 a b).symm)
  ext d
  rw [MonoidHom.mem_ker, MonoidHom.mem_ker, ← key]
  exact (map_eq_one_iff (MulAut.conj (ay ^ (i : ℕ) * t)) (MulEquiv.injective _)).symm

/-- **Every item of `prop:bring-braid-labellings-tubes`**, for the braid group on `L + 1` strands. The fundamental group `K` of Bring's
surface is the kernel of every map from `Δ(2,5,5)` to `S₅` with non-commutative image. (1) From ten strands on there is a non-trivial
`A₅`-equivariant map from `K` to the braid group, with values in five disjoint tubes of two strands. (2) From thirty strands on there is
one with non-commutative image, with values in ten disjoint tubes of three strands. -/
theorem bring_braid_labellings_tubes_every_item :
    (∀ φ : Delta →* Equiv.Perm (Fin 5), (∃ a b, φ a * φ b ≠ φ b * φ a) → φ.ker = K) ∧
    (∀ (L : ℕ) (hL : 5 * (1 + 1) ≤ L + 1), ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ (∃ k, f k ≠ 1) ∧
      ∀ k, ∃ a : Fin 5 → BraidGroup 1, f k = MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL) a) ∧
    ∀ (L : ℕ) (hL : 10 * (2 + 1) ≤ L + 1), ∃ f : K →* BraidGroup L, IsEquivariant K f ∧ (∃ k l, f k * f l ≠ f l * f k) ∧
      ∀ k, ∃ a : Fin 10 → BraidGroup 2, f k = MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL) a :=
  ⟨ker_eq, exists_nontrivial_tubes, exists_nonabelian_tubes⟩

end QOU.BringsSurface.BringBraidLabellings
