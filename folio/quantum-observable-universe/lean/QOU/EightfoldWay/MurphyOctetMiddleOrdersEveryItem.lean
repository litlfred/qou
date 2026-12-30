import QOU.EightfoldWay.MurphyOctetRootVectors

/-!
# The Murphy operator in three further flavour orders: every item in one theorem

The page repeats the Murphy-operator construction for the flavour orders `u < s < d`, `d < s < u`
  and
`s < u < d`. The tables, the projectors and the seven items are proved one by one in
`MurphyOctetMiddleOrders`, `MurphyOctetRootVectors` and `QOU.Core.QuantumGroupWords`; here they
  are one
statement.

* `murphy_orders_every_item`: the construction and the seven items.
-/

universe u

namespace QOU.EightfoldWay.MurphyOctetMiddleOrders

open QOU.Core.QuantumGroupWords QOU.EightfoldWay.MurphyOctetQDeformedGmo
  QOU.EightfoldWay.MurphyOctetRootVectors

/-- The octet projectors come from the Hecke sums, in the three orders and on every weight block. -/
theorem projectors_every_item {R : Type*} [CommRing R] (q : R) :
      (smulTab (q ^ 2 + 1) (octetProj6USD q) = heckeFull6 q (blk6S1USD q) (blk6S2USD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj6DSU q) = heckeFull6 q (blk6S1DSU q) (blk6S2DSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj6SUD q) = heckeFull6 q (blk6S1SUD q) (blk6S2SUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NUSD q) = heckeFull3 q (s1NUSD q) (s2NUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigUSD q) = heckeFull3 q (s1SigUSD q) (s2SigUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiUSD q) = heckeFull3 q (s1XiUSD q) (s2XiUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NDSU q) = heckeFull3 q (s1NDSU q) (s2NDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigDSU q) = heckeFull3 q (s1SigDSU q) (s2SigDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiDSU q) = heckeFull3 q (s1XiDSU q) (s2XiDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NSUD q) = heckeFull3 q (s1NSUD q) (s2NSUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigSUD q) = heckeFull3 q (s1SigSUD q) (s2SigSUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiSUD q) = heckeFull3 q (s1XiSUD q) (s2XiSUD q)) :=
  ⟨octetProj6USD_hecke q, octetProj6DSU_hecke q, octetProj6SUD_hecke q, octetProj3NUSD_hecke q,
    octetProj3SigUSD_hecke q, octetProj3XiUSD_hecke q, octetProj3NDSU_hecke q,
      octetProj3SigDSU_hecke q, octetProj3XiDSU_hecke q, octetProj3NSUD_hecke q,
        octetProj3SigSUD_hecke q, octetProj3XiSUD_hecke q⟩

/-- The isospin tables commute with the braiding. -/
theorem isospin_every_item {R : Type*} [CommRing R] (q : R) :
      (mul366 (isoEUSD q) (blk6S1USD q) = mul336 (uusS1USD q) (isoEUSD q)) ∧
      (mul366 (isoEUSD q) (blk6S2USD q) = mul336 (uusS2USD q) (isoEUSD q)) ∧
      (mul663 (blk6S1USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS1USD q)) ∧
      (mul663 (blk6S2USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS2USD q)) ∧
      (mul366 (isoEDSU q) (blk6S1DSU q) = mul336 (uusS1DSU q) (isoEDSU q)) ∧
      (mul366 (isoEDSU q) (blk6S2DSU q) = mul336 (uusS2DSU q) (isoEDSU q)) ∧
      (mul663 (blk6S1DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS1DSU q)) ∧
      (mul663 (blk6S2DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS2DSU q)) ∧
      (mul366 (isoESUD q) (blk6S1SUD q) = mul336 (uusS1SUD q) (isoESUD q)) ∧
      (mul366 (isoESUD q) (blk6S2SUD q) = mul336 (uusS2SUD q) (isoESUD q)) ∧
      (mul663 (blk6S1SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS1SUD q)) ∧
      (mul663 (blk6S2SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS2SUD q)) :=
  ⟨isoEUSD_intertwines_s1 q, isoEUSD_intertwines_s2 q, isoFUSD_intertwines_s1 q,
    isoFUSD_intertwines_s2 q, isoEDSU_intertwines_s1 q, isoEDSU_intertwines_s2 q,
      isoFDSU_intertwines_s1 q, isoFDSU_intertwines_s2 q, isoESUD_intertwines_s1 q,
        isoESUD_intertwines_s2 q, isoFSUD_intertwines_s1 q, isoFSUD_intertwines_s2 q⟩

