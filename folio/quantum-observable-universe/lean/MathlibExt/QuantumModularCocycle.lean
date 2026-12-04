import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Pi.Lemmas
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Module.Rat
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Data.ZMod.Defs

/-!
# Quantum modular forms as functional equations modulo a submodule

Zagier, *Quantum modular forms* (Clay Math. Proc. 12, 2010), defines a quantum modular
form as a function `f` on `ℙ¹(ℚ)` (equivalently, on roots of unity `e^{2πix}`) whose
functional-equation defect `h_γ = f − f|γ` is not zero but lies in a smaller, nicer class
of functions (real-analytic, smooth, or zero to a given order). This file states that
definition with no analysis at all: the nicer class is an arbitrary additive subgroup `V`
of the function space, so `V` can be an ideal of a tower (e.g. the Habiro quotients
`((q;q)_n)`), and nothing archimedean is used.

Setting: a group `G` acting on the right on an additive group `M` by the slash operator
`slash γ : M →+ M`, with `slash 1 = id` and `f|(γδ) = (f|γ)|δ`.

* `defect f γ = f − f|γ`. `defect_mul` is the cocycle identity
  `h_{γδ} = h_γ|δ + h_δ`, so every defect is a 1-cocycle (`isCocycle_defect`).
* `IsQuantumModular V f`: every defect of `f` lies in `V`.
* `quantumModular V`, the quantum modular elements, form an additive subgroup containing the
  invariant (genuinely modular) elements and, when `V` is slash-stable, `V` itself.
* **Classification by cohomology** (`defect_sub_mem_coboundary_iff`): for quantum modular
  `f₁ f₂` and slash-stable `V`, the defect cocycles differ by a `V`-coboundary iff
  `f₁ − f₂ ∈ (invariants) + V`. So the class map `QM_V / (Mod + V) → H¹(G, V)` is
  injective: the possible functional equations modulo `V` are bounded by `H¹(G, V)`.
* `quantumModular_mono`: a smaller `V` (a deeper ideal) gives fewer quantum modular
  elements, i.e. a functional equation that holds on a larger interior.
* `SlashOfAutFactor`: the slash operator `(f|γ)(x) = j(γ,x)⁻¹ f(γ•x)` on functions
  `X → K` for any action of `G` on `X` and any automorphy factor `j` with
  `j(γδ,x) = j(γ,δ•x) j(δ,x)`. Weight `k` on `SL₂(ℤ)` acting on `ℙ¹(ℚ)` is
  `j(γ,x) = (cx+d)^k`; weight 0 is `j = 1`.

Eichler–Shimura (`H¹_par(SL₂(ℤ), V_{k−2}) ≅ S_k ⊕ S̄_k`) and Manin's periods theorem are the
classical instances of the bound; Bruggeman–Choie–Diamantis, *Holomorphic automorphic forms
and cohomology* (Mem. AMS 1212, 2018), compute `H¹` for the larger modules relevant to
quantum modular forms. Those are cited, not formalised here.

**Finite levels carry no cohomology** (`isCoboundary_of_finite`, `quantumModular_finite`).
When `G` is finite and `M` is a `ℚ`-vector space, every `V`-valued cocycle is the defect of
the average `v = |G|⁻¹ Σ_γ h(γ) ∈ V`, so `H¹(G, V) = 0`. Then every quantum modular element
modulo `V` is an invariant plus an element of `V`. In QOU this applies at each single level
of the tower: the Galois group `(ℤ/N)ˣ` acting on functions on `N`-th roots of unity
(`unitsZModAutFactor`), the bar involution `q ↦ q⁻¹` (a group of order 2), and any
`SL₂(ℤ)` action that factors through `SL₂(ℤ/N)`, such as the TL modular data at level `k`.
Nontrivial functional equations, and with them the cohomology that carries `L`-values,
exist only on the whole tower (the inverse limit over levels, or `SL₂(ℤ)` itself acting on
`ℙ¹(ℚ)`), never at a finite level.

Everything is sorry-free, axiom-free and generic.
-/

namespace QOU.Infra.QuantumModular

variable {G : Type*} [Group G] {M : Type*} [AddCommGroup M]

