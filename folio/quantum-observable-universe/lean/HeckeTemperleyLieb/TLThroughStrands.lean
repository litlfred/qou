import HeckeTemperleyLieb.TLRectBraided
import HeckeTemperleyLieb.TLRectBridge
import MathlibExt.CellChain

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Morphisms through few strands, and the cells of the Temperley–Lieb algebra

`thr u X Y` is the submodule of the morphisms `X ⟶ Y` of the Temperley–Lieb category that are sums of composites through an
object with fewer than `u` strands.

* `end_eq`: every endomorphism of `n` strands is a scalar plus a morphism through fewer than `n` strands.
* `cellChain`: if the loop value `δ` is a unit, the ideals `thr u` of `End(n)` form a chain with one-dimensional layers.

Both hold over every commutative ring.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory MonoidalCategory RTL
open _root_.MathlibExt QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The morphisms through fewer than `u` strands. -/
def thr (u : ℕ) (X Y : TLCat K δ) : Submodule K (X ⟶ Y) :=
  Submodule.span K {h | ∃ s, s < u ∧ ∃ (f : X ⟶ obj δ s) (g : obj δ s ⟶ Y), h = f ≫ g}

theorem mem_thr {u s : ℕ} (hs : s < u) {X Y : TLCat K δ} (f : X ⟶ obj δ s) (g : obj δ s ⟶ Y) : f ≫ g ∈ thr u X Y :=
  Submodule.subset_span ⟨s, hs, f, g, rfl⟩

theorem thr_mono {u v : ℕ} (h : u ≤ v) (X Y : TLCat K δ) : thr u X Y ≤ thr v X Y :=
  Submodule.span_mono fun _ ⟨s, hs, r⟩ => ⟨s, hs.trans_le h, r⟩

theorem comp_mem_thr {u : ℕ} {X Y Z : TLCat K δ} (a : X ⟶ Y) {x : Y ⟶ Z} (hx : x ∈ thr u Y Z) : a ≫ x ∈ thr u X Z := by
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, hs, f, g, rfl⟩ := h; rw [← Category.assoc]; exact mem_thr hs _ _
  | zero => rw [Limits.comp_zero]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [Preadditive.comp_add]; exact add_mem h1 h2
  | smul c x _ h => rw [Linear.comp_smul]; exact Submodule.smul_mem _ c h

theorem thr_comp_mem {u : ℕ} {X Y Z : TLCat K δ} {x : X ⟶ Y} (hx : x ∈ thr u X Y) (a : Y ⟶ Z) : x ≫ a ∈ thr u X Z := by
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, hs, f, g, rfl⟩ := h; rw [Category.assoc]; exact mem_thr hs _ _
  | zero => rw [Limits.zero_comp]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [Preadditive.add_comp]; exact add_mem h1 h2
  | smul c x _ h => rw [Linear.smul_comp]; exact Submodule.smul_mem _ c h

/-- One more strand on the right. -/
theorem whisker_mem_thr {u : ℕ} {X Y : TLCat K δ} {x : X ⟶ Y} (hx : x ∈ thr u X Y) :
    x ▷ obj δ 1 ∈ thr (u + 1) (X ⊗ obj δ 1) (Y ⊗ obj δ 1) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨s, hs, f, g, rfl⟩ := h
    rw [comp_whiskerRight]
    exact mem_thr (s := s + 1) (Nat.succ_lt_succ hs) (f ▷ obj δ 1) (g ▷ obj δ 1)
  | zero => rw [MonoidalPreadditive.zero_whiskerRight]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [MonoidalPreadditive.add_whiskerRight]; exact add_mem h1 h2
  | smul c x _ h => rw [MonoidalLinear.smul_whiskerRight]; exact Submodule.smul_mem _ c h

/-- A generator goes through two strands fewer. -/
theorem Uh_mem_thr (N i : ℕ) (h : i + 1 < N) : Uh (δ := δ) N i h ∈ thr N (obj δ N) (obj δ N) := by
  obtain ⟨k, rfl⟩ : ∃ k, N = i + 2 + k := ⟨N - (i + 2), by omega⟩
  induction k with
  | zero =>
    have := dg_comp (δ := δ) (Cap_comp_Cup (N := i))
    rw [pow_zero, one_smul] at this
    change dg (δ := δ) (U (i + 2) i _) ∈ thr (i + 2) (obj δ (i + 2)) (obj δ (i + 2))
    rw [← this]
    exact mem_thr (s := i) (by omega) _ _
  | succ k ih =>
    have := whisker_mem_thr (ih (by omega))
    rwa [← Uh_succ] at this