/-- **Every item of the page on the three further flavour orders.** -/
theorem murphy_orders_every_item :
    (∀ (R : Type u) [CommRing R] (q a δ : R),
      -- the construction: the octet projectors come from the Hecke sums
      ((smulTab (q ^ 2 + 1) (octetProj6USD q) = heckeFull6 q (blk6S1USD q) (blk6S2USD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj6DSU q) = heckeFull6 q (blk6S1DSU q) (blk6S2DSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj6SUD q) = heckeFull6 q (blk6S1SUD q) (blk6S2SUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NUSD q) = heckeFull3 q (s1NUSD q) (s2NUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigUSD q) = heckeFull3 q (s1SigUSD q) (s2SigUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiUSD q) = heckeFull3 q (s1XiUSD q) (s2XiUSD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NDSU q) = heckeFull3 q (s1NDSU q) (s2NDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigDSU q) = heckeFull3 q (s1SigDSU q) (s2SigDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiDSU q) = heckeFull3 q (s1XiDSU q) (s2XiDSU q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3NSUD q) = heckeFull3 q (s1NSUD q) (s2NSUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3SigSUD q) = heckeFull3 q (s1SigSUD q) (s2SigSUD q)) ∧
      (smulTab (q ^ 2 + 1) (octetProj3XiSUD q) = heckeFull3 q (s1XiSUD q) (s2XiSUD q))) ∧
      -- the isospin tables commute with the braiding
      ((mul366 (isoEUSD q) (blk6S1USD q) = mul336 (uusS1USD q) (isoEUSD q)) ∧
      (mul366 (isoEUSD q) (blk6S2USD q) = mul336 (uusS2USD q) (isoEUSD q)) ∧
      (mul663 (blk6S1USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS1USD q)) ∧
      (mul663 (blk6S2USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS2USD q)) ∧
      (mul366 (isoEDSU q) (blk6S1DSU q) = mul336 (uusS1DSU q) (isoEDSU q)) ∧
      (mul366 (isoEDSU q) (blk6S2DSU q) = mul336 (uusS2DSU q) (isoEDSU q)) ∧
      (mul663 (blk6S1DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS1DSU q)) ∧
      (mul663 (blk6S2DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS2DSU q)) ∧
      (mul366 (isoESUD q) (blk6S1SUD q) = mul336 (uusS1SUD q) (isoESUD q)) ∧
      (mul366 (isoESUD q) (blk6S2SUD q) = mul336 (uusS2SUD q) (isoESUD q)) ∧
      (mul663 (blk6S1SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS1SUD q)) ∧
      (mul663 (blk6S2SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS2SUD q))) ∧
      -- item 1
      ((massSigma0USD q a a (a + δ) - massLambdaUSD q a a (a + δ) =
        -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1)) ∧
      (massSigma0RevUSD q a a (a + δ) - massLambdaRevUSD q a a (a + δ) =
        q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1)) ∧
      (massSigma0DSU q a a (a + δ) - massLambdaDSU q a a (a + δ) =
        -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1)) ∧
      (massSigma0RevDSU q a a (a + δ) - massLambdaRevDSU q a a (a + δ) =
        q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1)) ∧
      (massSigma0SUD q a a (a + δ) - massLambdaSUD q a a (a + δ) =
        -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) ∧
      (massSigma0RevSUD q a a (a + δ) - massLambdaRevSUD q a a (a + δ) =
        3*q ^ 6*δ*(q - 1)*(q + 1)*(q ^ 2 + 1) ^ 2)) ∧
      -- item 2
      ((2 * (massNUSD q a a (a + δ) + massXiUSD q a a (a + δ)) - 3 * massLambdaUSD q a a (a + δ) -
        massSigUSD q a a (a + δ) =
        -q ^ 8*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 4)) ∧
      (2 * (massNRevUSD q a a (a + δ) + massXiRevUSD q a a (a + δ)) - 3 * massLambdaRevUSD q a a
        (a + δ) - massSigRevUSD q a a (a + δ) =
        q ^ 6*δ*(q - 1) ^ 2*(q + 1) ^ 2*(2*q ^ 4 + 4*q ^ 2 - 1)) ∧
      (2 * (massNDSU q a a (a + δ) + massXiDSU q a a (a + δ)) - 3 * massLambdaDSU q a a (a + δ) -
        massSigDSU q a a (a + δ) =
        -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 4 - 4*q ^ 2 - 2)) ∧
      (2 * (massNRevDSU q a a (a + δ) + massXiRevDSU q a a (a + δ)) - 3 * massLambdaRevDSU q a a
        (a + δ) - massSigRevDSU q a a (a + δ) =
        -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(4*q ^ 2 + 1)) ∧
      (2 * (massNSUD q a a (a + δ) + massXiSUD q a a (a + δ)) - 3 * massLambdaSUD q a a (a + δ) -
        massSigSUD q a a (a + δ) =
        -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 1)*(3*q ^ 4 + q ^ 2 + 1)) ∧
      (2 * (massNRevSUD q a a (a + δ) + massXiRevSUD q a a (a + δ)) - 3 * massLambdaRevSUD q a a
        (a + δ) - massSigRevSUD q a a (a + δ) =
        q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 1)*(3*q ^ 2 + 2)))) ∧
    -- items 3, 4 and 5
    (∀ (R : Type u) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q a δ : R),
      1 < q → 0 < δ →
      (massSigma0USD q a a (a + δ) < massLambdaUSD q a a (a + δ) ∧
        massLambdaRevUSD q a a (a + δ) < massSigma0RevUSD q a a (a + δ) ∧
        massSigma0DSU q a a (a + δ) < massLambdaDSU q a a (a + δ) ∧
        massLambdaRevDSU q a a (a + δ) < massSigma0RevDSU q a a (a + δ)) ∧
      (¬ (0 < 2 * (massNUSD q a a (a + δ) + massXiUSD q a a (a + δ)) -
        3 * massLambdaUSD q a a (a + δ) - massSigUSD q a a (a + δ) ↔
        massSigma0USD q a a (a + δ) < massLambdaUSD q a a (a + δ)) ∧
        ¬ (0 < 2 * (massNRevUSD q a a (a + δ) + massXiRevUSD q a a (a + δ)) -
        3 * massLambdaRevUSD q a a (a + δ) - massSigRevUSD q a a (a + δ) ↔
        massSigma0RevUSD q a a (a + δ) < massLambdaRevUSD q a a (a + δ))) ∧
      (2 * (massNRevDSU q a a (a + δ) + massXiRevDSU q a a (a + δ)) -
        3 * massLambdaRevDSU q a a (a + δ) - massSigRevDSU q a a (a + δ) < 0 ∧
        massLambdaRevDSU q a a (a + δ) < massSigma0RevDSU q a a (a + δ)) ∧
      (massSigma0SUD q a a (a + δ) < massLambdaSUD q a a (a + δ) ∧
        massLambdaRevSUD q a a (a + δ) < massSigma0RevSUD q a a (a + δ) ∧
        2 * (massNSUD q a a (a + δ) + massXiSUD q a a (a + δ)) -
        3 * massLambdaSUD q a a (a + δ) - massSigSUD q a a (a + δ) < 0 ∧
        0 < 2 * (massNRevSUD q a a (a + δ) + massXiRevSUD q a a (a + δ)) -
        3 * massLambdaRevSUD q a a (a + δ) - massSigRevSUD q a a (a + δ))) ∧
    ∀ (R : Type u) [CommRing R] (q p : R), p * q = 1 →
      -- item 6: the relations of the quantum group, for the simple roots and for the root vectors
      (∀ (a b : Fin 3) (v : Fin 3 × Fin 3 × Fin 3 → R) (w : Fin 3 × Fin 3 × Fin 3), a ≠ b →
        (torus q p a b (torus p q a b v) w = v w) ∧
        (∀ c d : Fin 3, torus q p a b (torus q p c d v) w = torus q p c d (torus q p a b v) w) ∧
        (torus q p a b (raise q p a b v) w = q ^ 2 * raise q p a b (torus q p a b v) w) ∧
        (torus q p a b (lower q p a b v) w = p ^ 2 * lower q p a b (torus q p a b v) w) ∧
        ((q - p) * (raise q p a b (lower q p a b v) w - lower q p a b (raise q p a b v) w) =
        torus q p a b v w - torus p q a b v w)) ∧
      (∀ (a b c : Fin 3) (v : Fin 3 × Fin 3 × Fin 3 → R) (w : Fin 3 × Fin 3 × Fin 3), a ≠ b → b ≠
        c → a ≠ c →
        (torus q p a b (raise q p b c v) w = p * raise q p b c (torus q p a b v) w) ∧
        (torus q p b c (raise q p a b v) w = p * raise q p a b (torus q p b c v) w) ∧
        (torus q p a b (lower q p b c v) w = q * lower q p b c (torus q p a b v) w) ∧
        (torus q p b c (lower q p a b v) w = q * lower q p a b (torus q p b c v) w) ∧
        (raise q p a b (lower q p b c v) w = lower q p b c (raise q p a b v) w) ∧
        (raise q p b c (lower q p a b v) w = lower q p a b (raise q p b c v) w) ∧
        (raise q p a b (raise q p a b (raise q p b c v)) w -
        (q + p) * raise q p a b (raise q p b c (raise q p a b v)) w + raise q p b c (raise q p a b
          (raise q p a b v)) w = 0) ∧
        (raise q p b c (raise q p b c (raise q p a b v)) w -
        (q + p) * raise q p b c (raise q p a b (raise q p b c v)) w + raise q p a b (raise q p b c
          (raise q p b c v)) w = 0) ∧
        (lower q p a b (lower q p a b (lower q p b c v)) w -
        (q + p) * lower q p a b (lower q p b c (lower q p a b v)) w + lower q p b c (lower q p a b
          (lower q p a b v)) w = 0) ∧
        (lower q p b c (lower q p b c (lower q p a b v)) w -
        (q + p) * lower q p b c (lower q p a b (lower q p b c v)) w + lower q p a b (lower q p b c
          (lower q p b c v)) w = 0) ∧
        (torus q p a b (torus q p b c (rootRaise q p a b c v)) w =
        q ^ 2 * rootRaise q p a b c (torus q p a b (torus q p b c v)) w) ∧
        (torus q p a b (torus q p b c (rootLower q p a b c v)) w =
        p ^ 2 * rootLower q p a b c (torus q p a b (torus q p b c v)) w) ∧
        ((q - p) * (rootRaise q p a b c (rootLower q p a b c v) w -
        rootLower q p a b c (rootRaise q p a b c v) w) =
        torus q p a b (torus q p b c v) w - torus p q a b (torus p q b c v) w)) ∧
      -- item 7: the tables are these operators
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3), raise q p 0 1 v (words3 0 2 i) = ∑ j, isoE q
        i j * v (words6 0 1 2 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6), q * lower q p 0 1 v (words6 0 1 2 i) = ∑ j,
        isoF q i j * v (words3 0 2 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3), q * rootRaise q p 0 1 2 v (words3 0 1 i) = ∑
        j, isoEUSD q i j * v (words6 0 2 1 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6), q ^ 2 * rootLower q p 0 1 2 v (words6 0 2 1
        i) = ∑ j, isoFUSD q i j * v (words3 0 1 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3), q * rootLower q p 0 1 2 v (words3 2 1 i) = ∑
        j, isoEDSU q i j * v (words6 2 0 1 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6), q ^ 2 * rootRaise q p 0 1 2 v (words6 2 0 1
        i) = ∑ j, isoFDSU q i j * v (words3 2 1 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3), q * raise q p 1 2 v (words3 1 0 i) = ∑ j,
        isoESUD q i j * v (words6 1 2 0 j)) ∧
      (∀ (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6), q ^ 2 * lower q p 1 2 v (words6 1 2 0 i) = ∑
        j, isoFSUD q i j * v (words3 1 0 j)) :=
  ⟨fun _ _ q a δ => ⟨projectors_every_item q, isospin_every_item q,
      ⟨sigma0_minus_lambdaUSD q a δ, sigma0_minus_lambdaRevUSD q a δ, sigma0_minus_lambdaDSU q a
        δ, sigma0_minus_lambdaRevDSU q a δ, sigma0_minus_lambdaSUD q a δ,
          sigma0_minus_lambdaRevSUD q a δ⟩,
      ⟨gmoUSD q a δ, gmoRevUSD q a δ, gmoDSU q a δ, gmoRevDSU q a δ, gmoSUD q a δ, gmoRevSUD q a
        δ⟩⟩,
    fun _ _ _ _ q a δ hq hδ =>
      ⟨lambda_order_of_orientation q a δ hq hδ, gmo_lock_fails_USD q a δ hq hδ, gmo_lock_DSU_rev q
        a δ hq hδ, gmo_lock_fails_SUD q a δ hq hδ⟩,
    fun _ _ q p h =>
      ⟨fun a b v w hab => ⟨torus_torus h a b v w, fun c d => torus_comm a b c d v w,
          torus_raise h hab v w, torus_lower h hab v w, raise_lower h hab v w⟩,
        fun _ _ _ v w hab hbc hac => ⟨torus_raise_next h hab hbc hac v w, torus_raise_prev h hab
          hbc hac v w, torus_lower_next h hab hbc hac v w, torus_lower_prev h hab hbc hac v w,
            raise_lower_next h hab hbc hac v w, raise_lower_prev h hab hbc hac v w, serre_raise h
              hab hbc hac v w, serre_raise' h hab hbc hac v w, serre_lower h hab hbc hac v w,
                serre_lower' h hab hbc hac v w, torus_rootRaise h hab hbc hac v w, torus_rootLower
                  h hab hbc hac v w, rootRaise_rootLower h hab hbc hac v w⟩,
        fun v i => isoE_eq q p v i, fun v i => isoF_eq h v i, fun v i => isoEUSD_eq h v i, fun v i
          => isoFUSD_eq h v i, fun v i => isoEDSU_eq h v i, fun v i => isoFDSU_eq h v i, fun v i
            => isoESUD_eq v i, fun v i => isoFSUD_eq h v i⟩⟩

end QOU.EightfoldWay.MurphyOctetMiddleOrders
