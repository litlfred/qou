"""Raise mpmath precision to at least `dps` for the duration of one call.

Replaces the raise-if-lower idiom on the global mpmath precision, which left the
caller's global precision changed after the call returned (qou-sdx6, nonexact
precision ratchet).  Values computed inside keep their working precision after
the context exits.
"""
import functools
import inspect

import mpmath as mp


def dps_floor(fn):
    sig = inspect.signature(fn)

    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        bound = sig.bind(*args, **kwargs)
        bound.apply_defaults()
        want = bound.arguments["dps"]
        with mp.workdps(max(mp.mp.dps, want)):
            return fn(*bound.args, **bound.kwargs)

    return wrapper