/-- **Every endomorphism is a scalar plus a morphism through fewer strands.** -/
theorem end_eq (n : ℕ) (x : obj δ n ⟶ obj δ n) : ∃ c : K, x - c • 𝟙 _ ∈ thr n (obj δ n) (obj δ n) := by
  rcases n with _ | n
  · refine ⟨x (TLDiagram.id 0), ?_⟩
    have : x - x (TLDiagram.id 0) • 𝟙 (obj δ 0) = 0 := by
      funext d
      have hd : d = TLDiagram.id 0 := by
        haveI : Subsingleton (TLDiagram 0 0) := Fintype.card_le_one_iff_subsingleton.1 (by decide)
        exact Subsingleton.elim _ _
      subst hd
      change x _ - x _ * (if TLDiagram.id 0 = TLDiagram.id 0 then 1 else 0) = 0
      rw [if_pos rfl, mul_one, sub_self]
    rw [this]; exact zero_mem _
  · obtain ⟨t, ht'⟩ := toEnd_surjective δ n (End.of x)
    obtain rfl : (toEnd δ n t).asHom = x := congrArg End.asHom ht'
    clear ht'
    have ht : t ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e t
    induction ht using Algebra.adjoin_induction with
    | mem t h =>
      obtain ⟨i, rfl⟩ := h
      refine ⟨0, ?_⟩
      rw [zero_smul, sub_zero, toEnd_e]
      exact Uh_mem_thr _ _ _
    | algebraMap r => exact ⟨r, by
        rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, End.smul_asHom, End.one_asHom, sub_self]
        exact zero_mem _⟩
    | add a b _ _ ha hb =>
      obtain ⟨c, hc⟩ := ha
      obtain ⟨d, hd⟩ := hb
      refine ⟨c + d, ?_⟩
      have := add_mem hc hd
      rw [map_add, End.add_asHom, add_smul]
      convert this using 1
      exact add_sub_add_comm _ _ _ _
    | mul a b _ _ ha hb =>
      obtain ⟨c, hc⟩ := ha
      obtain ⟨d, hd⟩ := hb
      refine ⟨c * d, ?_⟩
      have h1 := add_mem (thr_comp_mem hd (toEnd δ n a).asHom) (Submodule.smul_mem _ d hc)
      rw [toEnd_mul]
      convert h1 using 1
      rw [Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, smul_sub, smul_smul, mul_comm d c]
      abel

/-- If `δ` is a unit, `u` strands are a retract of `u + 2k` strands. -/
theorem exists_retract (hδ : IsUnit δ) (u : ℕ) : ∀ k, ∃ (a : obj δ (u + 2 * k) ⟶ obj δ u) (b : obj δ u ⟶ obj δ (u + 2 * k)),
    b ≫ a = 𝟙 _
  | 0 => ⟨𝟙 _, 𝟙 _, Category.id_comp _⟩
  | k + 1 => by
    obtain ⟨a, b, h⟩ := exists_retract hδ u k
    obtain ⟨v, hv⟩ := hδ
    refine ⟨((v⁻¹ : Kˣ) : K) • (capH (u + 2 * k) ≫ a), b ≫ cupH (u + 2 * k), ?_⟩
    rw [Linear.comp_smul, Category.assoc, ← Category.assoc (cupH _), cupH_capH, Linear.smul_comp, Category.id_comp,
      Linear.comp_smul, h, smul_smul, ← hv, Units.inv_mul, one_smul]

/-- A pair of morphisms through `u` strands that is the identity on `u` strands, or zero if there is none. -/
theorem exists_pair (hδ : IsUnit δ) (n u : ℕ) : ∃ (a : obj δ n ⟶ obj δ u) (b : obj δ u ⟶ obj δ n),
    (u ≤ n ∧ b ≫ a = 𝟙 _) ∨ (a = 0 ∧ b = 0 ∧ (n < u ∨ ∀ x : obj δ n ⟶ obj δ u, x = 0)) := by
  by_cases h : u ≤ n
  · rcases Nat.even_or_odd' (n - u) with ⟨k, hk | hk⟩
    · obtain rfl : n = u + 2 * k := by omega
      obtain ⟨a, b, hab⟩ := exists_retract hδ u k
      exact ⟨a, b, Or.inl ⟨h, hab⟩⟩
    · exact ⟨0, 0, Or.inr ⟨rfl, rfl, Or.inr fun x => hom_zero_of_odd (by omega) x⟩⟩
  · exact ⟨0, 0, Or.inr ⟨rfl, rfl, Or.inl (by omega)⟩⟩

