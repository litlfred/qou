import QOU.Confinement.AtomWord
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps


/-!
# QOU.BraidKnot.AtomWord.exists — existence of atom-word for any (Z, N)

Constructive: assemble Z protons + N neutrons + inter-nucleon connector.

LaTeX: `\label{prop:atom-word-exists}`
-/

namespace QOU.BraidKnot

/-- Inhabitation of the `AtomWord` record with the given `Z`, `N` (empty blocks).
    Superseded as the backing of `prop:atom-word-exists` by
    `QOU.BraidKnot.AtomWordExists.atom_word_exists` below, which constructs the braid. -/
-- Ref: [leitner2026] braids-and-knots/atom-knot
theorem AtomWord.exists (Z N : ℕ) : ∃ K : AtomWord, K.Z = Z ∧ K.N = N := by
  exact ⟨{ Z := Z, N := N, protonBlock := [], neutronBlock := [], interBlock := [] }, rfl, rfl⟩

end QOU.BraidKnot

/-!
## The construction: block-diagonal inclusion plus connector

`BraidGroup b` is the braid group on `b + 1` strands and `Hecke K q qi b` is `H_{b+1}(q)`
(both have `b` Artin generators). A Borromean baryon lives on three strands, so in
`BraidGroup 2` / `Hecke K q qi 2`; the atom of type `(Z, N)` with `Z + N = M + 1` lives on
`3(M + 1) = 3(Z + N)` strands, so in `BraidGroup (3 * M + 2)` / `Hecke K q qi (3 * M + 2)`.

1. `braidShift` / `heckeShift`: the inclusion of a block of `a + 1` strands at offset `c`,
   `σ_i ↦ σ_{i + c}`. Both are homomorphisms because shifting preserves the Artin and Hecke
   relations; that is the content of the block embedding.
2. `blockEmbed M : BlockTensor M →ₐ[K] H_{3(M+1)}(q)` is the block-diagonal inclusion of the
   tensor product `H_3(q)^{⊗(M+1)}`, built one block at a time with
   `Algebra.TensorProduct.lift`; it is well defined because the first block commutes with
   the shifted remaining blocks (far commutation, `heckeShift_commute`).
3. `atomBraid`: the product of the `Z` proton blocks, the `N` neutron blocks and the
   connector crossings `σ_{3k+2}^{ε k}` between adjacent blocks `k`, `k+1`, with an
   arbitrary exponent `ε k` for each crossing; the crossing table of `def:atomic-braid`
   (one sign per pair of nucleon types) is the instance `typeTable Z χ`.
4. `atom_word_exists`: the braid exists on `3(Z + N)` strands, splits as
   proton part · neutron part · connector, and its image in `H_{3(Z+N)}(q)` is the
   block-diagonal image of `T_p^{⊗Z} ⊗ T_n^{⊗N}` times the connector image.
-/

namespace QOU.BraidKnot.AtomWordExists

noncomputable section

open QOU.MathlibExt.Braid QOU.SchurWeyl

/-! ### Relations of the Artin generators in `BraidGroup` -/

theorem σ_far {n : ℕ} (i j : Fin n) (h : (i : ℕ) + 2 ≤ (j : ℕ)) :
    (σ i : BraidGroup n) * σ j = σ j * σ i := by
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n)
    (x := FreeGroup.of i * FreeGroup.of j * (FreeGroup.of i)⁻¹ * (FreeGroup.of j)⁻¹)
    (Or.inl ⟨i, j, h, rfl⟩)
  have h' : (σ i : BraidGroup n) * σ j * (σ i)⁻¹ * (σ j)⁻¹ = 1 := by
    simpa only [map_mul, map_inv] using hr
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h'
  exact h'

