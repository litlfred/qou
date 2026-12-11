"""Deprecated alias of :mod:`qou_substrate.divided_power`.

The dyadic-Todd and Bernoulli recurrences that lived here were merged into
``divided_power`` (#11252, PR 4b), with no code change. Import them from
there; this module re-exports the same objects so existing callers keep
working.
"""

from __future__ import annotations

from .divided_power import (
    bernoulli_minus_table as bernoulli_minus_table,
    bernoulli_prime_table as bernoulli_prime_table,
    dyadic_todd_int_table as dyadic_todd_int_table,
    hurwitz_moments_from_cumulants as hurwitz_moments_from_cumulants,
    todd_dp_eval_mp as todd_dp_eval_mp,
)

__all__ = [
    "dyadic_todd_int_table",
    "bernoulli_prime_table",
    "bernoulli_minus_table",
    "hurwitz_moments_from_cumulants",
    "todd_dp_eval_mp",
]
