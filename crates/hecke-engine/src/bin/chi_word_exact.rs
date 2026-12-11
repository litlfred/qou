//! `chi-word-exact`: exact irreducible characters χ^λ(w) of signed braid words in H_n(q)
//! at a rational q, for every partition λ ⊢ n.
//!
//! stdin JSON: `{"n": 6, "q": [num, den], "words": [[1, -2, 1], ...]}`
//! stdout JSON: `{"partitions": [[...]], "chi": [["num/den", ...per partition], ...per word]}`
//! Exact `BigRational` (asymmetric seminormal gauge, `seminormal_exact`); no float.
use std::io::Read;

use hecke_engine::seminormal::partitions_of;
use hecke_engine::seminormal_exact::{chi_word_exact, ratio};

fn main() {
    let mut s = String::new();
    std::io::stdin().read_to_string(&mut s).expect("stdin");
    let v: serde_json::Value = serde_json::from_str(&s).expect("json");
    let n = v["n"].as_u64().expect("n") as usize;
    let qv = v["q"].as_array().expect("q");
    let q = ratio(qv[0].as_i64().unwrap(), qv[1].as_i64().unwrap());
    let parts = partitions_of(n);
    let mut out = Vec::new();
    for w in v["words"].as_array().expect("words") {
        let word: Vec<i32> = w
            .as_array()
            .unwrap()
            .iter()
            .map(|x| x.as_i64().unwrap() as i32)
            .collect();
        let row: Vec<String> = parts
            .iter()
            .map(|p| chi_word_exact(p, &word, &q).to_string())
            .collect();
        out.push(row);
    }
    println!("{}", serde_json::json!({"partitions": parts, "chi": out}));
}
