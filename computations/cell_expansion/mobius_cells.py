#!/usr/bin/env python3
# polynomial_q_not_applicable: generic exact combinatorics; values are whatever ring the caller passes.
"""Möbius cell expansion of an observable over a subsystem lattice.

Python companion of `QOU/Core/CellExpansion.lean`.

For an observable O on finite clusters S of sites, the cell term is the Möbius cumulant

    phi_O(S) = sum_{T ⊆ S} (-1)^{|S \\ T|} O(T).

Lean proves (Mathlib only): O(X) = sum_{S ⊆ X} phi_O(S) for every X (exhaustive), the
expansion is unique, a model that sums weights over a cell family has exactly those
weights as its cell terms, and for any hereditary apartness an observable adds over apart
parts iff its cell terms vanish off connected clusters.

This module computes phi exactly (any ring with +, - and integer scaling: int, Fraction,
sympy, mpmath, python-flint arb balls) and also the multiplicative version
psi_O(S) = prod_T O(T)^{(-1)^{|S \\ T|}} for multiplicative observables (link invariants
under split union), which keeps everything in the fraction field without logarithms.
"""
from __future__ import annotations

from itertools import combinations
from typing import Callable, Hashable, Iterable

Cluster = frozenset


def subsets(S: Iterable[Hashable]):
    """All subsets of S as frozensets, smallest first."""
    s = sorted(S, key=repr)
    for k in range(len(s) + 1):
        for c in combinations(s, k):
            yield frozenset(c)


class CellExpansion:
    """Memoised Möbius cell terms of an observable `O : frozenset -> value`."""

    def __init__(self, O: Callable[[Cluster], object], zero=0):
        self._O = O
        self._zero = zero
        self._o: dict[Cluster, object] = {}
        self._phi: dict[Cluster, object] = {}

    def O(self, S: Cluster):
        S = frozenset(S)
        v = self._o.get(S)
        if v is None:
            v = self._o[S] = self._O(S)
        return v

    def phi(self, S: Cluster):
        """Additive cell term: sum over T ⊆ S of (-1)^{|S|-|T|} O(T)."""
        S = frozenset(S)
        v = self._phi.get(S)
        if v is None:
            acc = self._zero
            n = len(S)
            for T in subsets(S):
                term = self.O(T)
                acc = acc + term if (n - len(T)) % 2 == 0 else acc - term
            v = self._phi[S] = acc
        return v

    def psi(self, S: Cluster, one=1):
        """Multiplicative cell factor: prod over T ⊆ S of O(T)^{(-1)^{|S|-|T|}}."""
        S = frozenset(S)
        num, den = one, one
        n = len(S)
        for T in subsets(S):
            if (n - len(T)) % 2 == 0:
                num = num * self.O(T)
            else:
                den = den * self.O(T)
        return num / den

    def check_exhaustive(self, X: Cluster, eq=lambda a, b: a == b) -> bool:
        """Numerical witness of `sum_cellTerm`: O(X) = sum_{S ⊆ X} phi(S)."""
        acc = self._zero
        for S in subsets(X):
            acc = acc + self.phi(S)
        return eq(acc, self.O(X))


def connected(S: Cluster, adj: Callable[[Hashable, Hashable], bool]) -> bool:
    """Connected induced subgraph (the `PairApart` instance of `Connected`)."""
    S = list(S)
    if not S:
        return False
    seen = {S[0]}
    stack = [S[0]]
    while stack:
        a = stack.pop()
        for b in S:
            if b not in seen and adj(a, b):
                seen.add(b)
                stack.append(b)
    return len(seen) == len(S)


def connected_clusters(sites, adj, max_size: int):
    """All connected clusters of size 1..max_size (grown site by site, no duplicates)."""
    sites = list(sites)
    nbr = {a: [b for b in sites if b != a and adj(a, b)] for a in sites}
    found: set[Cluster] = set()
    frontier = {frozenset([a]) for a in sites}
    found |= frontier
    for _ in range(max_size - 1):
        nxt = set()
        for S in frontier:
            for a in S:
                for b in nbr[a]:
                    if b not in S:
                        T = S | {b}
                        if T not in found:
                            found.add(T)
                            nxt.add(T)
        frontier = nxt
    return sorted(found, key=lambda c: (len(c), sorted(map(repr, c))))
