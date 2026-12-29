import HeckeTemperleyLieb.KohnoThree
import HeckeTemperleyLieb.PhotonVertexAugmentation
import QOU.StandardModel.TransferMatrixLie
import Mathlib.Data.Finsupp.Basic

/-!
# The cube of the photon vertex: every item

`prop:photon-vertex-cube-commutator`: `(ab⁻¹)³ = a² b² a⁻² b⁻²` for `aba = bab`; the cube of the vertex as a commutator in
`P₃`; the abelianisation of `P₃` read by the linking numbers; the leading term `[t₀₁, t₁₂]` in the graded ring of the
group ring, which is `U(𝔱₃)`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.KohnoThree

open MathlibExt.DegreeFiltration HeckeTemperleyLieb.PureBraidThree
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy
open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid QOU.QFTMath.InfPureBraid
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction QOU.HeckeTemperleyLieb.BraidedStrandAction
open scoped commutatorElement

/-- `lowerCentralSeries G n`: the lower central series of `G` (Mathlib 4.35 spells it
`(⊤ : Subgroup G).lowerCentralSeries n`; this keeps the earlier spelling). -/
local macro "lowerCentralSeries " G:term:max n:term:max : term =>
  `(Subgroup.lowerCentralSeries (⊤ : Subgroup $G) $n)

universe u v

noncomputable section

/-! ## Coordinates on the abelianisation -/

instance : DecidableEq (Gen 3) := inferInstanceAs (DecidableEq {p : Fin 3 × Fin 3 // p.1 < p.2})

/-- The exponents of `A₀₁`, `A₁₂`, `A₀₂` in a pure braid, as a function on the pairs. -/
def coords : P₃ →* Multiplicative (Gen 3 → ℤ) :=
  ((FreeGroup.lift fun i : Fin 2 => Multiplicative.ofAdd
      fun g : Gen 3 => if g = (if i = 0 then g01 else g12) then (1 : ℤ) else 0).coprod
    (zpowersHom _ (Multiplicative.ofAdd fun _ : Gen 3 => (1 : ℤ)))).comp freeProdEquiv.symm.toMonoidHom

theorem gen_ne : g01 ≠ g12 ∧ g01 ≠ g02 ∧ g12 ≠ g02 := by decide

theorem coords_two (i : Fin 2) (g : Gen 3) :
    Multiplicative.toAdd (coords (twoP i)) g = if g = (if i = 0 then g01 else g12) then 1 else 0 := by
  have e : freeProdEquiv.symm (twoP i) = (FreeGroup.of i, 1) := by
    rw [MulEquiv.symm_apply_eq]
    show twoP i = FreeGroup.lift twoP (FreeGroup.of i) * twistP ^ (0 : ℤ)
    rw [FreeGroup.lift_apply_of, zpow_zero, mul_one]
  rw [coords, MonoidHom.comp_apply]
  rw [show freeProdEquiv.symm.toMonoidHom (twoP i) = freeProdEquiv.symm (twoP i) from rfl]
  rw [e, MonoidHom.coprod_apply, FreeGroup.lift_apply_of, map_one, mul_one]; rfl

theorem coords_twist (g : Gen 3) : Multiplicative.toAdd (coords twistP) g = 1 := by
  have e : freeProdEquiv.symm twistP = (1, Multiplicative.ofAdd 1) := by
    rw [MulEquiv.symm_apply_eq]
    show twistP = FreeGroup.lift twoP 1 * twistP ^ (1 : ℤ)
    rw [map_one, one_mul, zpow_one]
  rw [coords, MonoidHom.comp_apply]
  rw [show freeProdEquiv.symm.toMonoidHom twistP = freeProdEquiv.symm twistP from rfl]
  rw [e, MonoidHom.coprod_apply, map_one, one_mul, zpowersHom_apply, toAdd_ofAdd, zpow_one]; rfl

theorem coords_gen (g h : Gen 3) : Multiplicative.toAdd (coords (pureGen g)) h = if h = g then 1 else 0 := by
  obtain ⟨n1, n2, n3⟩ := gen_ne
  rcases gen_cases g with rfl | rfl | rfl
  · exact coords_two 0 h
  · exact coords_two 1 h
  · have e : pureGen g02 = twistP * (twoP 0)⁻¹ * (twoP 1)⁻¹ := by rw [twist_eq]; group
    rw [e, coords.map_mul, coords.map_mul, coords.map_inv, coords.map_inv, toAdd_mul, toAdd_mul, toAdd_inv, toAdd_inv]
    show Multiplicative.toAdd (coords twistP) h + -Multiplicative.toAdd (coords (twoP 0)) h
      + -Multiplicative.toAdd (coords (twoP 1)) h = _
    rw [coords_twist, coords_two, coords_two]
    rcases gen_cases h with rfl | rfl | rfl <;> simp [n1, n2, n3, n1.symm, n2.symm, n3.symm]

/-- Induction over the three generators `A_{ij}`. -/
theorem pure_induction {C : P₃ → Prop} (h : ∀ g, C (pureGen g)) (h1 : C 1) (hm : ∀ a b, C a → C b → C (a * b))
    (hi : ∀ a, C a → C a⁻¹) (g : P₃) : C g := by
  let G : Subgroup P₃ := ⟨⟨⟨{g | C g}, fun {a b} => hm a b⟩, h1⟩, fun {a} => hi a⟩
  have hT : twistP ∈ G := by rw [twist_eq]; exact G.mul_mem (G.mul_mem (h g02) (h g12)) (h g01)
  have : Subgroup.closure ({⟨A 2 0 0, mem_P₃ (by decide)⟩, ⟨A 2 1 0, mem_P₃ (by decide)⟩,
      ⟨fullTwist, fullTwist_mem⟩} : Set P₃) ≤ G := by
    rw [Subgroup.closure_le]
    rintro _ (rfl | rfl | rfl)
    exacts [h g01, h g12, hT]
  exact this (closure_P₃ ▸ Subgroup.mem_top g)

/-- The counter of the strands `i`, `j` is twice the coordinate, so the coordinate is the linking number. -/
theorem linking_eq (g : P₃) (h : Gen 3) :
    linking 2 g s((h.1.1 : ℕ), (h.1.2 : ℕ)) = 2 * Multiplicative.toAdd (coords g) h := by
  have key : ∀ m : ℤ, crossings 2 g (s((h.1.1 : ℕ), (h.1.2 : ℕ)), m)
      = (s((h.1.1 : ℕ), (h.1.2 : ℕ)), m + 2 * Multiplicative.toAdd (coords g) h) := by
    induction g using pure_induction with
    | h g =>
      intro m
      have hd : (g.1.1 : ℕ) + (g.1.2 - g.1.1 - 1) < 2 := by
        have := g.2; have := g.1.2.2; rw [Fin.lt_def] at *; omega
      rw [coords_gen]
      show crossings 2 (A 2 g.1.1 (g.1.2 - g.1.1 - 1)) _ = _
      rw [crossings_A hd]
      obtain ⟨n1, n2, n3⟩ := gen_ne
      rcases gen_cases g with rfl | rfl | rfl <;> rcases gen_cases h with rfl | rfl | rfl <;>
        first
          | (simp [g01, g12, g02]; done)
          | (simp [g01, g12, g02]; decide)
    | h1 => intro m; simp
    | hm a b ha hb =>
      intro m
      rw [Subgroup.coe_mul, map_mul, Equiv.Perm.mul_apply, hb, ha, map_mul, toAdd_mul]
      exact Prod.ext rfl (by simp only [Pi.add_apply]; ring)
    | hi a ha =>
      intro m
      rw [Subgroup.coe_inv, map_inv, Equiv.Perm.inv_eq_iff_eq, ha, map_inv, toAdd_inv]
      exact Prod.ext rfl (by simp only [Pi.neg_apply]; ring)
  rw [linking, key, zero_add]

theorem coords_eq_one_iff (g : P₃) : coords g = 1 ↔ g ∈ commutator P₃ := by
  constructor
  · intro h
    rw [mem_commutator_iff]
    intro i d hd
    have h1 := linking_eq g ⟨(⟨i, by omega⟩, ⟨i + d + 1, by omega⟩), by rw [Fin.lt_def]; show i < i + d + 1; omega⟩
    rw [h] at h1
    exact h1.trans (mul_zero _)
  · intro h
    exact Abelianization.commutator_subset_ker coords h

theorem coords_surjective : Function.Surjective coords := by
  intro f
  have e : ∀ h, Multiplicative.toAdd (coords (pureGen g01 ^ Multiplicative.toAdd f g01
      * pureGen g12 ^ Multiplicative.toAdd f g12 * pureGen g02 ^ Multiplicative.toAdd f g02)) h
      = Multiplicative.toAdd f h := by
    intro h
    obtain ⟨n1, n2, n3⟩ := gen_ne
    simp only [map_mul, map_zpow, toAdd_mul, toAdd_zpow, Pi.add_apply, Pi.smul_apply, coords_gen]
    rcases gen_cases h with rfl | rfl | rfl <;> simp [n1, n2, n3, n1.symm, n2.symm, n3.symm]
  exact ⟨_, Multiplicative.toAdd.injective (funext e)⟩

/-- **`P₃ᵃᵇ ≅ ℤ³`.** -/
def abEquiv : Abelianization P₃ ≃* Multiplicative (Gen 3 → ℤ) :=
  MulEquiv.ofBijective (Abelianization.lift coords) ⟨by
    rw [injective_iff_map_eq_one]
    intro x hx
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
    have h : coords g = 1 := hx
    exact (QuotientGroup.eq_one_iff g).2 ((coords_eq_one_iff g).1 h), fun f => by
    obtain ⟨g, rfl⟩ := coords_surjective f
    exact ⟨Abelianization.of g, Abelianization.lift_apply_of coords g⟩⟩

/-! ## The leading term -/

/-- The cube of the photon vertex as a pure braid: the commutator of `A₀₁` and `A₁₂`. -/
def cube : P₃ := ⁅pureGen g01, pureGen g12⁆

theorem cube_val : (cube : BraidGroup 2) = (σ 0 * (σ 1)⁻¹) ^ 3 := by
  rw [QOU.TransferMatrixLie.vertex_cube_eq_commutator braid₂]
  show A 2 0 0 * A 2 1 0 * (A 2 0 0)⁻¹ * (A 2 1 0)⁻¹ = _
  rw [A_zero, A_one]
  simp only [pow_two, mul_inv_rev]

variable (R : Type u) [CommRing R]

/-- The bracket `[t₀₁, t₁₂]` as a noncommutative polynomial of degree two. -/
def bracket : FreeAlgebra R (Gen 3) :=
  FreeAlgebra.ι R g01 * FreeAlgebra.ι R g12 - FreeAlgebra.ι R g12 * FreeAlgebra.ι R g01

theorem bracket_mem : bracket R ∈ Poly R 2 := by
  have h : ∀ g, FreeAlgebra.ι R g ∈ Submodule.span R (Set.range (FreeAlgebra.ι R (X := Gen 3))) :=
    fun g => Submodule.subset_span ⟨g, rfl⟩
  rw [Poly, pow_two]
  exact sub_mem (Submodule.mul_mem_mul (h _) (h _)) (Submodule.mul_mem_mul (h _) (h _))

/-- `V³ - 1 ≡ [t₀₁, t₁₂]` modulo `I³`. -/
theorem cube_leading : MonoidAlgebra.of R P₃ cube - 1 - ev R (bracket R) ∈ augIdeal R P₃ ^ 3 := by
  haveI : (augIdeal R P₃).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
  set a := pureGen g01
  set b := pureGen g12
  have e1 : MonoidAlgebra.of R P₃ cube
      = MonoidAlgebra.of R P₃ a * MonoidAlgebra.of R P₃ b * MonoidAlgebra.of R P₃ (a⁻¹ * b⁻¹) := by
    rw [← map_mul, ← map_mul]; congr 1
  have e2 : (1 : MonoidAlgebra R P₃)
      = MonoidAlgebra.of R P₃ b * MonoidAlgebra.of R P₃ a * MonoidAlgebra.of R P₃ (a⁻¹ * b⁻¹) := by
    rw [← map_mul, ← map_mul, ← map_one (MonoidAlgebra.of R P₃)]; congr 1; group
  have e : MonoidAlgebra.of R P₃ cube - 1 - ev R (bracket R)
      = ((MonoidAlgebra.of R P₃ a - 1) * (MonoidAlgebra.of R P₃ b - 1)
          - (MonoidAlgebra.of R P₃ b - 1) * (MonoidAlgebra.of R P₃ a - 1))
        * (MonoidAlgebra.of R P₃ (a⁻¹ * b⁻¹) - 1) := by
    rw [bracket, map_sub, map_mul, map_mul, ev_gen, ev_gen, e1]
    nth_rewrite 1 [e2]
    generalize MonoidAlgebra.of R P₃ (a⁻¹ * b⁻¹) = c
    generalize MonoidAlgebra.of R P₃ a = a'
    generalize MonoidAlgebra.of R P₃ b = b'
    noncomm_ring
  rw [e]
  exact mul_mem_pow (j := 2) (k := 1) (Ideal.sub_mem _ (mul_mem_pow (j := 1) (k := 1) (of_mem_one a) (of_mem_one b))
    (mul_mem_pow (j := 1) (k := 1) (of_mem_one b) (of_mem_one a))) (of_mem_one _)

/-- For `g - 1` in `I²`: `g^m - 1 ≡ m (g - 1)` modulo `I³`. -/
theorem zpow_leading {g : P₃} (hg : MonoidAlgebra.of R P₃ g - 1 ∈ augIdeal R P₃ ^ 2) (m : ℤ) :
    MonoidAlgebra.of R P₃ (g ^ m) - 1 - m • (MonoidAlgebra.of R P₃ g - 1) ∈ augIdeal R P₃ ^ 3 := by
  have hinv : MonoidAlgebra.of R P₃ g * MonoidAlgebra.of R P₃ g⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  induction m using Int.induction_on with
  | zero => rw [zpow_zero, map_one, sub_self, zero_smul, sub_self]; exact Ideal.zero_mem _
  | succ n ih =>
    have h := mul_mem_pow (j := 1) (k := 2) (of_mem_one (R := R) (g ^ (n : ℤ))) hg
    have e : MonoidAlgebra.of R P₃ (g ^ ((n : ℤ) + 1)) - 1 - ((n : ℤ) + 1) • (MonoidAlgebra.of R P₃ g - 1)
        = (MonoidAlgebra.of R P₃ (g ^ (n : ℤ)) - 1) * (MonoidAlgebra.of R P₃ g - 1)
          + (MonoidAlgebra.of R P₃ (g ^ (n : ℤ)) - 1 - (n : ℤ) • (MonoidAlgebra.of R P₃ g - 1)) := by
      rw [zpow_add_one, map_mul, add_smul, one_smul, sub_mul, mul_sub]; noncomm_ring
    rw [e]; exact Ideal.add_mem _ h ih
  | pred n ih =>
    have h := Ideal.sub_mem _ ih (mul_mem_pow (j := 2) (k := 1) hg (of_mem_one (R := R) g⁻¹))
    have h' := Ideal.sub_mem _ h (mul_mem_pow (j := 1) (k := 2) (of_mem_one (R := R) (g ^ (-(n : ℤ) - 1))) hg)
    have e : MonoidAlgebra.of R P₃ (g ^ (-(n : ℤ) - 1)) - 1 - (-(n : ℤ) - 1) • (MonoidAlgebra.of R P₃ g - 1)
        = (MonoidAlgebra.of R P₃ (g ^ (-(n : ℤ))) - 1 - (-(n : ℤ)) • (MonoidAlgebra.of R P₃ g - 1))
          - (MonoidAlgebra.of R P₃ (g ^ (-(n : ℤ) - 1)) - 1) * (MonoidAlgebra.of R P₃ g - 1) := by
      have h1 : MonoidAlgebra.of R P₃ (g ^ (-(n : ℤ)))
          = MonoidAlgebra.of R P₃ (g ^ (-(n : ℤ) - 1)) * MonoidAlgebra.of R P₃ g := by
        rw [← map_mul, ← zpow_add_one]; congr 2; ring
      rw [h1, sub_smul, one_smul, sub_mul, mul_sub]; noncomm_ring
    rw [e]
    exact Ideal.sub_mem _ ih (mul_mem_pow (j := 1) (k := 2) (of_mem_one (R := R) (g ^ (-(n : ℤ) - 1))) hg)

/-- The model of `r [t₀₁, t₁₂]` has the coefficient `r` at the word `x₀ x₁`. -/
theorem smul_bracket_eq_zero {r : R} (h : mk R 3 (r • bracket R) = 0) : r = 0 := by
  have h1 := (model_eq_zero R).2 h
  rw [map_smul, bracket, map_sub, map_mul, map_mul, model_01, model_12, x, x, ← map_mul, ← map_mul] at h1
  have hne : ((FreeMonoid.of (1 : Fin 2), (1 : Multiplicative ℕ)) * (FreeMonoid.of 0, 1) : W)
      ≠ (FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1) := fun h => by
    have := congrArg (fun w : W => FreeMonoid.toList w.1) h
    simp at this
  have h2 : (r • (MonoidAlgebra.of R W ((FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1))
      - MonoidAlgebra.of R W ((FreeMonoid.of 1, 1) * (FreeMonoid.of 0, 1)))) ((FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1))
      = 0 := by rw [h1]; rfl
  have h3 : (MonoidAlgebra.of R W ((FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1)))
      ((FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1)) = 1 := Finsupp.single_eq_same
  have h4 : (MonoidAlgebra.of R W ((FreeMonoid.of 1, 1) * (FreeMonoid.of 0, 1)))
      ((FreeMonoid.of 0, 1) * (FreeMonoid.of 1, 1)) = 0 := Finsupp.single_eq_of_ne hne.symm
  rw [MonoidAlgebra.coeff_smul_apply, MonoidAlgebra.coeff_sub, Finsupp.sub_apply, h3, h4, sub_zero, smul_eq_mul,
    mul_one] at h2
  exact h2

/-- **`prop:photon-vertex-cube-commutator`, every item.** (1) `(ab⁻¹)³ = a² b² a⁻² b⁻²` in every group with `aba = bab`.
(2) In `P₃` the cube of the photon vertex is `[A₀₁, A₁₂]`; it lies in the commutator subgroup, and all its linking numbers are
zero. (3) `P₃ᵃᵇ ≅ ℤ³`, by the linking numbers, half the counts of signed crossings; for every number of strands a pure
braid has all linking numbers zero exactly when it lies in the commutator subgroup. (4) Over every commutative ring the graded ring of
the powers of the augmentation ideal of the group ring of `P₃` is `U(𝔱₃)`, which is the polynomial ring in the
central element `t₀₁ + t₀₂ + t₁₂` over the free algebra on `t₀₁`, `t₁₂`. (5) The leading term of `V³` is `[t₀₁, t₁₂]`, in degree two.
No nonzero multiple `r [t₀₁, t₁₂]` is zero, and no power `V^{3m}`, `m ≠ 0`, lies in `γ₃(P₃)`. -/
theorem photon_vertex_cube_every_item :
    (∀ {G : Type v} [Group G] {a b : G}, a * b * a = b * a * b →
      (a * b⁻¹) ^ 3 = a ^ 2 * b ^ 2 * a⁻¹ ^ 2 * b⁻¹ ^ 2) ∧
    ((cube : BraidGroup 2) = (σ 0 * (σ 1)⁻¹) ^ 3 ∧ (pureGen g01 : BraidGroup 2) = σ 0 * σ 0 ∧
      (pureGen g12 : BraidGroup 2) = σ 1 * σ 1 ∧ cube ∈ commutator P₃ ∧
      ∀ h : Gen 3, linking 2 cube s((h.1.1 : ℕ), (h.1.2 : ℕ)) = 0) ∧
    ((∃ e : Abelianization P₃ ≃* Multiplicative (Gen 3 → ℤ), ∀ (g : P₃) (h : Gen 3),
        linking 2 g s((h.1.1 : ℕ), (h.1.2 : ℕ)) = 2 * Multiplicative.toAdd (e (Abelianization.of g)) h) ∧
      ∀ (n : ℕ) (g : (braidPerm n).ker),
        g ∈ commutator (braidPerm n).ker ↔ ∀ i d, i + d < n → linking n g s(i, i + d + 1) = 0) ∧
    ((∀ n : ℕ, (∀ P ∈ Poly R n, ev R P ∈ augIdeal R P₃ ^ n) ∧
        (∀ f ∈ augIdeal R P₃ ^ n, ∃ P ∈ Poly R n, f - ev R P ∈ augIdeal R P₃ ^ (n + 1)) ∧
        ∀ P ∈ Poly R n, ev R P ∈ augIdeal R P₃ ^ (n + 1) ↔ mk R 3 P = 0) ∧
      ∃ e : UT R 3 ≃ₐ[R] B R, e (ut R 3 0 1) = x R 0 ∧ e (ut R 3 1 2) = x R 1 ∧
        e (ut R 3 0 1 + ut R 3 0 2 + ut R 3 1 2) = z R ∧ ∀ b, Commute b (z R)) ∧
    (bracket R ∈ Poly R 2 ∧ MonoidAlgebra.of R P₃ cube - 1 - ev R (bracket R) ∈ augIdeal R P₃ ^ 3 ∧
      (∀ r : R, mk R 3 (r • bracket R) = 0 → r = 0) ∧
      ∀ m : ℤ, m ≠ 0 → cube ^ m ∉ lowerCentralSeries P₃ 2) := by
  have hc : cube ∈ commutator P₃ := by
    rw [commutator_def]; exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  refine ⟨fun h => QOU.TransferMatrixLie.vertex_cube_eq_commutator h, ⟨cube_val, A_zero, A_one, hc, fun h => ?_⟩,
    ⟨⟨abEquiv, linking_eq⟩, fun n g => mem_commutator_iff g⟩, ⟨kohno_three R, modelEquiv R, ?_, ?_, ?_, z_comm R⟩,
    bracket_mem R, cube_leading R, fun r => smul_bracket_eq_zero R, fun m hm h => hm ?_⟩
  · rw [linking_eq, (coords_eq_one_iff cube).2 hc]; rfl
  · show toModel R _ = _
    rw [toModel, lift_ut]; simp [fam]
  · show toModel R _ = _
    rw [toModel, lift_ut]; simp [fam]
  · show toModel R _ = _
    rw [map_add, map_add, toModel, lift_ut, lift_ut, lift_ut]; simp [fam]; abel
  · have h2 : MonoidAlgebra.of ℤ P₃ cube - 1 ∈ augIdeal ℤ P₃ ^ 2 :=
      PhotonVertexAugmentation.of_sub_one_mem_pow ℤ 1 cube (by rw [Subgroup.top_lowerCentralSeries_one]; exact hc)
    have h3 := PhotonVertexAugmentation.of_sub_one_mem_pow ℤ 2 _ h
    have h4 := Ideal.sub_mem _ h3 (zpow_leading ℤ h2 m)
    rw [sub_sub_cancel] at h4
    have h5 := Ideal.sub_mem _ h4 (Submodule.smul_of_tower_mem _ m (cube_leading ℤ))
    rw [← smul_sub, sub_sub_cancel, ← map_zsmul (ev ℤ)] at h5
    exact smul_bracket_eq_zero ℤ (mk_eq_zero ℤ (Submodule.smul_mem _ m (bracket_mem ℤ)) h5)

end

end HeckeTemperleyLieb.KohnoThree