theorem σ_braid {n : ℕ} (i : Fin n) (h : (i : ℕ) + 1 < n) :
    (σ i : BraidGroup n) * σ ⟨(i : ℕ) + 1, h⟩ * σ i =
      σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩ := by
  have hr := PresentedGroup.one_of_mem (rels := braidRelators n)
    (x := FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i *
      (FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩)⁻¹)
    (Or.inr ⟨i, h, rfl⟩)
  have h' : (σ i : BraidGroup n) * σ ⟨(i : ℕ) + 1, h⟩ * σ i *
      (σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩)⁻¹ = 1 := by
    simpa only [map_mul, map_inv] using hr
  exact mul_inv_eq_one.mp h'

/-! ### Block shift on braids -/

/-- The image generator `σ_{i+c}` of the block inclusion at offset `c`. -/
def shiftGen (a b c : ℕ) (h : c + a ≤ b) (i : Fin a) : BraidGroup b :=
  σ ⟨(i : ℕ) + c, by omega⟩

theorem shiftGen_relators (a b c : ℕ) (h : c + a ≤ b) :
    ∀ r ∈ braidRelators a, FreeGroup.lift (shiftGen a b c h) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of, shiftGen]
    rw [σ_far ⟨(i : ℕ) + c, by omega⟩ ⟨(j : ℕ) + c, by omega⟩ (by simp; omega)]
    group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of, shiftGen]
    have he : (⟨(i : ℕ) + 1 + c, by omega⟩ : Fin b) = ⟨((i : ℕ) + c) + 1, by omega⟩ :=
      Fin.ext (by simp; omega)
    rw [he, σ_braid ⟨(i : ℕ) + c, by omega⟩ (by simp; omega), mul_inv_cancel]

/-- **Block inclusion of braids** `B_{a+1} → B_{b+1}` at strand offset `c`, `σ_i ↦ σ_{i+c}`;
    a homomorphism because the shifted generators satisfy the Artin relations. -/
def braidShift (a b c : ℕ) (h : c + a ≤ b) : BraidGroup a →* BraidGroup b :=
  PresentedGroup.toGroup (shiftGen_relators a b c h)

@[simp] theorem braidShift_σ (a b c : ℕ) (h : c + a ≤ b) (i : Fin a) :
    braidShift a b c h (σ i) = σ ⟨(i : ℕ) + c, by omega⟩ :=
  PresentedGroup.toGroup.of _

/-! ### Block shift on Hecke algebras -/

section Hecke

variable (K : Type*) [CommRing K] (q qi : K)

/-- **Block inclusion of Hecke algebras** `H_{a+1}(q) → H_{b+1}(q)` at offset `c`,
    `σ_i ↦ σ_{i+c}` (universal property: the shifted generators satisfy the relations). -/
def heckeShift (a b c : ℕ) (h : c + a ≤ b) : Hecke K q qi a →ₐ[K] Hecke K q qi b :=
  Hecke.lift K q qi a (fun i => Hecke.σ K q qi b ⟨(i : ℕ) + c, by omega⟩)
    (fun i => Hecke.σ_quadratic K q qi b _)
    (fun i hi => by
      have he : (⟨(i : ℕ) + 1 + c, by omega⟩ : Fin b) = ⟨((i : ℕ) + c) + 1, by omega⟩ :=
        Fin.ext (by simp; omega)
      simp only [he]
      exact Hecke.σ_braid K q qi b ⟨(i : ℕ) + c, by omega⟩ (by simp; omega))
    (fun i j hij => Hecke.σ_commute K q qi b _ _ (by simp; omega))

@[simp] theorem heckeShift_σ (a b c : ℕ) (h : c + a ≤ b) (i : Fin a) :
    heckeShift K q qi a b c h (Hecke.σ K q qi a i) = Hecke.σ K q qi b ⟨(i : ℕ) + c, by omega⟩ :=
  Hecke.lift_σ K q qi a _ _ _ _ i

/-- Induction principle for `H_n(q)`: a predicate closed under scalars, sums and products
    that holds on the generators holds everywhere. -/
