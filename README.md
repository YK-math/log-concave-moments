# Sharp forward comparison of moments for centered log-concave laws

A Lean 4 proof that, among mean-zero real random variables with a log-concave density, uniform laws on
symmetric intervals maximize `‖X‖_p / ‖X‖_q` for all `0 < p < q`.

## Results

Let `X` be a real random variable with `E X = 0` and a log-concave density `f`. Symmetry is not assumed.
Write `‖X‖_s = (E |X|^s)^(1/s)`.

**Theorem 1** (`LogConcaveMoments.logConvex_moments`). The function `s ↦ log((1 + s) E |X|^s)` is convex on
`[0, ∞)`.

**Theorem 2** (`LogConcaveMoments.forward_holder`). For `0 < p < q`,

```
‖X‖_p / ‖X‖_q ≤ (q + 1)^(1/q) / (p + 1)^(1/p).
```

Equality holds if and only if `X` is uniform on `[-c, c]` for some `c > 0`.

`LogConcaveMoments.forward_holder_rv` states Theorem 2 for a random variable on a probability space. The
first two theorems are stated for the density `f`.

## Relation to earlier work

- **J. Melbourne, M. Roysdon, C. Tang, and T. Tkocz**, *From simplex slicing to sharp reverse Hölder
  inequalities* ([arXiv:2505.00944](https://arxiv.org/abs/2505.00944)), prove sharp comparisons in the
  reverse direction. Section 3.2 of version 2 suggests that uniform laws are extremal for all `0 < p < q`.
  Theorem 2 proves this. Their theorems are not formalized here.
- An anonymous record on Zenodo ([23405173](https://zenodo.org/records/23405173), October 2026, not peer
  reviewed) treats the reverse direction with one exponent equal to 2. It is a different statement.

A limited search in December 2026 found no earlier proof of Theorem 2 and no earlier Lean formalization.
This does not establish priority.

## Statements in Lean

| Lean | Meaning |
|---|---|
| `IsLogConcave f` | `f ≥ 0` and `f(x)^a f(y)^b ≤ f(ax + by)` for `a, b ≥ 0`, `a + b = 1` |
| `∫ x, f x = 1` and `∫ x, x * f x = 0` | `f` is a probability density with mean zero |
| `ConvexOn ℝ (Ici 0)` | convexity on `[0, ∞)` |
| `f =ᵐ[volume] (Icc (-c) c).indicator fun _ => 1 / (2 * c)` | `f` is the uniform density on `[-c, c]`, up to a null set |
| `μ.map X = volume.withDensity fun x => ENNReal.ofReal (f x)` | the law of `X` has density `f` |

`IsLogConcave` is the only definition that is not in Mathlib. Measurability of `f` and finiteness of all
moments are proved, not assumed.

## Method

- **Truncated exponentials.** For the density proportional to `e^{-x}` on `[-a, b]` with mean zero, an
  integration by parts writes `(1 + s) E |X|^s`, up to a factor `C e^{cs}`, as a constant plus a difference
  of two moment generating functions of `log |x|`. A bound on the first two moments of this signed measure
  at `s = 0` gives convexity for all `s ≥ 0`. The bound reduces to a polynomial inequality.
  (`Endpoint.lean`, `Poly.lean`, `Sec2.lean`, `ExpLC.lean`)
- **Localization.** A linear functional on finite log-concave sequences with fixed sum and mean is maximized
  by a geometric sequence on an interval. A fine subdivision transfers this to densities with compact
  support, so exponential densities on intervals suffice. (`Discrete.lean`, `Transfer.lean`, `Needle.lean`)
- **General densities.** Integrable log-concave functions have exponential tails. Truncation, recentering,
  and dominated convergence give Theorem 1. (`Tails.lean`, `General.lean`)
- **Equality.** Equality makes the function in Theorem 1 affine on `[0, q]`. Uniqueness of the Mellin
  transform then gives `f(x) + f(-x)` almost everywhere, and log-concavity with mean zero gives `f`.
  (`Unique.lean`, `Equality.lean`)

## What is not formalized

- Negative exponents.
- The application to `L_p`-centroid bodies in higher dimensions.
- A separate result on birth-death processes in the informal note from which this work started.

## Files

- `Challenge.lean`: the definition and the statements, for reading.
- `Solution.lean`: the same statements, proved from the development.
- `LogConcaveMoments/`: the development, using only Mathlib. `Main.lean` contains the theorems.
- `comparator.json`, `formalization.yaml`: verification settings and metadata.

The proofs use only the axioms `propext`, `Quot.sound`, and `Classical.choice`; `native_decide` is
not used.

## How this was produced

Author and maintainer: Yoshitsugu Kojima
([ORCID 0009-0001-7629-4055](https://orcid.org/0009-0001-7629-4055)).

The theorems and an informal proof were generated with the AI system Astra 6.3. Claude Opus 5.6
(Anthropic) reorganized the proof, wrote the Lean statements and proofs, and prepared this
repository. No human expert has reviewed the work, and it has not been peer reviewed.

## Licence

Apache-2.0. See `LICENSE`.