/-- The morphisms `n → n` through fewer than `u` strands, inside the endomorphism algebra. -/
def thrEnd (u n : ℕ) : Submodule K (End (obj δ n)) where
  carrier := {x | x.asHom ∈ thr u (obj δ n) (obj δ n)}
  add_mem' hx hy := (thr u (obj δ n) (obj δ n)).add_mem hx hy
  zero_mem' := (thr u (obj δ n) (obj δ n)).zero_mem
  smul_mem' c _ hx := (thr u (obj δ n) (obj δ n)).smul_mem c hx

/-- **The cells of the Temperley–Lieb algebra**, for given pairs of morphisms through `u` strands. -/
def cellChainOf (n : ℕ) (a : ∀ u, obj δ n ⟶ obj δ u) (b : ∀ u, obj δ u ⟶ obj δ n)
    (hab : ∀ u, (u ≤ n ∧ b u ≫ a u = 𝟙 _) ∨ (a u = 0 ∧ b u = 0 ∧ (n < u ∨ ∀ x : obj δ n ⟶ obj δ u, x = 0))) :
    CellChain K (End (obj δ n)) n where
  J u := thrEnd u n
  e u := End.of (a u ≫ b u)
  mul_left _ x _ hy := thr_comp_mem hy x.asHom
  mul_right _ x _ hy := comp_mem_thr x.asHom hy
  bot x hx := by
    have : thr 0 (obj δ n) (obj δ n) = ⊥ := by
      rw [thr, Submodule.span_eq_bot]
      rintro _ ⟨s, hs, _⟩
      exact absurd hs (Nat.not_lt_zero _)
    have hx' : x.asHom ∈ thr 0 (obj δ n) (obj δ n) := hx
    rw [this, Submodule.mem_bot] at hx'
    exact End.ext hx'
  one_mem := by
    have := mem_thr (Nat.lt_succ_self n) (𝟙 (obj δ n)) (𝟙 (obj δ n))
    rwa [Category.id_comp] at this
  mono u := fun _ hx => thr_mono (Nat.le_succ u) _ _ hx
  e_mem u := mem_thr (Nat.lt_succ_self u) _ _
  idem u := by
    refine End.ext ?_
    change (a u ≫ b u) ≫ a u ≫ b u = a u ≫ b u
    rcases hab u with ⟨-, h⟩ | ⟨h, -, -⟩
    · rw [Category.assoc, ← Category.assoc (b u), h, Category.id_comp]
    · rw [h]; simp only [Limits.zero_comp]
  gen u := by
    intro x hx
    have key : thr (u + 1) (obj δ n) (obj δ n) ≤
        (Submodule.span K {x | ∃ y z, x = y * End.of (a u ≫ b u) * z} ⊔ thrEnd u n).comap
          ({ toFun := End.of, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } :
            (obj δ n ⟶ obj δ n) →ₗ[K] End (obj δ n)) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨s, hs, f, g, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hs with h | rfl
      · exact Submodule.mem_sup_right (T := thrEnd u n) (mem_thr h f g)
      · rcases hab s with ⟨-, h⟩ | ⟨-, -, h | h⟩
        · refine Submodule.mem_sup_left
            (Submodule.subset_span ⟨End.of (a s ≫ g), End.of (f ≫ b s), End.ext ?_⟩)
          change f ≫ g = (f ≫ b s) ≫ (a s ≫ b s) ≫ a s ≫ g
          simp only [Category.assoc]
          rw [← Category.assoc (b s) (a s), h, Category.id_comp, ← Category.assoc (b s) (a s), h, Category.id_comp]
        · refine Submodule.mem_sup_right (T := thrEnd s n) ?_
          have := mem_thr h (𝟙 (obj δ n)) (f ≫ g)
          rwa [Category.id_comp] at this
        · rw [h f, Limits.zero_comp]; exact zero_mem _
    exact key hx
  corner u x := by
    obtain ⟨c, hc⟩ := end_eq u (b u ≫ x.asHom ≫ a u)
    refine ⟨c, ?_⟩
    have := comp_mem_thr (a u) (thr_comp_mem hc (b u))
    change (a u ≫ b u) ≫ x.asHom ≫ a u ≫ b u - c • (a u ≫ b u) ∈ thr u (obj δ n) (obj δ n)
    simpa only [Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.assoc]
      using this

end QOU.HeckeTemperleyLieb.TLRect