theorem hecke_induction (n : ℕ) {P : Hecke K q qi n → Prop}
    (h_alg : ∀ r : K, P (algebraMap K _ r)) (h_gen : ∀ i, P (Hecke.σ K q qi n i))
    (h_mul : ∀ x y, P x → P y → P (x * y)) (h_add : ∀ x y, P x → P y → P (x + y)) :
    ∀ x, P x := by
  intro x
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q qi n) x
  induction y using FreeAlgebra.induction with
  | grade0 r => simpa only [AlgHom.commutes] using h_alg r
  | grade1 i => exact h_gen i
  | mul a b ha hb => simpa only [map_mul] using h_mul _ _ ha hb
  | add a b ha hb => simpa only [map_add] using h_add _ _ ha hb

/-- Two algebra maps out of Hecke algebras whose generator images commute have commuting
    images. -/
theorem hecke_commute_of_gen {A : Type*} [Ring A] [Algebra K A] {a b : ℕ}
    (f : Hecke K q qi a →ₐ[K] A) (g : Hecke K q qi b →ₐ[K] A)
    (h : ∀ i j, Commute (f (Hecke.σ K q qi a i)) (g (Hecke.σ K q qi b j))) :
    ∀ x y, Commute (f x) (g y) := by
  have h1 : ∀ x j, Commute (f x) (g (Hecke.σ K q qi b j)) := by
    intro x j
    induction x using hecke_induction K q qi a with
    | h_alg r => simpa only [AlgHom.commutes] using Algebra.commutes r _
    | h_gen i => exact h i j
    | h_mul x y hx hy => simpa only [map_mul] using hx.mul_left hy
    | h_add x y hx hy => simpa only [map_add] using hx.add_left hy
  intro x y
  induction y using hecke_induction K q qi b with
  | h_alg r => simpa only [AlgHom.commutes] using (Algebra.commutes r (f x)).symm
  | h_gen j => exact h1 x j
  | h_mul y z hy hz => simpa only [map_mul] using hy.mul_right hz
  | h_add y z hy hz => simpa only [map_add] using hy.add_right hz

/-- **The first block commutes with the shifted remaining blocks.** In `H_{3(M+2)}(q)`, the
    copy of `H_3(q)` on strands `0,1,2` commutes with the copy of `H_{3(M+1)}(q)` on strands
    `3, …, 3M+5`: their generators are `σ_0, σ_1` and `σ_{j+3}`, at distance at least two. -/
theorem heckeShift_commute (M : ℕ) :
    ∀ x y, Commute (heckeShift K q qi 2 (3 * (M + 1) + 2) 0 (by omega) x)
      (heckeShift K q qi (3 * M + 2) (3 * (M + 1) + 2) 3 (by omega) y) := by
  apply hecke_commute_of_gen
  intro i j
  simp only [heckeShift_σ]
  exact (Hecke.σ_commute K q qi _ _ _ (by simp; omega)).symm

/-- A bundled `K`-algebra, so that the iterated tensor power can be defined by recursion. -/
structure BundledAlg where
  /-- The carrier. -/
  carrier : Type _
  [ring : Ring carrier]
  [alg : Algebra K carrier]

attribute [instance] BundledAlg.ring BundledAlg.alg

/-- `H_3(q)^{⊗(M+1)}`, the disconnected tensor product of `M + 1` three-strand Hecke
    algebras, associated to the right. -/
def BlockTensor : ℕ → BundledAlg.{_} K
  | 0 => ⟨Hecke K q qi 2⟩
  | M + 1 => ⟨TensorProduct K (Hecke K q qi 2) (BlockTensor M).carrier⟩

/-- **The block-diagonal inclusion** `H_3(q)^{⊗(M+1)} → H_{3(M+1)}(q)`: block `k` goes to
    strands `3k, 3k+1, 3k+2`. -/
def blockEmbed : (M : ℕ) → (BlockTensor K q qi M).carrier →ₐ[K] Hecke K q qi (3 * M + 2)
  | 0 => AlgHom.id K (Hecke K q qi 2)
  | M + 1 =>
    Algebra.TensorProduct.lift (heckeShift K q qi 2 (3 * (M + 1) + 2) 0 (by omega))
      ((heckeShift K q qi (3 * M + 2) (3 * (M + 1) + 2) 3 (by omega)).comp (blockEmbed M))
      (fun x y => heckeShift_commute K q qi M x _)