/-- A right action of `G` on `M` by additive maps: `slash γ f = f|γ`, with `f|1 = f` and
`f|(γδ) = (f|γ)|δ`. -/
structure RightSlash (G : Type*) [Group G] (M : Type*) [AddCommGroup M] where
  /-- The slash operator `f ↦ f|γ`. -/
  slash : G → M →+ M
  /-- `f|1 = f`. -/
  slash_one : ∀ f, slash 1 f = f
  /-- `f|(γδ) = (f|γ)|δ`. -/
  slash_mul : ∀ γ δ f, slash (γ * δ) f = slash δ (slash γ f)

variable (S : RightSlash G M)

/-- The functional-equation defect `h_γ = f − f|γ`. It vanishes for all `γ` iff `f` is
invariant (modular). -/
def defect (f : M) (γ : G) : M := f - S.slash γ f

/-- A map `h : G → M` is a 1-cocycle for the right slash action:
`h(γδ) = h(γ)|δ + h(δ)`. -/
def IsCocycle (h : G → M) : Prop := ∀ γ δ, h (γ * δ) = S.slash δ (h γ) + h δ

/-- **Cocycle identity for defects** (Zagier): `h_{γδ} = h_γ|δ + h_δ`. -/
theorem defect_mul (f : M) (γ δ : G) :
    defect S f (γ * δ) = S.slash δ (defect S f γ) + defect S f δ := by
  simp only [defect, S.slash_mul, map_sub]
  abel

/-- Every functional-equation defect is a 1-cocycle. -/
theorem isCocycle_defect (f : M) : IsCocycle S (defect S f) := defect_mul S f

/-- The defect is additive in `f`. -/
theorem defect_sub (f g : M) (γ : G) :
    defect S (f - g) γ = defect S f γ - defect S g γ := by
  simp only [defect, map_sub]
  abel

/-- `f` is invariant (a genuine modular object): `f|γ = f` for every `γ`. -/
def IsInvariant (f : M) : Prop := ∀ γ, S.slash γ f = f

/-- `f` is invariant iff all its defects vanish. -/
theorem isInvariant_iff_defect_eq_zero (f : M) :
    IsInvariant S f ↔ ∀ γ, defect S f γ = 0 := by
  simp only [IsInvariant, defect]
  exact forall_congr' fun γ => by rw [eq_comm, sub_eq_zero, eq_comm]

/-- The additive subgroup of invariant elements. -/
def invariants : AddSubgroup M where
  carrier := {f | IsInvariant S f}
  zero_mem' := fun γ => map_zero _
  add_mem' := fun ha hb γ => by simp [map_add, ha γ, hb γ]
  neg_mem' := fun ha γ => by simp [map_neg, ha γ]

/-- A subgroup `V` is slash-stable: `v|γ ∈ V` for `v ∈ V`. -/
def SlashStable (V : AddSubgroup M) : Prop := ∀ γ v, v ∈ V → S.slash γ v ∈ V

/-- **Quantum modularity modulo `V`**: every functional-equation defect of `f` lies in `V`.
With `V = 0` this is invariance; with `V` the real-analytic functions on `ℝ ∖ {finite set}`
it is Zagier's definition. -/
def IsQuantumModular (V : AddSubgroup M) (f : M) : Prop := ∀ γ, defect S f γ ∈ V

/-- The quantum modular elements modulo `V` form an additive subgroup. -/
def quantumModular (V : AddSubgroup M) : AddSubgroup M where
  carrier := {f | IsQuantumModular S V f}
  zero_mem' := fun γ => by simp [defect, V.zero_mem]
  add_mem' := fun {a b} ha hb γ => by
    have : defect S (a + b) γ = defect S a γ + defect S b γ := by
      simp only [defect, map_add]; abel
    rw [this]; exact V.add_mem (ha γ) (hb γ)
  neg_mem' := fun {a} ha γ => by
    have : defect S (-a) γ = -defect S a γ := by
      simp only [defect, map_neg]; abel
    rw [this]; exact V.neg_mem (ha γ)

/-- Invariant elements are quantum modular modulo any `V`. -/
theorem invariants_le_quantumModular (V : AddSubgroup M) :
    invariants S ≤ quantumModular S V := fun f hf γ => by
  have : defect S f γ = 0 := (isInvariant_iff_defect_eq_zero S f).1 hf γ
  simp [this, V.zero_mem]

/-- Elements of a slash-stable `V` are quantum modular modulo `V` (their defects are
coboundaries in `V`). -/
theorem le_quantumModular_of_slashStable {V : AddSubgroup M} (hV : SlashStable S V) :
    V ≤ quantumModular S V := fun v hv γ => V.sub_mem hv (hV γ v hv)

