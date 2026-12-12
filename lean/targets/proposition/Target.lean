import Mathlib

open scoped Pointwise

def wishpool_target_prop : Prop :=
  let realPoint (d : ℕ) (z : Fin d → ℤ) : Fin d → ℝ :=
    fun i => (z i : ℝ)
  let realGenerators (d : ℕ) (vertices : Finset (Fin d → ℤ)) : Set (Fin d → ℝ) :=
    realPoint d '' (vertices : Set (Fin d → ℤ))
  let polytope (d : ℕ) (vertices : Finset (Fin d → ℤ)) : Set (Fin d → ℝ) :=
    convexHull ℝ (realGenerators d vertices)
  let ehrhartCount (d : ℕ) (P : Set (Fin d → ℝ)) (m : ℕ) : ℕ :=
    Nat.card {z : Fin d → ℤ // realPoint d z ∈ (m : ℝ) • P}
  let ehrhartNumerator (d : ℕ) (P : Set (Fin d → ℝ)) : PowerSeries ℤ :=
    (PowerSeries.mk fun m => (ehrhartCount d P m : ℤ)) * (1 - PowerSeries.X) ^ (d + 1)
  let standardPoints (d : ℕ) : Fin (d + 1) → (Fin d → ℝ) :=
    Fin.cases 0 (fun i => Pi.single i 1)
  let standardSimplex (d : ℕ) : Set (Fin d → ℝ) :=
    convexHull ℝ (Set.range (standardPoints d))
  let normalizedVolume (d : ℕ) (P : Set (Fin d → ℝ)) : ℝ :=
    (MeasureTheory.volume P).toReal / (MeasureTheory.volume (standardSimplex d)).toReal
  let attainableVolumes (k b : ℕ) : Set ℝ :=
    {v | ∃ (d : ℕ) (vertices : Finset (Fin d → ℤ)) (a : ℕ),
      1 ≤ a ∧ affineSpan ℝ (realGenerators d vertices) = ⊤ ∧
      ehrhartNumerator d (polytope d vertices) =
        1 + PowerSeries.C (a : ℤ) * PowerSeries.X ^ k +
          PowerSeries.C (b : ℤ) * PowerSeries.X ^ (2 * k) ∧
      normalizedVolume d (polytope d vertices) = v}
  ∃ maximumVolume : ℕ → ℕ → ℕ,
    ∀ (k b : ℕ), 2 ≤ k → 2 ≤ b →
      IsGreatest (attainableVolumes k b) (maximumVolume k b : ℝ)