/-- The pure tensor `f 0 ⊗ f 1 ⊗ ⋯ ⊗ f M`. -/
def pureTensor : (M : ℕ) → (ℕ → Hecke K q qi 2) → (BlockTensor K q qi M).carrier
  | 0, f => f 0
  | M + 1, f => (f 0 : Hecke K q qi 2) ⊗ₜ[K] (pureTensor M (fun k => f (k + 1)))

/-- The copy of `H_3(q)` on block `k` of `H_{3(M+1)}(q)` (the identity map's image is junk
    `1` off range, never used: `k ≤ M` below). -/
def blockι (M k : ℕ) (x : Hecke K q qi 2) : Hecke K q qi (3 * M + 2) :=
  if h : 3 * k + 2 ≤ 3 * M + 2 then heckeShift K q qi 2 (3 * M + 2) (3 * k) h x else 1

theorem heckeShift_comp_shift (M k : ℕ) (hk : 3 * k + 2 ≤ 3 * M + 2) :
    (heckeShift K q qi (3 * M + 2) (3 * (M + 1) + 2) 3 (by omega)).comp
        (heckeShift K q qi 2 (3 * M + 2) (3 * k) hk) =
      heckeShift K q qi 2 (3 * (M + 1) + 2) (3 * (k + 1)) (by omega) := by
  apply Hecke.hom_ext
  intro i
  simp only [AlgHom.comp_apply, heckeShift_σ]
  congr 1

theorem heckeShift_zero_eq_id :
    heckeShift K q qi 2 2 0 (by omega) = AlgHom.id K (Hecke K q qi 2) := by
  apply Hecke.hom_ext
  intro i
  simp only [heckeShift_σ, AlgHom.id_apply]
  rfl

/-- **The block-diagonal image of a pure tensor is the product of its blocks.** -/
theorem blockEmbed_pureTensor (M : ℕ) (f : ℕ → Hecke K q qi 2) :
    blockEmbed K q qi M (pureTensor K q qi M f) =
      ((List.range (M + 1)).map fun k => blockι K q qi M k (f k)).prod := by
  induction M generalizing f with
  | zero =>
    simp only [blockEmbed, pureTensor, blockι, zero_add, List.range_one, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil, mul_one, dif_pos (le_refl _)]
    show (AlgHom.id K (Hecke K q qi 2)) (f 0) = heckeShift K q qi 2 2 0 (by omega) (f 0)
    rw [heckeShift_zero_eq_id]
  | succ M ih =>
    rw [List.range_succ_eq_map, List.map_cons, List.prod_cons, List.map_map]
    have hstep : blockEmbed K q qi (M + 1) (pureTensor K q qi (M + 1) f) =
        heckeShift K q qi 2 (3 * (M + 1) + 2) 0 (by omega) (f 0) *
          heckeShift K q qi (3 * M + 2) (3 * (M + 1) + 2) 3 (by omega)
            (blockEmbed K q qi M (pureTensor K q qi M fun k => f (k + 1))) :=
      Algebra.TensorProduct.lift_tmul _ _ _ _ _
    rw [hstep, ih, map_list_prod, List.map_map]
    refine congrArg₂ (· * ·) ?_ ?_
    · simp only [blockι, dif_pos (show 3 * 0 + 2 ≤ 3 * (M + 1) + 2 by omega)]
    · congr 1
      apply List.map_congr_left
      intro k hk
      have hk' : k < M + 1 := List.mem_range.mp hk
      simp only [Function.comp_apply, blockι, dif_pos (show 3 * k + 2 ≤ 3 * M + 2 by omega),
        dif_pos (show 3 * (k + 1) + 2 ≤ 3 * (M + 1) + 2 by omega)]
      rw [← AlgHom.comp_apply, heckeShift_comp_shift]