/-- **Monotonicity in the ideal**: if `V ≤ W` then quantum modular modulo `V` implies
quantum modular modulo `W`. A deeper ideal of the tower gives a stronger functional
equation. -/
theorem quantumModular_mono {V W : AddSubgroup M} (h : V ≤ W) :
    quantumModular S V ≤ quantumModular S W := fun _ hf γ => h (hf γ)

/-- A `V`-valued coboundary: `h(γ) = v − v|γ` for some `v ∈ V`. -/
def IsCoboundaryIn (V : AddSubgroup M) (h : G → M) : Prop :=
  ∃ v ∈ V, ∀ γ, h γ = defect S v γ

/-- **Functional equations are classified by `H¹(G, V)`.** For any `f₁ f₂`, the defect
cocycles of `f₁` and `f₂` differ by a `V`-coboundary iff `f₁ − f₂` is an invariant element
plus an element of `V`. Read with `f₁, f₂` quantum modular modulo `V`: the map sending `f` to
the class of its defect in `H¹(G, V)` has kernel exactly `invariants + V`, so
`QM_V / (invariants + V)` embeds in `H¹(G, V)`. -/
theorem defect_sub_mem_coboundary_iff (V : AddSubgroup M) (f₁ f₂ : M) :
    IsCoboundaryIn S V (fun γ => defect S f₁ γ - defect S f₂ γ) ↔
      ∃ m ∈ invariants S, ∃ v ∈ V, f₁ - f₂ = m + v := by
  constructor
  · rintro ⟨v, hv, hγ⟩
    refine ⟨f₁ - f₂ - v, ?_, v, hv, by abel⟩
    intro γ
    have h : defect S (f₁ - f₂) γ = defect S v γ := by rw [defect_sub]; exact hγ γ
    have h2 : defect S (f₁ - f₂ - v) γ = 0 := by rw [defect_sub, h, sub_self]
    exact (sub_eq_zero.1 h2).symm
  · rintro ⟨m, hm, v, hv, he⟩
    refine ⟨v, hv, fun γ => ?_⟩
    show defect S f₁ γ - defect S f₂ γ = defect S v γ
    rw [← defect_sub, he]
    have hm0 : defect S m γ = 0 := (isInvariant_iff_defect_eq_zero S m).1 hm γ
    have : defect S (m + v) γ = defect S m γ + defect S v γ := by
      simp only [defect, map_add]; abel
    rw [this, hm0, zero_add]

/-- The defect of an element of a slash-stable `V` takes values in `V`, so quantum
modular elements modulo slash-stable `V` give `V`-valued cocycles. -/
theorem defect_mem_of_mem {V : AddSubgroup M} (hV : SlashStable S V) {v : M} (hv : v ∈ V)
    (γ : G) : defect S v γ ∈ V := V.sub_mem hv (hV γ v hv)

/-! ## Finite levels: `H¹ = 0` over `ℚ` -/

section Finite

variable [Fintype G] [Module ℚ M]

/-- **`H¹` of a finite group in a `ℚ`-vector space vanishes.** If `h` is a cocycle with values
in a slash-stable `ℚ`-subspace `V`, then `h` is the defect of the average
`v = |G|⁻¹ • Σ_γ h(γ)`, which lies in `V`. Proof: `v − v|δ = |G|⁻¹ Σ_γ (h(γ) − h(γ)|δ)
= |G|⁻¹ Σ_γ (h(δ) − h(γδ) + h(γ)) = h(δ)`, reindexing `γ ↦ γδ`. -/
theorem isCoboundary_of_finite (V : Submodule ℚ M) (h : G → M) (hc : IsCocycle S h)
    (hV : ∀ γ, h γ ∈ V) : IsCoboundaryIn S V.toAddSubgroup h := by
  refine ⟨(Fintype.card G : ℚ)⁻¹ • ∑ γ, h γ, ?_, fun δ => ?_⟩
  · exact V.smul_mem _ (Submodule.sum_mem V fun γ _ => hV γ)
  · have hcard : (Fintype.card G : ℚ) ≠ 0 := by
      exact_mod_cast Fintype.card_ne_zero
    have hsl : S.slash δ ((Fintype.card G : ℚ)⁻¹ • ∑ γ, h γ) =
        (Fintype.card G : ℚ)⁻¹ • ∑ γ, S.slash δ (h γ) := by
      rw [map_rat_smul, map_sum]
    have hre : ∑ γ, h (γ * δ) = ∑ γ, h γ :=
      Fintype.sum_equiv (Equiv.mulRight δ) _ _ (fun _ => rfl)
    have key : ∑ γ, S.slash δ (h γ) = ∑ γ, h γ - (Fintype.card G : ℚ) • h δ := by
      have : ∀ γ, S.slash δ (h γ) = h (γ * δ) - h δ := fun γ => by rw [hc γ δ]; abel
      simp only [this, Finset.sum_sub_distrib, hre, Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul ℚ]
    simp only [defect, hsl, key, smul_sub, smul_smul, inv_mul_cancel₀ hcard, one_smul]
    abel

