# Lang–Waldschmidt product-form counterexample: Lean formalization

**Authors:** Quanyu Tang, Lei Wu, Shenhao Xu.

The Lean formalization was produced by Doubao from the authors’ original informal proof. The original manuscript is not included in this repository.

## What is proved

`LangWaldschmidt.main_result` states that the manuscript’s explicit family of eight integer base–exponent pairs is admissible for all sufficiently large natural numbers \(n\). Here admissibility means that all bases and exponents are nonzero and that their rational power product is not 1. For each fixed real \(\varepsilon>0\), the same theorem proves that

\[
 \frac{\Delta(n)T(n)^{1+\varepsilon}}{B(n)}
 \sim k_\varepsilon n^{-2+15\varepsilon}, \qquad k_\varepsilon>0.
\]

Here \(\Delta(n)\) is the absolute gap of the rational product from 1, \(T(n)\) is the product of the absolute products of each base and its exponent, and \(B(n)\) is the maximum absolute exponent. The equivalent is stated as a quotient tending to 1. The proof also gives the explicit constant \(k_\varepsilon=60dW^{1+\varepsilon}/M\), through the auxiliary declaration `LangWaldschmidt.normalized_limit`.

The proof follows the manuscript: regroup the real logarithm of the rational product, bound finite Taylor remainders, verify exact cancellation up to the degree-sixteen leading term, and separately prove the limits for the gap, height, and maximum exponent. For \(0<\varepsilon<2/15\) the asymptotic gives decay, explaining why the family is a counterexample to the product-form lower bound. This repository selects the main asymptotic theorem for comparison, not the manuscript’s separate corollaries or its standalone formulation of the general conjecture.

## Files and verification

- `Challenge.lean`: standalone statement with only Mathlib imports. Its sole proof hole is intentional and never imported by the proof.
- `Solution.lean`: checked proof of the identical statement, with helpers under `LangWaldschmidt/`.
- `comparator.json`: selected declaration and standard axiom allowlist.
- `formalization.yaml`: provenance, scope and disclosures.
- `verification/Audit.lean`: exact-type and axiom checks for the Solution theorem.
- `.github/workflows/lean.yml`: builds and audits the development, then runs Comparator and independent kernel replay.

With Git, elan, and the pinned toolchain, run:

```sh
lake exe cache get
lake build
lake env lean verification/Audit.lean
```

On Linux with Bubblewrap available, also run `bash verification/compare.sh`. The proof uses only `propext`, `Classical.choice`, and `Quot.sound`. No independent human or Palomar editorial review is claimed.

The repository is private and has not been submitted. When the authors are ready to make it public, select the full verified commit SHA and use the [Palomar submission form](https://submit.palomar-registry.org/).
