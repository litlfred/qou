import QOU.Transcendental.BraidsAndKnots.JonesBraidIndex

/-!
# Jones 1985, Corollaries 9 and 11

* `jones_corollary_9`, `jones_corollary_9_word`: for `d ≠ 1` a word whose exponents are divisible by
  `d` has the least number of strands among all braids with its closure, and so has every braid in
  the normal closure of the `d`-th powers;
* `jones_corollary_11`: over every commutative ring, for `t` transcendental over the integers, the
  trace invariant of a closed braid has the extreme value exactly when the braid acts as the
  identity in the Temperley–Lieb algebra, and exactly when it is in the kernel of `r_t`
  (`jones_corollary_11_ker`).

The proofs are in `QOU.BraidsAndKnots.JonesPositiveRoot`, for every ordered ring with positive roots
of unity. Here the ring is `ℂ`, with the roots of `positiveRoot_rootS`.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open scoped ComplexOrder

/-- **Jones 1985, Corollary 9**, in the normal closure of the `d`-th powers: for `d ≠ 1`, a braid in
the normal closure of the `d`-th powers of the generators has the least number of strands among all
braids with the same closure. -/
theorem jones_corollary_9 {d : ℕ} (hd : d ≠ 1) {m : ℕ} {b : Braid m}
    (hb : b ∈ Subgroup.normalClosure (Set.range fun i : Fin m => σ i ^ d))
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' :=
  strands_le_of_roots (fun k hk => ⟨rootS k, (positiveRoot_rootS hk).2⟩) hd hb h

/-- **Jones 1985, Corollary 9**: a word in the generators whose exponents are all divisible by some
`d ≠ 1` has the least number of strands among all braids with the same closure.

Cited result: s0273-0979-1985-15304-2#corollary:9 (closed-braid form) -/
theorem jones_corollary_9_word {d : ℕ} (hd : d ≠ 1) {m : ℕ} (L : List (Fin m × ℤ)) (hL : ∀ x ∈ L, (d : ℤ) ∣ x.2)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, (L.map fun x => σ x.1 ^ x.2).prod⟩) : m ≤ m' := by
  refine jones_corollary_9 hd (Subgroup.list_prod_mem _ ?_) h
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
  obtain ⟨c, hc⟩ := hL x hx
  rw [hc, zpow_mul, zpow_natCast]
  exact Subgroup.zpow_mem _ (Subgroup.subset_normalClosure (Set.mem_range_self x.1)) c

variable {K : Type*} [CommRing K] {s : Kˣ} {ε : K}

/-- **Jones 1985, Corollary 11**, over every commutative ring: for `t` transcendental over the
integers, the trace invariant of the closure of a braid `b` on `m + 1` strands is `(−(√t + 1/√t))^m`
exactly when `b` acts as the identity in the Temperley–Lieb algebra.

Cited result: s0273-0979-1985-15304-2#corollary:11 -/
theorem jones_corollary_11 (hs : Transcendental ℤ ((s : K) ^ 2)) (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1)
    {m : ℕ} (b : Braid m) : traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ jonesRep s m b = 1 :=
  traceInvariant_eq_iff_of_roots (fun k hk => ⟨rootS k, (positiveRoot_rootS hk).2⟩) hs T hε b

/-- For transcendental `t`, the kernel of `r_t` is the kernel of the representation in the
Temperley–Lieb algebra. -/
theorem jones_corollary_11_ker (hs : Transcendental ℤ ((s : K) ^ 2)) (T : MarkovTower (loop s) ε)
    (hε : loop s * ε = 1) {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = (-loop s) ^ m ↔ b ∈ (jonesQuotRep T m).ker := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [MonoidHom.mem_ker, jonesQuotRep, MonoidHom.comp_apply, (jones_corollary_11 hs T hε b).1 h, map_one]
  · have := (jonesQuotRep_eq_one_iff T b).1 (MonoidHom.mem_ker.1 h) 1
    rw [mul_one, map_sub, one_smul, tau_one', sub_eq_zero] at this
    rw [traceInvariant_close, this, mul_one]

end QOU.LinkCarrier