end Hecke

/-! ### The atom braid -/

/-- The Borromean braid `𝓑₃ = (σ₀σ₁⁻¹)³` on three strands (`def:categorical-proton`). -/
def borromean : BraidGroup 2 := (σ 0 * (σ 1)⁻¹) ^ 3

/-- The braid on block `k` of `B_{3(M+1)}`: the nucleon braid shifted to strands `3k..3k+2`. -/
def blockBraid (M k : ℕ) (x : BraidGroup 2) : BraidGroup (3 * M + 2) :=
  if h : 3 * k + 2 ≤ 3 * M + 2 then braidShift 2 (3 * M + 2) (3 * k) h x else 1

/-- Nucleon type of block `k`: blocks `0, …, Z-1` are protons, the rest neutrons. -/
def isProton (Z k : ℕ) : Bool := decide (k < Z)

/-- Proton part `w_{q^Z}`: the proton braid on blocks `0, …, Z-1`. -/
def protonPart (M Z : ℕ) (p : BraidGroup 2) : BraidGroup (3 * M + 2) :=
  ((List.range Z).map fun k => blockBraid M k p).prod

/-- Neutron part `w_{q̄^N}`: the neutron braid on blocks `Z, …, Z+N-1`. -/
def neutronPart (M Z N : ℕ) (n : BraidGroup 2) : BraidGroup (3 * M + 2) :=
  ((List.range N).map fun j => blockBraid M (Z + j) n).prod

/-- The connector crossing between blocks `k` and `k+1`: `σ_{3k+2}^{e}`, the crossing of the
    last strand of block `k` with the first strand of block `k+1`. -/
def connector (M k : ℕ) (e : ℤ) : BraidGroup (3 * M + 2) :=
  if h : 3 * k + 2 < 3 * M + 2 then σ ⟨3 * k + 2, h⟩ ^ e else 1

/-- Inter-nucleon connector `w_inter`: one crossing between each pair of adjacent blocks, the
    crossing between blocks `k` and `k+1` carrying its own exponent `ε k`. -/
def interPart (M : ℕ) (ε : ℕ → ℤ) : BraidGroup (3 * M + 2) :=
  ((List.range M).map fun k => connector M k (ε k)).prod

/-- The crossing-table signs of `def:atomic-braid`: the crossing between blocks `k` and `k+1`
    gets the exponent `χ (type k) (type (k+1))` (`pp ↦ 1`, `nn ↦ -1`, …). One instance of the
    per-crossing exponents `ε` of `interPart`. -/
def typeTable (Z : ℕ) (χ : Bool → Bool → ℤ) : ℕ → ℤ :=
  fun k => χ (isProton Z k) (isProton Z (k + 1))

/-- **The atom braid of type `(Z, N)`**: proton part · neutron part · connector. -/
def atomBraid (M Z N : ℕ) (p n : BraidGroup 2) (ε : ℕ → ℤ) : BraidGroup (3 * M + 2) :=
  protonPart M Z p * neutronPart M Z N n * interPart M ε

/-- The intra-nucleon blocks taken together, block `k` carrying `p` or `n` by type. -/
theorem protonPart_mul_neutronPart (M Z N : ℕ) (p n : BraidGroup 2) :
    protonPart M Z p * neutronPart M Z N n =
      ((List.range (Z + N)).map fun k =>
        blockBraid M k (if isProton Z k then p else n)).prod := by
  rw [List.range_add, List.map_append, List.prod_append, List.map_map]
  unfold protonPart neutronPart
  congr 1
  · congr 1; apply List.map_congr_left; intro k hk
    have : k < Z := List.mem_range.mp hk
    simp [isProton, this]
  · congr 1; apply List.map_congr_left; intro j _
    simp [isProton]

section HeckeImage

variable (K : Type*) [CommRing K] (q qi : K) (hqi : q * qi = 1)

