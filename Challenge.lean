module

public import Mathlib

@[expose] public section

/-!
# Sharp forward comparison of absolute moments of centered log-concave laws

Let `X` be a real random variable with mean zero and a log-concave density `f`. For `0 < p < q`,
`‖X‖_p / ‖X‖_q ≤ (q + 1) ^ (1 / q) / (p + 1) ^ (1 / p)`, where `‖X‖_s = (E |X| ^ s) ^ (1 / s)`.
Equality holds exactly for the uniform laws on symmetric intervals `[-c, c]`. The bound follows from
a stronger fact: `s ↦ log ((1 + s) E |X| ^ s)` is convex on `[0, ∞)`.

No symmetry of `f` is assumed. Integrability of `f` and finiteness of all moments follow from the
hypotheses, so they are not assumed.
-/

namespace LogConcaveMoments
open Real MeasureTheory Set

/-- A nonnegative function on the line is log-concave if
`f x ^ a * f y ^ b ≤ f (a x + b y)` for all `a, b ≥ 0` with `a + b = 1`. -/
structure IsLogConcave (f : ℝ → ℝ) : Prop where
  nonneg : ∀ x, 0 ≤ f x
  le : ∀ x y a b : ℝ, 0 ≤ a → 0 ≤ b → a + b = 1 → f x ^ a * f y ^ b ≤ f (a * x + b * y)

variable {f : ℝ → ℝ}

/-- **Log-convexity of the normalized absolute moments.** If `f` is a log-concave probability
density with mean zero, then `s ↦ log ((1 + s) ∫ |x| ^ s f)` is convex on `[0, ∞)`. -/
theorem logConvex_moments (hf : IsLogConcave f) (h1 : ∫ x, f x = 1) (hm : ∫ x, x * f x = 0) :
    ConvexOn ℝ (Ici 0) fun s : ℝ => log ((1 + s) * ∫ x, |x| ^ s * f x) := by
  sorry

/-- **Sharp forward comparison of absolute moments**, with the equality case. -/
theorem forward_holder (hf : IsLogConcave f) (h1 : ∫ x, f x = 1) (hm : ∫ x, x * f x = 0)
    {p q : ℝ} (hp : 0 < p) (hpq : p < q) :
    (∫ x, |x| ^ p * f x) ^ (1 / p) / (∫ x, |x| ^ q * f x) ^ (1 / q) ≤
        (q + 1) ^ (1 / q) / (p + 1) ^ (1 / p) ∧
      ((∫ x, |x| ^ p * f x) ^ (1 / p) / (∫ x, |x| ^ q * f x) ^ (1 / q) =
          (q + 1) ^ (1 / q) / (p + 1) ^ (1 / p) ↔
        ∃ c > 0, f =ᵐ[volume] (Icc (-c) c).indicator fun _ => 1 / (2 * c)) := by
  sorry

/-- The same comparison for a mean-zero random variable with a log-concave density. -/
theorem forward_holder_rv {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} (hX : AEMeasurable X μ) (hf : IsLogConcave f)
    (hlaw : μ.map X = volume.withDensity fun x => ENNReal.ofReal (f x)) (hm : ∫ ω, X ω ∂μ = 0)
    {p q : ℝ} (hp : 0 < p) (hpq : p < q) :
    (∫ ω, |X ω| ^ p ∂μ) ^ (1 / p) / (∫ ω, |X ω| ^ q ∂μ) ^ (1 / q) ≤
        (q + 1) ^ (1 / q) / (p + 1) ^ (1 / p) ∧
      ((∫ ω, |X ω| ^ p ∂μ) ^ (1 / p) / (∫ ω, |X ω| ^ q ∂μ) ^ (1 / q) =
          (q + 1) ^ (1 / q) / (p + 1) ^ (1 / p) ↔
        ∃ c > 0, f =ᵐ[volume] (Icc (-c) c).indicator fun _ => 1 / (2 * c)) := by
  sorry

end LogConcaveMoments
