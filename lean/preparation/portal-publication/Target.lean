import Mathlib

open scoped BigOperators ComplexConjugate
open Matrix

private noncomputable def DelayedRCQC.phase (t : ℝ) : ℂ :=
  Complex.exp ((t : ℂ) * Complex.I)

noncomputable def DelayedRCQC.gateA (β δ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![1, 0; 0, DelayedRCQC.phase (β + δ)]

noncomputable def DelayedRCQC.gateB (β δ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, -1; DelayedRCQC.phase (β - δ), 0]

private noncomputable def DelayedRCQC.controlledGate (β δ : ℝ) (p p' i j : Fin 2) : ℂ :=
  (if p = 0 ∧ p' = 0 then 1 else 0) * DelayedRCQC.gateA β δ i j +
    (if p = 1 ∧ p' = 1 then 1 else 0) * DelayedRCQC.gateB β δ i j

private noncomputable def DelayedRCQC.bellCoefficients : Matrix (Fin 2) (Fin 2) ℂ :=
  !![1, 0; 0, 1]

private noncomputable def DelayedRCQC.bellVector : Fin 2 × Fin 2 → ℂ :=
  fun ij => DelayedRCQC.bellCoefficients ij.1 ij.2 / (Real.sqrt 2 : ℂ)

private noncomputable def DelayedRCQC.pauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

private noncomputable def DelayedRCQC.pauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

private noncomputable def DelayedRCQC.hadamard : Matrix (Fin 2) (Fin 2) ℂ :=
  ((Real.sqrt 2 / 2 : ℝ) : ℂ) • (DelayedRCQC.pauliX + DelayedRCQC.pauliZ)

/-- Fig. 3 state before measurement, in program, data, remote order. -/
noncomputable def DelayedRCQC.circuitState (d : Fin 2 → ℂ) (β δ : ℝ) :
    (Fin 2 × Fin 2 × Fin 2) → ℂ :=
  fun k => ∑ p : Fin 2,
    DelayedRCQC.hadamard k.1 p *
      ∑ p' : Fin 2, ∑ j : Fin 2, DelayedRCQC.controlledGate β δ p p' k.2.1 j *
        DelayedRCQC.bellVector (p', k.2.2) * d j

/-- The remote outcome-zero vector from Eq. (3), with global phase fixed. -/
noncomputable def DelayedRCQC.remote (β δ γ : ℝ) : Fin 2 → ℂ :=
  ![conj (DelayedRCQC.phase (-(β + δ) / 2) * (Real.cos (γ / 2) : ℂ)),
    conj (DelayedRCQC.phase (-(β - δ) / 2) * (Real.sin (γ / 2) : ℂ))]

noncomputable def DelayedRCQC.dataProjector (b : Fin 2 → ℂ) (n : Fin 2) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  if n = 0 then vecMulVec b (star b) else 1 - vecMulVec b (star b)

private noncomputable def DelayedRCQC.projected
    (d b : Fin 2 → ℂ) (β δ : ℝ) (x : Fin 4) (r i : Fin 2) : ℂ :=
  ∑ j : Fin 2,
    DelayedRCQC.dataProjector b ⟨x.val % 2, Nat.mod_lt _ (by norm_num)⟩ i j *
      DelayedRCQC.circuitState d β δ (⟨x.val / 2, by omega⟩, j, r)

/-- Born probability of preparation x = 2m + n. -/
noncomputable def DelayedRCQC.prepProb (d : Fin 2 → ℂ) (β δ : ℝ) (b : Fin 2 → ℂ)
    (x : Fin 4) : ℝ :=
  ∑ r : Fin 2, ∑ i : Fin 2, Complex.normSq (DelayedRCQC.projected d b β δ x r i)

/-- Joint probability of preparation x and remote outcome zero at setting y. -/
noncomputable def DelayedRCQC.jointProb (d : Fin 2 → ℂ) (β δ γ₀ γ₁ : ℝ) (b : Fin 2 → ℂ)
    (x : Fin 4) (y : Fin 2) : ℝ :=
  ∑ i : Fin 2, Complex.normSq (∑ r : Fin 2,
    conj (DelayedRCQC.remote β δ (if y = 0 then γ₀ else γ₁) r) *
      DelayedRCQC.projected d b β δ x r i)

noncomputable def DelayedRCQC.E (d : Fin 2 → ℂ) (β δ γ₀ γ₁ : ℝ) (b : Fin 2 → ℂ)
    (x : Fin 4) (y : Fin 2) : ℝ :=
  2 * (DelayedRCQC.jointProb d β δ γ₀ γ₁ b x y / DelayedRCQC.prepProb d β δ b x) - 1

/-- The witness of Eq. (2) with the first labeling on p. 5. -/
noncomputable def DelayedRCQC.S (d : Fin 2 → ℂ) (β δ γ₀ γ₁ : ℝ) (b : Fin 2 → ℂ) : ℝ :=
  DelayedRCQC.E d β δ γ₀ γ₁ b 0 0 - DelayedRCQC.E d β δ γ₀ γ₁ b 0 1 -
    DelayedRCQC.E d β δ γ₀ γ₁ b 1 0 + DelayedRCQC.E d β δ γ₀ γ₁ b 1 1 -
    DelayedRCQC.E d β δ γ₀ γ₁ b 2 0 - DelayedRCQC.E d β δ γ₀ γ₁ b 2 1 +
    DelayedRCQC.E d β δ γ₀ γ₁ b 3 0 + DelayedRCQC.E d β δ γ₀ γ₁ b 3 1

def wishpool_target_prop : Prop :=
  ∀ d : Fin 2 → ℂ, ‖(WithLp.toLp 2 d : EuclideanSpace ℂ (Fin 2))‖ = 1 →
    ∃ β δ γ₀ γ₁ : ℝ, ∃ b : Fin 2 → ℂ,
      ‖(WithLp.toLp 2 b : EuclideanSpace ℂ (Fin 2))‖ = 1 ∧
        (∀ x : Fin 4, 0 < DelayedRCQC.prepProb d β δ b x) ∧
        4 < DelayedRCQC.S d β δ γ₀ γ₁ b
