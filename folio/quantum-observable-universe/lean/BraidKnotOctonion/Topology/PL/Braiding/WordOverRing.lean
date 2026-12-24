-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularInsert
import BraidKnotOctonion.Topology.PL.FractionOrder

set_option autoImplicit false

/-!
# Words of closed braids over an ordered commutative ring

The places where two strands of a sector swap are quotients, so the proofs that any two cuts read
the same word (`word_cut_eq`), that an inserted half-plane does not change it (`word_insD_cut`) and
that a vertex move changes it by braid relations (`move_vertex_rel`) work over an ordered field.
The statements have no quotient. Here they are proved over every linearly ordered commutative ring
`𝕜`: the word only reads signs of polynomials in the data, so it is the same over the ordered
fraction field of `𝕜` (`word_map`).

The vertex move asks that strands never meet along the move. Over a ring the parameters of the
sector and of the move are written as pairs of weights (`ApartAlong`), because a ring such as `ℤ`
has no number strictly between `0` and `1`.

## What is a DEFINITION here

* `AngRead.mapD` — the data carried along a map of the scalars.
* `AngRead.ApartAlong` — no two strands meet in a sector while one vertex moves.

## What is a THEOREM here

* `AngRead.word_map` — an order embedding of the scalars does not change the word.
* `AngRead.word_cut_eq_ring` — any two cuts read the same word.
* `AngRead.word_insD_cut_ring` — an inserted half-plane does not change the word.
* `AngRead.move_vertex_rel_ring` — a vertex move changes the word, up to rotation, by braid
  relations.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.AngRead

open Set Sec

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))}

section map

variable {𝕜 K : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [CommRing K] [LinearOrder K]

/-- The data carried along a map of the scalars. -/
def mapD (φ : 𝕜 →+* K) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) : Fin (m + 1) → ℕ → K × K :=
  fun p k => (φ (D p k).1, φ (D p k).2)

variable {φ : 𝕜 →+* K} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

omit [LinearOrder 𝕜] [LinearOrder K] in
lemma next_map (p : Fin (m + 1)) (k : ℕ) : angDataNext M σ (mapD φ D) p k =
    (φ (angDataNext M σ D p k).1, φ (angDataNext M σ D p k).2) := by
  unfold angDataNext; split_ifs <;> rfl

omit [LinearOrder 𝕜] [LinearOrder K] in
lemma cutDat_map {N : ℕ} {c : ℕ → 𝕜} :
    cutDat M N (fun j => φ (c j)) σ (mapD φ D) = mapD φ (cutDat M N c σ D) := by
  funext p k
  simp only [cutDat, secAt, next_map, mapD]
  ext <;> simp

omit [LinearOrder 𝕜] [LinearOrder K] in
lemma insD_map {k₀ : ℕ} {t : 𝕜} : insD M k₀ (φ t) σ (mapD φ D) = mapD φ (insD M k₀ t σ D) := by
  funext p k
  simp only [insD, next_map, mapD]
  split_ifs with h1 h2
  · rfl
  · ext <;> simp
  · rfl

variable (hφ : StrictMono φ)
include hφ

lemma swaps_map {k : ℕ} {p q : Fin (m + 1)} :
    Swaps M σ (mapD φ D) k p q ↔ Swaps M σ D k p q := by
  unfold Swaps; simp only [next_map, mapD, hφ.lt_iff_lt]

lemma rank_map (k : ℕ) (p : Fin (m + 1)) : rank (mapD φ D) k p = rank D k p := by
  unfold rank; simp only [mapD, hφ.lt_iff_lt]

lemma innerOver_map (k : ℕ) (p q : Fin (m + 1)) :
    innerOver M σ (mapD φ D) k p q = innerOver M σ D k p q := by
  unfold innerOver
  rw [decide_eq_decide, ← hφ.lt_iff_lt (a := 0), map_zero]
  simp only [next_map, mapD, det2, map_sub, map_mul]