/-- The quotient map `B_{b+1} → H_{b+1}(q)ˣ`, `σ_i ↦ σ_i` (as in `prop:atom-word-unique`;
    restated because content-block siblings cannot import each other). -/
def heckeRep (b : ℕ) : BraidGroup b →* (Hecke K q qi b)ˣ :=
  PresentedGroup.toGroup (f := Hecke.σUnit K q qi b hqi) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · have hc : Hecke.σUnit K q qi b hqi i * Hecke.σUnit K q qi b hqi j =
          Hecke.σUnit K q qi b hqi j * Hecke.σUnit K q qi b hqi i :=
        Units.ext (Hecke.σ_commute K q qi b j i hij).symm
      simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [hc]; group
    · have hb : Hecke.σUnit K q qi b hqi i * Hecke.σUnit K q qi b hqi ⟨(i : ℕ) + 1, h⟩ *
            Hecke.σUnit K q qi b hqi i =
          Hecke.σUnit K q qi b hqi ⟨(i : ℕ) + 1, h⟩ * Hecke.σUnit K q qi b hqi i *
            Hecke.σUnit K q qi b hqi ⟨(i : ℕ) + 1, h⟩ :=
        Units.ext (Hecke.σ_braid K q qi b i h)
      simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [hb, mul_inv_cancel])

/-- The Hecke image `T_β ∈ H_{b+1}(q)` of a braid. -/
def heckeImage (b : ℕ) (β : BraidGroup b) : Hecke K q qi b :=
  (heckeRep K q qi hqi b β : Hecke K q qi b)

theorem heckeImage_mul (b : ℕ) (β γ : BraidGroup b) :
    heckeImage K q qi hqi b (β * γ) = heckeImage K q qi hqi b β * heckeImage K q qi hqi b γ := by
  simp [heckeImage]

theorem heckeImage_list_prod (b : ℕ) (l : List (BraidGroup b)) :
    heckeImage K q qi hqi b l.prod = (l.map (heckeImage K q qi hqi b)).prod := by
  induction l with
  | nil => simp [heckeImage]
  | cons x l ih => rw [List.prod_cons, heckeImage_mul, ih, List.map_cons, List.prod_cons]

theorem heckeRep_σ (b : ℕ) (i : Fin b) :
    ((heckeRep K q qi hqi b (σ i) : (Hecke K q qi b)ˣ) : Hecke K q qi b) = Hecke.σ K q qi b i :=
  congrArg (fun u : (Hecke K q qi b)ˣ => (u : Hecke K q qi b))
    (PresentedGroup.toGroup.of (x := i) _)

/-- **The braid block inclusion and the Hecke block inclusion agree**: `T` of a shifted braid
    is the shifted `T`. -/
theorem heckeImage_braidShift (a b c : ℕ) (h : c + a ≤ b) (β : BraidGroup a) :
    heckeImage K q qi hqi b (braidShift a b c h β) =
      heckeShift K q qi a b c h (heckeImage K q qi hqi a β) := by
  have key : (heckeRep K q qi hqi b).comp (braidShift a b c h) =
      (Units.map (heckeShift K q qi a b c h).toMonoidHom).comp (heckeRep K q qi hqi a) := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    show ((heckeRep K q qi hqi b (braidShift a b c h (σ i)) : Hecke K q qi b)) =
      heckeShift K q qi a b c h ((heckeRep K q qi hqi a (σ i) : Hecke K q qi a))
    rw [braidShift_σ, heckeRep_σ, heckeRep_σ, heckeShift_σ]
  have := congrArg (fun u : (Hecke K q qi b)ˣ => (u : Hecke K q qi b))
    (DFunLike.congr_fun key β)
  simpa [heckeImage, Units.coe_map] using this

/-- The Hecke image of a block braid is the block image of the Hecke image. -/
theorem heckeImage_blockBraid (M k : ℕ) (hk : k ≤ M) (x : BraidGroup 2) :
    heckeImage K q qi hqi (3 * M + 2) (blockBraid M k x) =
      blockι K q qi M k (heckeImage K q qi hqi 2 x) := by
  unfold blockBraid blockι
  rw [dif_pos (by omega), dif_pos (by omega), heckeImage_braidShift]

