//! Named inputs for QOU compute (milestone qou-sdx0, bean sdx7).
//!
//! One constant per entry of `computations/named_inputs.json` (kind, source and
//! quantity in each constant's doc). The Python side reads the same table through
//! `computations/named_inputs.py`. A value here is an input for compute only; it
//! never enters a formal proof.
#![allow(non_upper_case_globals, clippy::excessive_precision)]
include!(concat!(env!("OUT_DIR"), "/named_inputs.rs"));