lemma generic_map (hG : Generic M σ D) : Generic M σ (mapD φ D) where
  inj k hk p q h := hG.inj k hk p q (hφ.injective h)
  one k hk p q p' q' h h' :=
    hG.one k hk p q p' q' ((swaps_map hφ).1 h) ((swaps_map hφ).1 h')

lemma inGeneral_map (hG : InGeneral M σ D) : InGeneral M σ (mapD φ D) where
  start k hk p q h e := hG.start k hk p q h (hφ.injective (by
    simpa only [mapD, map_sub, map_zero] using e))
  height k hk p q h e := hG.height k hk p q h (hφ.injective (by
    simpa only [next_map, mapD, det2, Prod.fst_sub, Prod.snd_sub, map_sub, map_mul, map_zero]
      using e))
  pairs k hk p q p' q' h1 h2 h3 h4 e := hG.pairs k hk p q p' q' h1 h2 h3 h4 (hφ.injective (by
    simpa only [next_map, mapD, map_sub, map_mul, map_zero] using e))

variable [IsStrictOrderedRing 𝕜] [IsStrictOrderedRing K]

/-- **An order embedding of the scalars does not change the word.** -/
theorem word_map (hG : Generic M σ D) : word M σ (mapD φ D) = word M σ D := by
  unfold word
  refine List.filterMap_congr fun k hk => ?_
  have hk' := List.mem_range.1 hk
  by_cases hs : ∃ p q, Swaps M σ D k p q
  · obtain ⟨p, q, h⟩ := hs
    rw [letter_of_swaps (generic_map hφ hG) hk' ((swaps_map hφ).2 h), letter_of_swaps hG hk' h,
      innerOver_map hφ]
    simp only [rank_map hφ]
  · rw [letter_of_not k fun p q h => hs ⟨p, q, (swaps_map hφ).1 h⟩,
      letter_of_not k fun p q h => hs ⟨p, q, h⟩]

end map

section ring

open scoped FractionOrder

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {D D₀ D₁ : Fin (m + 1) → ℕ → 𝕜 × 𝕜} {N N' : ℕ} {c c' : ℕ → 𝕜}

local notation "ι" => algebraMap 𝕜 (FractionRing 𝕜)

/-- **Any two cuts read the same word**, over an ordered commutative ring. -/
theorem word_cut_eq_ring (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
    (hmono : ∀ a b, a < b → b ≤ N → c a < c b) (hG : Generic (M * N) σ (cutDat M N c σ D))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b) (hG' : Generic (M * N') σ (cutDat M N' c' σ D)) :
    word (M * N) σ (cutDat M N c σ D) = word (M * N') σ (cutDat M N' c' σ D) := by
  have hι := FractionOrder.algebraMap_strictMono 𝕜
  have g := generic_map hι hG
  have g' := generic_map hι hG'
  rw [← word_map hι hG, ← word_map hι hG']
  rw [← cutDat_map] at g g' ⊢
  rw [← cutDat_map]
  exact word_cut_eq hN (by simp [hc0]) (by simp [hcN]) (fun a b h h' => hι (hmono a b h h')) g
    hN' (by simp [hc0']) (by simp [hcN']) (fun a b h h' => hι (hmono' a b h h')) g'

/-- **An inserted half-plane does not change the word**, over an ordered commutative ring. -/
theorem word_insD_cut_ring {k₀ : ℕ} {t : 𝕜} (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1)
    (hI : InGeneral (M + 1) σ (insD M k₀ t σ D))
    (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : Generic (M * N) σ (cutDat M N c σ D))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : Generic ((M + 1) * N') σ (cutDat (M + 1) N' c' σ (insD M k₀ t σ D))) :
    word (M * N) σ (cutDat M N c σ D) =
      word ((M + 1) * N') σ (cutDat (M + 1) N' c' σ (insD M k₀ t σ D)) := by
  have hι := FractionOrder.algebraMap_strictMono 𝕜
  have g := generic_map hι hG
  have g' := generic_map hι hG'
  have i := inGeneral_map hι hI
  rw [← word_map hι hG, ← word_map hι hG']
  rw [← cutDat_map] at g g' ⊢
  rw [← insD_map] at i g'
  rw [← cutDat_map, ← insD_map]
  exact word_insD_cut hk₀ (by simpa using hι ht0) (by simpa using hι ht1) i hN (by simp [hc0])
    (by simp [hcN]) (fun a b h h' => hι (hmono a b h h')) g hN' (by simp [hc0']) (by simp [hcN'])
    (fun a b h h' => hι (hmono' a b h h')) g'

/-- **No two strands meet while the data move from `D₀` to `D₁`.** The place of the move has weights
`a, b` and the place of the sector weights `α, β`, nonnegative and not both zero. -/
def ApartAlong (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D₀ D₁ : Fin (m + 1) → ℕ → 𝕜 × 𝕜) : Prop :=
  ∀ k, k < M → ∀ a b α β : 𝕜, 0 ≤ a → 0 ≤ b → 0 < a + b → 0 ≤ α → 0 ≤ β → 0 < α + β →
    ∀ p q, α • (a • D₀ p k + b • D₁ p k) +
        β • (a • angDataNext M σ D₀ p k + b • angDataNext M σ D₁ p k) =
      α • (a • D₀ q k + b • D₁ q k) +
        β • (a • angDataNext M σ D₀ q k + b • angDataNext M σ D₁ q k) → p = q

/-- A number between `0` and `1` in the fraction field is a pair of weights in the ring. -/
lemma exists_weights {s : FractionRing 𝕜} (hs : s ∈ Icc (0 : FractionRing 𝕜) 1) :
    ∃ a b : 𝕜, 0 ≤ a ∧ 0 ≤ b ∧ 0 < a + b ∧ (1 - s) * ι (a + b) = ι a ∧ s * ι (a + b) = ι b := by
  obtain ⟨x, y, hy, h⟩ := FractionOrder.exists_frac s
  have hι := FractionOrder.algebraMap_strictMono 𝕜
  have hy' : 0 < ι y := by simpa using hι hy
  have h0 : 0 ≤ x := hι.le_iff_le.1 (by rw [map_zero, ← h]; exact mul_nonneg hs.1 hy'.le)
  have h1 : x ≤ y := hι.le_iff_le.1 (by rw [← h]; exact mul_le_of_le_one_left hy'.le hs.2)
  refine ⟨y - x, x, sub_nonneg.2 h1, h0, by rwa [sub_add_cancel], ?_, ?_⟩
  · rw [sub_add_cancel, map_sub, ← h]; ring
  · rw [sub_add_cancel, h]

lemma slabDistinct_of_apartAlong (h : ApartAlong M σ D₀ D₁) {s : FractionRing 𝕜}
    (hs : s ∈ Icc (0 : FractionRing 𝕜) 1) :
    SlabDistinct M σ (Ds (mapD ι D₀) (mapD ι D₁) s) := by
  intro k hk t ht p q e
  obtain ⟨a, b, ha, hb, hab, e1, e2⟩ := exists_weights hs
  obtain ⟨α, β, hα, hβ, hαβ, e3, e4⟩ := exists_weights ht
  have hn : ∀ p, angDataNext M σ (Ds (mapD ι D₀) (mapD ι D₁) s) p k =
      (1 - s) • angDataNext M σ (mapD ι D₀) p k + s • angDataNext M σ (mapD ι D₁) p k := by
    intro p; unfold angDataNext Ds; split_ifs <;> rfl
  rw [hn, hn] at e
  simp only [next_map] at e
  have x1 := congrArg Prod.fst e
  have x2 := congrArg Prod.snd e
  simp only [Ds, mapD, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    at x1 x2
  have hinj := IsFractionRing.injective 𝕜 (FractionRing 𝕜)
  have key : ∀ x y z w x' y' z' w' : 𝕜,
      (1 - t) * ((1 - s) * ι x + s * ι y) + t * ((1 - s) * ι z + s * ι w) =
        (1 - t) * ((1 - s) * ι x' + s * ι y') + t * ((1 - s) * ι z' + s * ι w') →
      α * (a * x + b * y) + β * (a * z + b * w) =
        α * (a * x' + b * y') + β * (a * z' + b * w') := by
    intro x y z w x' y' z' w' h
    apply hinj
    simp only [map_add, map_mul]
    rw [← e1, ← e2, ← e3, ← e4]
    linear_combination (ι (a + b) * ι (α + β)) * h
  refine h k hk a b α β ha hb hab hα hβ hαβ p q (Prod.ext ?_ ?_)
  · simpa only [Prod.fst_add, Prod.smul_fst, smul_eq_mul] using key _ _ _ _ _ _ _ _ x1
  · simpa only [Prod.snd_add, Prod.smul_snd, smul_eq_mul] using key _ _ _ _ _ _ _ _ x2

/-- **Moving one vertex**, over an ordered commutative ring: the words read at the two ends are,
after a rotation, related by braid relations. -/
theorem move_vertex_rel_ring {p : Fin (m + 1)} {k : ℕ} (hM : 2 ≤ M) (hk : k < M)
    (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j) (hS : ApartAlong M σ D₀ D₁)
    (h₀ : InGeneral M σ D₀) (h₁ : InGeneral M σ D₁)
    (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : Generic (M * N) σ (cutDat M N c σ D₀))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : Generic (M * N') σ (cutDat M N' c' σ D₁)) :
    ∃ u v u' v' : List (Fin m × Bool), word (M * N) σ (cutDat M N c σ D₀) = u ++ v ∧
      word (M * N') σ (cutDat M N' c' σ D₁) = u' ++ v' ∧ WordRel (v ++ u) (v' ++ u') := by
  have hι := FractionOrder.algebraMap_strictMono 𝕜
  have g := generic_map hι hG
  have g' := generic_map hι hG'
  rw [← word_map hι hG, ← word_map hι hG']
  rw [← cutDat_map] at g g' ⊢
  rw [← cutDat_map]
  exact move_vertex_rel (p := p) hM hk (fun q j h => by simp only [mapD, hD q j h])
    (fun s hs => slabDistinct_of_apartAlong hS hs) (inGeneral_map hι h₀) (inGeneral_map hι h₁)
    hN (by simp [hc0]) (by simp [hcN]) (fun a b h h' => hι (hmono a b h h')) g
    hN' (by simp [hc0']) (by simp [hcN']) (fun a b h h' => hι (hmono' a b h h')) g'

end ring

end QOU.MathlibExt.PL.AngRead