/-- **`prop:atom-word-exists`.** For every `(Z, N)` with `Z + N = M + 1` (so `Z + N ≥ 1`), every
    choice of three-strand proton and neutron braids `p, n` (the narrative takes both to be the
    Borromean braid `𝓑₃`, `borromean`, which differ only in strand weights) and every
    choice `ε` of exponents for the connector crossings (one per crossing), the atom braid `β = w_{q^Z} · w_{q̄^N} · w_inter` exists in the
    braid group on `3(Z + N)` strands, and its image in `H_{3(Z+N)}(q)` (`q` invertible) is

        T_β = blockEmbed (T_p ⊗ ⋯ ⊗ T_p ⊗ T_n ⊗ ⋯ ⊗ T_n) · T_{w_inter},

    the block-diagonal image of the disconnected tensor product `T_p^{⊗Z} ⊗ T_n^{⊗N}` times the
    connector. The atom-word is the Markov closure of `β`. -/
theorem atom_word_exists (M Z N : ℕ) (hZN : Z + N = M + 1) (p n : BraidGroup 2)
    (ε : ℕ → ℤ) :
    ∃ β : BraidGroup (3 * M + 2),
      strandCount (3 * M + 2) = 3 * (Z + N) ∧
      β = protonPart M Z p * neutronPart M Z N n * interPart M ε ∧
      heckeImage K q qi hqi (3 * M + 2) β =
        blockEmbed K q qi M (pureTensor K q qi M fun k =>
            heckeImage K q qi hqi 2 (if isProton Z k then p else n)) *
          heckeImage K q qi hqi (3 * M + 2) (interPart M ε) := by
  refine ⟨atomBraid M Z N p n ε, by simp [strandCount]; omega, rfl, ?_⟩
  rw [blockEmbed_pureTensor, atomBraid, heckeImage_mul, protonPart_mul_neutronPart,
    heckeImage_list_prod, List.map_map, hZN]
  congr 1
  congr 1
  apply List.map_congr_left
  intro k hk
  have hk' : k ≤ M := by have := List.mem_range.mp hk; omega
  simp only [Function.comp_apply]
  rw [heckeImage_blockBraid K q qi hqi M k hk']

/-- **`prop:atom-word-exists`, as stated**: for every `(Z, N)` with `Z + N ≥ 1`, the atom-word of
    type `(Z, N)` built from Borromean baryons exists as a braid on `3(Z + N)` strands with the
    block decomposition above, for every choice `ε` of exponents of the connector crossings
    (`ε k` on the crossing between blocks `k` and `k+1`; the crossing table of
    `def:atomic-braid` is the instance `typeTable Z χ`). -/
theorem atom_word_exists_borromean (Z N : ℕ) (hZN : 1 ≤ Z + N) (ε : ℕ → ℤ) :
    ∃ M : ℕ, Z + N = M + 1 ∧ ∃ β : BraidGroup (3 * M + 2),
      strandCount (3 * M + 2) = 3 * (Z + N) ∧
      β = protonPart M Z borromean * neutronPart M Z N borromean * interPart M ε ∧
      heckeImage K q qi hqi (3 * M + 2) β =
        blockEmbed K q qi M (pureTensor K q qi M fun _ =>
            heckeImage K q qi hqi 2 borromean) *
          heckeImage K q qi hqi (3 * M + 2) (interPart M ε) := by
  obtain ⟨M, hM⟩ : ∃ M, Z + N = M + 1 := ⟨Z + N - 1, by omega⟩
  obtain ⟨β, h1, h2, h3⟩ := atom_word_exists K q qi hqi M Z N hM borromean borromean ε
  refine ⟨M, hM, β, h1, h2, ?_⟩
  simpa using h3

end HeckeImage

end

end QOU.BraidKnot.AtomWordExists