/-- **At a finite level every functional equation is trivial.** If `G` is finite, `M` is a
`ℚ`-vector space and `V` any subspace, every `f` that is quantum modular modulo `V`
is an invariant element plus an element of `V`. -/
theorem quantumModular_finite (V : Submodule ℚ M) (f : M)
    (hf : IsQuantumModular S V.toAddSubgroup f) :
    ∃ m ∈ invariants S, ∃ v ∈ V, f = m + v := by
  obtain ⟨v, hv, hdef⟩ := isCoboundary_of_finite S V (defect S f) (isCocycle_defect S f) hf
  obtain ⟨m, hm, w, hw, he⟩ := (defect_sub_mem_coboundary_iff S V.toAddSubgroup f 0).1
    ⟨v, hv, fun γ => by
      have := hdef γ
      simp only [defect, map_zero, sub_zero] at this ⊢
      exact this⟩
  exact ⟨m, hm, w, hw, by simpa using he⟩

end Finite

/-! ## The slash operator of an automorphy factor -/

section AutFactor

variable {X : Type*} [MulAction G X] {K : Type*} [CommRing K]

/-- An automorphy factor `j : G → X → Kˣ`: `j(γδ, x) = j(γ, δ•x) · j(δ, x)` and
`j(1, x) = 1`. For `SL₂(ℤ)` on `ℙ¹(ℚ)` in weight `k`, `j(γ, x) = (cx + d)^k`. -/
structure AutFactor (G X K : Type*) [Group G] [MulAction G X] [CommRing K] where
  /-- The factor `j(γ, x)`. -/
  j : G → X → Kˣ
  /-- `j(1, x) = 1`. -/
  j_one : ∀ x, j 1 x = 1
  /-- The cocycle rule `j(γδ, x) = j(γ, δ•x) j(δ, x)`. -/
  j_mul : ∀ γ δ x, j (γ * δ) x = j γ (δ • x) * j δ x

/-- The slash operator `(f|γ)(x) = j(γ,x)⁻¹ f(γ•x)` of an automorphy factor, as a right
action on functions `X → K`. -/
def SlashOfAutFactor (J : AutFactor G X K) : RightSlash G (X → K) where
  slash γ :=
    { toFun := fun f x => ((J.j γ x)⁻¹ : Kˣ) * f (γ • x)
      map_zero' := by funext x; simp
      map_add' := fun f g => by funext x; simp [mul_add] }
  slash_one f := by funext x; simp [J.j_one]
  slash_mul γ δ f := by
    funext x
    simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, J.j_mul, mul_inv_rev, Units.val_mul,
      mul_smul, mul_assoc]

/-- Weight-0 slash: `(f|γ)(x) = f(γ•x)`, the automorphy factor `j = 1`. -/
def trivialAutFactor : AutFactor G X K where
  j _ _ := 1
  j_one _ := rfl
  j_mul _ _ _ := by simp

/-- **The Galois level.** `(ℤ/N)ˣ ≅ Gal(ℚ(ζ_N)/ℚ)` acts on exponents `a ∈ ℤ/N` of
`ζ_N^a` by multiplication, so functions `ℤ/N → K` are functions on the `N`-th roots of unity
with their Galois action (`σ_u : ζ^a ↦ ζ^{ua}`), in weight `0`. By `quantumModular_finite`,
Galois functional equations at one level are trivial over `ℚ`. -/
def unitsZModAutFactor (N : ℕ) (K : Type*) [CommRing K] : AutFactor (ZMod N)ˣ (ZMod N) K :=
  trivialAutFactor

end AutFactor

end QOU.Infra.QuantumModular
